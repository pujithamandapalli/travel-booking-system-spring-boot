<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="com.transport.travelbookingsystem.models.HotelBookings"%>
<%@page import="com.transport.travelbookingsystem.models.Hotels"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Hotel Bookings - TravelMate</title>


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

            max-width: 1100px;

            margin: 40px auto;
        }


        .page-header {

            margin-bottom: 28px;
        }


        .page-header h1 {

            margin: 0;

            font-size: 32px;

            color: #134e4a;
        }


        .page-header p {

            color: #64748b;
        }


        .booking {

            background: white;

            border-radius: 18px;

            margin-bottom: 22px;

            overflow: hidden;

            box-shadow:
                0 8px 25px
                rgba(15,118,110,.08);

            border:
                1px solid #e5e7eb;
        }


        .booking-header {

            background:
                linear-gradient(
                    135deg,
                    #0f766e,
                    #115e59
                );

            color: white;

            padding:
                20px 25px;

            display: flex;

            justify-content:
                space-between;

            align-items: center;
        }


        .booking-header h2 {

            margin: 0;

            font-size: 21px;
        }


        .booking-status {

            background: white;

            color: #0f766e;

            padding:
                7px 13px;

            border-radius: 20px;

            font-size: 13px;

            font-weight: bold;
        }


        .hotel-section {

            padding:
                24px 25px 10px;
        }


        .hotel-section h3 {

            margin:
                0 0 6px;

            font-size: 24px;
        }


        .location {

            color: #64748b;

            margin: 0;
        }


        .hotel-price {

            color: #0f766e;

            font-weight: bold;

            margin-top: 8px;
        }


        .details-grid {

            display: grid;

            grid-template-columns:
                repeat(4, 1fr);

            gap: 15px;

            padding:
                20px 25px;
        }


        .detail {

            background: #f8fafc;

            border-radius: 12px;

            padding: 15px;
        }


        .detail-label {

            font-size: 12px;

            color: #64748b;

            margin-bottom: 6px;

            text-transform: uppercase;

            letter-spacing: .5px;
        }


        .detail-value {

            font-size: 16px;

            font-weight: bold;

            color: #1f2937;
        }


        .payment-section {

            border-top:
                1px solid #e5e7eb;

            padding:
                20px 25px;

            display: flex;

            justify-content:
                space-between;

            align-items: center;
        }


        .payment-label {

            color: #64748b;

            font-size: 14px;

            margin-bottom: 5px;
        }


        .total-price {

            color: #0f766e;

            font-size: 25px;

            font-weight: bold;
        }


        .empty {

            background: white;

            padding:
                50px 30px;

            border-radius: 18px;

            text-align: center;

            box-shadow:
                0 8px 25px
                rgba(0,0,0,.06);
        }


        .empty-icon {

            font-size: 50px;

            margin-bottom: 15px;
        }


        .empty h2 {

            color: #1f2937;
        }


        .empty p {

            color: #64748b;

            margin-bottom: 25px;
        }


        .explore-btn {

            display: inline-block;

            background: #0f766e;

            color: white;

            text-decoration: none;

            padding:
                12px 22px;

            border-radius: 10px;

            font-weight: bold;
        }


        @media(max-width:800px) {

            .details-grid {

                grid-template-columns:
                    repeat(2, 1fr);
            }

        }


        @media(max-width:500px) {

            .details-grid {

                grid-template-columns: 1fr;
            }


            .booking-header {

                flex-direction: column;

                align-items: flex-start;

                gap: 10px;
            }


            .payment-section {

                flex-direction: column;

                align-items: flex-start;

                gap: 10px;
            }

        }

    </style>

</head>


<body>


<%@ include file="navbar.jspf" %>


<div class="container">


    <div class="page-header">

        <h1>
            🏨 My Hotel Bookings
        </h1>

        <p>
            View your hotel reservations and booking details.
        </p>

    </div>


<%

    List<HotelBookings> bookings =
        (List<HotelBookings>)
        request.getAttribute(
            "hotelBookings"
        );


    Map<Long, Hotels> bookingHotels =
        (Map<Long, Hotels>)
        request.getAttribute(
            "bookingHotels"
        );


    if (bookings != null &&
        !bookings.isEmpty()) {


        for (HotelBookings booking :
                bookings) {


            Hotels hotel = null;


            if (bookingHotels != null) {

                hotel =
                    bookingHotels.get(
                        booking.getId()
                    );

            }


            long nights =
                java.time.temporal.ChronoUnit
                    .DAYS
                    .between(
                        booking.getCheckInDate(),
                        booking.getCheckOutDate()
                    );


            if (nights < 1) {

                nights = 1;

            }

%>


    <div class="booking">


        <div class="booking-header">

            <h2>

                Booking #
                <%= booking.getId() %>

            </h2>


            <span class="booking-status">

                ✓ Booking Confirmed

            </span>

        </div>


        <div class="hotel-section">


            <%

                if (hotel != null) {

            %>


                <h3>

                    <%= hotel.getHotelName() %>

                </h3>


                <p class="location">

                    📍
                    <%= hotel.getLocation() %>

                </p>


                <p class="hotel-price">

                    ₹<%= String.format(
                        "%,.0f",
                        hotel.getPricePerNight()
                    ) %>

                    per night

                </p>


            <%

                } else {

            %>


                <h3>
                    Hotel
                </h3>


                <p class="location">

                    Hotel ID:
                    <%= booking.getHotelId() %>

                </p>


            <%

                }

            %>


        </div>


        <div class="details-grid">


            <div class="detail">

                <div class="detail-label">
                    Check-in
                </div>

                <div class="detail-value">

                    <%= booking.getCheckInDate() %>

                </div>

            </div>


            <div class="detail">

                <div class="detail-label">
                    Check-out
                </div>

                <div class="detail-value">

                    <%= booking.getCheckOutDate() %>

                </div>

            </div>


            <div class="detail">

                <div class="detail-label">
                    Rooms
                </div>

                <div class="detail-value">

                    <%= booking.getRoomsBooked() %>

                </div>

            </div>


            <div class="detail">

                <div class="detail-label">
                    Stay
                </div>

                <div class="detail-value">

                    <%= nights %>

                    night<%= nights == 1
                        ? ""
                        : "s" %>

                </div>

            </div>


        </div>


        <div class="payment-section">


            <div>

                <div class="payment-label">

                    Trip ID:

                    <strong>

                        <%= booking.getTravelPlanId() %>

                    </strong>

                </div>


                <div class="payment-label">

                    Booking Total

                </div>

            </div>


            <div class="total-price">

                ₹<%= String.format(
                    "%,.0f",
                    booking.getTotalPrice()
                ) %>

            </div>


        </div>


    </div>


<%

        }

    } else {

%>


    <div class="empty">


        <div class="empty-icon">
            🏨
        </div>


        <h2>
            No hotel bookings yet
        </h2>


        <p>

            You haven't booked a hotel yet.
            Find a hotel and start planning
            your trip.

        </p>


        <a
            href="/hotel/search"
            class="explore-btn">

            Explore Hotels →

        </a>


    </div>


<%

    }

%>


</div>


</body>

</html>