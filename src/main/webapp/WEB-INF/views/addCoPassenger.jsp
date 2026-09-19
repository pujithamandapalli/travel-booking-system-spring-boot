<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Add Travel Mate</title>

    <style>

        body {
            font-family: Arial;
            background: #f4f7fb;
        }

        .container {
            width: 90%;
            max-width: 500px;
            margin: 70px auto;
        }

        .card {
            background: white;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 5px 20px rgba(0,0,0,.08);
        }

        label {
            display: block;
            margin: 18px 0 7px;
            font-weight: bold;
        }

        input,
        select {
            width: 100%;
            padding: 13px;
            border: 1px solid #ddd;
            border-radius: 8px;
        }

        button {
            margin-top: 25px;
            padding: 13px 25px;
            background: #0f766e;
            color: white;
            border: none;
            border-radius: 8px;
        }

    </style>

</head>

<body>

<div class="container">

    <div class="card">

        <h1>
            Add Travel Mate 👥
        </h1>

        <p>
            Add someone travelling with you.
        </p>

        <form
            action="/copassenger/add/<%= request.getAttribute("travelPlanId") %>"
            method="post">

            <label>
                Travel Mate Name
            </label>

            <input
                type="text"
                name="coPassengerName"
                required>


            <label>
                Is this person a registered TravelMate user?
            </label>

            <select
                name="isRegistered"
                required>

                <option value="true">
                    Yes
                </option>

                <option value="false">
                    No
                </option>

            </select>


            <button type="submit">
                Add Travel Mate
            </button>

        </form>

        <br>

        <a href="/travel/plans">
            ← Back to Trips
        </a>

    </div>

</div>

</body>

</html>