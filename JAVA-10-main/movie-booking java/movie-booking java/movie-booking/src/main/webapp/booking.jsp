<%@ page import="java.util.*, com.moviebooking.utils.SeatXMLReader" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String movieName = request.getParameter("movie");
    Map<String, Map<String, Map<String, Map<String, String>>>> seatData = SeatXMLReader.getSeatData();

    if (movieName == null || seatData == null || !seatData.containsKey(movieName)) {
%>
        <h1 style="color:red; text-align:center;">❌ Seat data not found for this movie!</h1>
        <p style="text-align:center;">
            <a href="movies.jsp">Back to Movies</a>
        </p>
<%
        return;
    }

    Map<String, Map<String, Map<String, String>>> movieShows = seatData.get(movieName);
    String selectedShow = request.getParameter("show");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title><%= movieName %> - Book Seats</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            background: #0c0c0c;
            color: white;
            text-align: center;
        }
        .movie-header {
            background: linear-gradient(to bottom, rgba(0,0,0,0.8), rgba(0,0,0,0.9));
            padding: 30px 20px;
        }
        .poster {
            width: 300px;
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(0,0,0,0.8);
        }
        .trailer-container {
            margin-top: 25px;
        }
        iframe {
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(255,255,255,0.2);
        }
        h1 {
            font-size: 2.5em;
            margin-top: 10px;
        }
        h2 {
            margin-top: 20px;
            font-size: 1.5em;
        }
        .showtime-btn {
            padding: 12px 25px;
            margin: 10px;
            background: #007bff;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            transition: 0.3s;
        }
        .showtime-btn:hover {
            background: #00aaff;
            transform: scale(1.1);
        }
        .seat-container {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            margin-top: 20px;
        }
        .seat-type {
            width: 80%;
            margin: 15px auto;
            background: rgba(255, 255, 255, 0.08);
            padding: 10px;
            border-radius: 8px;
            box-shadow: 0 0 8px rgba(255,255,255,0.1);
        }
        .seat-row {
            display: flex;
            justify-content: center;
            margin: 5px 0;
        }
        .seat {
            width: 28px;
            height: 28px;
            margin: 3px;
            border-radius: 5px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 11px;
            cursor: pointer;
        }
        .available { background: #4CAF50; color: white; }
        .booked { background: #E74C3C; color: white; cursor: not-allowed; }
        .blocked { background: gray; color: white; cursor: not-allowed; }
        .selected { background: #ff9800 !important; color: white; }
        .proceed-btn {
            margin-top: 25px;
            padding: 12px 25px;
            background: #28a745;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }
        .proceed-btn:hover {
            background: #34d058;
            transform: scale(1.05);
        }
    </style>
    <script>
        function selectSeat(seatDiv) {
            if (seatDiv.classList.contains('available')) {
                seatDiv.classList.toggle('selected');
            }
        }
    </script>
</head>
<body>

<!-- Movie Header Section -->
<div class="movie-header">
    <img src="https://m.media-amazon.com/images/I/51v5ZpFyaFL._AC_UF894,1000_QL80_.jpg" alt="<%= movieName %> Poster" class="poster">
    <h1>🎬 Book Seats for <%= movieName %></h1>

    <div class="trailer-container">
        <iframe width="560" height="315"
            src="https://www.youtube.com/embed/YoHD9XEInc0"
            title="Inception Trailer"
            frameborder="0"
            allowfullscreen>
        </iframe>
    </div>
</div>

<!-- Show Time Section -->
<% if (selectedShow == null) { %>
    <h2>Select Show Time</h2>
    <form method="get">
        <input type="hidden" name="movie" value="<%= movieName %>">
        <% for (String show : movieShows.keySet()) { %>
            <button class="showtime-btn" name="show" value="<%= show %>"><%= show %></button>
        <% } %>
    </form>

<% } else { %>
    <h2>Show Time: <%= selectedShow %></h2>
    <form action="confirm.jsp" method="post">
        <input type="hidden" name="movie" value="<%= movieName %>">
        <input type="hidden" name="show" value="<%= selectedShow %>">

        <% Map<String, Map<String, String>> seatTypes = movieShows.get(selectedShow);
            for (String type : seatTypes.keySet()) { %>

            <div class="seat-type">
                <h3><%= type %> Seats</h3>
                <% Map<String, String> seats = seatTypes.get(type);
                    char currentRow = 'X';
                    for (String seatId : seats.keySet()) {
                        char row = seatId.charAt(0);

                        if (row != currentRow) {
                            if (currentRow != 'X') { %></div><% }
                            currentRow = row;
                %>
                        <div class="seat-row">
                <% }
                        String status = seats.get(seatId);
                %>
                        <div class="seat <%= status %>" onclick="selectSeat(this)">
                            <%= seatId %>
                        </div>
                <% } %>
                </div>
            </div>
        <% } %>

        <button type="submit" class="proceed-btn">Proceed</button>
    </form>
<% } %>

</body>
</html>
