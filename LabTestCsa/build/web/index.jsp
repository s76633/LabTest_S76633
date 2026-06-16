<!-- File: src/main/webapp/index.jsp -->
<%@ include file="header.html" %>
<div class="container">
    <div class="nav">
        <a href="index.jsp">Home</a>
        <a href="book_session.jsp">Book Session</a>
        <a href="ScheduleServlet">View Schedule</a>
    </div>

    <div style="text-align: center; padding: 40px 0;">
        <h2>Welcome to DriveSmart Integrated Academy</h2>
        <p style="font-size: 18px; color: #555;">
            Your centralized driving school management platform. <br>
            Book sessions and view schedules across all branches.
        </p>
        <div style="margin-top: 30px;">
            <a href="book_session.jsp" style="background-color: #3498db; color: white; padding: 12px 24px; text-decoration: none; border-radius: 5px; margin: 0 10px;">Book a Session</a>
            <a href="ScheduleServlet" style="background-color: #2ecc71; color: white; padding: 12px 24px; text-decoration: none; border-radius: 5px; margin: 0 10px;">View Schedule</a>
        </div>
    </div>
</div>
<%@ include file="footer.jsp" %>