<%-- 
    Document   : viewProfiles
    Created on : Dec 16, 2026, 3:41:25 PM
    Author     : zafiq
--%>

<%@page import="java.util.List"%>
<%@page import="com.student.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Student Profiles</title>
    <link rel="stylesheet" href="style.css">
    <style>
        .wide-container { width: 100%; max-width: 950px; }
        .search-bar { display: flex; gap: 10px; margin-bottom: 20px; }
        .search-bar input { margin-top: 0; }
        .search-bar button { width: auto; margin-top: 0; padding: 10px 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; background: white; border-radius: 8px; overflow: hidden; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; font-size: 14px; }
        th { background-color: #667eea; color: white; }
        tr:hover { background-color: #f5f7ff; }
        .edit-btn { color: #667eea; font-weight: bold; text-decoration: none; margin-right: 10px; }
        .edit-btn:hover { text-decoration: underline; }
        .delete-btn { color: #e53e3e; font-weight: bold; text-decoration: none; }
        .delete-btn:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="wide-container">
        <div class="card">
            <h1>Student Profiles Directory</h1>
            <p>Search, view, or manage registered student profiles</p>

            <form action="ProfileServlet" method="GET" class="search-bar">
                <input type="text" name="keyword" placeholder="Search by Name or Student ID..." 
                       value="<%= request.getAttribute("keyword") != null ? request.getAttribute("keyword") : "" %>">
                <button type="submit">Search</button>
                <% if (request.getAttribute("keyword") != null && !((String)request.getAttribute("keyword")).isEmpty()) 
                { %>
                    <a href="ProfileServlet" class="back-button" style="margin-top: 10px;">Reset</a>
                <% } %>
            </form>

            <table>
                <thead>
                    <tr>
                        <th>Student ID</th>
                        <th>Name</th>
                        <th>Program</th>
                        <th>Email</th>
                        <th>Hobbies</th>
                        <th>Introduction</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<ProfileBean> profiles = (List<ProfileBean>) request.getAttribute("profileList");
                        if (profiles != null && !profiles.isEmpty()) {
                            for (ProfileBean p : profiles) {
                    %>
                    <tr>
                        <td><%= p.getStudentId() %></td>
                        <td><%= p.getName() %></td>
                        <td><%= p.getProgram() %></td>
                        <td><%= p.getEmail() %></td>
                        <td><%= p.getHobbies() != null ? p.getHobbies() : "-" %></td>
                        <td><%= p.getIntroduction() != null ? p.getIntroduction() : "-" %></td>
                        <td>
                            <a href="ProfileServlet?action=edit&id=<%= p.getId() %>" class="edit-btn">Edit</a>
                            <a href="ProfileServlet?action=delete&id=<%= p.getId() %>" 
                               class="delete-btn"
                               onclick="return confirm('Delete profile for <%= p.getName() %>?');">Delete</a>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="7" style="text-align: center; color: #666;">No profiles found.</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>

            <a href="index.html" class="back-button">+ Add New Profile</a>
        </div>
    </div>
</body>
</html>


