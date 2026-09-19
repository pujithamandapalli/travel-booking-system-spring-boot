package com.transport.travelbookingsystem.repositories;

import com.transport.travelbookingsystem.models.TravelProfiles;

import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface TravelProfileRepository
        extends JpaRepository<TravelProfiles, Long> {

    Optional<TravelProfiles> findByUsername(
            String username
    );

    List<TravelProfiles> findAllByUsernameNot(
            String username
    );
}