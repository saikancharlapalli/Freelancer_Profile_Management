<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.demo.model.Admin" %>
<%@ page import="com.demo.model.Freelancer" %>

<%
    Admin admin = (Admin) session.getAttribute("admin");
    String role = (String) session.getAttribute("role");

    if (admin == null || !"ADMIN".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/Login.jsp");
        return;
    }
    
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    

    Freelancer freelancer =
        (Freelancer) request.getAttribute("freelancer");

    if (freelancer == null) {
        response.sendRedirect(
            request.getContextPath() + "/admin/freelancers");
        return;
    }

    String status = (String) request.getAttribute("accountStatus");

    if (status == null) {
        status = "ACTIVE";
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Freelancer | FreelancerHub</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #f3f6fb;
    color: #1e293b;
}

.header {
    background: #102a56;
    color: white;
    padding: 22px 8%;
}

.container {
    max-width: 600px;
    margin: 45px auto;
    background: white;
    padding: 35px;
    border-radius: 12px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.08);
}

h2 {
    color: #102a56;
    margin-bottom: 10px;
}

.subtitle {
    color: #64748b;
    margin-bottom: 25px;
}

label {
    display: block;
    margin: 18px 0 8px;
    font-weight: bold;
}

input, select {
    width: 100%;
    padding: 12px;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
    font-size: 14px;
}

input[readonly] {
    background: #eaf0f8;
    color: #64748b;
}

button, .cancel {
    display: inline-block;
    margin-top: 25px;
    padding: 12px 20px;
    border: none;
    border-radius: 6px;
    text-decoration: none;
    cursor: pointer;
    font-weight: bold;
}

button {
    background: #102a56;
    color: white;
}

button:hover {
    background: #1d4ed8;
}

.cancel {
    background: #e2e8f0;
    color: #1e293b;
}
</style>
</head>

<body>

<div class="header">
    <h2>FreelancerHub - Admin Portal</h2>
</div>

<div class="container">

    <h2>Manage Freelancer Account</h2>

    <p class="subtitle">
        View freelancer details and manage administrative settings.
    </p>

    <form action="<%= request.getContextPath() %>/admin/updateFreelancer"
          method="post">

        <input type="hidden" name="id"
               value="<%= freelancer.getId() %>">

        <label>Freelancer Name</label>
        <input type="text"
               value="<%= freelancer.getFullName() %>"
               readonly>

        <label>Freelancer Email</label>
        <input type="email"
               value="<%= freelancer.getEmail() %>"
               readonly>

        <label>Hourly Rate</label>
        <input type="number"
               name="hourlyRate"
               min="0"
               step="0.01"
               value="<%= freelancer.getHourlyRate() %>"
               required>

        <label>Account Status</label>

        <select name="accountStatus" required>
            <option value="ACTIVE"
                <%= "ACTIVE".equals(status) ? "selected" : "" %>>
                Active
            </option>

            <option value="INACTIVE"
                <%= "INACTIVE".equals(status) ? "selected" : "" %>>
                Inactive
            </option>
        </select>

        <button type="submit">Save Changes</button>

        <a class="cancel"
           href="<%= request.getContextPath() %>/admin/freelancers">
            Cancel
        </a>

    </form>

</div>

</body>
</html>
    