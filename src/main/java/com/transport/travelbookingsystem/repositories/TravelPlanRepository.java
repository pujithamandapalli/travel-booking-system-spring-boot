package com.transport.travelbookingsystem.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.transport.travelbookingsystem.models.TravelPlans;

import java.util.List;

@Repository
public interface TravelPlanRepository
        extends JpaRepository<TravelPlans, Long> {

    // Existing method
    List<TravelPlans> findByUsername(String username);


    // New method for TravelMate Matching
    List<TravelPlans> findByDestinationIgnoreCase(
            String destination
    );
}