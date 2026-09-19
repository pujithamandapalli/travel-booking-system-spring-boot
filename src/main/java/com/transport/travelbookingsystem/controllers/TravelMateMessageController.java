package com.transport.travelbookingsystem.controllers;

import com.transport.travelbookingsystem.handlers.SessionHandler;
import com.transport.travelbookingsystem.models.TravelMateMessage;
import com.transport.travelbookingsystem.services.TravelMateMessageService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/travelmate")
public class TravelMateMessageController {

    @Autowired
    private TravelMateMessageService messageService;


    /*
     * Open chat with a TravelMate
     */
    @GetMapping("/chat/{username}")
public String openChat(
        @PathVariable("username") String otherUsername,
        HttpSession session,
        Model model) {

    String loggedUser =
            SessionHandler.getUsernameSession(session);

    if (loggedUser == null) {
        return "redirect:/login";
    }

    if (loggedUser.equals(otherUsername)) {
        return "redirect:/travelmate/friends";
    }

    try {

        // Mark messages from this TravelMate as read
        messageService.markMessagesAsRead(
                loggedUser,
                otherUsername
        );

        List<TravelMateMessage> messages =
                messageService.getConversation(
                        loggedUser,
                        otherUsername
                );

        model.addAttribute("messages", messages);
        model.addAttribute("otherUsername", otherUsername);
        model.addAttribute("username", loggedUser);

        return "travelMateChat";

    } catch (Exception e) {

        return "redirect:/travelmate/friends";
    }
}

    /*
     * Send a message
     */
    @PostMapping("/chat/{username}/send")
    public String sendMessage(
            @PathVariable("username") String receiverUsername,
            @RequestParam("message") String message,
            HttpSession session) {

        String senderUsername =
                SessionHandler.getUsernameSession(session);

        if (senderUsername == null) {
            return "redirect:/login";
        }

        try {

            messageService.sendMessage(
                    senderUsername,
                    receiverUsername,
                    message
            );

        } catch (IllegalArgumentException e) {

            // If sending fails, return to the chat page
            return "redirect:/travelmate/chat/"
                    + receiverUsername
                    + "?error="
                    + java.net.URLEncoder.encode(
                            e.getMessage(),
                            java.nio.charset.StandardCharsets.UTF_8
                    );
        }

        return "redirect:/travelmate/chat/"
                + receiverUsername;
    }
}