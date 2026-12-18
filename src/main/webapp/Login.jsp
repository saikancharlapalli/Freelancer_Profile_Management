<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FreelancerHub | Login</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    min-height: 100vh;
    background: #F4F7FC;
    display: flex;
    justify-content: center;
    align-items: center;
}

.login-container {
    width: 390px;
    padding: 40px;
    background: white;
    border-radius: 16px;
    box-shadow: 0 10px 35px rgba(23,59,112,0.12);
    animation: fadeIn 0.8s ease;
}

@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(25px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.logo {
    text-align: center;
    color: #173B70;
    font-size: 28px;
    font-weight: bold;
    margin-bottom: 20px;
}

h2 {
    text-align: center;
    color: #173B70;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: #64748B;
    margin-bottom: 28px;
    font-size: 14px;
}

label {
    display: block;
    color: #173B70;
    margin-bottom: 8px;
    font-weight: bold;
}

input {
    width: 100%;
    padding: 13px;
    margin-bottom: 20px;
    border: 1px solid #CBD5E1;
    border-radius: 8px;
    outline: none;
}

input:focus {
    border-color: #173B70;
    box-shadow: 0 0 5px rgba(23,59,112,0.2);
}

button {
    width: 100%;
    padding: 13px;
    background: #173B70;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #0F2850;
    transform: translateY(-2px);
}

.register-link {
    text-align: center;
    margin-top: 22px;
    color: #64748B;
}

.register-link a {
    color: #173B70;
    font-weight: bold;
    text-decoration: none;
}

.message {
    text-align: center;
    color: #173B70;
    margin-bottom: 15px;
    font-size: 14px;
}
</style>
</head>

<body>

<div class="login-container">

    <div class="logo">FreelancerHub</div>

    <h2>Welcome Back!</h2>

    <p class="subtitle">Login to your Admin or Freelancer account</p>

    <%
        String msg = request.getParameter("msg");

        if ("success".equals(msg)) {
    %>
        <p class="message">Registration successful! Please login.</p>
    <%
        } else if ("invalid".equals(msg)) {
    %>
        <p class="message">Invalid email or password.</p>
    <%
        } else if ("logout".equals(msg)) {
    %>
        <p class="message">You have logged out successfully.</p>
    <%
        } else if ("deleted".equals(msg)) {
    %>
        	<p class="message">Your account has been deleted.</p>
    <%
        	} else if ("empty".equals(msg)) {
    %>
        	<p class="message">Please enter email and password.</p>
    <%
        	} else if ("error".equals(msg)) {
    %>
        	<p class="message">Something went wrong. Please try again.</p>
    <%
        }
    %>

    <form action="<%= request.getContextPath() %>/login" method="post">

        <label>Email Address</label>
        <input type="email" name="email"
               placeholder="Enter your email" required>

        <label>Password</label>
        <input type="password" name="password"
               placeholder="Enter your password" required>

        <button type="submit">Login</button>

    </form>

    <div class="register-link">
        Don't have an account?
        <a href="Register.jsp">Create Account</a>
    </div>

</div>

</body>
</html>
    