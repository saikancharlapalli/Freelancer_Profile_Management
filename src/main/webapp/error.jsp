<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FreelancerHub | Error</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: Arial, sans-serif;
    }

    body {
        background: #F4F7FC;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
        color: #173B70;
    }

    .error-card {
        background: white;
        max-width: 500px;
        width: 100%;
        padding: 45px 30px;
        text-align: center;
        border-radius: 12px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        animation: fadeIn 0.7s ease;
    }

    .error-icon {
        font-size: 65px;
        margin-bottom: 20px;
    }

    h1 {
        font-size: 28px;
        margin-bottom: 15px;
    }

    p {
        color: #64748B;
        line-height: 1.7;
        margin-bottom: 25px;
    }

    .btn {
        display: inline-block;
        padding: 13px 25px;
        background: #173B70;
        color: white;
        text-decoration: none;
        border-radius: 7px;
        transition: 0.3s;
    }

    .btn:hover {
        background: #24569A;
        transform: translateY(-3px);
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(15px);
        }

        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
</style>
</head>

<body>

    <div class="error-card">

        <div class="error-icon">⚠️</div>

        <h1>Oops! Something Went Wrong</h1>

        <p>
            We are sorry. An unexpected error occurred.
            Please try again or return to the login page.
        </p>

        <a class="btn"
           href="<%= request.getContextPath() %>/Login.jsp">
            Back to Login
        </a>

    </div>

</body>
</html>
    