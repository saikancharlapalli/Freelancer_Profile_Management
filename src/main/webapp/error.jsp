<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Error Page</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; background-color: #f8fafc; }
    .container { max-width: 520px; margin: 40px auto; padding: 24px; background: white; border: 1px solid #cbd5e1; border-radius: 8px; }
    a { color: #2563eb; text-decoration: none; font-weight: bold; }
</style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="container">
        <h2 style="color: #dc2626; margin-top: 0;">Error Occurred</h2>
        <p>Unable to process your request.</p>
        <% if (exception != null) { %>
            <p><strong>Message:</strong> <%= exception.getMessage() %></p>
        <% } %>
        <a href="${pageContext.request.contextPath}/dashboard">Back to Dashboard</a>
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>
