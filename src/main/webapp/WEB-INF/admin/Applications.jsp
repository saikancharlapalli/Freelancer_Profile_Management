
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="com.demo.model.Application" %>

<%
    if (session.getAttribute("admin") == null
        || !"ADMIN".equals(session.getAttribute("role"))) {

        response.sendRedirect(
            request.getContextPath() + "/Login.jsp"
        );
        return;
    }

    List<Application> applications =
        (List<Application>) request.getAttribute("applications");

    String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Applications Management</title>

<style>

body {
    font-family: Arial, sans-serif;
    background: #f4f6fa;
    margin: 0;
    padding: 30px;
}

.container {
    max-width: 1200px;
    margin: auto;
    background: white;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.1);
}

h2 {
    color: #172554;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

th, td {
    padding: 13px;
    text-align: left;
    border-bottom: 1px solid #ddd;
}

th {
    background: #172554;
    color: white;
}

select {
    padding: 8px;
    border-radius: 5px;
}

button {
    background: #172554;
    color: white;
    padding: 9px 13px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

button:hover {
    background: #2563eb;
}

.message {
    padding: 12px;
    margin: 15px 0;
    border-radius: 5px;
}

</style>

</head>

<body>

<div class="container">

    <h2>Freelancer Applications</h2>

    <p>View freelancer applications and update their status.</p>

    <% if ("success".equals(msg)) { %>

        <div class="message" style="background:#dcfce7;">
            Application status updated successfully!
        </div>

    <% } else if ("failed".equals(msg)) { %>

        <div class="message" style="background:#fee2e2;">
            Unable to update application status.
        </div>

    <% } else if ("invalid".equals(msg)) { %>

        <div class="message" style="background:#fef3c7;">
            Invalid application details or status.
        </div>

    <% } %>

    <table>

        <tr>
            <th>Application ID</th>
            <th>Freelancer</th>
            <th>Email</th>
            <th>Job Title</th>
            <th>Applied Date</th>
            <th>Status</th>
            <th>Update Status</th>
        </tr>

        <% if (applications != null && !applications.isEmpty()) {

            for (Application app : applications) {
        %>

        <tr>

            <td><%= app.getApplicationId() %></td>

            <td><%= app.getFreelancerName() %></td>

            <td><%= app.getFreelancerEmail() %></td>

            <td><%= app.getJobTitle() %></td>

            <td><%= app.getApplicationDate() %></td>

            <td><%= app.getStatus() %></td>

            <td>

                <form action="<%= request.getContextPath() %>/admin/applications"
                      method="post">

                    <input type="hidden"
                           name="applicationId"
                           value="<%= app.getApplicationId() %>">

                    <select name="status" required>

                        <option value="PENDING"
                            <%= "PENDING".equals(app.getStatus()) ? "selected" : "" %>>
                            Pending
                        </option>

                        <option value="ACCEPTED"
                            <%= "ACCEPTED".equals(app.getStatus()) ? "selected" : "" %>>
                            Accepted
                        </option>

                        <option value="REJECTED"
                            <%= "REJECTED".equals(app.getStatus()) ? "selected" : "" %>>
                            Rejected
                        </option>

                    </select>

                    <button type="submit">
                        Update
                    </button>

                </form>

            </td>

        </tr>

        <% }
        } else { %>

        <tr>
            <td colspan="7">No applications found.</td>
        </tr>

        <% } %>

    </table>

    <br>

    <a href="<%= request.getContextPath() %>/admin/dashboard">
        Back to Admin Dashboard
    </a>

</div>

</body>
</html>
