<%@ page import="java.util.*, com.moviebooking.utils.SeatXMLReader" %>
<%
    String movieName = request.getParameter("movie");
    if (movieName != null) movieName = movieName.trim();

    Map<String, Map<String, Map<String, Map<String, String>>>> seatData = SeatXMLReader.getSeatData();

    // DEBUG PRINT - REMOVE AFTER TESTING
    out.println("<pre style='color:black;background:yellow;padding:10px;'>DEBUG movieName='" + movieName + "'\nKeys: " + seatData.keySet() + "</pre>");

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
<html>
<head>
    <title>Book Seats - <%= movieName %></title>
    <style>
        body { font-family: Arial; background:#f3f3f3; text-align:center; }
        h1 { margin-top:20px; }
        .showtime-btn { padding:10px 20px; margin:5px; background:#007bff; color:white; border:none; border-radius:5px; cursor:pointer; }
        .showtime-btn:hover { background:#0056b3; }

        .seat-container { display:flex; justify-content:center; margin-top:20px; flex-wrap:wrap; }
        .seat-type { width:80%; margin:15px auto; background:white; padding:10px; border-radius:8px; box-shadow:0 0 8px rgba(0,0,0,0.2); }
        .seat-row { display:flex; justify-content:center; margin:5px 0; }
        .seat { 
            width:28px; height:28px; margin:3px; border-radius:5px; 
            display:flex; justify-content:center; align-items:center; 
            font-size:11px; cursor:pointer; 
        }
        .available { background:#4CAF50; color:white; }
        .booked { background:#E74C3C; color:white; cursor:not-allowed; }
        .blocked { background:gray; color:white; cursor:not-allowed; }
        .selected { background:#ff9800 !important; color:white; }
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

<h1>🎟 Book Seats for <%= movieName %></h1>

<!-- Show Time Selection -->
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
        <br><br>
        <button type="submit" style="padding:10px 25px; background:#28a745; color:white; border:none; border-radius:5px; font-size:16px;">Proceed</button>
    </form>
<% } %>

</body>
</html>
