<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="java.util.List" %>
<%@ page import="com.transport.travelbookingsystem.controllers.TravelMateMessagesController.ConversationView" %>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Messages - TravelMate</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: #f0fdfa;
            color: #1f2937;
        }

        .messages-container {
            width: 90%;
            max-width: 900px;
            margin: 40px auto;
        }

        .messages-header {
            background: white;
            padding: 28px 30px;
            border-radius: 16px 16px 0 0;
            border-bottom: 1px solid #e5e7eb;
        }

        .messages-header h1 {
            margin: 0;
            color: #0f766e;
            font-size: 30px;
        }

        .messages-header p {
            margin: 8px 0 0;
            color: #64748b;
            font-size: 14px;
        }

        .conversation-list {
            background: white;
            border-radius: 0 0 16px 16px;
            overflow: hidden;
            box-shadow: 0 8px 30px rgba(0,0,0,0.08);
        }

        .conversation-card {
            display: flex;
            align-items: center;
            padding: 20px 24px;
            border-bottom: 1px solid #e5e7eb;
            transition: background 0.2s;
        }

        .conversation-card:last-child {
            border-bottom: none;
        }

        .conversation-card:hover {
            background: #f8fafc;
        }

        .user-icon {
            width: 52px;
            height: 52px;
            border-radius: 50%;
            background: #ccfbf1;
            color: #0f766e;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            margin-right: 18px;
            flex-shrink: 0;
        }

        .conversation-content {
            flex: 1;
            min-width: 0;
        }

        .conversation-top {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
        }

        .username {
            font-size: 17px;
            font-weight: bold;
            color: #111827;
        }

        .unread-badge {
            background: #dc2626;
            color: white;
            padding: 4px 9px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            white-space: nowrap;
        }

        .message-preview {
            margin-top: 7px;
            color: #64748b;
            font-size: 14px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            max-width: 500px;
        }

        .conversation-time {
            margin-top: 6px;
            color: #94a3b8;
            font-size: 12px;
        }

        .open-chat-button {
            display: inline-block;
            text-decoration: none;
            background: #0f766e;
            color: white;
            padding: 10px 16px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: bold;
            margin-left: 20px;
            white-space: nowrap;
            transition: 0.2s;
        }

        .open-chat-button:hover {
            background: #115e59;
        }

        .empty-messages {
            background: white;
            padding: 70px 30px;
            text-align: center;
            border-radius: 0 0 16px 16px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.08);
        }

        .empty-icon {
            font-size: 50px;
            margin-bottom: 15px;
        }

        .empty-messages h2 {
            color: #0f766e;
            margin: 0 0 10px;
        }

        .empty-messages p {
            color: #64748b;
            margin-bottom: 25px;
        }

        .find-mates-button {
            display: inline-block;
            text-decoration: none;
            background: #0f766e;
            color: white;
            padding: 12px 20px;
            border-radius: 8px;
            font-weight: bold;
        }

        .find-mates-button:hover {
            background: #115e59;
        }

        @media (max-width: 700px) {

            .messages-container {
                width: 95%;
                margin: 20px auto;
            }

            .conversation-card {
                align-items: flex-start;
                flex-wrap: wrap;
            }

            .conversation-content {
                width: calc(100% - 70px);
            }

            .open-chat-button {
                margin-left: 70px;
                margin-top: 12px;
            }

            .message-preview {
                max-width: 100%;
            }

        }

    </style>

</head>

<body>

<%@ include file="navbar.jspf" %>

<%
    List<ConversationView> conversations =
        (List<ConversationView>)
        request.getAttribute("conversations");
%>


<div class="messages-container">

    <div class="messages-header">

        <h1>Messages</h1>

        <p>
            Your conversations with your TravelMates
        </p>

    </div>


    <% if (conversations == null ||
           conversations.isEmpty()) { %>


        <div class="empty-messages">

            <div class="empty-icon">
                &#128172;
            </div>

            <h2>No Messages Yet</h2>

            <p>
                Start connecting with TravelMates
                and begin a conversation.
            </p>

            <a
                href="<%= request.getContextPath() %>/travelmate/matches"
                class="find-mates-button">

                Find TravelMates

            </a>

        </div>


    <% } else { %>


        <div class="conversation-list">

            <% for (ConversationView conversation :
                    conversations) { %>


                <div class="conversation-card">


                    <div class="user-icon">
                        &#128100;
                    </div>


                    <div class="conversation-content">


                        <div class="conversation-top">

                            <span class="username">
                                <%= conversation.getOtherUsername() %>
                            </span>


                            <% if (conversation.getUnreadCount() > 0) { %>

                                <span class="unread-badge">

                                    <%= conversation.getUnreadCount() %>
                                    unread

                                </span>

                            <% } %>

                        </div>


                        <div class="message-preview">

                            "<%= conversation.getLatestMessage() %>"

                        </div>


                        <div class="conversation-time">

                            <%= conversation.getCreatedAt() %>

                        </div>


                    </div>


                    <a
                        href="<%= request.getContextPath() %>/travelmate/chat/<%= conversation.getOtherUsername() %>"
                        class="open-chat-button">

                        Open Chat

                    </a>


                </div>


            <% } %>

        </div>


    <% } %>

</div>


</body>

</html>