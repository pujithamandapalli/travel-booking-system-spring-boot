<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@page import="java.util.List"%>
<%@page import="com.transport.travelbookingsystem.models.Hotels"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Find Hotels - TravelMate</title>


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

            margin: 40px auto;
        }


        .page-header {

            margin-bottom: 25px;
        }


        .page-header h1 {

            margin: 0;

            color: #134e4a;

            font-size: 32px;
        }


        .page-header p {

            color: #64748b;
        }


        .search-card {

            background: white;

            padding: 25px;

            border-radius: 17px;

            margin-bottom: 30px;

            box-shadow:
                0 7px 22px
                rgba(15,118,110,.08);

            border:
                1px solid #e5e7eb;
        }


        .search-form {

            display: flex;

            gap: 12px;
        }


        .search-form input {

            flex: 1;

            padding:
                14px 16px;

            border:
                1px solid #cbd5e1;

            border-radius: 10px;

            font-size: 16px;
        }


        .search-form button {

            padding:
                14px 25px;

            background: #0f766e;

            color: white;

            border: none;

            border-radius: 10px;

            font-weight: bold;

            cursor: pointer;
        }


        .hotels {

            display: grid;

            grid-template-columns:
                repeat(
                    auto-fit,
                    minmax(280px, 1fr)
                );

            gap: 22px;
        }


        .hotel {

            background: white;

            padding: 25px;

            border-radius: 18px;

            box-shadow:
                0 8px 25px
                rgba(15,118,110,.08);

            border:
                1px solid #e5e7eb;
        }


        .hotel-icon {

            width: 55px;

            height: 55px;

            display: flex;

            align-items: center;

            justify-content: center;

            background: #ccfbf1;

            border-radius: 14px;

            font-size: 28px;

            margin-bottom: 15px;
        }


        .hotel h2 {

            margin:
                0 0 8px;

            font-size: 21px;
        }


        .location {

            color: #64748b;

            margin-bottom: 18px;
        }


        .availability {

            background: #f8fafc;

            padding: 12px;

            border-radius: 10px;

            color: #475569;
        }


        .availability strong {

            color: #0f766e;
        }


        .price {

            font-size: 23px;

            font-weight: bold;

            color: #0f766e;

            margin-top: 18px;
        }


        .price-label {

            color: #64748b;

            font-size: 13px;
        }


        .book {

            display: block;

            text-align: center;

            background: #0f766e;

            color: white;

            padding:
                12px 18px;

            border-radius: 10px;

            text-decoration: none;

            margin-top: 20px;

            font-weight: bold;
        }


        .empty {

            background: white;

            padding: 50px 30px;

            border-radius: 18px;

            text-align: center;

            box-shadow:
                0 8px 25px
                rgba(0,0,0,.06);
        }


        @media(max-width:700px) {

            .search-form {

                flex-direction: column;
            }

            .search-form button {

                width: 100%;
            }

        }

    </style>

</head>


<body>


<%@ include file="navbar.jspf" %>


<div class="container">


    <div class="page-header">

        <h1>
            Find Your Hotel
        </h1>

        <p>
            Discover comfortable stays for your next trip.
        </p>

    </div>


    <!-- SEARCH -->

    <div class="search-card">

        <h2>
            Search by destination
        </h2>


        <form
            action="/hotel/search"
            method="get"
            class="search-form">


            <input
                type="text"
                name="location"
                value="<%= request.getAttribute("location") == null
                    ? ""
                    : request.getAttribute("location") %>"
                placeholder="Enter destination, e.g. Goa"
                autocomplete="off"
                required>


            <button type="submit">

                Search Hotels

            </button>

        </form>

    </div>


<%

    List<Hotels> hotels =
        (List<Hotels>)
        request.getAttribute("hotels");


    String location =
        (String)
        request.getAttribute("location");


    if (hotels != null &&
        !hotels.isEmpty()) {

%>


    <div style="margin-bottom:20px;">

        <h2>
            Available Hotels
        </h2>


        <%

            if (location != null &&
                !location.trim().isEmpty()) {

        %>

            <p style="color:#64748b;">

                📍
                <%= location %>

            </p>

        <%

            }

        %>

    </div>


    <div class="hotels">


    <%

        for (Hotels hotel : hotels) {

    %>


        <div class="hotel">


            <div class="hotel-icon">
                🏨
            </div>


            <h2>

                <%= hotel.getHotelName() %>

            </h2>


            <p class="location">

                📍
                <%= hotel.getLocation() %>

            </p>


            <div class="availability">

                Available rooms:

                <strong>

                    <%= hotel.getAvailableRooms() %>

                </strong>

            </div>


            <div class="price">

                ₹<%= String.format(
                    "%,.0f",
                    hotel.getPricePerNight()
                ) %>

            </div>


            <div class="price-label">

                per night

            </div>


            <a
                class="book"
                href="/hotel/book/<%= hotel.getId() %>">

                View & Book →

            </a>


        </div>


    <%

        }

    %>


    </div>


<%

    } else {

%>


    <div class="empty">

        <div style="font-size:50px;">
            🏨
        </div>


        <h2>
            No hotels found
        </h2>


        <p>
            Try searching for another destination.
        </p>

    </div>


<%

    }

%>


</div>


</body>

</html>