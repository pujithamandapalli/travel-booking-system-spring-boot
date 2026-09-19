<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@page import="java.util.List"%>
<%@page import="com.transport.travelbookingsystem.models.Hotels"%>
<%@page import="com.transport.travelbookingsystem.models.TravelPlans"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Book Hotel - TravelMate</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f7fb;
            color: #1f2937;
        }

        /* ================= NAVBAR ================= */

        .navbar {
            background: #0f766e;
            color: white;
            padding: 18px 6%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 25px;
            font-weight: bold;
        }

        .navbar-links {
            display: flex;
            gap: 25px;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            font-size: 15px;
        }

        .navbar a:hover {
            text-decoration: underline;
        }


        /* ================= CONTAINER ================= */

        .container {
            width: 90%;
            max-width: 800px;
            margin: 40px auto;
        }


        /* ================= CARD ================= */

        .card {
            background: white;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
        }


        /* ================= HEADING ================= */

        h1 {
            margin-top: 0;
            margin-bottom: 25px;
            color: #111827;
        }


        /* ================= HOTEL INFORMATION ================= */

        .hotelInfo {
            background: #ecfeff;
            padding: 22px;
            border-radius: 12px;
            margin-bottom: 28px;
            border: 1px solid #ccfbf1;
        }

        .hotelInfo h2 {
            margin-top: 0;
            margin-bottom: 15px;
            color: #0f766e;
        }

        .hotelInfo p {
            margin: 10px 0;
        }

        .price {
            font-size: 24px;
            font-weight: bold;
            color: #0f766e;
        }

        .availability {
            color: #374151;
        }


        /* ================= FORM ================= */

        label {
            display: block;
            font-weight: bold;
            margin: 18px 0 8px;
        }

        input,
        select {
            width: 100%;
            padding: 13px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            font-size: 15px;
            background: white;
        }

        input:focus,
        select:focus {
            outline: none;
            border-color: #0f766e;
            box-shadow: 0 0 0 2px rgba(15, 118, 110, 0.1);
        }


        /* ================= BOOKING SUMMARY ================= */

        .bookingSummary {
            margin-top: 28px;
            padding: 22px;
            background: #f0fdfa;
            border: 1px solid #99f6e4;
            border-radius: 12px;
        }

        .bookingSummary h3 {
            margin-top: 0;
            margin-bottom: 18px;
            color: #115e59;
        }

        .summaryRow {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 9px 0;
            color: #374151;
        }

        .summaryRow strong {
            color: #111827;
        }

        .bookingSummary hr {
            border: none;
            border-top: 1px solid #99f6e4;
            margin: 12px 0;
        }

        .totalRow {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 8px;
            font-size: 21px;
            font-weight: bold;
            color: #0f766e;
        }


        /* ================= BUTTONS ================= */

        .buttonRow {
            display: flex;
            gap: 12px;
            margin-top: 25px;
        }

        .bookButton {
            flex: 1;
            padding: 14px 25px;
            background: #0f766e;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
        }

        .bookButton:hover {
            background: #115e59;
        }

        .backButton {
            flex: 1;
            padding: 14px 25px;
            background: #e5e7eb;
            color: #374151;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            text-align: center;
            text-decoration: none;
        }

        .backButton:hover {
            background: #d1d5db;
        }


        /* ================= NOTE ================= */

        .note {
            margin-top: 18px;
            padding: 13px;
            background: #f9fafb;
            border-radius: 8px;
            color: #6b7280;
            font-size: 14px;
        }


        /* ================= ERROR ================= */

        .errorMessage {
            background: #fee2e2;
            color: #991b1b;
            padding: 14px;
            border-radius: 8px;
            margin-bottom: 20px;
        }


        /* ================= MOBILE ================= */

        @media (max-width: 700px) {

            .navbar {
                padding: 15px 5%;
                flex-direction: column;
                gap: 12px;
            }

            .navbar-links {
                gap: 15px;
                flex-wrap: wrap;
                justify-content: center;
            }

            .container {
                width: 94%;
                margin: 25px auto;
            }

            .card {
                padding: 22px;
            }

            .buttonRow {
                flex-direction: column;
            }

        }

    </style>

</head>


<body>


<%
    Hotels hotel =
        (Hotels) request.getAttribute("hotel");

    List<TravelPlans> travelPlans =
        (List<TravelPlans>)
        request.getAttribute("travelPlans");
%>


<!-- ===================================================== -->
<!-- NAVBAR -->
<!-- ===================================================== -->

<div class="navbar">

    <div class="logo">
        TravelMate
    </div>

    <div class="navbar-links">

        <a href="/user/dashboard">
            Dashboard
        </a>

        <a href="/hotel/search">
            Find Hotels
        </a>

        <a href="/travel/plans">
            My Trips
        </a>

        <a href="/hotel/myBookings">
            My Bookings
        </a>

    </div>

</div>


