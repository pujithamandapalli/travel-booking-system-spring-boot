package com.transport.travelbookingsystem.services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.transport.travelbookingsystem.models.TravelPlans;
import com.transport.travelbookingsystem.repositories.TravelPlanRepository;

import java.util.List;
import java.util.Optional;

@Service
public class TravelPlanService {

    @Autowired
    private TravelPlanRepository travelPlanRepository;


    // ==============================
    // FIND TRIP BY ID
    // ==============================

    public Optional<TravelPlans> findById(Long id) {

        return travelPlanRepository.findById(id);
    }


    // ==============================
    // FIND USER'S TRIPS
    // ==============================

    public List<TravelPlans> findByUser(
            String username) {

        return travelPlanRepository
                .findByUsername(username);
    }


    // ==============================
    // FIND TRIPS BY DESTINATION
    // ==============================

    public List<TravelPlans> findByDestination(
            String destination) {

        return travelPlanRepository
                .findByDestinationIgnoreCase(
                        destination
                );
    }


    // ==============================
    // SAVE TRAVEL PLAN
    // ==============================

    public TravelPlans saveTravelPlan(
            TravelPlans travelPlan) {

        return travelPlanRepository
                .save(travelPlan);
    }


    // ==============================
    // DELETE TRAVEL PLAN
    // ==============================

    public void deleteTravelPlan(Long id) {

        travelPlanRepository
                .deleteById(id);
    }
}