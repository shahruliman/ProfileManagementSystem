<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.profile.model.ProfileBean"%>
<!DOCTYPE html>
<html>
<head>
    <title>Profile Details</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <nav>
            <a href="index.html">Register Another Profile</a>
            <a href="ProfileServlet">View All Profiles</a>
        </nav>
        <%
            String message = (String) request.getAttribute("message");
            if (message == null) message = "Profile Successfully Saved!";
            ProfileBean profile = (ProfileBean) request.getAttribute("profile");
        %>
        <h2><%= message %></h2>
        <% if (profile != null) { %>
        <table>
            <tr><th>Student ID</th><td><%= profile.getStudentID() %></td></tr>
            <tr><th>Name</th><td><%= profile.getName() %></td></tr>
            <tr><th>Programme</th><td><%= profile.getProgramme() %></td></tr>
            <tr><th>Email</th><td><%= profile.getEmail() %></td></tr>
            <tr><th>Hobbies</th><td><%= profile.getHobbies() %></td></tr>
            <tr><th>Introduction</th><td><%= profile.getIntroduction() %></td></tr>
        </table>
        <% } %>
    </div>
</body>
</html>