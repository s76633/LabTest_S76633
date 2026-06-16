<!-- File: src/main/webapp/schedule.jsp -->
<%@ page import="java.util.List" %>
<%@ page import="com.drivesmart.model.SessionBean" %>
<%@ include file="header.html" %>
<div class="container">
    <div class="nav">
        <a href="index.jsp">Home</a>
        <a href="book_session.jsp">Book Session</a>
        <a href="ScheduleServlet">View Schedule</a>
    </div>

    <h2>Centralized Schedule</h2>
    <p style="color: #7f8c8d; margin-bottom: 20px;">All training sessions across all branches</p>

    <%
        List<SessionBean> sessions = (List<SessionBean>) request.getAttribute("sessionList");
        if (sessions != null && !sessions.isEmpty()) {
    %>
    <table style="width: 100%; border-collapse: collapse; background-color: white; box-shadow: 0 1px 3px rgba(0,0,0,0.1);">
        <thead style="background-color: #34495e; color: white;">
            <tr>
                <th style="padding: 12px; text-align: left; border-bottom: 1px solid #ddd;">Session ID</th>
                <th style="padding: 12px; text-align: left; border-bottom: 1px solid #ddd;">Student Name</th>
                <th style="padding: 12px; text-align: left; border-bottom: 1px solid #ddd;">Branch Location</th>
                <th style="padding: 12px; text-align: left; border-bottom: 1px solid #ddd;">Lesson Type</th>
                <th style="padding: 12px; text-align: left; border-bottom: 1px solid #ddd;">Status</th>
            </tr>
        </thead>
        <tbody>
            <%
                for (SessionBean sessionBean : sessions) {
            %>
            <tr>
                <td style="padding: 12px; border-bottom: 1px solid #eee;"><%= sessionBean.getSessionId() %></td>
                <td style="padding: 12px; border-bottom: 1px solid #eee;"><%= sessionBean.getStudentName() %></td>
                <td style="padding: 12px; border-bottom: 1px solid #eee;"><%= sessionBean.getBranchLocation() %></td>
                <td style="padding: 12px; border-bottom: 1px solid #eee;"><%= sessionBean.getLessonType() %></td>
                <td style="padding: 12px; border-bottom: 1px solid #eee;">
                    <span style="background-color: <%= sessionBean.getStatus().equals("Booked") ? "#3498db" : "#2ecc71" %>; color: white; padding: 4px 8px; border-radius: 3px; font-size: 12px;">
                        <%= sessionBean.getStatus() %>
                    </span>
                </td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
    <%
        } else {
    %>
    <div style="padding: 40px; text-align: center; background-color: white; border-radius: 4px; box-shadow: 0 1px 3px rgba(0,0,0,0.1);">
        <p style="color: #7f8c8d;">No training sessions available yet.</p>
        <a href="book_session.jsp" style="display: inline-block; margin-top: 15px; background-color: #3498db; color: white; padding: 10px 20px; text-decoration: none; border-radius: 4px;">Book the First Session</a>
    </div>
    <%
        }
    %>
</div>
<%@ include file="footer.jsp" %>