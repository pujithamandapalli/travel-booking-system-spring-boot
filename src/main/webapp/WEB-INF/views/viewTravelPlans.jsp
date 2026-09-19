<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@page import="java.util.List"%>
<%@page import="com.transport.travelbookingsystem.models.TravelPlans"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Trips - TravelMate</title>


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

            max-width: 1050px;

            margin: 40px auto;
        }


        .page-header {

            margin-bottom: 25px;
        }


        .page-header h1 {

            margin: 0;

            color: #134e4a;

            font-size: 32px;
        }


        .page-header p {

            color: #64748b;

            margin-top: 8px;
        }


        .section {

            margin-bottom: 35px;
        }


        .section h2 {

            color: #134e4a;

            margin-bottom: 18px;
        }


        .plan {

            background: white;

            border-radius: 17px;

            padding: 25px;

            margin-bottom: 18px;

            box-shadow:
                0 7px 22px
                rgba(0,0,0,.06);

            border:
                1px solid #e5e7eb;

            display: flex;

            justify-content:
                space-between;

            align-items: center;

            gap: 20px;
        }


        .plan-info h3 {

            margin:
                0 0 10px;

            color: #0f766e;

            font-size: 22px;
        }


        .plan-info p {

            margin:
                6px 0;

            color: #64748b;
        }


        .plan-button {

            display: inline-block;

            padding:
                11px 18px;

            background: #0f766e;

            color: white;

            text-decoration: none;

            border-radius: 9px;

            font-weight: bold;

            white-space: nowrap;
        }


        .plan-button:hover {

            background: #115e59;
        }


        .current {

            border-left:
                5px solid #0f766e;
        }


        .badge {

            display: inline-block;

            background: #ccfbf1;

            color: #115e59;

            padding:
                5px 10px;

            border-radius: 20px;

            font-size: 12px;

            font-weight: bold;

            margin-bottom: 10px;
        }


        .empty {

            background: white;

            padding: 35px;

            border-radius: 16px;

            text-align: center;

            color: #64748b;

            box-shadow:
                0 5px 18px
                rgba(0,0,0,.05);
        }


        .empty a {

            display: inline-block;

            margin-top: 15px;

            background: #0f766e;

            color: white;

            text-decoration: none;

            padding:
                11px 18px;

            border-radius: 8px;
        }


        @media(max-width:700px) {

            .plan {

                flex-direction: column;

                align-items: flex-start;
            }

        }

    </style>

</head>


<body>


<%@ include file="navbar.jspf" %>


<%

    TravelPlans currentPlan =
        (TravelPlans)
        request.getAttribute(
            "currentPlan"
        );


    List<TravelPlans> previousPlans =
        (List<TravelPlans>)
        request.getAttribute(
            "previousPlans"
        );

%>


<div class="container">


    <div class="page-header">

        <h1>
            🧳 My Trips
        </h1>

        <p>
            View your current and previous travel plans.
        </p>

    </div>


    <!-- CURRENT TRIP -->

    <div class="section">

        <h2>
            Current Plan
        </h2>


        <%

            if (currentPlan != null) {

        %>


            <div class="plan current">


                <div class="plan-info">

                    <span class="badge">
                        CURRENT TRIP
                    </span>


                    <h3>

                        📍
                        <%= currentPlan.getDestination() %>

                    </h3>


                    <p>

                        <strong>
                            Trip ID:
                        </strong>

                        <%= currentPlan.getId() %>

                    </p>


                    <p>

                        Created:

                        <%= currentPlan.getCreatedAt() %>

                    </p>

                </div>


                <div>

                    <a
                        class="plan-button"
                        href="/travel/plans/<%= currentPlan.getId() %>">

                        View Trip →

                    </a>

                </div>


            </div>


        <%

            } else {

        %>


            <div class="empty">

                <h3>
                    No current trip
                </h3>

                <p>
                    Start planning your next journey.
                </p>


                <a href="/travel/create">

                    Plan a Trip

                </a>

            </div>


        <%

            }

        %>

    </div>


    <!-- PREVIOUS TRIPS -->

    <div class="section">

        <h2>
            Previous Plans
        </h2>


        <%

            if (previousPlans != null &&
                !previousPlans.isEmpty()) {

                for (TravelPlans plan :
                        previousPlans) {

        %>


            <div class="plan">


                <div class="plan-info">

                    <h3>

                        📍
                        <%= plan.getDestination() %>

                    </h3>


                    <p>

                        <strong>
                            Trip ID:
                        </strong>

                        <%= plan.getId() %>

                    </p>


                    <p>

                        Created:

                        <%= plan.getCreatedAt() %>

                    </p>

                </div>


                <div>

                    <a
                        class="plan-button"
                        href="/travel/plans/<%= plan.getId() %>">

                        View Trip →

                    </a>

                </div>


            </div>


        <%

                }

            } else {

        %>


            <div class="empty">

                No previous trips found.

            </div>


        <%

            }

        %>

    </div>


</div>


</body>

</html>