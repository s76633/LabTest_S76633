// File: src/main/java/com/drivesmart/controller/ScheduleServlet.java
package com.drivesmart.controller;

import com.drivesmart.dao.SessionDAO;
import com.drivesmart.model.SessionBean;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ScheduleServlet", urlPatterns = {"/ScheduleServlet"})
public class ScheduleServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        SessionDAO dao = new SessionDAO();
        List<SessionBean> sessionList = dao.getAllSessions();

        request.setAttribute("sessionList", sessionList);

        RequestDispatcher dispatcher = request.getRequestDispatcher("/schedule.jsp");
        dispatcher.forward(request, response);
    }
}