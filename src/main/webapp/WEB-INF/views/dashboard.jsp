<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@page import="java.util.List"%>
<%@page import="com.transport.travelbookingsystem.models.Users"%>
<%@page import="com.transport.travelbookingsystem.models.TravelPlans"%>
<%@page import="com.transport.travelbookingsystem.models.HotelBookings"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Dashboard - TravelMate</title>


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

            background:
                linear-gradient(
                    135deg,
                    #eef7f6,
                    #f8fafc
                );

            color: #1f2937;
        }


        .container {

            width: 88%;

            max-width: 1150px;

            margin: 35px auto;
        }


        .welcome {

            background:
                linear-gradient(
                    135deg,
                    #0f766e,
                    #14b8a6
                );

            color: white;

            padding: 35px;

            border-radius: 20px;

            margin-bottom: 30px;

            box-shadow:
                0 10px 30px
                rgba(15,118,110,.15);
        }


        .welcome h1 {

            margin:
                0 0 10px;

            font-size: 32px;
        }


        .welcome p {

            margin: 0;

            opacity: .9;

            line-height: 1.6;
        }


        .searchBox {

            margin-top: 22px;

            display: flex;

            gap: 10px;
        }


        .searchBox input {

            flex: 1;

            padding: 13px 15px;

            border: none;

            border-radius: 10px;

            font-size: 15px;
        }


        .searchBox button {

            padding:
                13px 20px;

            border: none;

            border-radius: 10px;

            background: white;

            color: #0f766e;

            font-weight: bold;

            cursor: pointer;
        }


        .sectionTitle {

            color: #134e4a;

            margin:
                30px 0 18px;
        }


        .cards {

            display: grid;

            grid-template-columns:
                repeat(
                    auto-fit,
                    minmax(230px, 1fr)
                );

            gap: 20px;
        }


        .card {

            background: white;

            padding: 25px;

            border-radius: 16px;

            box-shadow:
                0 6px 20px
                rgba(0,0,0,.06);

            border:
                1px solid #e5e7eb;

            transition: .2s;
        }


        .card:hover {

            transform:
                translateY(-3px);

            box-shadow:
                0 10px 25px
                rgba(0,0,0,.09);
        }


        .card-icon {

            font-size: 34px;

            margin-bottom: 12px;
        }


        .card h3 {

            margin:
                0 0 8px;

            color: #111827;
        }


        .card p {

            color: #64748b;

            line-height: 1.5;

            min-height: 45px;
        }


        .card a {

            display: inline-block;

            margin-top: 10px;

            color: #0f766e;

            text-decoration: none;

            font-weight: bold;
        }


        .trip {

            background: white;

            padding: 22px;

            border-radius: 15px;

            margin-bottom: 15px;

            box-shadow:
                0 5px 18px
                rgba(0,0,0,.05);

            border:
                1px solid #e5e7eb;
        }


        .trip h3 {

            margin:
                0 0 8px;

            color: #0f766e;
        }


        .trip p {

            margin:
                5px 0;

            color: #64748b;
        }


        .tripButton {

            display: inline-block;

            margin-top: 12px;

            padding:
                9px 15px;

            background: #0f766e;

            color: white !important;

            border-radius: 8px;

            text-decoration: none;
        }


        .empty {

            background: white;

            padding: 25px;

            border-radius: 15px;

            color: #6b7280;

            box-shadow:
                0 5px 18px
                rgba(0,0,0,.04);
        }


        @media(max-width:700px) {

            .searchBox {

                flex-direction: column;
            }

        }

    </style>

</head>


<body>


<%@ include file="navbar.jspf" %>


<%

    Users user =
        (Users)
        request.getAttribute("user");


    List<TravelPlans> travelPlans =
        (List<TravelPlans>)
        request.getAttribute("travelPlans");


    List<HotelBookings> hotelBookings =
        (List<HotelBookings>)
        request.getAttribute("hotelBookings");

%>


