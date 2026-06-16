// File: src/main/java/com/drivesmart/dao/SessionDAO.java
package com.drivesmart.dao;

import com.drivesmart.model.SessionBean;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SessionDAO {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/drivesmartdb";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "";

    // 1. Connection Method
    private Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found.", e);
        }
    }

    // 2. Insert Method
    public boolean bookSession(SessionBean session) {
        String sql = "INSERT INTO TrainingSessions (studentname, branchlocation, lessontype, status) VALUES (?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, session.getStudentName());
            pstmt.setString(2, session.getBranchLocation());
            pstmt.setString(3, session.getLessonType());
            pstmt.setString(4, session.getStatus());
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 3. Retrieve Method
    public List<SessionBean> getAllSessions() {
        List<SessionBean> sessions = new ArrayList<>();
        String sql = "SELECT * FROM TrainingSessions ORDER BY branchlocation ASC";
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                SessionBean session = new SessionBean();
                session.setSessionId(rs.getInt("sessionid"));
                session.setStudentName(rs.getString("studentname"));
                session.setBranchLocation(rs.getString("branchlocation"));
                session.setLessonType(rs.getString("lessontype"));
                session.setStatus(rs.getString("status"));
                sessions.add(session);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return sessions;
    }
}