<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:if test="${empty requestScope.loaded}">
    <c:redirect url="/dashboard" />
</c:if>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Freelancer Dashboard</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; background-color: #f8fafc; }
    .container { max-width: 1100px; margin: 28px auto; padding: 0 20px; }
    .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px; flex-wrap: wrap; gap: 10px; }
    .filter-form { display: flex; gap: 10px; margin-bottom: 16px; flex-wrap: wrap; align-items: center; background: white; padding: 12px; border: 1px solid #cbd5e1; border-radius: 6px; }
    .filter-form input { padding: 7px 10px; border: 1px solid #cbd5e1; border-radius: 4px; font-size: 13px; }
    .btn { padding: 7px 12px; border-radius: 4px; text-decoration: none; font-size: 13px; font-weight: bold; display: inline-block; border: none; cursor: pointer; }
    .btn-primary { background-color: #2563eb; color: white; }
    .btn-edit { background-color: #0284c7; color: white; }
    .btn-delete { background-color: #dc2626; color: white; }
    .btn-view { background-color: #475569; color: white; }
    .btn-reset { background-color: #e2e8f0; color: #0f172a; }
    .notice { padding: 10px 14px; border-radius: 4px; margin-bottom: 14px; font-size: 14px; }
    .notice-ok { background-color: #dcfce7; color: #166534; }
    .notice-warn { background-color: #fef9c3; color: #854d0e; }
    table { width: 100%; border-collapse: collapse; background: white; border: 1px solid #cbd5e1; }
    th, td { padding: 10px 12px; border: 1px solid #cbd5e1; text-align: left; font-size: 14px; }
    th { background-color: #0f172a; color: white; }
</style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container">
        <div class="top-bar">
            <h2 style="margin: 0;">Registered Freelancers</h2>
            <a href="${pageContext.request.contextPath}/register" class="btn btn-primary">+ Register New Freelancer</a>
        </div>

        <c:if test="${param.msg eq 'welcome'}">
            <div class="notice notice-ok">Welcome back! Login successful.</div>
        </c:if>
        <c:if test="${param.msg eq 'deleted'}">
            <div class="notice notice-ok">Freelancer profile deleted successfully.</div>
        </c:if>
        <c:if test="${param.msg eq 'notFound'}">
            <div class="notice notice-warn">Requested freelancer profile was not found.</div>
        </c:if>

        <form class="filter-form" action="${pageContext.request.contextPath}/dashboard" method="get">
            <input type="text" name="keyword" value="<c:out value='${keyword}'/>" placeholder="Search name, title, or skill">
            <input type="number" name="maxRate" min="1" step="0.5" value="<c:out value='${maxRate}'/>" placeholder="Max hourly rate">
            <button type="submit" class="btn btn-primary">Search</button>
            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-reset">Reset</a>
        </form>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Title</th>
                    <th>Skills</th>
                    <th>Experience</th>
                    <th>Portfolio</th>
                    <th>Hourly Rate</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${not empty freelancerList}">
                        <c:forEach var="f" items="${freelancerList}">
                            <tr>
                                <td>${f.id}</td>
                                <td><c:out value="${f.fullName}" /></td>
                                <td><c:out value="${f.title}" /></td>
                                <td><c:out value="${f.skills}" /></td>
                                <td>${f.experienceYears} yrs</td>
                                <td><c:out value="${f.portfolioTitle}" /></td>
                                <td>&#8377; ${f.hourlyRate} / hr</td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/profile?id=${f.id}" class="btn btn-view">View</a>
                                    <a href="${pageContext.request.contextPath}/update-profile?id=${f.id}" class="btn btn-edit">Edit</a>
                                    <form action="${pageContext.request.contextPath}/delete" method="post" style="display: inline;">
                                        <input type="hidden" name="id" value="${f.id}">
                                        <button type="submit" class="btn btn-delete"
                                                onclick="return confirm('Delete this freelancer profile?');">Delete</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr>
                            <td colspan="8" style="text-align: center; color: #64748b;">
                                No freelancer profiles found. Click <strong>+ Register New Freelancer</strong> to add one.
                            </td>
                        </tr>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>
