<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" errorPage="error.jsp"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Freelancer Registration</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; background-color: #f8fafc; }
    .form-wrapper { display: flex; justify-content: center; padding: 30px 15px; }
    fieldset { width: 480px; border: 2px solid #2563eb; border-radius: 8px; padding: 20px; background: white; }
    legend { font-weight: bold; color: #2563eb; padding: 0 8px; font-size: 16px; }
    .form-group { margin-bottom: 14px; }
    label { display: block; margin-bottom: 5px; font-weight: bold; font-size: 14px; }
    input, textarea { width: 100%; padding: 8px; box-sizing: border-box; border: 1px solid #cbd5e1; border-radius: 4px; font-family: Arial, sans-serif; }
    button { background-color: #2563eb; color: white; padding: 10px 16px; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; width: 100%; }
    button:hover { background-color: #1d4ed8; }
    .error-box { background-color: #fee2e2; color: #991b1b; padding: 10px; border-radius: 4px; margin-bottom: 14px; font-size: 13px; }
</style>
</head>
<body>

    <c:set var="rName" value="${freelancer.fullName}" />
    <c:set var="rEmail" value="${freelancer.email}" />
    <c:set var="rTitle" value="${freelancer.title}" />
    <c:set var="rSkills" value="${freelancer.skills}" />
    <c:set var="rYears" value="${not empty freelancer ? freelancer.experienceYears : 2}" />
    <c:set var="rExp" value="${freelancer.experienceDetails}" />
    <c:set var="rPortTitle" value="${freelancer.portfolioTitle}" />
    <c:set var="rPortUrl" value="${freelancer.portfolioUrl}" />
    <c:set var="rPortDesc" value="${freelancer.portfolioDetails}" />
    <c:set var="rRate" value="${not empty freelancer and freelancer.hourlyRate > 0 ? freelancer.hourlyRate : ''}" />

    <%@ include file="header.jsp" %>

    <div class="form-wrapper">
        <form action="${pageContext.request.contextPath}/register" method="post">
            <fieldset>
                <legend>New Freelancer Registration</legend>

                <c:if test="${not empty errorMessage}">
                    <div class="error-box"><c:out value="${errorMessage}" /></div>
                </c:if>

                <div class="form-group">
                    <label for="fullName">Full Name:</label>
                    <input type="text" id="fullName" name="fullName" value="<c:out value='${rName}'/>" placeholder="e.g., Ananya Sharma" required>
                </div>

                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" value="<c:out value='${rEmail}'/>" placeholder="e.g., ananya@example.com" required>
                </div>

                <div class="form-group">
                    <label for="password">Password:</label>
                    <input type="password" id="password" name="password" placeholder="Create password" required>
                </div>

                <div class="form-group">
                    <label for="title">Role / Title:</label>
                    <input type="text" id="title" name="title" value="<c:out value='${rTitle}'/>" placeholder="e.g., Java Full Stack Developer" required>
                </div>

                <div class="form-group">
                    <label for="skills">Skills:</label>
                    <input type="text" id="skills" name="skills" value="<c:out value='${rSkills}'/>" placeholder="e.g., Java, Servlets, JSP, MySQL" required>
                </div>

                <div class="form-group">
                    <label for="experienceYears">Experience (Years):</label>
                    <input type="number" id="experienceYears" name="experienceYears" min="0" max="50" value="${rYears}" required>
                </div>

                <div class="form-group">
                    <label for="experienceDetails">Experience Details:</label>
                    <textarea id="experienceDetails" name="experienceDetails" rows="3" placeholder="Summary of work experience..." required><c:out value="${rExp}"/></textarea>
                </div>

                <div class="form-group">
                    <label for="portfolioTitle">Portfolio Project Title:</label>
                    <input type="text" id="portfolioTitle" name="portfolioTitle" value="<c:out value='${rPortTitle}'/>" placeholder="e.g., Online Billing System" required>
                </div>

                <div class="form-group">
                    <label for="portfolioUrl">Portfolio URL:</label>
                    <input type="url" id="portfolioUrl" name="portfolioUrl" value="<c:out value='${rPortUrl}'/>" placeholder="https://github.com/username/project">
                </div>

                <div class="form-group">
                    <label for="portfolioDetails">Portfolio Details:</label>
                    <textarea id="portfolioDetails" name="portfolioDetails" rows="3" placeholder="Project description and technologies used..." required><c:out value="${rPortDesc}"/></textarea>
                </div>

                <div class="form-group">
                    <label for="hourlyRate">Hourly Rate (&#8377; / hr):</label>
                    <input type="number" id="hourlyRate" name="hourlyRate" min="1" step="0.5" value="${rRate}" placeholder="e.g., 800" required>
                </div>

                <button type="submit">Register &amp; Save Profile</button>
            </fieldset>
        </form>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>
