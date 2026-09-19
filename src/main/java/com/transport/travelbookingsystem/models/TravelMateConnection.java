package com.transport.travelbookingsystem.models;

import jakarta.persistence.*;

import java.time.LocalDateTime;

@Entity
@Table(
    name = "travelmate_connections",
    uniqueConstraints = {
        @UniqueConstraint(
            columnNames = {
                "sender_username",
                "receiver_username"
            }
        )
    }
)
public class TravelMateConnection {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;


    @Column(
        name = "sender_username",
        nullable = false,
        length = 100
    )
    private String senderUsername;


    @Column(
        name = "receiver_username",
        nullable = false,
        length = 100
    )
    private String receiverUsername;


    @Column(
        name = "status",
        nullable = false,
        length = 20
    )
    private String status = "PENDING";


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


    public TravelMateConnection() {
    }


    public Long getId() {
        return id;
    }


    public void setId(Long id) {
        this.id = id;
    }


    public String getSenderUsername() {
        return senderUsername;
    }


    public void setSenderUsername(
            String senderUsername) {

        this.senderUsername =
                senderUsername;
    }


    public String getReceiverUsername() {
        return receiverUsername;
    }


    public void setReceiverUsername(
            String receiverUsername) {

        this.receiverUsername =
                receiverUsername;
    }


    public String getStatus() {
        return status;
    }


    public void setStatus(String status) {

        this.status = status;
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