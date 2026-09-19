package com.transport.travelbookingsystem.controllers;

import com.transport.travelbookingsystem.handlers.SessionHandler;
import com.transport.travelbookingsystem.services.TravelMateMessageService;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

@ControllerAdvice
public class GlobalModelAttributes {

    @Autowired
    private TravelMateMessageService messageService;


    @ModelAttribute("unreadMessageCount")
    public long unreadMessageCount(
            HttpSession session) {

        String username =
                SessionHandler.getUsernameSession(session);

        if (username == null) {
            return 0;
        }

        try {

            return messageService
                    .getUnreadMessageCount(username);

        } catch (Exception e) {

            return 0;
        }
    }
}