package com.transport.travelbookingsystem.controllers;

import com.transport.travelbookingsystem.models.TransportSchedules;
import com.transport.travelbookingsystem.models.TravelPlans;
import com.transport.travelbookingsystem.services.TransportScheduleService;
import com.transport.travelbookingsystem.services.TravelPlanService;
import com.transport.travelbookingsystem.handlers.SessionHandler;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/travel")
public class TravelPlanController {

    @Autowired
    private TravelPlanService travelPlanService;

    @Autowired
    private TransportScheduleService transportScheduleService;


    @GetMapping("/create")
    public String createTravelPlanPage(
            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        model.addAttribute("loggedUser", loggedUser);

        model.addAttribute(
                "mediumOfTravels",
                transportScheduleService.getAll()
        );

        return "bookingform";
    }


    @PostMapping("/create")
    public String createTravelPlan(
            @RequestParam("destination")
            String destination,

            @RequestParam("mediumOfTravelId")
            Long mediumOfTravelId,

            @RequestParam(value = "hotelId",
                    required = false)
            Long hotelId,

            HttpSession session) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        Optional<TransportSchedules> transport =
                transportScheduleService
                        .findById(mediumOfTravelId);

        if (transport.isEmpty()) {
            return "redirect:/travel/create?error=transport";
        }

        TravelPlans travelPlan =
                new TravelPlans(
                        loggedUser,
                        destination,
                        mediumOfTravelId,
                        hotelId
                );

        travelPlan.setUsername(loggedUser);

        TravelPlans createdTravelPlan =
                travelPlanService.saveTravelPlan(travelPlan);

        return "redirect:/travel/plans/"
                + createdTravelPlan.getId();
    }


    @GetMapping("/plans")
    public String viewTravelPlans(
            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        List<TravelPlans> travelPlans =
                travelPlanService.findByUser(loggedUser);

        TravelPlans currentPlan = null;

        if (!travelPlans.isEmpty()) {
            currentPlan =
                    travelPlans.get(travelPlans.size() - 1);

            if (travelPlans.size() > 1) {
                travelPlans =
                        travelPlans.subList(
                                0,
                                travelPlans.size() - 1
                        );
            } else {
                travelPlans.clear();
            }
        }

        model.addAttribute(
                "currentPlan",
                currentPlan
        );

        model.addAttribute(
                "previousPlans",
                travelPlans
        );

        return "viewTravelPlans";
    }


    @GetMapping("/plans/{id}")
    public String viewTravelPlanDetails(
            @PathVariable("id") Long travelPlanId,
            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        Optional<TravelPlans> optionalTravelPlan =
                travelPlanService.findById(travelPlanId);

        if (optionalTravelPlan.isEmpty()) {
            model.addAttribute(
                    "errorMessage",
                    "Travel plan not found."
            );

            return "errorPage";
        }

        TravelPlans travelPlan =
                optionalTravelPlan.get();

        if (!loggedUser.equals(
                travelPlan.getUsername())) {

            model.addAttribute(
                    "errorMessage",
                    "You are not allowed to view this trip."
            );

            return "errorPage";
        }

        Optional<TransportSchedules> optionalTransport =
                transportScheduleService.findById(
                        travelPlan.getMediumOfTravelId()
                );

        model.addAttribute(
                "travelPlan",
                travelPlan
        );

        if (optionalTransport.isPresent()) {

            model.addAttribute(
                    "mediumOfTravel",
                    optionalTransport.get()
            );
        }

        return "viewTravelPlan";
    }
}