<%-- 
    Document   : editProfile
    Created on : Dec 16, 2026, 3:55:52 PM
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
    <title>Edit Student Profile</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <div class="card">
            <h1>Edit Profile</h1>
            <p>Update the student details below</p>
            <form action="ProfileServlet" method="POST">
                
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" value="<%= profile.getId() %>">

                <label for="name">Name</label>
                <input type="text" id="name" name="name" value="<%= profile.getName() %>" required>

                <label for="studentId">Student ID</label>
                <input type="text" id="studentId" name="studentId" value="<%= profile.getStudentId() %>" required>

                <label for="program">Program</label>
                <input type="text" id="program" name="program" value="<%= profile.getProgram() %>" required>

                <label for="email">Email</label>
                <input type="email" id="email" name="email" value="<%= profile.getEmail() %>" required>

                <label for="hobbies">Hobbies</label>
                <input type="text" id="hobbies" name="hobbies" value="<%= profile.getHobbies() != null ? profile.getHobbies() : "" %>">

                <label for="introduction">Self-Introduction</label>
                <textarea id="introduction" name="introduction" rows="5"><%= profile.getIntroduction() != null ? profile.getIntroduction() : "" %></textarea>

                <button type="submit">Update Profile</button>
            </form>
            <a href="ProfileServlet" class="back-button">Cancel & Back to Directory</a>
        </div>
    </div>
</body>
</html>
