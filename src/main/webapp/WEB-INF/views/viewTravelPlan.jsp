<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@page import="com.transport.travelbookingsystem.models.TravelPlans"%>
<%@page import="com.transport.travelbookingsystem.models.TransportSchedules"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Trip Details - TravelMate</title>


    <style>

        * {
            box-sizing: border-box;
        }


        body {

            margin: 0;

            font-family:
                Arial,
                Helvetica,
                sans-serif;

            background: #f4f7fb;

            color: #1f2937;
        }


        .container {

            width: 88%;

            max-width: 1000px;

            margin: 35px auto;
        }


        .hero {

            background:
                linear-gradient(
                    135deg,
                    #0f766e,
                    #14b8a6
                );

            color: white;

            padding: 35px;

            border-radius: 20px;

            margin-bottom: 25px;
        }


        .hero h1 {

            margin:
                0 0 10px;

            font-size: 32px;
        }


        .hero p {

            margin:
                6px 0;

            opacity: .9;
        }


        .card {

            background: white;

            padding: 27px;

            margin-bottom: 20px;

            border-radius: 17px;

            box-shadow:
                0 6px 20px
                rgba(0,0,0,.06);

            border:
                1px solid #e5e7eb;
        }


        .card h2 {

            margin-top: 0;

            color: #0f766e;
        }


        .transport-grid {

            display: grid;

            grid-template-columns:
                repeat(2, 1fr);

            gap: 15px;
        }


        .info {

            background: #f8fafc;

            padding: 15px;

            border-radius: 10px;
        }


        .label {

            display: block;

            font-size: 12px;

            text-transform: uppercase;

            color: #64748b;

            margin-bottom: 5px;
        }


        .value {

            font-size: 16px;

            font-weight: bold;
        }


        .button {

            display: inline-block;

            background: #0f766e;

            color: white;

            padding:
                11px 18px;

            border-radius: 8px;

            text-decoration: none;

            margin-right: 10px;

            margin-top: 8px;
        }


        .button:hover {

            background: #115e59;
        }


        .secondary {

            background: #e6fffa;

            color: #0f766e;
        }


        @media(max-width:700px) {

            .transport-grid {

                grid-template-columns: 1fr;
            }

        }

    </style>

</head>


<body>


<%@ include file="navbar.jspf" %>


<%

    TravelPlans travelPlan =
        (TravelPlans)
        request.getAttribute(
            "travelPlan"
        );


    TransportSchedules transport =
        (TransportSchedules)
        request.getAttribute(
            "mediumOfTravel"
        );

%>


<div class="container">


    <!-- TRIP HEADER -->

    <div class="hero">

        <h1>

            📍
            <%= travelPlan.getDestination() %>

        </h1>


        <p>

            Trip #
            <%= travelPlan.getId() %>

        </p>


        <p>

            Created:

            <%= travelPlan.getCreatedAt() %>

        </p>

    </div>


    <!-- TRANSPORT -->

    <div class="card">

        <h2>
            🚆 Transportation
        </h2>


        <%

            if (transport != null) {

        %>


            <div class="transport-grid">


                <div class="info">

                    <span class="label">
                        Medium
                    </span>

                    <span class="value">

                        <%= transport.getMedium() %>

                    </span>

                </div>


                <div class="info">

                    <span class="label">
                        Price
                    </span>

                    <span class="value">

                        ₹<%= transport.getPrice() %>

                    </span>

                </div>


                <div class="info">

                    <span class="label">
                        Source
                    </span>

                    <span class="value">

                        <%= transport.getSource() %>

                    </span>

                </div>


                <div class="info">

                    <span class="label">
                        Destination
                    </span>

                    <span class="value">

                        <%= transport.getDestination() %>

                    </span>

                </div>


                <div class="info">

                    <span class="label">
                        Departure
                    </span>

                    <span class="value">

                        <%= transport.getDepartureTime() %>

                    </span>

                </div>


                <div class="info">

                    <span class="label">
                        Arrival
                    </span>

                    <span class="value">

                        <%= transport.getArrivalTime() %>

                    </span>

                </div>


            </div>


        <%

            } else {

        %>


            <p>
                Transportation details unavailable.
            </p>


        <%

            }

        %>

    </div>


    <!-- HOTEL -->

    <div class="card">

        <h2>
            🏨 Accommodation
        </h2>


        <p>

            Search and book a hotel at
            <strong>
                <%= travelPlan.getDestination() %>
            </strong>.

        </p>


        <a
            class="button"
            href="/hotel/search?location=<%= travelPlan.getDestination() %>">

            Find Hotel

        </a>

    </div>


    <!-- TRAVEL MATES -->

    <div class="card">

        <h2>
            🤝 TravelMates
        </h2>


        <p>

            Find other travelers who are
            planning similar trips.

        </p>


        <a
            class="button"
            href="/travelmate/matches">

            Find TravelMates

        </a>


        <a
            class="button secondary"
            href="/travelmate/profile">

            My TravelMate Profile

        </a>

    </div>


    <!-- NEXT STEPS -->

    <div class="card">

        <h2>
            📋 Next Steps
        </h2>


        <p>

            Your trip has been created successfully.
            You can now book accommodation and
            find compatible TravelMates.

        </p>


        <a
            class="button secondary"
            href="/travel/plans">

            ← Back to My Trips

        </a>

    </div>


</div>


</body>

</html>