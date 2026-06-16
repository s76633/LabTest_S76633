// File: src/main/java/com/drivesmart/controller/BookSessionServlet.java
package com.drivesmart.controller;

import com.drivesmart.dao.SessionDAO;
import com.drivesmart.model.SessionBean;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "BookSessionServlet", urlPatterns = {"/BookSessionServlet"})
public class BookSessionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String studentName = request.getParameter("studentname");
        String branchLocation = request.getParameter("branchlocation");
        String lessonType = request.getParameter("lessontype");

        SessionBean session = new SessionBean();
        session.setStudentName(studentName);
        session.setBranchLocation(branchLocation);
        session.setLessonType(lessonType);
        session.setStatus("Booked");

        SessionDAO dao = new SessionDAO();
        boolean success = dao.bookSession(session);

        if (success) {
            System.out.println("Session booked successfully for: " + studentName);
        } else {
            System.out.println("Failed to book session for: " + studentName);
        }

        response.sendRedirect(request.getContextPath() + "/ScheduleServlet");
    }
}