package com.transport.travelbookingsystem.models;

import jakarta.persistence.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "travel_profiles")
public class TravelProfiles {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(
            name = "username",
            nullable = false,
            unique = true,
            length = 100
    )
    private String username;

    @Column(
            name = "bio",
            length = 500
    )
    private String bio;

    @Column(
            name = "travel_style",
            length = 100
    )
    private String travelStyle;

    @Column(
            name = "budget_preference",
            length = 50
    )
    private String budgetPreference;

    @Column(
            name = "interests",
            length = 500
    )
    private String interests;

    @Column(
            name = "created_at",
            nullable = false
    )
    private LocalDateTime createdAt =
            LocalDateTime.now();

    @Column(
            name = "updated_at",
            nullable = false
    )
    private LocalDateTime updatedAt =
            LocalDateTime.now();


    public TravelProfiles() {
    }


    public Long getId() {
        return id;
    }


    public void setId(Long id) {
        this.id = id;
    }


    public String getUsername() {
        return username;
    }


    public void setUsername(String username) {
        this.username = username;
    }


    public String getBio() {
        return bio;
    }


    public void setBio(String bio) {
        this.bio = bio;
    }


    public String getTravelStyle() {
        return travelStyle;
    }


    public void setTravelStyle(String travelStyle) {
        this.travelStyle = travelStyle;
    }


    public String getBudgetPreference() {
        return budgetPreference;
    }


    public void setBudgetPreference(
            String budgetPreference) {

        this.budgetPreference =
                budgetPreference;
    }


    public String getInterests() {
        return interests;
    }


    public void setInterests(
            String interests) {

        this.interests = interests;
    }


    public LocalDateTime getCreatedAt() {
        return createdAt;
    }


    public void setCreatedAt(
            LocalDateTime createdAt) {

        this.createdAt = createdAt;
    }


    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }


    public void setUpdatedAt(
            LocalDateTime updatedAt) {

        this.updatedAt = updatedAt;
    }


    @PreUpdate
    public void preUpdate() {

        updatedAt =
                LocalDateTime.now();
    }
}