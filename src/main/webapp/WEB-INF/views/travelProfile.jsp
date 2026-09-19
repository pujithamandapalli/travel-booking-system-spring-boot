<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@page import="com.transport.travelbookingsystem.models.TravelProfiles"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>TravelMate Profile</title>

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
        }

        .container {

            width: 88%;

            max-width: 850px;

            margin: 35px auto;
        }

        .card {

            background: white;

            padding: 30px;

            border-radius: 18px;

            box-shadow:
                0 6px 20px
                rgba(0,0,0,.06);
        }

        h1 {

            margin-top: 0;

            color: #0f766e;
        }

        .subtitle {

            color: #64748b;

            margin-bottom: 25px;
        }

        .field {

            margin-bottom: 20px;
        }

        label {

            display: block;

            margin-bottom: 7px;

            font-weight: bold;

            color: #374151;
        }

        input,
        select,
        textarea {

            width: 100%;

            padding: 12px;

            border:
                1px solid #d1d5db;

            border-radius: 8px;

            font-size: 14px;

            font-family: inherit;
        }

        textarea {

            min-height: 110px;

            resize: vertical;
        }

        input:focus,
        select:focus,
        textarea:focus {

            outline: none;

            border-color: #0f766e;
        }

        button {

            background: #0f766e;

            color: white;

            border: none;

            padding: 12px 20px;

            border-radius: 8px;

            cursor: pointer;

            font-weight: bold;
        }

        button:hover {

            background: #115e59;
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

    TravelProfiles profile =
        (TravelProfiles)
        request.getAttribute("profile");

    String username =
        (String)
        request.getAttribute("username");

%>


<div class="container">

    <div class="card">

        <h1>
            🤝 TravelMate Profile
        </h1>

        <p class="subtitle">
            Tell other travelers about your travel
            style and interests.
        </p>


        <%

            if ("true".equals(
                request.getParameter("saved")
            )) {

        %>

            <div class="success">

                TravelMate profile saved successfully.

            </div>

        <%

            }

        %>


        <form
            action="/travelmate/profile"
            method="post">


            <div class="field">

                <label>
                    Username
                </label>

                <input
                    type="text"
                    value="<%= username %>"
                    readonly>

            </div>


            <div class="field">

                <label>
                    Bio
                </label>

                <textarea
                    name="bio"
                    placeholder="Tell other travelers about yourself..."><%= profile == null || profile.getBio() == null
                        ? ""
                        : profile.getBio() %></textarea>

            </div>


            <div class="field">

                <label>
                    Travel Style
                </label>

                <select name="travelStyle">

                    <option value="">
                        Select Travel Style
                    </option>

                    <option
                        value="Adventure"
                        <%= profile != null &&
                            "Adventure".equalsIgnoreCase(
                                profile.getTravelStyle()
                            )
                            ? "selected"
                            : "" %>>

                        Adventure

                    </option>

                    <option
                        value="Relaxed"
                        <%= profile != null &&
                            "Relaxed".equalsIgnoreCase(
                                profile.getTravelStyle()
                            )
                            ? "selected"
                            : "" %>>

                        Relaxed

                    </option>

                    <option
                        value="Backpacking"
                        <%= profile != null &&
                            "Backpacking".equalsIgnoreCase(
                                profile.getTravelStyle()
                            )
                            ? "selected"
                            : "" %>>

                        Backpacking

                    </option>

                    <option
                        value="Luxury"
                        <%= profile != null &&
                            "Luxury".equalsIgnoreCase(
                                profile.getTravelStyle()
                            )
                            ? "selected"
                            : "" %>>

                        Luxury

                    </option>

                    <option
                        value="Cultural"
                        <%= profile != null &&
                            "Cultural".equalsIgnoreCase(
                                profile.getTravelStyle()
                            )
                            ? "selected"
                            : "" %>>

                        Cultural

                    </option>

                </select>

            </div>


            <div class="field">

                <label>
                    Budget Preference
                </label>

                <select name="budgetPreference">

                    <option value="">
                        Select Budget
                    </option>

                    <option
                        value="Low"
                        <%= profile != null &&
                            "Low".equalsIgnoreCase(
                                profile.getBudgetPreference()
                            )
                            ? "selected"
                            : "" %>>

                        Low

                    </option>

                    <option
                        value="Medium"
                        <%= profile != null &&
                            "Medium".equalsIgnoreCase(
                                profile.getBudgetPreference()
                            )
                            ? "selected"
                            : "" %>>

                        Medium

                    </option>

                    <option
                        value="High"
                        <%= profile != null &&
                            "High".equalsIgnoreCase(
                                profile.getBudgetPreference()
                            )
                            ? "selected"
                            : "" %>>

                        High

                    </option>

                </select>

            </div>


            <div class="field">

                <label>
                    Interests
                </label>

                <input
                    type="text"
                    name="interests"
                    value="<%= profile == null ||
                             profile.getInterests() == null
                             ? ""
                             : profile.getInterests() %>"
                    placeholder="Beach, Food, Photography, Trekking">

            </div>


            <button type="submit">

                Save TravelMate Profile

            </button>

        </form>

    </div>

</div>


</body>

</html>