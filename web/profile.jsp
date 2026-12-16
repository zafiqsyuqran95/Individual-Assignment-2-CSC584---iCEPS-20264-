<%-- 
    Document   : profile.jsp
    Created on : Nov 12, 2026, 3:36:32 PM
    Author     : zafiq
--%>

<%@page import="com.student.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    ProfileBean profile = (ProfileBean) request.getAttribute("profile");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Result</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <div class="card result-card">
            <h1>Profile Saved Successfully</h1>
            <p>Here is the information saved to the database:</p>

            <div class="profile-item">
                <span class="label">Name: </span>
                <span class="value"><%= profile.getName() %></span>
            </div>
            <div class="profile-item">
                <span class="label">Student ID: </span>
                <span class="value"><%= profile.getStudentId() %></span>
            </div>
            <div class="profile-item">
                <span class="label">Program: </span>
                <span class="value"><%= profile.getProgram() %></span>
            </div>
            <div class="profile-item">
                <span class="label">Email: </span>
                <span class="value"><%= profile.getEmail() %></span>
            </div>
            <div class="profile-item">
                <span class="label">Hobbies: </span>
                <span class="value"><%= profile.getHobbies() %></span>
            </div>
            <div class="profile-item">
                <span class="label">Self-Introduction: </span>
                <span class="value"><%= profile.getIntroduction() %></span>
            </div>

            <a href="ProfileServlet" class="back-button">View All Profiles</a>
            <a href="index.html" class="back-button">Back to Home</a>
        </div>
    </div>
</body>
</html>
