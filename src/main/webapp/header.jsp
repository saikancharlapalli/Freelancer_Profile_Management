<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<header style="background-color: #0f172a; color: white; padding: 15px 25px; font-family: Arial, sans-serif; display: flex; justify-content: space-between; align-items: center;">
    <h2 style="margin: 0;">Freelancer Profile Portal</h2>
    <nav>
        <a href="${pageContext.request.contextPath}/register" style="color: #38bdf8; text-decoration: none; margin-right: 15px;">Register</a>
        <a href="${pageContext.request.contextPath}/dashboard" style="color: #38bdf8; text-decoration: none; margin-right: 15px;">Dashboard</a>
        <a href="${pageContext.request.contextPath}/update-profile" style="color: #38bdf8; text-decoration: none; margin-right: 15px;">Update Profile</a>
        <c:choose>
            <c:when test="${not empty sessionScope.loggedInUser}">
                <a href="${pageContext.request.contextPath}/profile?id=${sessionScope.loggedInUser.id}" style="color: #e2e8f0; text-decoration: none; margin-right: 15px;">
                    <c:out value="${sessionScope.loggedInUser.fullName}" />
                </a>
                <a href="${pageContext.request.contextPath}/logout" style="color: #fca5a5; text-decoration: none;">Logout</a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/login" style="color: #38bdf8; text-decoration: none;">Login</a>
            </c:otherwise>
        </c:choose>
    </nav>
</header>