<div class="container">


    <!-- WELCOME -->

    <div class="welcome">

        <h1>

            Welcome back,
            <%= user.getName() %> 👋

        </h1>


        <p>

            Plan your next journey,
            manage your bookings and
            discover TravelMates.

        </p>


        <form
            class="searchBox"
            action="/hotel/search"
            method="get">

            <input
                type="text"
                name="location"
                placeholder="Search hotels by destination..."
                required>


            <button type="submit">

                Search Hotels

            </button>

        </form>

    </div>


    <!-- QUICK ACTIONS -->

    <h2 class="sectionTitle">

        Quick Actions

    </h2>


    <div class="cards">


        <div class="card">

            <div class="card-icon">
                ✈️
            </div>

            <h3>
                Plan a Trip
            </h3>

            <p>
                Create a new travel plan and
                choose your transportation.
            </p>

            <a href="/travel/create">
                Plan Trip →
            </a>

        </div>


        <div class="card">

            <div class="card-icon">
                🏨
            </div>

            <h3>
                Find Hotels
            </h3>

            <p>
                Search hotels by destination
                and book your stay.
            </p>

            <a href="/hotel/search">
                Find Hotels →
            </a>

        </div>


        <div class="card">

            <div class="card-icon">
                🧳
            </div>

            <h3>
                My Trips
            </h3>

            <p>
                View your current and previous
                travel plans.
            </p>

            <a href="/travel/plans">
                View My Trips →
            </a>

        </div>


        <div class="card">

            <div class="card-icon">
                🏨
            </div>

            <h3>
                My Bookings
            </h3>

            <p>
                View all your hotel reservations
                and booking details.
            </p>

            <a href="/hotel/myBookings">
                View Bookings →
            </a>

        </div>


        <div class="card">

            <div class="card-icon">
                🤝
            </div>

            <h3>
                TravelMate
            </h3>

            <p>
                Create your TravelMate profile
                and share your travel preferences.
            </p>

            <a href="/travelmate/profile">
                My TravelMate Profile →
            </a>

        </div>


        <div class="card">

            <div class="card-icon">
                🔎
            </div>

            <h3>
                Find TravelMates
            </h3>

            <p>
                Find travelers going to similar
                destinations.
            </p>

            <a href="/travelmate/matches">
                Find TravelMates →
            </a>

        </div>


        <div class="card">

            <div class="card-icon">
                👤
            </div>

            <h3>
                My Profile
            </h3>

            <p>
                View and update your personal
                account information.
            </p>

            <a href="/user/profile">
                View Profile →
            </a>

        </div>


        <div class="card">

            <div class="card-icon">
                🔐
            </div>

            <h3>
                Security
            </h3>

            <p>
                Change your TravelMate account
                password.
            </p>

            <a href="/user/change-password">
                Change Password →
            </a>

        </div>

    </div>


    <!-- MY TRIPS -->

    <h2 class="sectionTitle">

        My Trips

    </h2>


    <%

        if (travelPlans != null &&
            !travelPlans.isEmpty()) {

            for (TravelPlans plan :
                    travelPlans) {

    %>


        <div class="trip">

            <h3>

                📍
                <%= plan.getDestination() %>

            </h3>


            <p>

                Trip ID:
                <%= plan.getId() %>

            </p>


            <p>

                Created:
                <%= plan.getCreatedAt() %>

            </p>


            <a
                class="tripButton"
                href="/travel/plans/<%= plan.getId() %>">

                View Trip

            </a>

        </div>


    <%

            }

        } else {

    %>


        <div class="empty">

            You don't have any trips yet.

            <br><br>

            <a href="/travel/create">

                Create your first trip →

            </a>

        </div>


    <%

        }

    %>


    <!-- HOTEL BOOKINGS -->

    <h2 class="sectionTitle">

        Hotel Bookings

    </h2>


    <div class="empty">

        You currently have

        <strong>

            <%= hotelBookings == null
                ? 0
                : hotelBookings.size() %>

        </strong>

        hotel booking(s).

        <br><br>


        <a href="/hotel/myBookings">

            View Hotel Bookings →

        </a>

    </div>


</div>


</body>

</html>