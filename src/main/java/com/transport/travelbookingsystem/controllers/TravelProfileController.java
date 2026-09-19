package com.transport.travelbookingsystem.controllers;

import com.transport.travelbookingsystem.handlers.SessionHandler;
import com.transport.travelbookingsystem.models.TravelMateConnection;
import com.transport.travelbookingsystem.models.TravelProfiles;
import com.transport.travelbookingsystem.services.TravelMateConnectionService;
import com.transport.travelbookingsystem.services.TravelProfileService;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/travelmate")
public class TravelProfileController {

    @Autowired
    private TravelProfileService travelProfileService;

    @Autowired
    private TravelMateConnectionService connectionService;


    // =========================================================
    // OWN TRAVELMATE PROFILE
    // =========================================================

    @GetMapping("/profile")
    public String profilePage(
            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        TravelProfiles profile =
                travelProfileService
                        .findByUsername(loggedUser)
                        .orElse(null);

        model.addAttribute(
                "profile",
                profile
        );

        model.addAttribute(
                "username",
                loggedUser
        );

        return "travelProfile";
    }


    // =========================================================
    // SAVE TRAVELMATE PROFILE
    // =========================================================

    @PostMapping("/profile")
    public String saveProfile(
            @RequestParam("bio")
            String bio,

            @RequestParam("travelStyle")
            String travelStyle,

            @RequestParam("budgetPreference")
            String budgetPreference,

            @RequestParam("interests")
            String interests,

            HttpSession session) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        travelProfileService.saveProfile(
                loggedUser,
                bio,
                travelStyle,
                budgetPreference,
                interests
        );

        return "redirect:/travelmate/profile?saved=true";
    }


    // =========================================================
    // VIEW ANOTHER USER'S PROFILE
    // =========================================================

    @GetMapping("/profile/{username}")
    public String viewOtherProfile(
            @PathVariable("username")
            String username,

            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }


        TravelProfiles profile =
                travelProfileService
                        .findByUsername(username)
                        .orElse(null);


        if (profile == null) {
            return "redirect:/travelmate/matches";
        }


        // =====================================================
        // CHECK CONNECTION IN BOTH DIRECTIONS
        // =====================================================

        TravelMateConnection connection =
                connectionService.getConnection(
                        loggedUser,
                        username
                );


        String connectionStatus = null;


        if (connection != null) {

            connectionStatus =
                    connection.getStatus();
        }


        model.addAttribute(
                "profile",
                profile
        );

        model.addAttribute(
                "username",
                loggedUser
        );

        model.addAttribute(
                "connectionStatus",
                connectionStatus
        );


        return "travelMateProfileView";
    }
}