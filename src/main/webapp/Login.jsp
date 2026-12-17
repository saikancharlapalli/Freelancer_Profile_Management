<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Freelancer Login</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f0f2f5; margin: 0;">

    <%@ include file="header.jsp" %>

    <div style="display: flex; justify-content: center; align-items: center; padding: 50px 15px;">
        <div style="background-color: #ffffff; padding: 30px 40px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1); width: 340px;">
            <h2 style="text-align: center; color: #333333; margin-bottom: 20px;">Freelancer Login</h2>

            <c:if test="${not empty errorMessage}">
                <div style="background-color: #fee2e2; color: #991b1b; padding: 10px; border-radius: 4px; margin-bottom: 14px; font-size: 13px;">
                    <c:out value="${errorMessage}" />
                </div>
            </c:if>
            <c:if test="${param.msg eq 'loggedOut'}">
                <div style="background-color: #dcfce7; color: #166534; padding: 10px; border-radius: 4px; margin-bottom: 14px; font-size: 13px;">
                    You have logged out successfully.
                </div>
            </c:if>
            <c:if test="${param.msg eq 'loginRequired'}">
                <div style="background-color: #fef9c3; color: #854d0e; padding: 10px; border-radius: 4px; margin-bottom: 14px; font-size: 13px;">
                    Please log in or choose Edit from the Dashboard.
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/login" method="post">
                <div style="margin-bottom: 15px;">
                    <label style="display: block; margin-bottom: 5px; color: #555555; font-weight: bold;">Email</label>
                    <input type="email" name="email" required placeholder="Enter email"
                           style="width: 100%; padding: 10px; border: 1px solid #cccccc; border-radius: 4px; box-sizing: border-box;">
                </div>

                <div style="margin-bottom: 20px;">
                    <label style="display: block; margin-bottom: 5px; color: #555555; font-weight: bold;">Password</label>
                    <input type="password" name="password" required placeholder="Enter password"
                           style="width: 100%; padding: 10px; border: 1px solid #cccccc; border-radius: 4px; box-sizing: border-box;">
                </div>

                <button type="submit"
                        style="width: 100%; padding: 10px; background-color: #1a73e8; color: white; border: none; border-radius: 4px; font-size: 16px; font-weight: bold; cursor: pointer;">
                    Login
                </button>
            </form>

            <p style="text-align: center; margin-top: 16px; font-size: 14px;">
                New freelancer? <a href="${pageContext.request.contextPath}/register" style="color: #1a73e8;">Register here</a>
            </p>
        </div>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>
