package com.transport.travelbookingsystem.services;

import com.transport.travelbookingsystem.models.TravelProfiles;
import com.transport.travelbookingsystem.repositories.TravelProfileRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Optional;
import java.util.List;

@Service
public class TravelProfileService {

    @Autowired
    private TravelProfileRepository
            travelProfileRepository;


    public Optional<TravelProfiles> findByUsername(
            String username) {

        return travelProfileRepository
                .findByUsername(username);
    }


    public TravelProfiles saveProfile(
            String username,
            String bio,
            String travelStyle,
            String budgetPreference,
            String interests) {

        TravelProfiles profile =
                travelProfileRepository
                        .findByUsername(username)
                        .orElse(new TravelProfiles());


        profile.setUsername(username);

        profile.setBio(bio);

        profile.setTravelStyle(
                travelStyle
        );

        profile.setBudgetPreference(
                budgetPreference
        );

        profile.setInterests(
                interests
        );


        return travelProfileRepository
                .save(profile);
    }

    public List<TravelProfiles> findOtherProfiles(
        String username) {

    return travelProfileRepository
            .findAllByUsernameNot(username);
}
}