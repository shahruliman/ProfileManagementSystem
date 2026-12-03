package com.profile.controller;

import com.profile.model.ProfileBean;
import com.profile.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    // Handles HTTP POST: Insert new profile OR Update existing profile (Option B)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");

        // Populate ProfileBean (Model) from submitted form fields
        ProfileBean profile = new ProfileBean();
        profile.setStudentID(request.getParameter("studentID"));
        profile.setName(request.getParameter("name"));
        profile.setProgramme(request.getParameter("programme"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("introduction"));

        try (Connection conn = DBConnection.getConnection()) {
            
            if ("update".equals(action)) {
                // Option B: Execute SQL UPDATE using studentID primary key
                String updateSql = "UPDATE Profile SET name = ?, programme = ?, email = ?, hobbies = ?, introduction = ? WHERE studentID = ?";
                try (PreparedStatement ps = conn.prepareStatement(updateSql)) {
                    ps.setString(1, profile.getName());
                    ps.setString(2, profile.getProgramme());
                    ps.setString(3, profile.getEmail());
                    ps.setString(4, profile.getHobbies());
                    ps.setString(5, profile.getIntroduction());
                    ps.setString(6, profile.getStudentID());
                    ps.executeUpdate();
                }
                request.setAttribute("message", "Profile Successfully Updated!");
            } else {
                // Default: Execute SQL INSERT for a new profile
                String insertSql = "INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction) VALUES (?, ?, ?, ?, ?, ?)";
                try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
                    ps.setString(1, profile.getStudentID());
                    ps.setString(2, profile.getName());
                    ps.setString(3, profile.getProgramme());
                    ps.setString(4, profile.getEmail());
                    ps.setString(5, profile.getHobbies());
                    ps.setString(6, profile.getIntroduction());
                    ps.executeUpdate();
                }
                request.setAttribute("message", "Profile Successfully Saved!");
            }

            // Forward updated/saved JavaBean to profile.jsp
            request.setAttribute("profile", profile);
            request.getRequestDispatcher("profile.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Database error while saving/updating profile: " + e.getMessage(), e);
        }
    }

    // Handles HTTP GET: Load single profile for Edit (Option B) OR Search/List all profiles (Option A)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");

        try (Connection conn = DBConnection.getConnection()) {
            
            // Option B: Fetch single profile by studentID and forward to editProfile.jsp
            if ("edit".equals(action)) {
                String studentID = request.getParameter("studentID");
                String sql = "SELECT * FROM Profile WHERE studentID = ?";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, studentID);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            ProfileBean p = new ProfileBean();
                            p.setStudentID(rs.getString("studentID"));
                            p.setName(rs.getString("name"));
                            p.setProgramme(rs.getString("programme"));
                            p.setEmail(rs.getString("email"));
                            p.setHobbies(rs.getString("hobbies"));
                            p.setIntroduction(rs.getString("introduction"));
                            
                            request.setAttribute("profile", p);
                            request.getRequestDispatcher("editProfile.jsp").forward(request, response);
                            return; // Stop further execution after forwarding
                        }
                    }
                }
            }

            // Option A: Search by Student ID/Name OR Fetch All Profiles
            String keyword = request.getParameter("keyword");
            List<ProfileBean> profileList = new ArrayList<>();
            String selectSql;
            PreparedStatement ps;

            if (keyword != null && !keyword.trim().isEmpty()) {
                selectSql = "SELECT * FROM Profile WHERE LOWER(studentID) LIKE ? OR LOWER(name) LIKE ?";
                ps = conn.prepareStatement(selectSql);
                String pattern = "%" + keyword.trim().toLowerCase() + "%";
                ps.setString(1, pattern);
                ps.setString(2, pattern);
            } else {
                selectSql = "SELECT * FROM Profile";
                ps = conn.prepareStatement(selectSql);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ProfileBean p = new ProfileBean();
                    p.setStudentID(rs.getString("studentID"));
                    p.setName(rs.getString("name"));
                    p.setProgramme(rs.getString("programme"));
                    p.setEmail(rs.getString("email"));
                    p.setHobbies(rs.getString("hobbies"));
                    p.setIntroduction(rs.getString("introduction"));
                    profileList.add(p);
                }
            }
            ps.close();

            request.setAttribute("profileList", profileList);
            request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Error processing profile request", e);
        }
    }
}