<!-- ===================================================== -->
<!-- MAIN CONTAINER -->
<!-- ===================================================== -->

<div class="container">

    <div class="card">


        <!-- ================================================= -->
        <!-- PAGE TITLE -->
        <!-- ================================================= -->

        <h1>
            Book Your Hotel 🏨
        </h1>


        <!-- ================================================= -->
        <!-- HOTEL INFORMATION -->
        <!-- ================================================= -->

        <div class="hotelInfo"
             id="hotelInfo"
             data-price="<%= hotel.getPricePerNight() %>">

            <h2>
                <%= hotel.getHotelName() %>
            </h2>

            <p>
                📍
                <strong>
                    <%= hotel.getLocation() %>
                </strong>
            </p>

            <p class="price">
                ₹<%= hotel.getPricePerNight() %>
                / night
            </p>

            <p class="availability">
                🛏️
                <strong>
                    <%= hotel.getAvailableRooms() %>
                </strong>
                rooms available
            </p>

        </div>


        <!-- ================================================= -->
        <!-- BOOKING FORM -->
        <!-- ================================================= -->

        <form
            id="bookingForm"
            action="/hotel/book/<%= hotel.getId() %>"
            method="post">


            <!-- ================================================= -->
            <!-- SELECT TRIP -->
            <!-- ================================================= -->

            <label for="travelPlanId">
                Select Trip
            </label>

            <select
                id="travelPlanId"
                name="travelPlanId"
                required>

                <option value="">
                    Select the trip for this hotel
                </option>


                <%
                    if (travelPlans != null &&
                        !travelPlans.isEmpty()) {

                        for (TravelPlans plan :
                             travelPlans) {
                %>

                    <option
                        value="<%= plan.getId() %>">

                        Trip #<%= plan.getId() %>
                        -
                        <%= plan.getDestination() %>

                    </option>

                <%
                        }

                    } else {
                %>

                    <option
                        value=""
                        disabled>

                        No trips available

                    </option>

                <%
                    }
                %>

            </select>


            <!-- ================================================= -->
            <!-- CHECK-IN DATE -->
            <!-- ================================================= -->

            <label for="checkInDate">
                Check-in Date
            </label>

            <input
                type="date"
                id="checkInDate"
                name="checkInDate"
                required>


            <!-- ================================================= -->
            <!-- CHECK-OUT DATE -->
            <!-- ================================================= -->

            <label for="checkOutDate">
                Check-out Date
            </label>

            <input
                type="date"
                id="checkOutDate"
                name="checkOutDate"
                required>


            <!-- ================================================= -->
            <!-- NUMBER OF ROOMS -->
            <!-- ================================================= -->

            <label for="roomsBooked">
                Number of Rooms
            </label>

            <input
                type="number"
                id="roomsBooked"
                name="roomsBooked"
                min="1"
                max="<%= hotel.getAvailableRooms() %>"
                value="1"
                required>


            <!-- ================================================= -->
            <!-- BOOKING SUMMARY -->
            <!-- ================================================= -->

            <div class="bookingSummary">

                <h3>
                    💰 Booking Summary
                </h3>


                <div class="summaryRow">

                    <span>
                        Price per night
                    </span>

                    <strong>

                        ₹<span id="pricePerNight">
                            <%= hotel.getPricePerNight() %>
                        </span>

                    </strong>

                </div>


                <div class="summaryRow">

                    <span>
                        Number of nights
                    </span>

                    <strong id="numberOfNights">
                        0
                    </strong>

                </div>


                <div class="summaryRow">

                    <span>
                        Number of rooms
                    </span>

                    <strong id="numberOfRooms">
                        1
                    </strong>

                </div>


                <hr>


                <div class="totalRow">

                    <span>
                        Estimated Total
                    </span>

                    <strong>

                        ₹<span id="totalPrice">
                            0.00
                        </span>

                    </strong>

                </div>

            </div>


            <!-- ================================================= -->
            <!-- INFORMATION NOTE -->
            <!-- ================================================= -->

            <div class="note">

                💡 The estimated price is calculated automatically
                based on your selected dates and number of rooms.

                The final amount will be verified by the server
                when you confirm the booking.

            </div>


            <!-- ================================================= -->
            <!-- BUTTONS -->
            <!-- ================================================= -->

            <div class="buttonRow">

                <a
                    href="/hotel/search?location=<%= hotel.getLocation() %>"
                    class="backButton">

                    ← Back to Hotels

                </a>


                <button
                    type="submit"
                    class="bookButton">

                    Confirm Hotel Booking

                </button>

            </div>


        </form>

    </div>

</div>


<!-- ===================================================== -->
<!-- JAVASCRIPT -->
<!-- ===================================================== -->

