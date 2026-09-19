package com.transport.travelbookingsystem.services;

import com.transport.travelbookingsystem.models.TravelMateConnection;
import com.transport.travelbookingsystem.models.TravelMateMessage;
import com.transport.travelbookingsystem.repositories.TravelMateMessageRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class TravelMateMessageService {

    @Autowired
    private TravelMateMessageRepository messageRepository;

    @Autowired
    private TravelMateConnectionService connectionService;


    // ---------------------------------------------------------
    // GET CONVERSATION BETWEEN TWO USERS
    // ---------------------------------------------------------

    public List<TravelMateMessage> getConversation(
            String username1,
            String username2) {

        return messageRepository
                .findBySenderUsernameAndReceiverUsernameOrSenderUsernameAndReceiverUsernameOrderByCreatedAtAsc(
                        username1,
                        username2,
                        username2,
                        username1
                );
    }


    // ---------------------------------------------------------
    // SEND MESSAGE
    // ---------------------------------------------------------

    public TravelMateMessage sendMessage(
            String senderUsername,
            String receiverUsername,
            String message) {

        if (senderUsername.equals(receiverUsername)) {
            throw new IllegalArgumentException(
                    "You cannot send a message to yourself."
            );
        }

        TravelMateConnection connection =
                connectionService.getConnection(
                        senderUsername,
                        receiverUsername
                );

        if (connection == null ||
                !"ACCEPTED".equalsIgnoreCase(connection.getStatus())) {

            throw new IllegalArgumentException(
                    "You can only message an accepted TravelMate."
            );
        }

        if (message == null ||
                message.trim().isEmpty()) {

            throw new IllegalArgumentException(
                    "Message cannot be empty."
            );
        }

        TravelMateMessage newMessage =
                new TravelMateMessage();

        newMessage.setSenderUsername(senderUsername);
        newMessage.setReceiverUsername(receiverUsername);
        newMessage.setMessage(message.trim());
        newMessage.setReadStatus(false);

        return messageRepository.save(newMessage);
    }


    // ---------------------------------------------------------
    // UNREAD MESSAGE COUNT
    // ---------------------------------------------------------

    public long getUnreadMessageCount(String username) {

        return messageRepository
                .countByReceiverUsernameAndReadStatus(
                        username,
                        false
                );
    }


    // ---------------------------------------------------------
    // GET UNREAD MESSAGES
    // ---------------------------------------------------------

    public List<TravelMateMessage> getUnreadMessages(
            String username) {

        return messageRepository
                .findByReceiverUsernameAndReadStatusOrderByCreatedAtDesc(
                        username,
                        false
                );
    }


    // ---------------------------------------------------------
    // MARK MESSAGES AS READ
    // ---------------------------------------------------------

    public void markMessagesAsRead(
            String receiverUsername,
            String senderUsername) {

        List<TravelMateMessage> unreadMessages =
                messageRepository
                        .findByReceiverUsernameAndSenderUsernameAndReadStatus(
                                receiverUsername,
                                senderUsername,
                                false
                        );

        for (TravelMateMessage message : unreadMessages) {
            message.setReadStatus(true);
        }

        messageRepository.saveAll(unreadMessages);
    }


    // ---------------------------------------------------------
    // GET ALL CONVERSATIONS
    // ---------------------------------------------------------

    public List<TravelMateMessage> getLatestConversations(
            String username) {

        List<TravelMateMessage> allMessages =
                messageRepository
                        .findBySenderUsernameOrReceiverUsernameOrderByCreatedAtDesc(
                                username,
                                username
                        );

        /*
         * Keep only the latest message for every other user.
         */
        Map<String, TravelMateMessage> latestMessages =
                new LinkedHashMap<>();

        for (TravelMateMessage message : allMessages) {

            String otherUsername;

            if (username.equals(message.getSenderUsername())) {
                otherUsername =
                        message.getReceiverUsername();
            } else {
                otherUsername =
                        message.getSenderUsername();
            }

            if (!latestMessages.containsKey(otherUsername)) {
                latestMessages.put(otherUsername, message);
            }
        }

        return new ArrayList<>(latestMessages.values());
    }


    // ---------------------------------------------------------
    // GET UNREAD COUNT FOR A PARTICULAR PERSON
    // ---------------------------------------------------------

    public long getUnreadCountFromUser(
            String receiverUsername,
            String senderUsername) {

        return messageRepository
                .findByReceiverUsernameAndSenderUsernameAndReadStatus(
                        receiverUsername,
                        senderUsername,
                        false
                )
                .size();
    }
}