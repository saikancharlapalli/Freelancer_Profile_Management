<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" errorPage="error.jsp"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:if test="${empty requestScope.loaded}">
    <c:choose>
        <c:when test="${not empty param.id}">
            <c:redirect url="/profile">
                <c:param name="id" value="${param.id}" />
            </c:redirect>
        </c:when>
        <c:otherwise>
            <c:redirect url="/profile" />
        </c:otherwise>
    </c:choose>
</c:if>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Freelancer Profile Details</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; background-color: #f8fafc; }
    .container { max-width: 700px; margin: 30px auto; background: white; padding: 24px; border: 1px solid #cbd5e1; border-radius: 8px; }
    .notice-ok { background-color: #dcfce7; color: #166534; padding: 10px 14px; border-radius: 4px; margin-bottom: 14px; font-size: 14px; }
    table { width: 100%; border-collapse: collapse; margin-top: 12px; }
    th, td { padding: 10px 12px; border: 1px solid #e2e8f0; text-align: left; font-size: 14px; }
    th { width: 200px; background-color: #f1f5f9; color: #0f172a; }
    .actions { margin-top: 18px; }
    .btn { padding: 8px 14px; border-radius: 4px; text-decoration: none; font-size: 14px; font-weight: bold; margin-right: 8px; display: inline-block; border: none; cursor: pointer; }
    .btn-primary { background-color: #2563eb; color: white; }
    .btn-secondary { background-color: #64748b; color: white; }
    .btn-delete { background-color: #dc2626; color: white; }
</style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container">
        <h2 style="margin-top: 0;">Freelancer Profile Details</h2>

        <c:if test="${param.msg eq 'registered'}">
            <div class="notice-ok">Freelancer registered and saved to MySQL successfully.</div>
        </c:if>
        <c:if test="${param.msg eq 'updated'}">
            <div class="notice-ok">Freelancer profile updated in MySQL successfully.</div>
        </c:if>

        <table>
            <tr>
                <th>ID</th>
                <td>${freelancer.id}</td>
            </tr>
            <tr>
                <th>Full Name</th>
                <td><c:out value="${freelancer.fullName}" /></td>
            </tr>
            <tr>
                <th>Email</th>
                <td><c:out value="${freelancer.email}" /></td>
            </tr>
            <tr>
                <th>Role / Title</th>
                <td><c:out value="${freelancer.title}" /></td>
            </tr>
            <tr>
                <th>Skills</th>
                <td><c:out value="${freelancer.skills}" /></td>
            </tr>
            <tr>
                <th>Experience</th>
                <td>${freelancer.experienceYears} Years - <c:out value="${freelancer.experienceDetails}" /></td>
            </tr>
            <tr>
                <th>Portfolio Title</th>
                <td><c:out value="${freelancer.portfolioTitle}" /></td>
            </tr>
            <tr>
                <th>Portfolio URL</th>
                <td>
                    <c:if test="${not empty freelancer.portfolioUrl}">
                        <a href="<c:out value='${freelancer.portfolioUrl}'/>" target="_blank" rel="noopener noreferrer"><c:out value="${freelancer.portfolioUrl}" /></a>
                    </c:if>
                </td>
            </tr>
            <tr>
                <th>Portfolio Details</th>
                <td><c:out value="${freelancer.portfolioDetails}" /></td>
            </tr>
            <tr>
                <th>Hourly Rate</th>
                <td><strong>&#8377; ${freelancer.hourlyRate} / hr</strong></td>
            </tr>
        </table>

        <div class="actions">
            <a href="${pageContext.request.contextPath}/update-profile?id=${freelancer.id}" class="btn btn-primary">Edit Profile</a>
            <form action="${pageContext.request.contextPath}/delete" method="post" style="display: inline;">
                <input type="hidden" name="id" value="${freelancer.id}">
                <button type="submit" class="btn btn-delete" onclick="return confirm('Delete this freelancer profile?');">Delete Profile</button>
            </form>
            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">Back to Dashboard</a>
        </div>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>
