<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@page import="com.transport.travelbookingsystem.models.Users"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Profile - TravelMate</title>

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

        .card {
            background: white;

            padding: 30px;

            border-radius: 18px;

            box-shadow:
                0 5px 20px rgba(0,0,0,.06);
        }

        .card h1 {
            margin-top: 0;

            color: #0f766e;
        }

        table {
            width: 100%;

            border-collapse: collapse;

            margin-top: 20px;
        }

        td {
            padding: 15px;

            border-bottom:
                1px solid #eeeeee;
        }

        td:first-child {
            font-weight: bold;

            width: 35%;

            color: #374151;
        }

        .buttons {
            display: flex;

            gap: 12px;

            flex-wrap: wrap;

            margin-top: 25px;
        }

        .button {
            display: inline-block;

            padding: 12px 18px;

            background: #0f766e;

            color: white;

            border-radius: 8px;

            text-decoration: none;
        }

        .button:hover {
            background: #115e59;
        }

        .secondary {
            background: #e6fffa;

            color: #0f766e;
        }

        .secondary:hover {
            background: #ccfbf1;
        }

        .success {
            background: #dcfce7;

            color: #166534;

            padding: 12px;

            border-radius: 8px;

            margin-bottom: 20px;
        }

    </style>

</head>


<body>

<%@ include file="navbar.jspf" %>


<%

    Users user =
        (Users)
        request.getAttribute("user");


    String aadhar =
        user.getAadharNumber();


    String maskedAadhar =
        "Not provided";


    if (aadhar != null &&
        aadhar.length() >= 4) {

        maskedAadhar =
            "XXXX-XXXX-" +
            aadhar.substring(
                aadhar.length() - 4
            );
    }

%>


<div class="container">

    <div class="card">

        <h1>
            👤 My Profile
        </h1>


        <%

            if ("true".equals(
                request.getParameter(
                    "updated"
                )
            )) {

        %>

            <div class="success">
                Profile updated successfully.
            </div>

        <%

            }

        %>


        <%

            if ("true".equals(
                request.getParameter(
                    "passwordChanged"
                )
            )) {

        %>

            <div class="success">
                Password changed successfully.
            </div>

        <%

            }

        %>


        <table>

            <tr>
                <td>Username</td>
                <td>
                    <%= user.getUsername() %>
                </td>
            </tr>


            <tr>
                <td>Name</td>
                <td>
                    <%= user.getName() %>
                </td>
            </tr>


            <tr>
                <td>Email</td>
                <td>
                    <%= user.getEmail() %>
                </td>
            </tr>


            <tr>
                <td>Phone</td>
                <td>
                    <%= user.getPhoneNumber() %>
                </td>
            </tr>


            <tr>
                <td>Citizenship</td>
                <td>
                    <%= user.getCitizenship() %>
                </td>
            </tr>


            <tr>
                <td>Aadhaar</td>
                <td>
                    <%= maskedAadhar %>
                </td>
            </tr>


            <tr>
                <td>Age</td>
                <td>
                    <%= user.getAge() %>
                </td>
            </tr>


            <tr>
                <td>Gender</td>
                <td>
                    <%= user.getGender() %>
                </td>
            </tr>


            <tr>
                <td>Address</td>
                <td>
                    <%= user.getAddress() %>
                </td>
            </tr>

        </table>


        <div class="buttons">

            <a
                class="button"
                href="/user/edit-profile">

                ✏️ Edit Profile

            </a>


            <a
                class="button secondary"
                href="/user/change-password">

                🔐 Change Password

            </a>

        </div>

    </div>

</div>

</body>

</html>