<script>


    /*
     * Get hotel information from the HTML.
     *
     * The JSP value is placed into the
     * data-price attribute instead of directly
     * inside JavaScript.
     *
     * This avoids VS Code JSP/JavaScript
     * syntax errors.
     */

    const hotelInfo =
        document.getElementById("hotelInfo");


    /*
     * Get price per night.
     */

    const pricePerNight =
        parseFloat(
            hotelInfo.dataset.price
        ) || 0;


    /*
     * Get form elements.
     */

    const checkInInput =
        document.getElementById("checkInDate");

    const checkOutInput =
        document.getElementById("checkOutDate");

    const roomsInput =
        document.getElementById("roomsBooked");


    /*
     * Get booking summary elements.
     */

    const nightsDisplay =
        document.getElementById("numberOfNights");

    const roomsDisplay =
        document.getElementById("numberOfRooms");

    const totalDisplay =
        document.getElementById("totalPrice");


    /*
     * ======================================================
     * CALCULATE BOOKING TOTAL
     * ======================================================
     *
     * Formula:
     *
     * Total =
     * Price per night
     * × Number of rooms
     * × Number of nights
     */

    function calculateTotal() {


        /*
         * Get selected values.
         */

        const checkIn =
            checkInInput.value;

        const checkOut =
            checkOutInput.value;

        const rooms =
            parseInt(
                roomsInput.value
            ) || 0;


        /*
         * Display room count.
         */

        roomsDisplay.textContent =
            rooms;


        /*
         * If dates or rooms
         * are not valid yet,
         * reset the total.
         */

        if (
            !checkIn ||
            !checkOut ||
            rooms <= 0
        ) {

            nightsDisplay.textContent =
                "0";

            totalDisplay.textContent =
                "0.00";

            return;
        }


        /*
         * Convert dates.
         */

        const startDate =
            new Date(
                checkIn + "T00:00:00"
            );

        const endDate =
            new Date(
                checkOut + "T00:00:00"
            );


        /*
         * Calculate difference
         * in milliseconds.
         */

        const difference =
            endDate.getTime() -
            startDate.getTime();


        /*
         * Convert milliseconds
         * to number of nights.
         */

        const nights =
            Math.ceil(
                difference /
                (1000 * 60 * 60 * 24)
            );


        /*
         * Invalid date range.
         */

        if (nights <= 0) {

            nightsDisplay.textContent =
                "0";

            totalDisplay.textContent =
                "0.00";

            return;
        }


        /*
         * Calculate total price.
         */

        const total =
            pricePerNight *
            rooms *
            nights;


        /*
         * Update summary.
         */

        nightsDisplay.textContent =
            nights;

        totalDisplay.textContent =
            total.toFixed(2);

    }


    /*
     * ======================================================
     * CHECK-IN DATE CHANGE
     * ======================================================
     */

    checkInInput.addEventListener(
        "change",
        function () {


            /*
             * Checkout cannot be
             * before check-in.
             */

            if (this.value) {

                checkOutInput.min =
                    this.value;

            }


            /*
             * If the existing checkout
             * date is invalid, clear it.
             */

            if (
                checkOutInput.value &&
                checkOutInput.value <=
                this.value
            ) {

                checkOutInput.value =
                    "";

            }


            calculateTotal();

        }
    );


    /*
     * ======================================================
     * CHECK-OUT DATE CHANGE
     * ======================================================
     */

    checkOutInput.addEventListener(
        "change",
        function () {

            calculateTotal();

        }
    );


    /*
     * ======================================================
     * ROOM COUNT CHANGE
     * ======================================================
     */

    roomsInput.addEventListener(
        "input",
        function () {

            calculateTotal();

        }
    );


    /*
     * ======================================================
     * FORM VALIDATION
     * ======================================================
     */

    document.getElementById("bookingForm")
        .addEventListener(
            "submit",
            function(event) {


                const checkIn =
                    checkInInput.value;

                const checkOut =
                    checkOutInput.value;

                const rooms =
                    parseInt(
                        roomsInput.value
                    ) || 0;


                /*
                 * Check dates.
                 */

                if (
                    !checkIn ||
                    !checkOut
                ) {

                    alert(
                        "Please select both check-in and check-out dates."
                    );

                    event.preventDefault();

                    return;
                }


                /*
                 * Check checkout date.
                 */

                if (
                    checkOut <=
                    checkIn
                ) {

                    alert(
                        "Check-out date must be after check-in date."
                    );

                    event.preventDefault();

                    return;
                }


                /*
                 * Check number of rooms.
                 */

                if (rooms < 1) {

                    alert(
                        "Please select at least one room."
                    );

                    event.preventDefault();

                    return;
                }


                /*
                 * Check maximum available rooms.
                 */

                const maxRooms =
                    parseInt(
                        roomsInput.max
                    );


                if (
                    rooms > maxRooms
                ) {

                    alert(
                        "You cannot book more rooms than are available."
                    );

                    event.preventDefault();

                    return;
                }

            }
        );


    /*
     * ======================================================
     * INITIAL CALCULATION
     * ======================================================
     */

    calculateTotal();


</script>


</body>

</html>