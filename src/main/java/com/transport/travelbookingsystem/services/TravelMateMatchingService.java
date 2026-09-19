package com.transport.travelbookingsystem.services;

import com.transport.travelbookingsystem.models.TravelMateMatch;
import com.transport.travelbookingsystem.models.TravelPlans;
import com.transport.travelbookingsystem.models.TravelProfiles;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class TravelMateMatchingService {

    @Autowired
    private TravelProfileService travelProfileService;

    @Autowired
    private TravelPlanService travelPlanService;


    // ==============================
    // FIND MATCHES
    // ==============================

    public List<TravelMateMatch> findMatches(
            String username) {


        List<TravelMateMatch> matches =
                new ArrayList<>();


        // Get current user's profile

        TravelProfiles currentProfile =
                travelProfileService
                        .findByUsername(username)
                        .orElse(null);


        if (currentProfile == null) {

            return matches;
        }


        // Get current user's travel plans

        List<TravelPlans> currentPlans =
                travelPlanService
                        .findByUser(username);


        if (currentPlans == null ||
            currentPlans.isEmpty()) {

            return matches;
        }


        // Process each of the user's trips

        for (TravelPlans currentPlan :
                currentPlans) {


            String currentDestination =
                    currentPlan.getDestination();


            if (currentDestination == null ||
                currentDestination.trim().isEmpty()) {

                continue;
            }


            // Find other users travelling
            // to the same destination

            List<TravelPlans> destinationPlans =
                    travelPlanService
                            .findByDestination(
                                    currentDestination
                            );


            for (TravelPlans otherPlan :
                    destinationPlans) {


                String otherUsername =
                        otherPlan.getUsername();


                // Do not match the user
                // with themselves

                if (username.equals(
                        otherUsername)) {

                    continue;
                }


                // Find other user's profile

                TravelProfiles otherProfile =
                        travelProfileService
                                .findByUsername(
                                        otherUsername
                                )
                                .orElse(null);


                // Skip users who haven't
                // created a TravelMate profile

                if (otherProfile == null) {

                    continue;
                }


                // Calculate compatibility

                int score =
                        calculateMatchScore(
                                currentProfile,
                                otherProfile,
                                currentDestination,
                                otherPlan.getDestination()
                        );


                TravelMateMatch match =
                        new TravelMateMatch(
                                otherProfile,
                                otherPlan.getDestination(),
                                score
                        );


                matches.add(match);
            }
        }


        /*
         * Remove duplicate users.
         *
         * A user may have multiple trips
         * to the same destination.
         */

        Map<String, TravelMateMatch>
                uniqueMatches =
                new HashMap<>();


        for (TravelMateMatch match :
                matches) {

            String otherUsername =
                    match.getProfile()
                         .getUsername();


            TravelMateMatch existing =
                    uniqueMatches.get(
                            otherUsername
                    );


            if (existing == null ||
                match.getMatchScore() >
                    existing.getMatchScore()) {

                uniqueMatches.put(
                        otherUsername,
                        match
                );
            }
        }


        matches =
                new ArrayList<>(
                        uniqueMatches.values()
                );


        // Sort by compatibility score

        matches.sort(
                Comparator.comparingInt(
                        TravelMateMatch::getMatchScore
                ).reversed()
        );


        return matches;
    }


    // ==============================
    // MATCH SCORE
    // ==============================

    public int calculateMatchScore(
            TravelProfiles currentProfile,
            TravelProfiles otherProfile,
            String currentDestination,
            String otherDestination) {


        int score = 0;


        // --------------------------
        // DESTINATION
        // --------------------------

        if (currentDestination != null &&
            otherDestination != null &&
            currentDestination.equalsIgnoreCase(
                    otherDestination)) {

            score += 40;
        }


        // --------------------------
        // TRAVEL STYLE
        // --------------------------

        if (currentProfile.getTravelStyle() != null &&
            otherProfile.getTravelStyle() != null &&
            currentProfile.getTravelStyle()
                    .equalsIgnoreCase(
                            otherProfile.getTravelStyle()
                    )) {

            score += 20;
        }


        // --------------------------
        // BUDGET
        // --------------------------

        if (currentProfile.getBudgetPreference() != null &&
            otherProfile.getBudgetPreference() != null &&
            currentProfile.getBudgetPreference()
                    .equalsIgnoreCase(
                            otherProfile
                                    .getBudgetPreference()
                    )) {

            score += 20;
        }


        // --------------------------
        // INTERESTS
        // --------------------------

        Set<String> currentInterests =
                parseInterests(
                        currentProfile.getInterests()
                );


        Set<String> otherInterests =
                parseInterests(
                        otherProfile.getInterests()
                );


        for (String interest :
                currentInterests) {

            if (otherInterests.contains(
                    interest)) {

                score += 10;
            }
        }


        return Math.min(
                score,
                100
        );
    }


    // ==============================
    // PARSE INTERESTS
    // ==============================

    private Set<String> parseInterests(
            String interests) {


        Set<String> result =
                new HashSet<>();


        if (interests == null ||
            interests.trim().isEmpty()) {

            return result;
        }


        String[] values =
                interests.split(",");


        for (String value :
                values) {

            String normalized =
                    value.trim()
                         .toLowerCase();


            if (!normalized.isEmpty()) {

                result.add(normalized);
            }
        }


        return result;
    }
}