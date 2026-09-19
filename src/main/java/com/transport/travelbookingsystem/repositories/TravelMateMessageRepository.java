package com.transport.travelbookingsystem.repositories;

import com.transport.travelbookingsystem.models.TravelMateMessage;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface TravelMateMessageRepository
        extends JpaRepository<TravelMateMessage, Long> {

    List<TravelMateMessage>
    findBySenderUsernameAndReceiverUsernameOrSenderUsernameAndReceiverUsernameOrderByCreatedAtAsc(
            String senderUsername,
            String receiverUsername,
            String receiverUsername2,
            String senderUsername2
    );

    long countByReceiverUsernameAndReadStatus(
            String receiverUsername,
            boolean readStatus
    );

    List<TravelMateMessage>
    findByReceiverUsernameAndReadStatusOrderByCreatedAtDesc(
            String receiverUsername,
            boolean readStatus
    );

    List<TravelMateMessage>
    findByReceiverUsernameAndSenderUsernameAndReadStatus(
            String receiverUsername,
            String senderUsername,
            boolean readStatus
    );

    List<TravelMateMessage>
    findBySenderUsernameOrReceiverUsernameOrderByCreatedAtDesc(
            String senderUsername,
            String receiverUsername
    );
}