package com.transport.travelbookingsystem.controllers;

import com.transport.travelbookingsystem.models.Hotels;
import com.transport.travelbookingsystem.models.HotelBookings;
import com.transport.travelbookingsystem.models.TravelPlans;
import com.transport.travelbookingsystem.services.HotelBookingService;
import com.transport.travelbookingsystem.services.HotelService;
import com.transport.travelbookingsystem.services.TravelPlanService;
import com.transport.travelbookingsystem.handlers.SessionHandler;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;

import java.util.List;
import java.util.Map;
import java.util.HashMap;

@Controller
@RequestMapping("/hotel")
public class HotelController {

    @Autowired
    private HotelService hotelService;

    @Autowired
    private HotelBookingService hotelBookingService;

    @Autowired
    private TravelPlanService travelPlanService;


    // ==============================
    // SEARCH HOTELS
    // ==============================

    @GetMapping("/search")
    public String searchHotels(
            @RequestParam(
                    value = "location",
                    required = false)
            String location,

            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        List<Hotels> hotels =
                hotelService.findByLocation(location);

        model.addAttribute(
                "hotels",
                hotels
        );

        model.addAttribute(
                "location",
                location
        );

        return "searchHotels";
    }


    // ==============================
    // BOOK HOTEL PAGE
    // ==============================

    @GetMapping("/book/{hotelId}")
    public String bookHotelPage(
            @PathVariable("hotelId")
            Long hotelId,

            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        Hotels hotel =
                hotelService.findById(hotelId);

        if (hotel == null) {
            return "redirect:/hotel/search";
        }

        List<TravelPlans> travelPlans =
                travelPlanService.findByUser(
                        loggedUser
                );

        model.addAttribute(
                "hotel",
                hotel
        );

        model.addAttribute(
                "travelPlans",
                travelPlans
        );

        return "bookHotel";
    }


    // ==============================
    // BOOK HOTEL
    // ==============================

    @PostMapping("/book/{hotelId}")
    public String bookHotel(
            @PathVariable("hotelId")
            Long hotelId,

            @RequestParam("checkInDate")
            String checkInDate,

            @RequestParam("checkOutDate")
            String checkOutDate,

            @RequestParam("roomsBooked")
            int roomsBooked,

            @RequestParam("travelPlanId")
            Long travelPlanId,

            HttpSession session) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        TravelPlans plan =
                travelPlanService
                        .findById(travelPlanId)
                        .orElse(null);

        if (plan == null ||
                !loggedUser.equals(
                        plan.getUsername())) {

            return "redirect:/hotel/search?error=plan";
        }

        try {

            hotelBookingService.bookHotel(
                    loggedUser,
                    hotelId,
                    checkInDate,
                    checkOutDate,
                    roomsBooked,
                    travelPlanId
            );

        } catch (IllegalArgumentException e) {

            return "redirect:/hotel/book/"
                    + hotelId
                    + "?error="
                    + e.getMessage();
        }

        return "redirect:/hotel/myBookings";
    }


    // ==============================
    // MY HOTEL BOOKINGS
    // ==============================

    @GetMapping("/myBookings")
    public String viewMyHotelBookings(
            HttpSession session,
            Model model) {

        String loggedUser =
                SessionHandler.getUsernameSession(session);

        if (loggedUser == null) {
            return "redirect:/login";
        }

        List<HotelBookings> hotelBookings =
                hotelBookingService
                        .getBookingsByUsername(
                                loggedUser
                        );

        /*
         * Map each booking ID to its hotel.
         *
         * Example:
         *
         * Booking ID 1 -> Sea View Resort
         * Booking ID 2 -> Palm Paradise Hotel
         *
         */

        Map<Long, Hotels> bookingHotels =
                new HashMap<>();

        for (HotelBookings booking :
                hotelBookings) {

            Long hotelId =
                    booking.getHotelId();

            if (hotelId != null) {

                Hotels hotel =
                        hotelService.findById(
                                hotelId
                        );

                if (hotel != null) {

                    bookingHotels.put(
                            booking.getId(),
                            hotel
                    );
                }
            }
        }

        model.addAttribute(
                "hotelBookings",
                hotelBookings
        );

        model.addAttribute(
                "bookingHotels",
                bookingHotels
        );

        return "viewHotelBookings";
    }
}