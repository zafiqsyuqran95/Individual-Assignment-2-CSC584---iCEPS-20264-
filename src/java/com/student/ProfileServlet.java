/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.student;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet 
{

    private static final String DB_URL = "jdbc:derby://localhost:1527/student_profiles";
    private static final String DB_USER = "app";
    private static final String DB_PASS = "app";

    private Connection getConnection() throws Exception 
    {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException 
    {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        ProfileBean profile = new ProfileBean();
        profile.setName(request.getParameter("name"));
        profile.setStudentId(request.getParameter("studentId"));
        profile.setProgram(request.getParameter("program"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("introduction"));

        if ("update".equals(action)) 
        {
            profile.setId(Integer.parseInt(request.getParameter("id")));
            String updateSql = "UPDATE profiles SET name = ?, studentId = ?, program = ?, email = ?, hobbies = ?, introduction = ? WHERE id = ?";

            try (Connection conn = getConnection();
                 PreparedStatement ps = conn.prepareStatement(updateSql)) 
            {

                ps.setString(1, profile.getName());
                ps.setString(2, profile.getStudentId());
                ps.setString(3, profile.getProgram());
                ps.setString(4, profile.getEmail());
                ps.setString(5, profile.getHobbies());
                ps.setString(6, profile.getIntroduction());
                ps.setInt(7, profile.getId());
                ps.executeUpdate();

            } catch (Exception e) 
            {
                throw new ServletException("Database update error: " + e.getMessage(), e);
            }

            response.sendRedirect("ProfileServlet");
            return;
        }

        String insertSql = "INSERT INTO profiles (name, studentId, program, email, hobbies, introduction) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(insertSql)) 
        {

            ps.setString(1, profile.getName());
            ps.setString(2, profile.getStudentId());
            ps.setString(3, profile.getProgram());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());
            ps.executeUpdate();

        } catch (Exception e) 
        {
            throw new ServletException("Database insert error: " + e.getMessage(), e);
        }

        request.setAttribute("profile", profile);
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException 
    {
        String action = request.getParameter("action");
        String keyword = request.getParameter("keyword");

        try (Connection conn = getConnection()) 
        {
            if ("delete".equals(action)) 
            {
                int id = Integer.parseInt(request.getParameter("id"));
                try (PreparedStatement ps = conn.prepareStatement("DELETE FROM profiles WHERE id = ?")) 
                {
                    ps.setInt(1, id);
                    ps.executeUpdate();
                }
                response.sendRedirect("ProfileServlet");
                return;
            }

            if ("edit".equals(action)) 
            {
                int id = Integer.parseInt(request.getParameter("id"));
                try (PreparedStatement ps = conn.prepareStatement("SELECT * FROM profiles WHERE id = ?")) {
                    ps.setInt(1, id);
                    try (ResultSet rs = ps.executeQuery()) 
                    {
                        if (rs.next()) 
                        {
                            ProfileBean p = new ProfileBean();
                            p.setId(rs.getInt("id"));
                            p.setName(rs.getString("name"));
                            p.setStudentId(rs.getString("studentId"));
                            p.setProgram(rs.getString("program"));
                            p.setEmail(rs.getString("email"));
                            p.setHobbies(rs.getString("hobbies"));
                            p.setIntroduction(rs.getString("introduction"));

                            request.setAttribute("profile", p);
                            request.getRequestDispatcher("/editProfile.jsp").forward(request, response);
                            return;
                        }
                    }
                }
            }

            List<ProfileBean> profileList = new ArrayList<>();
            PreparedStatement ps;

            if (keyword != null && !keyword.trim().isEmpty()) 
            {
                ps = conn.prepareStatement(
                    "SELECT * FROM profiles WHERE LOWER(name) LIKE ? OR LOWER(studentId) LIKE ? ORDER BY id DESC"
                );
                String searchPattern = "%" + keyword.trim().toLowerCase() + "%";
                ps.setString(1, searchPattern);
                ps.setString(2, searchPattern);
            } else 
            {
                ps = conn.prepareStatement("SELECT * FROM profiles ORDER BY id DESC");
            }

            try (ResultSet rs = ps.executeQuery()) 
            {
                while (rs.next()) 
                {
                    ProfileBean p = new ProfileBean();
                    p.setId(rs.getInt("id"));
                    p.setName(rs.getString("name"));
                    p.setStudentId(rs.getString("studentId"));
                    p.setProgram(rs.getString("program"));
                    p.setEmail(rs.getString("email"));
                    p.setHobbies(rs.getString("hobbies"));
                    p.setIntroduction(rs.getString("introduction"));
                    profileList.add(p);
                }
            }
            ps.close();

            request.setAttribute("profileList", profileList);
            request.setAttribute("keyword", keyword);
            request.getRequestDispatcher("/viewProfiles.jsp").forward(request, response);

        } catch (Exception e) 
        {
            throw new ServletException("Database query error: " + e.getMessage(), e);
        }
    }
}
