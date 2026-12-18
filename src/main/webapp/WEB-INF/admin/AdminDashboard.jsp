<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.demo.model.Admin" %>

<%
    Admin admin = (Admin) session.getAttribute("admin");
    String role = (String) session.getAttribute("role");

    if (admin == null || !"ADMIN".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/Login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FreelancerHub | Admin Dashboard</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #F4F7FC;
    color: #173B70;
}

/* Sidebar */

.sidebar {
    width: 250px;
    height: 100vh;
    position: fixed;
    background: #173B70;
    color: white;
    padding: 30px 20px;
}

.logo {
    font-size: 25px;
    font-weight: bold;
    margin-bottom: 40px;
    text-align: center;
}

.sidebar a {
    display: block;
    color: white;
    text-decoration: none;
    padding: 15px;
    margin-bottom: 10px;
    border-radius: 8px;
    transition: 0.3s;
}

.sidebar a:hover {
    background: #315B91;
    transform: translateX(5px);
}

/* Main Content */

.main {
    margin-left: 250px;
    padding: 35px;
}

.topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 35px;
    flex-wrap: wrap;
    gap: 15px;
}

.topbar h1 {
    font-size: 28px;
}

.admin-info {
    background: white;
    padding: 12px 20px;
    border-radius: 10px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.06);
}

/* Welcome Section */

.welcome {
    background: linear-gradient(120deg, #173B70, #315B91);
    color: white;
    padding: 30px;
    border-radius: 15px;
    margin-bottom: 30px;
    box-shadow: 0 8px 25px rgba(23,59,112,0.15);
}

.welcome h2 {
    margin-bottom: 10px;
}

/* Dashboard Cards */

.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
    gap: 22px;
}

.card {
    background: white;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.06);
    transition: 0.3s;
}

.card:hover {
    transform: translateY(-7px);
    box-shadow: 0 12px 25px rgba(23,59,112,0.12);
}

.card h3 {
    font-size: 17px;
    margin-bottom: 15px;
}

.card p {
    color: #64748B;
    font-size: 14px;
    margin-bottom: 20px;
    line-height: 1.5;
}

.card a {
    display: inline-block;
    background: #173B70;
    color: white;
    text-decoration: none;
    padding: 10px 16px;
    border-radius: 7px;
    font-size: 13px;
    transition: 0.3s;
}

.card a:hover {
    background: #0F2850;
}

/* Responsive */

@media(max-width: 768px) {

    .sidebar {
        width: 100%;
        height: auto;
        position: relative;
    }

    .main {
        margin-left: 0;
        padding: 20px;
    }

}

</style>
</head>

<body>

<!-- Sidebar -->

<div class="sidebar">

    <div class="logo">FreelancerHub</div>

    <a href="<%= request.getContextPath() %>/admin/dashboard">
        Dashboard
    </a>

    <a href="<%= request.getContextPath() %>/admin/freelancers">
        Manage Freelancers
    </a>

    <a href="<%= request.getContextPath() %>/admin/rates">
        Manage Hourly Rates
    </a>

    <a href="<%= request.getContextPath() %>/admin/jobs">
        Manage Jobs
    </a>

    <a href="<%= request.getContextPath() %>/admin/applications">
        Applications
    </a>

    <a href="<%= request.getContextPath() %>/admin/logout">
        Logout
    </a>

</div>

<!-- Main Content -->

<div class="main">

    <div class="topbar">

        <h1>Admin Dashboard</h1>

        <div class="admin-info">
            Welcome, <b><%= admin.getUsername() %></b>
        </div>

    </div>

    <div class="welcome">

        <h2>Welcome to FreelancerHub Admin Portal!</h2>

        <p>
            Manage freelancers, assign hourly rates,
            publish jobs and monitor applications.
        </p>

    </div>

    <div class="cards">

        <div class="card">

            <h3>Manage Freelancers</h3>

            <p>
                View, search, update and delete freelancer profiles.
            </p>

            <a href="<%= request.getContextPath() %>/admin/freelancers">
                View Freelancers
            </a>

        </div>

        <div class="card">

            <h3>Hourly Rate Management</h3>

            <p>
                Assign and update hourly rates for freelancers.
            </p>

            <a href="<%= request.getContextPath() %>/admin/rates">
                Manage Rates
            </a>

        </div>

        <div class="card">

            <h3>Manage Jobs</h3>

            <p>
                Create, publish, update and delete freelancing jobs.
            </p>

            <a href="<%= request.getContextPath() %>/admin/jobs">
                Manage Jobs
            </a>

        </div>

        <div class="card">

            <h3>Applications</h3>

            <p>
                View freelancer applications and update their status.
            </p>

            <a href="<%= request.getContextPath() %>/admin/applications">
                View Applications
            </a>

        </div>

    </div>

</div>

</body>
</html>
    