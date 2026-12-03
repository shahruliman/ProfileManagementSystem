<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.profile.model.ProfileBean"%>
<!DOCTYPE html>
<html>
<head>
    <title>All Student Profiles</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <nav>
            <a href="index.html">+ Add New Profile</a>
            <a href="ProfileServlet">View All Profiles</a>
        </nav>
        <h2>Student Profiles Directory</h2>

        <%
            String keyword = request.getParameter("keyword");
            if (keyword == null) {
                keyword = "";
            }
        %>

        <!-- Option A: Search Form -->
        <form action="ProfileServlet" method="GET" class="search-bar">
            <input type="text" name="keyword" placeholder="Search by Student ID or Name..." value="<%= keyword %>">
            <button type="submit">Search</button>
            <% if (!keyword.trim().isEmpty()) { %>
                <a href="ProfileServlet" class="btn" style="margin-top:0; background:#7f8c8d;">Reset</a>
            <% } %>
        </form>

        <table>
            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Programme</th>
                    <th>Email</th>
                    <th>Hobbies</th>
                    <th>Introduction</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<ProfileBean> profileList = (List<ProfileBean>) request.getAttribute("profileList");
                    if (profileList != null && !profileList.isEmpty()) {
                        for (ProfileBean p : profileList) {
                %>
                    <tr>
                        <td><%= p.getStudentID() %></td>
                        <td><%= p.getName() %></td>
                        <td><%= p.getProgramme() %></td>
                        <td><%= p.getEmail() %></td>
                        <td><%= p.getHobbies() %></td>
                        <td><%= p.getIntroduction() %></td>
                        <td>
                            <!-- Option B: Edit Link -->
                            <a href="ProfileServlet?action=edit&studentID=<%= p.getStudentID() %>" 
                               class="btn" style="margin-top:0; padding:6px 12px; background:#f39c12;">Edit</a>
                        </td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr>
                        <td colspan="7" style="text-align:center;">
                            No matching profiles found<%= !keyword.trim().isEmpty() ? " for \"" + keyword + "\"" : "" %>.
                        </td>
                    </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>