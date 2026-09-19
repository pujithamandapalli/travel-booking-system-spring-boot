<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@page import="java.util.List"%>
<%@page import="com.transport.travelbookingsystem.models.TravelMateMatch"%>
<%@page import="com.transport.travelbookingsystem.models.TravelProfiles"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Find TravelMates - TravelMate</title>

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

            max-width: 1100px;

            margin: 35px auto;
        }

        .header {

            margin-bottom: 25px;
        }

        .header h1 {

            color: #0f766e;

            margin-bottom: 8px;
        }

        .header p {

            color: #64748b;
        }

        .matches {

            display: grid;

            grid-template-columns:
                repeat(
                    auto-fit,
                    minmax(280px, 1fr)
                );

            gap: 20px;
        }

        .match-card {

            background: white;

            border-radius: 16px;

            padding: 24px;

            box-shadow:
                0 6px 20px
                rgba(0,0,0,.06);

            border:
                1px solid #e5e7eb;
        }

        .match-top {

            display: flex;

            justify-content:
                space-between;

            align-items: center;

            margin-bottom: 15px;
        }

        .avatar {

            width: 52px;

            height: 52px;

            border-radius: 50%;

            background: #ccfbf1;

            color: #0f766e;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 25px;
        }

        .score {

            background: #0f766e;

            color: white;

            padding: 8px 12px;

            border-radius: 20px;

            font-size: 13px;

            font-weight: bold;
        }

        .match-card h2 {

            margin:
                10px 0;

            color: #111827;
        }

        .destination {

            color: #0f766e;

            font-weight: bold;

            margin-bottom: 15px;
        }

        .info {

            background: #f8fafc;

            padding: 12px;

            border-radius: 10px;

            margin-top: 10px;

            font-size: 14px;

            line-height: 1.6;
        }

        .label {

            font-weight: bold;

            color: #374151;
        }

        .bio {

            margin-top: 15px;

            color: #64748b;

            line-height: 1.5;
        }

        .empty {

            background: white;

            padding: 45px;

            border-radius: 16px;

            text-align: center;

            box-shadow:
                0 6px 20px
                rgba(0,0,0,.06);
        }

        .empty h2 {

            color: #0f766e;
        }

        .empty p {

            color: #64748b;

            line-height: 1.6;
        }

        .button {

            display: inline-block;

            margin-top: 15px;

            background: #0f766e;

            color: white;

            padding: 11px 18px;

            border-radius: 8px;

            text-decoration: none;
        }

    </style>

</head>


<body>

<%@ include file="navbar.jspf" %>


<%

    List<TravelMateMatch> matches =
        (List<TravelMateMatch>)
        request.getAttribute("matches");

%>


<div class="container">


    <div class="header">

        <h1>
            🤝 Find Your TravelMates
        </h1>

        <p>
            Discover travelers whose destination
            and travel preferences are similar to yours.
        </p>

    </div>


    <%

        if (matches != null &&
            !matches.isEmpty()) {

    %>


        <div class="matches">


            <%

                for (TravelMateMatch match :
                        matches) {

                    TravelProfiles profile =
                        match.getProfile();

            %>


                <div class="match-card">


                    <div class="match-top">

                        <div class="avatar">
                            👤
                        </div>


                        <div class="score">

                            <%= match.getMatchScore() %>%

                        </div>

                    </div>


                    <h2>
                        <%= profile.getUsername() %>
                    </h2>


                    <div class="destination">

                        📍
                        <%= match.getDestination() %>

                    </div>


                    <div class="info">

                        <div>
                            <span class="label">
                                Travel Style:
                            </span>

                            <%= profile.getTravelStyle() == null
                                ? "Not specified"
                                : profile.getTravelStyle() %>
                        </div>


                        <div>
                            <span class="label">
                                Budget:
                            </span>

                            <%= profile.getBudgetPreference() == null
                                ? "Not specified"
                                : profile.getBudgetPreference() %>
                        </div>


                        <div>
                            <span class="label">
                                Interests:
                            </span>

                            <%= profile.getInterests() == null
                                ? "Not specified"
                                : profile.getInterests() %>
                        </div>

                    </div>


                    <%

                        if (profile.getBio() != null &&
                            !profile.getBio()
                                   .trim()
                                   .isEmpty()) {

                    %>

                        <div class="bio">

                            <strong>
                                About:
                            </strong>

                            <%= profile.getBio() %>

                        </div>

                    <%

                        }

                    %>
                    <a
                    href="/travelmate/profile/<%= profile.getUsername() %>"
                        class="button">

                        View Profile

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

            <h2>
                No TravelMates Found Yet
            </h2>

            <p>
                Create your TravelMate profile and
                make sure you have a travel plan.
                Other users travelling to the same
                destination can then appear here.
            </p>


            <a
                href="/travelmate/profile"
                class="button">

                Create / Update TravelMate Profile

            </a>

        </div>


    <%

        }

    %>


</div>


</body>

</html>