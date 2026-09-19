package com.transport.travelbookingsystem.services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.transport.travelbookingsystem.models.HotelBookings;
import com.transport.travelbookingsystem.models.Hotels;
import com.transport.travelbookingsystem.repositories.HotelBookingRepository;
import com.transport.travelbookingsystem.repositories.HotelRepository;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;
import java.util.List;

@Service
public class HotelBookingService {

    @Autowired
    private HotelBookingRepository hotelBookingRepository;

    @Autowired
    private HotelRepository hotelRepository;


    public List<HotelBookings> findByTravelPlanId(
            Long travelPlanId) {

        return hotelBookingRepository
                .findByTravelPlanId(travelPlanId);
    }


    public HotelBookings saveHotelBooking(
            HotelBookings hotelBooking) {

        hotelBooking.setCreatedAt(
                LocalDateTime.now()
        );

        hotelBooking.setUpdatedAt(
                LocalDateTime.now()
        );

        return hotelBookingRepository.save(
                hotelBooking
        );
    }


    public void deleteHotelBooking(Long id) {

        hotelBookingRepository.deleteById(id);
    }


    public HotelBookings bookHotel(
            String username,
            Long hotelId,
            String checkInDate,
            String checkOutDate,
            int roomsBooked,
            Long travelPlanId) {

        Hotels hotel =
                hotelRepository
                        .findById(hotelId)
                        .orElseThrow(() ->
                                new IllegalArgumentException(
                                        "Hotel not found"
                                )
                        );

        LocalDate checkIn =
                LocalDate.parse(checkInDate);

        LocalDate checkOut =
                LocalDate.parse(checkOutDate);

        if (!checkOut.isAfter(checkIn)) {

            throw new IllegalArgumentException(
                    "Check-out date must be after check-in date"
            );
        }

        if (roomsBooked <= 0) {

            throw new IllegalArgumentException(
                    "At least one room is required"
            );
        }

        if (roomsBooked >
                hotel.getAvailableRooms()) {

            throw new IllegalArgumentException(
                    "Not enough rooms available"
            );
        }

        long nights =
                ChronoUnit.DAYS.between(
                        checkIn,
                        checkOut
                );

        double totalPrice =
                hotel.getPricePerNight()
                * roomsBooked
                * nights;

        HotelBookings booking =
                new HotelBookings();

        booking.setUsername(username);
        booking.setHotelId(hotelId);
        booking.setTravelPlanId(travelPlanId);
        booking.setCheckInDate(checkIn);
        booking.setCheckOutDate(checkOut);
        booking.setRoomsBooked(roomsBooked);
        booking.setTotalPrice(totalPrice);
        booking.setCreatedAt(LocalDateTime.now());
        booking.setUpdatedAt(LocalDateTime.now());

        hotel.setAvailableRooms(
                hotel.getAvailableRooms()
                - roomsBooked
        );

        hotelRepository.save(hotel);

        return hotelBookingRepository.save(
                booking
        );
    }


    public List<HotelBookings> getBookingsByUsername(
            String username) {

        return hotelBookingRepository
                .findByUsername(username);
    }
}