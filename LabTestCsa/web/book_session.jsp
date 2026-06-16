<!-- File: src/main/webapp/book_session.jsp -->
<%@ include file="header.html" %>
<div class="container">
    <div class="nav">
        <a href="index.jsp">Home</a>
        <a href="book_session.jsp">Book Session</a>
        <a href="ScheduleServlet">View Schedule</a>
    </div>

    <h2>Book a New Driving Session</h2>

    <form action="BookSessionServlet" method="POST" style="max-width: 500px; margin: 20px 0;">
        <div style="margin-bottom: 15px;">
            <label for="studentname" style="display: block; margin-bottom: 5px; font-weight: 600;">Student Name:</label>
            <input type="text" id="studentname" name="studentname" required style="width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px;">
        </div>

        <div style="margin-bottom: 15px;">
            <label for="branchlocation" style="display: block; margin-bottom: 5px; font-weight: 600;">Branch Location:</label>
            <select id="branchlocation" name="branchlocation" required style="width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px;">
                <option value="">Select a branch</option>
                <option value="Kuala Lumpur">Kuala Lumpur</option>
                <option value="Penang">Penang</option>
                <option value="Johor">Johor</option>
                <option value="Selangor">Selangor</option>
            </select>
        </div>

        <div style="margin-bottom: 15px;">
            <label for="lessontype" style="display: block; margin-bottom: 5px; font-weight: 600;">Lesson Type:</label>
            <select id="lessontype" name="lessontype" required style="width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px;">
                <option value="">Select lesson type</option>
                <option value="Manual Car">Manual Car</option>
                <option value="Automatic Car">Automatic Car</option>
                <option value="Motorcycle">Motorcycle</option>
            </select>
        </div>

        <button type="submit" style="background-color: #3498db; color: white; padding: 10px 24px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px;">
            Book Session
        </button>
    </form>
</div>
<%@ include file="footer.jsp" %>