<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.profile.model.ProfileBean"%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Student Profile</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <nav>
            <a href="index.html">+ Add New Profile</a>
            <a href="ProfileServlet">View All Profiles</a>
        </nav>
        <h2>Edit Student Profile</h2>
        <%
            ProfileBean profile = (ProfileBean) request.getAttribute("profile");
            if (profile != null) {
        %>
        <form action="ProfileServlet" method="POST">
            <!-- Hidden field tells doPost() to execute UPDATE instead of INSERT -->
            <input type="hidden" name="action" value="update">

            <label>Student ID (Cannot be changed):</label>
            <input type="text" name="studentID" value="<%= profile.getStudentID() %>" readonly style="background:#eee;">

            <label>Full Name:</label>
            <input type="text" name="name" value="<%= profile.getName() %>" required>

            <label>Programme:</label>
            <input type="text" name="programme" value="<%= profile.getProgramme() %>" required>

            <label>Email:</label>
            <input type="email" name="email" value="<%= profile.getEmail() %>" required>

            <label>Hobbies:</label>
            <input type="text" name="hobbies" value="<%= profile.getHobbies() != null ? profile.getHobbies() : "" %>">

            <label>Self Introduction:</label>
            <textarea name="introduction" rows="4"><%= profile.getIntroduction() != null ? profile.getIntroduction() : "" %></textarea>

            <button type="submit">Update Profile</button>
            <a href="ProfileServlet" class="btn" style="background:#7f8c8d; margin-left:8px;">Cancel</a>
        </form>
        <% } else { %>
            <p>Profile not found.</p>
        <% } %>
    </div>
</body>
</html>