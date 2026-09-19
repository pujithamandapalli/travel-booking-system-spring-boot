<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Change Password</title>

    <style>

        body {
            margin: 0;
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
            box-shadow: 0 8px 25px rgba(0,0,0,.08);
        }

        h1 {
            color: #0f766e;
        }

        label {
            display: block;
            margin-top: 18px;
            margin-bottom: 7px;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 13px;
            border: 1px solid #ddd;
            border-radius: 8px;
        }

        button {
            width: 100%;
            margin-top: 25px;
            padding: 14px;
            background: #0f766e;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }

        .error {
            background: #fee2e2;
            color: #991b1b;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 15px;
        }

    </style>

</head>

<body>

<div class="container">

    <div class="card">

        <h1>
            Change Password 🔐
        </h1>

        <%
            String error =
                request.getParameter("error");

            if ("current".equals(error)) {
        %>

            <div class="error">
                Current password is incorrect.
            </div>

        <%
            } else if ("mismatch".equals(error)) {
        %>

            <div class="error">
                New passwords do not match.
            </div>

        <%
            } else if ("short".equals(error)) {
        %>

            <div class="error">
                New password must contain at least 6 characters.
            </div>

        <%
            }
        %>


        <form
            action="/user/change-password"
            method="post">

            <label>
                Current Password
            </label>

            <input
                type="password"
                name="currentPassword"
                required>


            <label>
                New Password
            </label>

            <input
                type="password"
                name="newPassword"
                minlength="6"
                required>


            <label>
                Confirm New Password
            </label>

            <input
                type="password"
                name="confirmPassword"
                minlength="6"
                required>


            <button type="submit">
                Change Password
            </button>

        </form>

        <br>

        <a href="/user/profile">
            ← Back to Profile
        </a>

    </div>

</div>

</body>

</html>