package com.transport.travelbookingsystem.controllers;

import com.transport.travelbookingsystem.handlers.SessionHandler;
import com.transport.travelbookingsystem.models.TravelMateConnection;
import com.transport.travelbookingsystem.services.TravelMateConnectionService;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/travelmate")
public class TravelMateConnectionController {

    @Autowired
    private TravelMateConnectionService connectionService;


    // =========================================================
    // SEND CONNECTION REQUEST
    // =========================================================

    @PostMapping("/connect")
    public String sendConnectionRequest(
            @RequestParam("receiverUsername")
            String receiverUsername,
            HttpSession session) {

        String senderUsername =
                SessionHandler.getUsernameSession(session);

        if (senderUsername == null) {
            return "redirect:/login";
        }

        connectionService.sendRequest(
                senderUsername,
                receiverUsername
        );

        return "redirect:/travelmate/profile/"
                + receiverUsername
                + "?requestSent=true";
    }


    // =========================================================
    // VIEW CONNECTION REQUESTS
    // =========================================================

    @GetMapping("/requests")
    public String viewRequests(
            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        List<TravelMateConnection> receivedRequests =
                connectionService.getReceivedRequests(
                        loggedUser
                );

        List<TravelMateConnection> sentRequests =
                connectionService.getSentRequests(
                        loggedUser
                );

        model.addAttribute(
                "receivedRequests",
                receivedRequests
        );

        model.addAttribute(
                "sentRequests",
                sentRequests
        );

        model.addAttribute(
                "username",
                loggedUser
        );

        return "travelMateRequests";
    }


    // =========================================================
    // ACCEPT REQUEST
    // =========================================================

    @PostMapping("/request/{id}/accept")
    public String acceptRequest(
            @PathVariable("id") Long id,
            HttpSession session) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        connectionService.updateStatus(
                id,
                "ACCEPTED",
                loggedUser
        );

        return "redirect:/travelmate/requests";
    }


    // =========================================================
    // REJECT REQUEST
    // =========================================================

    @PostMapping("/request/{id}/reject")
    public String rejectRequest(
            @PathVariable("id") Long id,
            HttpSession session) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        connectionService.updateStatus(
                id,
                "REJECTED",
                loggedUser
        );

        return "redirect:/travelmate/requests";
    }


    // =========================================================
    // MY TRAVELMATES / FRIENDS
    // =========================================================

    @GetMapping("/friends")
    public String viewTravelMates(
            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        List<com.transport.travelbookingsystem.models.TravelProfiles>
                travelMates =
                connectionService.getTravelMates(
                        loggedUser
                );

        model.addAttribute(
                "travelMates",
                travelMates
        );

        model.addAttribute(
                "username",
                loggedUser
        );

        return "travelMateFriends";
    }
    // =========================================================
// REMOVE TRAVELMATE
// =========================================================

@PostMapping("/remove")
public String removeTravelMate(
        @RequestParam("username") String otherUsername,
        HttpSession session) {

    String loggedUser =
            SessionHandler.getUsernameSession(session);

    if (loggedUser == null) {
        return "redirect:/login";
    }

    connectionService.removeTravelMate(
            loggedUser,
            otherUsername
    );

    return "redirect:/travelmate/friends";
}
}