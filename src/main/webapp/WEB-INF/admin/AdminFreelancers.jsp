<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.demo.model.Admin" %>
<%@ page import="com.demo.model.Freelancer" %>

<%
    Admin admin = (Admin) session.getAttribute("admin");
    String role = (String) session.getAttribute("role");

    if (admin == null || !"ADMIN".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/Login.jsp");
        return;
    }

    List<Freelancer> freelancers =
        (List<Freelancer>) request.getAttribute("freelancers");

    if (freelancers == null) {
        freelancers = new java.util.ArrayList<>();
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Freelancers | FreelancerHub</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #f3f6fc;
    color: #172554;
}

header {
    background: #0b1f44;
    color: white;
    padding: 20px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

header h2 {
    letter-spacing: 1px;
}

header a {
    color: white;
    text-decoration: none;
    background: #dc3545;
    padding: 10px 18px;
    border-radius: 6px;
}

.container {
    width: 94%;
    margin: 35px auto;
}

.top-section {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
    flex-wrap: wrap;
    gap: 15px;
}

.top-section h2 {
    color: #0b1f44;
}

.search-box {
    padding: 11px 15px;
    width: 280px;
    border: 1px solid #cbd5e1;
    border-radius: 7px;
    outline: none;
}

.table-container {
    background: white;
    padding: 20px;
    border-radius: 12px;
    overflow-x: auto;
    box-shadow: 0 5px 20px rgba(0,0,0,0.07);
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 850px;
}

th {
    background: #0b1f44;
    color: white;
    padding: 15px;
    text-align: left;
}

td {
    padding: 14px;
    border-bottom: 1px solid #e2e8f0;
}

tr:hover {
    background: #f1f5f9;
}

.empty {
    text-align: center;
    padding: 30px;
    color: #64748b;
}

.back-btn {
    display: inline-block;
    margin-top: 22px;
    background: #0b1f44;
    color: white;
    padding: 11px 20px;
    text-decoration: none;
    border-radius: 6px;
}

@media(max-width: 600px) {
    header {
        padding: 18px;
    }

    .container {
        width: 96%;
    }

    .search-box {
        width: 100%;
    }
}
</style>
</head>

<body>

<header>
    <h2>FreelancerHub Admin</h2>

    <a href="<%= request.getContextPath() %>/admin/logout">
        Logout
    </a>
</header>

<div class="container">

    <div class="top-section">
        <h2>Manage Freelancers</h2>

        <input type="text"
               id="searchInput"
               class="search-box"
               placeholder="Search freelancers...">
    </div>

    <div class="table-container">

        <table id="freelancerTable">

            <thead>
                <tr>
                    <th>ID</th>
                    <th>Full Name</th>
                    <th>Email</th>
                    <th>Professional Title</th>
                    <th>Skills</th>
                    <th>Experience</th>
                    <th>Hourly Rate</th>
                    <th>Account Status</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>

            <% if (freelancers.isEmpty()) { %>

                <tr>
                    <td colspan="9" class="empty">
                        No freelancers registered yet.
                    </td>
                </tr>

            <% } else {
                for (Freelancer f : freelancers) {
            %>

                <tr>
                    <td><%= f.getId() %></td>
                    <td><%= f.getFullName() %></td>
                    <td><%= f.getEmail() %></td>
                    <td><%= f.getTitle() %></td>
                    <td><%= f.getSkills() %></td>
                    <td><%= f.getExperienceYears() %> Years</td>
                    <td>₹<%= f.getHourlyRate() %></td>
                    <td>
                       <%= f.getAccountStatus() %>
                    </td>

                    <td>
                         <a href="<%= request.getContextPath() %>/admin/updateFreelancer?id=<%= f.getId() %>"
                            style="background:#0b1f44;
                                   color:white;
             					  padding:8px 14px;
             					  text-decoration:none;
             					  border-radius:5px;">
       					    Edit
                         </a>
                  </td>
                </tr>

            <%  }
               } %>

            </tbody>
        </table>

    </div>

    <a class="back-btn"
       href="<%= request.getContextPath() %>/admin/dashboard">
        Back to Dashboard
    </a>

</div>

<script>
document.getElementById("searchInput").addEventListener("keyup", function() {

    let searchValue = this.value.toLowerCase();

    let rows = document.querySelectorAll(
        "#freelancerTable tbody tr"
    );

    rows.forEach(function(row) {
        row.style.display =
            row.innerText.toLowerCase().includes(searchValue)
            ? ""
            : "none";
    });

});
</script>

</body>
</html>
    