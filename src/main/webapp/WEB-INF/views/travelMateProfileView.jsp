<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ page import="com.transport.travelbookingsystem.models.TravelProfiles" %>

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
            font-family: Arial, Helvetica, sans-serif;
            background: #f4f7fb;
            color: #1f2937;
        }

        .container {
            width: 88%;
            max-width: 850px;
            margin: 40px auto;
        }

        .card {
            background: white;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 6px 20px rgba(0,0,0,.06);
        }

        h1 {
            color: #0f766e;
            margin-top: 0;
        }

        .username {
            color: #64748b;
            font-size: 18px;
            margin-bottom: 30px;
        }

        .section {
            margin-bottom: 22px;
        }

        .label {
            font-weight: bold;
            color: #374151;
            margin-bottom: 7px;
        }

        .value {
            color: #475569;
            line-height: 1.6;
        }

        .actions {
            margin-top: 30px;
        }

        .button {
            display: inline-block;
            padding: 12px 20px;
            border-radius: 8px;
            text-decoration: none;
            border: none;
            cursor: pointer;
            font-weight: bold;
            font-size: 14px;
        }

        .connect {
            background: #0f766e;
            color: white;
        }

        .connect:hover {
            background: #115e59;
        }

        .pending {
            background: #f59e0b;
            color: white;
            cursor: default;
        }

        .accepted {
            background: #16a34a;
            color: white;
            cursor: default;
        }

        .rejected {
            background: #64748b;
            color: white;
            cursor: default;
        }

        .back {
            background: #64748b;
            color: white;
            margin-left: 8px;
        }

        .back:hover {
            background: #475569;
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

    String connectionStatus =
        (String)
        request.getAttribute("connectionStatus");

%>


<div class="container">

    <div class="card">

        <h1>
            🤝 TravelMate Profile
        </h1>


        <div class="username">

            @<%= profile.getUsername() %>

        </div>


        <%
            if ("true".equals(
                    request.getParameter("requestSent"))) {
        %>

            <div class="success">

                Connection request sent successfully.

            </div>

        <%
            }
        %>


        <div class="section">

            <div class="label">
                Bio
            </div>

            <div class="value">

                <%= profile.getBio() == null ||
                    profile.getBio().trim().isEmpty()
                    ? "No bio provided"
                    : profile.getBio() %>

            </div>

        </div>


        <div class="section">

            <div class="label">
                Travel Style
            </div>

            <div class="value">

                <%= profile.getTravelStyle() == null ||
                    profile.getTravelStyle().trim().isEmpty()
                    ? "Not specified"
                    : profile.getTravelStyle() %>

            </div>

        </div>


        <div class="section">

            <div class="label">
                Budget Preference
            </div>

            <div class="value">

                <%= profile.getBudgetPreference() == null ||
                    profile.getBudgetPreference().trim().isEmpty()
                    ? "Not specified"
                    : profile.getBudgetPreference() %>

            </div>

        </div>


        <div class="section">

            <div class="label">
                Interests
            </div>

            <div class="value">

                <%= profile.getInterests() == null ||
                    profile.getInterests().trim().isEmpty()
                    ? "Not specified"
                    : profile.getInterests() %>

            </div>

        </div>


        <div class="actions">

            <%
                if (connectionStatus == null) {
            %>

                <!-- NO REQUEST YET -->

                <form
                    action="/travelmate/connect"
                    method="post"
                    style="display:inline;">

                    <input
                        type="hidden"
                        name="receiverUsername"
                        value="<%= profile.getUsername() %>">

                    <button
                        type="submit"
                        class="button connect">

                        🤝 Send Connection Request

                    </button>

                </form>


            <%
                } else if (
                    "PENDING".equalsIgnoreCase(
                        connectionStatus)) {
            %>

                <!-- REQUEST PENDING -->

                <span class="button pending">

                    ⏳ Request Pending

                </span>


            <%
                } else if (
                    "ACCEPTED".equalsIgnoreCase(
                        connectionStatus)) {
            %>

                <!-- REQUEST ACCEPTED -->

                <span class="button accepted">

                    ✓ Connected

                </span>


            <%
                } else if (
                    "REJECTED".equalsIgnoreCase(
                        connectionStatus)) {
            %>

                <!-- REQUEST REJECTED -->

                <span class="button rejected">

                    Request Rejected

                </span>

            <%
                }
            %>


            <a
                href="/travelmate/matches"
                class="button back">

                ← Back to Matches

            </a>

        </div>

    </div>

</div>

</body>

</html>