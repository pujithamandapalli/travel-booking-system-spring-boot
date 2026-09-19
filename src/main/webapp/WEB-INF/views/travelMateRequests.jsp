<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.transport.travelbookingsystem.models.TravelMateConnection" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>TravelMate Requests</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f7f6;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 90%;
            max-width: 900px;
            margin: 40px auto;
        }

        h1 {
            color: #198754;
            text-align: center;
        }

        h2 {
            color: #198754;
        }

        .card {
            background: white;
            padding: 20px;
            margin: 15px 0;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }

        button {
            border: none;
            padding: 10px 18px;
            border-radius: 5px;
            cursor: pointer;
            margin-right: 8px;
        }

        .accept {
            background: #198754;
            color: white;
        }

        .reject {
            background: #dc3545;
            color: white;
        }

        .pending {
            color: #856404;
            background: #fff3cd;
            padding: 8px 12px;
            border-radius: 5px;
        }

        .empty {
            color: #777;
        }
    </style>
</head>

<body>

<%@ include file="navbar.jspf" %>

<div class="container">

    <h1>🤝 TravelMate Connection Requests</h1>

    <%
        List<TravelMateConnection> receivedRequests =
                (List<TravelMateConnection>) request.getAttribute("receivedRequests");
    %>

    <h2>📥 Received Requests</h2>

    <%
        if (receivedRequests != null && !receivedRequests.isEmpty()) {

            for (TravelMateConnection connection : receivedRequests) {
    %>

        <div class="card">

            <strong>
                <%= connection.getSenderUsername() %>
            </strong>

            <p>
                wants to connect with you as a TravelMate.
            </p>

            <form
                action="<%= request.getContextPath() %>/travelmate/request/<%= connection.getId() %>/accept"
                method="post"
                style="display:inline;">

                <button type="submit" class="accept">
                    ✓ Accept
                </button>

            </form>

            <form
                action="<%= request.getContextPath() %>/travelmate/request/<%= connection.getId() %>/reject"
                method="post"
                style="display:inline;">

                <button type="submit" class="reject">
                    ✕ Reject
                </button>

            </form>

        </div>

    <%
            }

        } else {
    %>

        <p class="empty">
            No pending received requests.
        </p>

    <%
        }
    %>


    <hr>


    <%
        List<TravelMateConnection> sentRequests =
                (List<TravelMateConnection>) request.getAttribute("sentRequests");
    %>

    <h2>📤 Sent Requests</h2>

    <%
        if (sentRequests != null && !sentRequests.isEmpty()) {

            for (TravelMateConnection connection : sentRequests) {
    %>

        <div class="card">

            <strong>
                <%= connection.getReceiverUsername() %>
            </strong>

            <p>
                Your request is waiting for a response.
            </p>

            <span class="pending">
                ⏳ Request Pending
            </span>

        </div>

    <%
            }

        } else {
    %>

        <p class="empty">
            No pending sent requests.
        </p>

    <%
        }
    %>

</div>

</body>
</html>