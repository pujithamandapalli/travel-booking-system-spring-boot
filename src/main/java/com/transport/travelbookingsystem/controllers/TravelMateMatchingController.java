package com.transport.travelbookingsystem.controllers;

import com.transport.travelbookingsystem.handlers.SessionHandler;
import com.transport.travelbookingsystem.models.TravelMateMatch;
import com.transport.travelbookingsystem.services.TravelMateMatchingService;

import jakarta.servlet.http.HttpSession;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/travelmate")
public class TravelMateMatchingController {

    @Autowired
    private TravelMateMatchingService
            travelMateMatchingService;


    @GetMapping("/matches")
    public String findTravelMates(
            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler
                        .getUsernameSession(session);

        if (loggedUser == null) {

            return "redirect:/login";
        }


        List<TravelMateMatch> matches =
                travelMateMatchingService
                        .findMatches(loggedUser);


        model.addAttribute(
                "matches",
                matches
        );


        model.addAttribute(
                "username",
                loggedUser
        );


        return "travelMateMatches";
    }
}