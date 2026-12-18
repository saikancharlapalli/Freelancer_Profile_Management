<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<style>
    .main-footer {
        background: #173B70;
        color: white;
        text-align: center;
        padding: 22px 15px;
        margin-top: 40px;
    }

    .main-footer h3 {
        font-size: 20px;
        margin-bottom: 8px;
    }

    .main-footer p {
        font-size: 14px;
        color: #DCE7F7;
        line-height: 1.6;
    }

    .main-footer .footer-links {
        margin: 12px 0;
    }

    .main-footer a {
        color: white;
        text-decoration: none;
        margin: 0 10px;
        font-size: 14px;
        transition: 0.3s;
    }

    .main-footer a:hover {
        color: #BFD5F5;
    }
</style>

<footer class="main-footer">

    <h3>FreelancerHub</h3>

    <p>Connect. Create. Grow.</p>

    <div class="footer-links">
        <a href="<%= request.getContextPath() %>/dashboard">Dashboard</a>
        <a href="<%= request.getContextPath() %>/profile">My Profile</a>
    </div>

    <p>
        &copy; 2026 FreelancerHub. All Rights Reserved.
    </p>

</footer>
    