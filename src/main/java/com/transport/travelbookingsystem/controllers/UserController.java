package com.transport.travelbookingsystem.controllers;

import com.transport.travelbookingsystem.handlers.SessionHandler;
import com.transport.travelbookingsystem.models.HotelBookings;
import com.transport.travelbookingsystem.models.TravelPlans;
import com.transport.travelbookingsystem.models.Users;
import com.transport.travelbookingsystem.services.HotelBookingService;
import com.transport.travelbookingsystem.services.TravelPlanService;
import com.transport.travelbookingsystem.services.UserServices;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserServices userService;

    @Autowired
    private TravelPlanService travelPlanService;

    @Autowired
    private HotelBookingService hotelBookingService;


    // ==========================
    // DASHBOARD
    // ==========================

    @GetMapping("/dashboard")
    public String dashboard(
            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        Optional<Users> userOptional =
                userService.findByUsername(loggedUser);

        if (userOptional.isEmpty()) {
            return "redirect:/login";
        }

        Users user = userOptional.get();

        List<TravelPlans> travelPlans =
                travelPlanService.findByUser(loggedUser);

        List<HotelBookings> hotelBookings =
                hotelBookingService
                        .getBookingsByUsername(loggedUser);

        model.addAttribute("user", user);
        model.addAttribute("travelPlans", travelPlans);
        model.addAttribute("hotelBookings", hotelBookings);

        return "dashboard";
    }


    // ==========================
    // PROFILE
    // ==========================

    @GetMapping("/profile")
    public String getProfile(
            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        Optional<Users> userOptional =
                userService.findByUsername(loggedUser);

        if (userOptional.isEmpty()) {
            return "redirect:/login";
        }

        model.addAttribute(
                "user",
                userOptional.get()
        );

        return "profile";
    }


    // ==========================
    // EDIT PROFILE PAGE
    // ==========================

    @GetMapping("/edit-profile")
    public String editProfilePage(
            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        Optional<Users> userOptional =
                userService.findByUsername(loggedUser);

        if (userOptional.isEmpty()) {
            return "redirect:/login";
        }

        model.addAttribute(
                "user",
                userOptional.get()
        );

        return "editProfile";
    }


    // ==========================
    // UPDATE PROFILE
    // ==========================

    @PostMapping("/edit-profile")
    public String editProfile(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("phoneNumber") String phoneNumber,
            @RequestParam("citizenship") String citizenship,
            @RequestParam("aadharNumber") String aadharNumber,
            @RequestParam("age") Integer age,
            @RequestParam("gender") String gender,
            @RequestParam("address") String address,
            HttpSession session) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        boolean updated =
                userService.updateProfile(
                        loggedUser,
                        name,
                        email,
                        phoneNumber,
                        citizenship,
                        aadharNumber,
                        age,
                        gender,
                        address
                );

        if (!updated) {
            return "redirect:/user/edit-profile?error=true";
        }

        return "redirect:/user/profile?updated=true";
    }


    // ==========================
    // CHANGE PASSWORD PAGE
    // ==========================

    @GetMapping("/change-password")
    public String changePasswordPage(
            HttpSession session) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        return "changePassword";
    }


    // ==========================
    // CHANGE PASSWORD
    // ==========================

    @PostMapping("/change-password")
    public String changePassword(
            @RequestParam("currentPassword")
            String currentPassword,

            @RequestParam("newPassword")
            String newPassword,

            @RequestParam("confirmPassword")
            String confirmPassword,

            HttpSession session) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        if (newPassword == null ||
                newPassword.length() < 6) {

            return "redirect:/user/change-password?error=short";
        }

        if (!newPassword.equals(confirmPassword)) {

            return "redirect:/user/change-password?error=mismatch";
        }

        boolean changed =
                userService.changePassword(
                        loggedUser,
                        currentPassword,
                        newPassword
                );

        if (!changed) {

            return "redirect:/user/change-password?error=current";
        }

        return "redirect:/user/profile?passwordChanged=true";
    }
}