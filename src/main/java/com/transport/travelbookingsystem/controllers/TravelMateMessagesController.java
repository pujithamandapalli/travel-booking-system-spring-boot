package com.transport.travelbookingsystem.controllers;

import com.transport.travelbookingsystem.handlers.SessionHandler;
import com.transport.travelbookingsystem.models.TravelMateMessage;
import com.transport.travelbookingsystem.services.TravelMateMessageService;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/travelmate")
public class TravelMateMessagesController {

    @Autowired
    private TravelMateMessageService messageService;


    @GetMapping("/messages")
    public String messages(
            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        List<TravelMateMessage> latestMessages =
                messageService.getLatestConversations(
                        loggedUser
                );

        List<ConversationView> conversations =
                new ArrayList<>();

        for (TravelMateMessage message : latestMessages) {

            String otherUsername;

            if (loggedUser.equals(
                    message.getSenderUsername())) {

                otherUsername =
                        message.getReceiverUsername();

            } else {

                otherUsername =
                        message.getSenderUsername();
            }

            long unreadCount =
                    messageService.getUnreadCountFromUser(
                            loggedUser,
                            otherUsername
                    );

            ConversationView conversation =
                    new ConversationView();

            conversation.setOtherUsername(
                    otherUsername
            );

            conversation.setLatestMessage(
                    message.getMessage()
            );

            conversation.setCreatedAt(
                    message.getCreatedAt()
            );

            conversation.setUnreadCount(
                    unreadCount
            );

            conversations.add(conversation);
        }

        model.addAttribute(
                "conversations",
                conversations
        );

        model.addAttribute(
                "username",
                loggedUser
        );

        return "travelMateMessages";
    }


    // ---------------------------------------------------------
    // INNER VIEW MODEL
    // ---------------------------------------------------------

    public static class ConversationView {

        private String otherUsername;

        private String latestMessage;

        private java.time.LocalDateTime createdAt;

        private long unreadCount;


        public String getOtherUsername() {
            return otherUsername;
        }

        public void setOtherUsername(
                String otherUsername) {

            this.otherUsername =
                    otherUsername;
        }


        public String getLatestMessage() {
            return latestMessage;
        }

        public void setLatestMessage(
                String latestMessage) {

            this.latestMessage =
                    latestMessage;
        }


        public java.time.LocalDateTime getCreatedAt() {
            return createdAt;
        }

        public void setCreatedAt(
                java.time.LocalDateTime createdAt) {

            this.createdAt = createdAt;
        }


        public long getUnreadCount() {
            return unreadCount;
        }

        public void setUnreadCount(
                long unreadCount) {

            this.unreadCount =
                    unreadCount;
        }
    }
}