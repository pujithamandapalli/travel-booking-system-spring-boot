<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@page import="com.transport.travelbookingsystem.models.Users"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Edit Profile - TravelMate</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;

            font-family: Arial, Helvetica, sans-serif;

            background: #f4f7fb;
        }

        .container {
            width: 88%;

            max-width: 900px;

            margin: 35px auto;
        }

        .card {
            background: white;

            padding: 30px;

            border-radius: 18px;

            box-shadow:
                0 5px 20px rgba(0,0,0,.06);
        }

        h1 {
            margin-top: 0;

            color: #0f766e;
        }

        .form-grid {
            display: grid;

            grid-template-columns:
                repeat(2, 1fr);

            gap: 18px;
        }

        .field {
            display: flex;

            flex-direction: column;

            gap: 7px;
        }

        .field.full {
            grid-column: 1 / -1;
        }

        label {
            font-weight: bold;

            color: #374151;
        }

        input,
        select,
        textarea {

            padding: 12px;

            border:
                1px solid #d1d5db;

            border-radius: 8px;

            font-size: 14px;

            font-family: inherit;
        }

        textarea {
            min-height: 100px;

            resize: vertical;
        }

        input:focus,
        select:focus,
        textarea:focus {

            outline: none;

            border-color: #0f766e;
        }

        .readonly {
            background: #f3f4f6;
        }

        .buttons {

            margin-top: 25px;

            display: flex;

            gap: 12px;
        }

        button,
        .cancel {

            padding: 12px 20px;

            border-radius: 8px;

            text-decoration: none;

            font-size: 14px;

            cursor: pointer;
        }

        button {

            border: none;

            background: #0f766e;

            color: white;

            font-weight: bold;
        }

        button:hover {
            background: #115e59;
        }

        .cancel {

            background: #e5e7eb;

            color: #374151;
        }

        .error {

            background: #fee2e2;

            color: #991b1b;

            padding: 12px;

            border-radius: 8px;

            margin-bottom: 20px;
        }

        @media(max-width:700px) {

            .form-grid {

                grid-template-columns: 1fr;
            }

            .field.full {

                grid-column: auto;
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

%>


<div class="container">

    <div class="card">

        <h1>
            ✏️ Edit Profile
        </h1>


        <%

            if ("true".equals(
                request.getParameter("error")
            )) {

        %>

            <div class="error">
                Unable to update profile.
                Please check your information.
            </div>

        <%

            }

        %>


        <form
            action="/user/edit-profile"
            method="post">


            <div class="form-grid">


                <div class="field">

                    <label>
                        Username
                    </label>

                    <input
                        type="text"
                        value="<%= user.getUsername() %>"
                        class="readonly"
                        readonly>

                </div>


                <div class="field">

                    <label>
                        Name
                    </label>

                    <input
                        type="text"
                        name="name"
                        value="<%= user.getName() %>"
                        required>

                </div>


                <div class="field">

                    <label>
                        Email
                    </label>

                    <input
                        type="email"
                        name="email"
                        value="<%= user.getEmail() %>"
                        required>

                </div>


                <div class="field">

                    <label>
                        Phone Number
                    </label>

                    <input
                        type="text"
                        name="phoneNumber"
                        value="<%= user.getPhoneNumber() %>"
                        required>

                </div>


                <div class="field">

                    <label>
                        Citizenship
                    </label>

                    <input
                        type="text"
                        name="citizenship"
                        value="<%= user.getCitizenship() %>"
                        required>

                </div>


                <div class="field">

                    <label>
                        Aadhaar Number
                    </label>

                    <input
                        type="text"
                        name="aadharNumber"
                        value="<%= user.getAadharNumber() == null ? "" : user.getAadharNumber() %>">

                </div>


                <div class="field">

                    <label>
                        Age
                    </label>

                    <input
                        type="number"
                        name="age"
                        min="1"
                        max="120"
                        value="<%= user.getAge() == null ? "" : user.getAge() %>">

                </div>


                <div class="field">

                    <label>
                        Gender
                    </label>

                    <select name="gender">

                        <option value="">
                            Select Gender
                        </option>

                        <option
                            value="Male"
                            <%= "Male".equalsIgnoreCase(
                                user.getGender()
                            ) ? "selected" : "" %>>

                            Male

                        </option>

                        <option
                            value="Female"
                            <%= "Female".equalsIgnoreCase(
                                user.getGender()
                            ) ? "selected" : "" %>>

                            Female

                        </option>

                        <option
                            value="Other"
                            <%= "Other".equalsIgnoreCase(
                                user.getGender()
                            ) ? "selected" : "" %>>

                            Other

                        </option>

                    </select>

                </div>


                <div class="field full">

                    <label>
                        Address
                    </label>

                    <textarea
                        name="address"><%= user.getAddress() == null ? "" : user.getAddress() %></textarea>

                </div>

            </div>


            <div class="buttons">

                <button type="submit">
                    Save Changes
                </button>


                <a
                    href="/user/profile"
                    class="cancel">

                    Cancel

                </a>

            </div>


        </form>

    </div>

</div>

</body>

</html>