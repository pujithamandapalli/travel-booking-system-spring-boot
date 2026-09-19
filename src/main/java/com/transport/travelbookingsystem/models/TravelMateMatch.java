package com.transport.travelbookingsystem.models;

public class TravelMateMatch {

    private TravelProfiles profile;

    private String destination;

    private int matchScore;


    public TravelMateMatch() {
    }


    public TravelMateMatch(
            TravelProfiles profile,
            String destination,
            int matchScore) {

        this.profile = profile;

        this.destination =
                destination;

        this.matchScore =
                matchScore;
    }


    public TravelProfiles getProfile() {

        return profile;
    }


    public void setProfile(
            TravelProfiles profile) {

        this.profile = profile;
    }


    public String getDestination() {

        return destination;
    }


    public void setDestination(
            String destination) {

        this.destination =
                destination;
    }


    public int getMatchScore() {

        return matchScore;
    }


    public void setMatchScore(
            int matchScore) {

        this.matchScore =
                matchScore;
    }
}