
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="com.demo.model.Freelancer" %>

<%
    if (session.getAttribute("admin") == null
        || !"ADMIN".equals(session.getAttribute("role"))) {

        response.sendRedirect(
            request.getContextPath() + "/Login.jsp"
        );
        return;
    }

    List<Freelancer> freelancers =
        (List<Freelancer>) request.getAttribute("freelancers");

    String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hourly Rate Management</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f6fa;
    margin: 0;
    padding: 30px;
}

.container {
    max-width: 1100px;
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

input {
    padding: 8px;
    width: 100px;
}

button {
    background: #172554;
    color: white;
    padding: 9px 14px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

button:hover {
    background: #2563eb;
}

.message {
    padding: 10px;
    margin: 12px 0;
    border-radius: 5px;
}
</style>

</head>

<body>

<div class="container">

    <h2>Hourly Rate Management</h2>

    <p>Assign and update hourly rates for freelancers.</p>

    <% if ("success".equals(msg)) { %>
        <div class="message" style="background:#dcfce7;">
            Hourly rate updated successfully!
        </div>
    <% } else if ("failed".equals(msg)) { %>
        <div class="message" style="background:#fee2e2;">
            Unable to update hourly rate.
        </div>
    <% } else if ("invalid".equals(msg)) { %>
        <div class="message" style="background:#fef3c7;">
            Please enter a valid hourly rate.
        </div>
    <% } %>

    <table>

        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Current Rate</th>
            <th>Update Rate</th>
        </tr>

        <% if (freelancers != null && !freelancers.isEmpty()) {
            for (Freelancer f : freelancers) {
        %>

        <tr>
            <td><%= f.getId() %></td>

            <td><%= f.getFullName() %></td>

            <td><%= f.getEmail() %></td>

            <td>₹<%= f.getHourlyRate() %></td>

            <td>
                <form action="<%= request.getContextPath() %>/admin/rates"
                      method="post">

                    <input type="hidden"
                           name="id"
                           value="<%= f.getId() %>">

                    <input type="number"
                           name="hourlyRate"
                           min="0.01"
                           step="0.01"
                           required
                           placeholder="Rate">

                    <button type="submit">
                        Update
                    </button>

                </form>
            </td>
        </tr>

        <% }
        } else { %>

        <tr>
            <td colspan="5">No freelancers found.</td>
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
