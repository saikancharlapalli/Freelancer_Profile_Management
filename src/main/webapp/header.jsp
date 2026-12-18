<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<style>
    .main-header {
        background: #173B70;
        color: white;
        padding: 18px 7%;
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 15px;
    }

    .main-header .logo {
        font-size: 25px;
        font-weight: bold;
        letter-spacing: 0.5px;
    }

    .main-header nav {
        display: flex;
        gap: 22px;
        flex-wrap: wrap;
    }

    .main-header nav a {
        color: white;
        text-decoration: none;
        font-size: 15px;
        font-weight: bold;
        transition: 0.3s;
    }

    .main-header nav a:hover {
        color: #BFD5F5;
        transform: translateY(-2px);
    }
</style>

<header class="main-header">

    <div class="logo">
        FreelancerHub
    </div>

    <nav>
        <a href="<%= request.getContextPath() %>/dashboard">
            Dashboard
        </a>

        <a href="<%= request.getContextPath() %>/profile">
            My Profile
        </a>

        <a href="<%= request.getContextPath() %>/ProfileForm.jsp">
            Edit Profile
        </a>

        <a href="<%= request.getContextPath() %>/logout">
            Logout
        </a>
    </nav>

</header>
    