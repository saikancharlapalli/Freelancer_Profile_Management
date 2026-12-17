<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" errorPage="error.jsp"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:if test="${empty requestScope.loaded}">
    <c:choose>
        <c:when test="${not empty param.id}">
            <c:redirect url="/update-profile">
                <c:param name="id" value="${param.id}" />
            </c:redirect>
        </c:when>
        <c:otherwise>
            <c:redirect url="/update-profile" />
        </c:otherwise>
    </c:choose>
</c:if>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Freelancer Profile</title>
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

    <c:set var="pId" value="${freelancer.id}" />
    <c:set var="pName" value="${freelancer.fullName}" />
    <c:set var="pEmail" value="${freelancer.email}" />
    <c:set var="pTitle" value="${freelancer.title}" />
    <c:set var="pSkills" value="${freelancer.skills}" />
    <c:set var="pYears" value="${freelancer.experienceYears}" />
    <c:set var="pExp" value="${freelancer.experienceDetails}" />
    <c:set var="pPortTitle" value="${freelancer.portfolioTitle}" />
    <c:set var="pPortUrl" value="${freelancer.portfolioUrl}" />
    <c:set var="pPortDesc" value="${freelancer.portfolioDetails}" />
    <c:set var="pRate" value="${freelancer.hourlyRate}" />

    <%@ include file="header.jsp" %>

    <div class="form-wrapper">
        <form action="${pageContext.request.contextPath}/update-profile" method="post">
            <input type="hidden" name="id" value="${pId}">

            <fieldset>
                <legend>Update Profile, Skills &amp; Hourly Rate</legend>

                <c:if test="${not empty errorMessage}">
                    <div class="error-box"><c:out value="${errorMessage}" /></div>
                </c:if>

                <div class="form-group">
                    <label for="fullName">Full Name:</label>
                    <input type="text" id="fullName" name="fullName" value="<c:out value='${pName}'/>" required>
                </div>

                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" value="<c:out value='${pEmail}'/>" required>
                </div>

                <div class="form-group">
                    <label for="title">Role / Title:</label>
                    <input type="text" id="title" name="title" value="<c:out value='${pTitle}'/>" required>
                </div>

                <div class="form-group">
                    <label for="skills">Skills:</label>
                    <input type="text" id="skills" name="skills" value="<c:out value='${pSkills}'/>" required>
                </div>

                <div class="form-group">
                    <label for="experienceYears">Experience (Years):</label>
                    <input type="number" id="experienceYears" name="experienceYears" min="0" max="50" value="${pYears}" required>
                </div>

                <div class="form-group">
                    <label for="experienceDetails">Experience Details:</label>
                    <textarea id="experienceDetails" name="experienceDetails" rows="3" required><c:out value="${pExp}"/></textarea>
                </div>

                <div class="form-group">
                    <label for="portfolioTitle">Portfolio Project Title:</label>
                    <input type="text" id="portfolioTitle" name="portfolioTitle" value="<c:out value='${pPortTitle}'/>" required>
                </div>

                <div class="form-group">
                    <label for="portfolioUrl">Portfolio URL:</label>
                    <input type="url" id="portfolioUrl" name="portfolioUrl" value="<c:out value='${pPortUrl}'/>">
                </div>

                <div class="form-group">
                    <label for="portfolioDetails">Portfolio Details:</label>
                    <textarea id="portfolioDetails" name="portfolioDetails" rows="3" required><c:out value="${pPortDesc}"/></textarea>
                </div>

                <div class="form-group">
                    <label for="hourlyRate">Hourly Rate (&#8377; / hr):</label>
                    <input type="number" id="hourlyRate" name="hourlyRate" min="1" step="0.5" value="${pRate}" required>
                </div>

                <button type="submit">Update Profile</button>
            </fieldset>
        </form>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>
