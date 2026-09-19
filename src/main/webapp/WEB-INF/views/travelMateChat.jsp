<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="java.util.List" %>
<%@ page import="com.transport.travelbookingsystem.models.TravelMateMessage" %>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Chat - TravelMate</title>

    <style>

        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: #f4f7fb;
            color: #1f2937;
        }

        .chat-container {
            width: 90%;
            max-width: 800px;
            margin: 35px auto;
        }

        .chat-header {
            background: #0f766e;
            color: white;
            padding: 20px 25px;
            border-radius: 15px 15px 0 0;
        }

        .chat-header h2 {
            margin: 0;
        }

        .chat-header p {
            margin: 6px 0 0;
            opacity: 0.9;
            font-size: 14px;
        }

        .chat-box {
            background: white;
            min-height: 450px;
            max-height: 550px;
            overflow-y: auto;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,.08);
        }

        .no-messages {
            text-align: center;
            color: #64748b;
            padding: 100px 20px;
        }

        .message-wrapper {
            display: flex;
            margin-bottom: 15px;
        }

        .my-message-wrapper {
            justify-content: flex-end;
        }

        .other-message-wrapper {
            justify-content: flex-start;
        }

        .message {
            max-width: 65%;
            padding: 12px 16px;
            border-radius: 14px;
            word-wrap: break-word;
        }

        .my-message {
            background: #0f766e;
            color: white;
            border-bottom-right-radius: 4px;
        }

        .other-message {
            background: #e5e7eb;
            color: #1f2937;
            border-bottom-left-radius: 4px;
        }

        .sender {
            font-size: 12px;
            font-weight: bold;
            margin-bottom: 5px;
        }

        .message-text {
            font-size: 15px;
            line-height: 1.4;
        }

        .message-time {
            font-size: 10px;
            margin-top: 6px;
            opacity: 0.7;
            text-align: right;
        }

        .error-message {
            background: #fee2e2;
            color: #b91c1c;
            padding: 12px 15px;
            border-radius: 8px;
            margin-bottom: 15px;
        }

        .send-box {
            background: white;
            padding: 18px;
            border-radius: 0 0 15px 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,.08);
        }

        .send-form {
            display: flex;
            gap: 10px;
        }

        .message-input {
            flex: 1;
            padding: 13px 15px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 15px;
            outline: none;
        }

        .message-input:focus {
            border-color: #0f766e;
        }

        .send-button {
            padding: 13px 24px;
            background: #0f766e;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
        }

        .send-button:hover {
            background: #115e59;
        }

        .back-button {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 18px;
            background: #64748b;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }

        .back-button:hover {
            background: #475569;
        }

        @media (max-width: 600px) {

            .chat-container {
                width: 95%;
                margin: 20px auto;
            }

            .message {
                max-width: 80%;
            }

            .send-form {
                flex-direction: column;
            }

            .send-button {
                width: 100%;
            }
        }

    </style>

</head>


<body>

<%@ include file="navbar.jspf" %>


<%
    String otherUsername =
        (String) request.getAttribute("otherUsername");

    String chatUsername =
        (String) request.getAttribute("username");

    List<TravelMateMessage> messages =
        (List<TravelMateMessage>)
        request.getAttribute("messages");

    String error =
        request.getParameter("error");
%>


<div class="chat-container">


    <!-- Chat Header -->

    <div class="chat-header">

        <h2>
            Chat with <%= otherUsername %>
        </h2>

        <p>
            Your TravelMate conversation
        </p>

    </div>


    <!-- Messages -->

    <div class="chat-box" id="chatBox">


        <%
            if (error != null &&
                !error.trim().isEmpty()) {
        %>

            <div class="error-message">
                <%= error %>
            </div>

        <%
            }
        %>


        <%
            if (messages == null ||
                messages.isEmpty()) {
        %>

            <div class="no-messages">

                <h3>
                    Start a conversation
                </h3>

                <p>
                    Say hello to your TravelMate!
                </p>

            </div>

        <%
            } else {

                for (TravelMateMessage msg : messages) {

                    boolean isMine =
                        chatUsername.equals(
                            msg.getSenderUsername()
                        );
        %>


            <div class="message-wrapper
                <%= isMine
                    ? "my-message-wrapper"
                    : "other-message-wrapper" %>">

                <div class="message
                    <%= isMine
                        ? "my-message"
                        : "other-message" %>">


                    <div class="sender">

                        <%= msg.getSenderUsername() %>

                    </div>


                    <div class="message-text">

                        <%= msg.getMessage() %>

                    </div>


                    <div class="message-time">

                        <%= msg.getCreatedAt() %>

                    </div>


                </div>

            </div>


        <%
                }
            }
        %>


    </div>


    <!-- Send Message -->

    <div class="send-box">

        <form
            action="<%= request.getContextPath() %>/travelmate/chat/<%= otherUsername %>/send"
            method="post"
            class="send-form">


            <input
                type="text"
                name="message"
                class="message-input"
                placeholder="Type your message..."
                autocomplete="off"
                required>


            <button
                type="submit"
                class="send-button">

                Send

            </button>


        </form>

    </div>


    <a
        href="<%= request.getContextPath() %>/travelmate/friends"
        class="back-button">

        &#8592; Back to My TravelMates

    </a>


</div>


<script>

    const chatBox =
        document.getElementById("chatBox");

    if (chatBox) {
        chatBox.scrollTop =
            chatBox.scrollHeight;
    }

</script>


</body>

</html>