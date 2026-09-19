package com.transport.travelbookingsystem.services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.transport.travelbookingsystem.models.Hotels;
import com.transport.travelbookingsystem.repositories.HotelRepository;

import java.util.List;
import java.util.Optional;

@Service
public class HotelService {

    @Autowired
    private HotelRepository hotelRepository;

    public List<Hotels> findByLocation(String location) {

        if (location == null ||
                location.trim().isEmpty()) {

            return hotelRepository.findAll();
        }

        return hotelRepository
                .findByLocationContainingIgnoreCase(
                        location.trim()
                );
    }

    public List<Hotels> findByHotelName(
            String hotelName) {

        if (hotelName == null ||
                hotelName.trim().isEmpty()) {

            return hotelRepository.findAll();
        }

        return hotelRepository
                .findByHotelNameContainingIgnoreCase(
                        hotelName.trim()
                );
    }

    public Hotels saveHotel(Hotels hotel) {
        return hotelRepository.save(hotel);
    }

    public void deleteHotel(Long id) {

        Optional<Hotels> hotel =
                hotelRepository.findById(id);

        if (hotel.isPresent()) {
            hotelRepository.deleteById(id);
        } else {
            throw new IllegalArgumentException(
                    "Hotel with id "
                    + id
                    + " not found"
            );
        }
    }

    public Hotels findById(Long id) {

        return hotelRepository
                .findById(id)
                .orElse(null);
    }
}