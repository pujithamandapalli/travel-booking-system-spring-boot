package com.transport.travelbookingsystem.services;

import com.transport.travelbookingsystem.models.TravelMateConnection;
import com.transport.travelbookingsystem.models.TravelProfiles;
import com.transport.travelbookingsystem.repositories.TravelMateConnectionRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class TravelMateConnectionService {

    @Autowired
    private TravelMateConnectionRepository connectionRepository;

    @Autowired
    private TravelProfileService travelProfileService;


    // =========================================================
    // SEND CONNECTION REQUEST
    // =========================================================

    public boolean sendRequest(
            String senderUsername,
            String receiverUsername) {

        if (senderUsername == null ||
            receiverUsername == null) {

            return false;
        }

        if (senderUsername.equalsIgnoreCase(receiverUsername)) {
            return false;
        }

        // Check if connection/request already exists
        TravelMateConnection existing =
                getConnection(senderUsername, receiverUsername);

        if (existing != null) {
            return false;
        }

        TravelMateConnection connection =
                new TravelMateConnection();

        connection.setSenderUsername(senderUsername);
        connection.setReceiverUsername(receiverUsername);
        connection.setStatus("PENDING");

        connectionRepository.save(connection);

        return true;
    }


    // =========================================================
    // FIND CONNECTION IN EITHER DIRECTION
    // =========================================================

    public TravelMateConnection getConnection(
            String username1,
            String username2) {

        TravelMateConnection connection =
                connectionRepository
                        .findBySenderUsernameAndReceiverUsername(
                                username1,
                                username2
                        )
                        .orElse(null);

        if (connection != null) {
            return connection;
        }

        return connectionRepository
                .findBySenderUsernameAndReceiverUsername(
                        username2,
                        username1
                )
                .orElse(null);
    }


    // =========================================================
    // RECEIVED REQUESTS
    // =========================================================

    public List<TravelMateConnection>
    getReceivedRequests(String username) {

        return connectionRepository
                .findByReceiverUsernameAndStatus(
                        username,
                        "PENDING"
                );
    }


    // =========================================================
    // SENT REQUESTS
    // =========================================================

    public List<TravelMateConnection>
    getSentRequests(String username) {

        return connectionRepository
                .findBySenderUsernameAndStatus(
                        username,
                        "PENDING"
                );
    }


    // =========================================================
    // ACCEPT / REJECT REQUEST
    // =========================================================

    public boolean updateStatus(
            Long id,
            String status,
            String loggedUser) {

        TravelMateConnection connection =
                connectionRepository
                        .findById(id)
                        .orElse(null);

        if (connection == null) {
            return false;
        }

        // Only receiver can accept/reject
        if (!connection.getReceiverUsername()
                .equalsIgnoreCase(loggedUser)) {

            return false;
        }

        // Only pending requests can be changed
        if (!"PENDING".equalsIgnoreCase(
                connection.getStatus())) {

            return false;
        }

        if (!"ACCEPTED".equalsIgnoreCase(status) &&
            !"REJECTED".equalsIgnoreCase(status)) {

            return false;
        }

        connection.setStatus(status);

        connectionRepository.save(connection);

        return true;
    }


    // =========================================================
    // GET ACCEPTED TRAVELMATES
    // =========================================================

    public List<TravelProfiles>
    getTravelMates(String username) {

        List<TravelProfiles> travelMates =
                new ArrayList<>();

        List<TravelMateConnection> sentAccepted =
                connectionRepository
                        .findBySenderUsernameAndStatus(
                                username,
                                "ACCEPTED"
                        );

        List<TravelMateConnection> receivedAccepted =
                connectionRepository
                        .findByReceiverUsernameAndStatus(
                                username,
                                "ACCEPTED"
                        );

        // Users who received requests from current user
        for (TravelMateConnection connection :
                sentAccepted) {

            TravelProfiles profile =
                    travelProfileService
                            .findByUsername(
                                    connection.getReceiverUsername()
                            )
                            .orElse(null);

            if (profile != null) {
                travelMates.add(profile);
            }
        }

        // Users who sent requests to current user
        for (TravelMateConnection connection :
                receivedAccepted) {

            TravelProfiles profile =
                    travelProfileService
                            .findByUsername(
                                    connection.getSenderUsername()
                            )
                            .orElse(null);

            if (profile != null) {
                travelMates.add(profile);
            }
        }

        return travelMates;
    }


    // =========================================================
    // REMOVE TRAVELMATE
    // =========================================================

    public boolean removeTravelMate(
            String username1,
            String username2) {

        TravelMateConnection connection =
                getConnection(username1, username2);

        if (connection == null) {
            return false;
        }

        // Only an accepted connection can be removed
        if (!"ACCEPTED".equalsIgnoreCase(
                connection.getStatus())) {

            return false;
        }

        connectionRepository.delete(connection);

        return true;
    }
}