<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>TravelMate Error</title>

    <style>

        body {
            font-family: Arial;
            background: #f4f7fb;
            text-align: center;
            padding-top: 100px;
        }

        .card {
            background: white;
            width: 80%;
            max-width: 500px;
            margin: auto;
            padding: 40px;
            border-radius: 18px;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            background: #0f766e;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 8px;
        }

    </style>

</head>

<body>

<div class="card">

    <h1>
        Something went wrong
    </h1>

    <p>
        <%= request.getAttribute("errorMessage") %>
    </p>

    <a href="/user/dashboard">
        Back to Dashboard
    </a>

</div>

</body>

</html>