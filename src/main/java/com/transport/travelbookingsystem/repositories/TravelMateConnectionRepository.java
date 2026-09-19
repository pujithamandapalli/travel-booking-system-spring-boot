package com.transport.travelbookingsystem.repositories;

import com.transport.travelbookingsystem.models.TravelMateConnection;

import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface TravelMateConnectionRepository
        extends JpaRepository<TravelMateConnection, Long> {


    Optional<TravelMateConnection>
    findBySenderUsernameAndReceiverUsername(
            String senderUsername,
            String receiverUsername
    );


    List<TravelMateConnection>
    findByReceiverUsernameAndStatus(
            String receiverUsername,
            String status
    );


    List<TravelMateConnection>
    findBySenderUsernameAndStatus(
            String senderUsername,
            String status
    );

    void deleteBySenderUsernameAndReceiverUsername(
        String senderUsername,
        String receiverUsername
);
}