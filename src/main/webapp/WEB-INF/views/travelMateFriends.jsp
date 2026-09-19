<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="java.util.List" %>
<%@ page import="com.transport.travelbookingsystem.models.TravelProfiles" %>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My TravelMates</title>

    <style>

        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: #f4f7fb;
            color: #1f2937;
        }

        .container {
            width: 90%;
            max-width: 1100px;
            margin: 40px auto;
        }

        h1 {
            color: #0f766e;
            text-align: center;
            margin-bottom: 35px;
        }

        .empty {
            background: white;
            padding: 40px;
            text-align: center;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,.06);
        }

        .empty h2 {
            color: #0f766e;
        }

        .friends-grid {
            display: grid;
            grid-template-columns:
                repeat(auto-fit, minmax(280px, 1fr));

            gap: 25px;
        }

        .friend-card {
            background: white;
            padding: 25px;
            border-radius: 16px;

            box-shadow:
                0 5px 20px rgba(0,0,0,.07);

            transition: transform .2s;
        }

        .friend-card:hover {
            transform: translateY(-4px);
        }

        .friend-name {
            color: #0f766e;
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .username {
            color: #64748b;
            margin-bottom: 20px;
        }

        .info {
            margin-bottom: 12px;
        }

        .label {
            font-weight: bold;
            color: #374151;
        }

        .value {
            color: #64748b;
        }

        .button-row {
            margin-top: 15px;
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .view-button {
            display: inline-block;

            padding: 10px 18px;

            background: #0f766e;
            color: white;

            text-decoration: none;

            border-radius: 7px;

            font-weight: bold;
        }

        .view-button:hover {
            background: #115e59;
        }

        /* Message button */

        .message-button {
            display: inline-block;

            padding: 10px 18px;

            background: #2563eb;
            color: white;

            text-decoration: none;

            border-radius: 7px;

            font-weight: bold;
        }

        .message-button:hover {
            background: #1d4ed8;
        }

        /* Remove button */

        .remove-button {
            padding: 10px 18px;

            background: #dc3545;
            color: white;

            border: none;

            border-radius: 7px;

            font-weight: bold;

            cursor: pointer;
        }

        .remove-button:hover {
            background: #b02a37;
        }

        .matches-button {
            display: block;
            width: fit-content;

            margin: 35px auto 0;

            padding: 12px 22px;

            background: #64748b;
            color: white;

            text-decoration: none;

            border-radius: 8px;
        }

        .matches-button:hover {
            background: #475569;
        }

    </style>

</head>


<body>

<%@ include file="navbar.jspf" %>


<div class="container">

    <h1>
        &#129309; My TravelMates
    </h1>


    <%
        List<TravelProfiles> travelMates =
            (List<TravelProfiles>)
            request.getAttribute("travelMates");
    %>


    <%
        if (travelMates == null ||
            travelMates.isEmpty()) {
    %>


        <div class="empty">

            <h2>
                No TravelMates Yet
            </h2>

            <p>
                Find people with similar travel interests
                and connect with them.
            </p>

            <a
                href="<%= request.getContextPath() %>/travelmate/matches"
                class="view-button">

                Find TravelMates

            </a>

        </div>


    <%
        } else {
    %>


        <div class="friends-grid">


        <%
            for (TravelProfiles friend :
                    travelMates) {
        %>


            <div class="friend-card">

                <div class="friend-name">

                    <%= friend.getUsername() %>

                </div>


                <div class="username">

                    TravelMate

                </div>


                <div class="info">

                    <span class="label">
                        Travel Style:
                    </span>

                    <span class="value">

                        <%= friend.getTravelStyle() == null ||
                            friend.getTravelStyle().trim().isEmpty()
                            ? "Not specified"
                            : friend.getTravelStyle() %>

                    </span>

                </div>


                <div class="info">

                    <span class="label">
                        Budget:
                    </span>

                    <span class="value">

                        <%= friend.getBudgetPreference() == null ||
                            friend.getBudgetPreference().trim().isEmpty()
                            ? "Not specified"
                            : friend.getBudgetPreference() %>

                    </span>

                </div>


                <div class="info">

                    <span class="label">
                        Interests:
                    </span>

                    <span class="value">

                        <%= friend.getInterests() == null ||
                            friend.getInterests().trim().isEmpty()
                            ? "Not specified"
                            : friend.getInterests() %>

                    </span>

                </div>


                <div class="button-row">

                    <!-- View Profile -->

                    <a
                        href="<%= request.getContextPath() %>/travelmate/profile/<%= friend.getUsername() %>"
                        class="view-button">

                        View Profile

                    </a>


                    <!-- Message -->

                    <a
                        href="<%= request.getContextPath() %>/travelmate/chat/<%= friend.getUsername() %>"
                        class="message-button">

                        Message

                    </a>


                    <!-- Remove TravelMate -->

                    <form
                        action="<%= request.getContextPath() %>/travelmate/remove"
                        method="post"
                        style="display:inline;">

                        <input
                            type="hidden"
                            name="username"
                            value="<%= friend.getUsername() %>">

                        <button
                            type="submit"
                            class="remove-button"
                            onclick="return confirm('Remove <%= friend.getUsername() %> from your TravelMates?');">

                            Remove TravelMate

                        </button>

                    </form>

                </div>

            </div>


        <%
            }
        %>


        </div>


    <%
        }
    %>


    <a
        href="<%= request.getContextPath() %>/travelmate/matches"
        class="matches-button">

        Find More TravelMates

    </a>

</div>

</body>

</html>