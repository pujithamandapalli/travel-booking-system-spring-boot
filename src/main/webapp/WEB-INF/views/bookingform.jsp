<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@page import="com.transport.travelbookingsystem.models.TransportSchedules"%>
<%@page import="java.util.List"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Plan Your Trip</title>

    <style>

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f7fb;
        }

        .navbar {
            background: #0f766e;
            color: white;
            padding: 18px 6%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            margin: 0 10px;
        }

        .container {
            width: 88%;
            max-width: 1100px;
            margin: 35px auto;
        }

        .heading {
            margin-bottom: 25px;
        }

        .formCard {
            background: white;
            padding: 30px;
            border-radius: 18px;
            box-shadow: 0 8px 25px rgba(0,0,0,.07);
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
        }

        input,
        select {
            width: 100%;
            padding: 13px;
            border: 1px solid #ddd;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        button {
            background: #0f766e;
            color: white;
            border: none;
            padding: 13px 25px;
            border-radius: 8px;
            cursor: pointer;
        }

        .option {
            background: #f8fafc;
            padding: 15px;
            margin-bottom: 10px;
            border-radius: 10px;
        }

        .note {
            background: #ecfeff;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
        }

    </style>

</head>

<body>

<%
    String loggedUser =
        (String) request.getAttribute("loggedUser");

    List<TransportSchedules> mediumOfTravels =
        (List<TransportSchedules>)
        request.getAttribute("mediumOfTravels");
%>

<div class="navbar">

    <div class="logo">
        TravelMate
    </div>

    <div>

        <a href="/user/dashboard">
            Dashboard
        </a>

        <a href="/travel/plans">
            My Trips
        </a>

        <a href="/hotel/search">
            Hotels
        </a>

    </div>

</div>


<div class="container">

    <div class="heading">

        <h1>
            Plan Your Trip ✈️
        </h1>

        <p>
            Create a travel plan and choose your preferred
            transportation.
        </p>

    </div>


    <div class="formCard">

        <div class="note">

            Logged in as:
            <strong>
                <%= loggedUser %>
            </strong>

            <br><br>

            You don't need to enter your username.
            TravelMate automatically connects this trip
            to your account.

        </div>


        <form
            action="/travel/create"
            method="post">

            <label>
                Destination
            </label>

            <input
                type="text"
                name="destination"
                placeholder="Example: Goa"
                required>


            <label>
                Transportation
            </label>

            <select
                name="mediumOfTravelId"
                required>

                <option value="">
                    Select transportation
                </option>

                <%
                    if (mediumOfTravels != null &&
                        !mediumOfTravels.isEmpty()) {

                        for (TransportSchedules medium :
                             mediumOfTravels) {
                %>

                    <option
                        value="<%= medium.getId() %>">

                        <%= medium.getMedium() %>
                        |
                        <%= medium.getSource() %>
                        →
                        <%= medium.getDestination() %>
                        |
                        ₹<%= medium.getPrice() %>
                        |
                        Departure:
                        <%= medium.getDepartureTime() %>

                    </option>

                <%
                        }

                    } else {
                %>

                    <option value="" disabled>
                        No transportation options available
                    </option>

                <%
                    }
                %>

            </select>


            <label>
                Hotel
            </label>

            <p style="color:#666;">
                You can select and book your hotel separately
                after creating the trip.
            </p>


            <input
                type="hidden"
                name="hotelId"
                value="">


            <button type="submit">
                Create My Trip
            </button>

        </form>

    </div>

</div>

</body>

</html>