<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FreelancerHub | Register</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #F4F7FC;
    padding: 40px 15px;
    color: #173B70;
}

.register-container {
    max-width: 750px;
    margin: auto;
    background: white;
    padding: 35px;
    border-radius: 16px;
    box-shadow: 0 10px 35px rgba(23,59,112,0.12);
    animation: fadeIn 0.7s ease;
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
    font-size: 28px;
    font-weight: bold;
    color: #173B70;
    margin-bottom: 10px;
}

h2 {
    text-align: center;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: #64748B;
    margin-bottom: 30px;
}

.section-title {
    font-size: 18px;
    color: #173B70;
    border-bottom: 2px solid #EAF0F8;
    padding-bottom: 10px;
    margin: 25px 0 18px;
}

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 18px;
}

.form-group {
    margin-bottom: 15px;
}

.full-width {
    grid-column: 1 / -1;
}

label {
    display: block;
    font-weight: bold;
    margin-bottom: 8px;
    font-size: 14px;
}

input, textarea {
    width: 100%;
    padding: 12px;
    border: 1px solid #CBD5E1;
    border-radius: 8px;
    outline: none;
}

input:focus, textarea:focus {
    border-color: #173B70;
    box-shadow: 0 0 5px rgba(23,59,112,0.2);
}

textarea {
    resize: vertical;
    min-height: 85px;
}

button {
    width: 100%;
    padding: 14px;
    background: #173B70;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    margin-top: 20px;
    transition: 0.3s;
}

button:hover {
    background: #0F2850;
    transform: translateY(-2px);
}

.login-link {
    text-align: center;
    margin-top: 22px;
    color: #64748B;
}

.login-link a {
    color: #173B70;
    font-weight: bold;
    text-decoration: none;
}

.message {
    text-align: center;
    color: #173B70;
    margin: 15px 0;
}

@media(max-width: 600px) {
    .form-grid {
        grid-template-columns: 1fr;
    }
    .full-width {
        grid-column: auto;
    }
}
</style>
</head>

<body>

<div class="register-container">

    <div class="logo">FreelancerHub</div>

    <h2>Create Your Account</h2>

    <p class="subtitle">
        Join our community and showcase your freelance skills.
    </p>

    <%
        String msg = request.getParameter("msg");

        if ("failed".equals(msg)) {
    %>
        <p class="message">Registration failed. Please try again.</p>
    <%
        } else if ("invalid".equals(msg)) {
    %>
        <p class="message">Please enter valid numeric values.</p>
    <%
        } else if ("error".equals(msg)) {
    %>
        <p class="message">Something went wrong. Please try again.</p>
    <%
        }
    %>

    <form action="<%= request.getContextPath() %>/register"
          method="post">

        <h3 class="section-title">Personal Information</h3>

        <div class="form-grid">

            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="fullName"
                       placeholder="Enter your full name" required>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email"
                       placeholder="Enter your email" required>
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password"
                       placeholder="Create password" required>
            </div>

            <div class="form-group">
                <label>Professional Title</label>
                <input type="text" name="title"
                       placeholder="e.g. Java Developer" required>
            </div>

        </div>

        <h3 class="section-title">Skills & Experience</h3>

        <div class="form-grid">

            <div class="form-group full-width">
                <label>Skills</label>
                <input type="text" name="skills"
                       placeholder="Java, HTML, CSS, MySQL" required>
            </div>

            <div class="form-group">
                <label>Experience (Years)</label>
                <input type="number" name="experienceYears"
                       min="0" max="60" required>
            </div>

            <div class="form-group">
                <label>Hourly Rate (₹)</label>
                <input type="number" name="hourlyRate"
                       min="0" step="0.01" required>
            </div>

            <div class="form-group full-width">
                <label>Experience Details</label>
                <textarea name="experienceDetails"
                          placeholder="Describe your experience"></textarea>
            </div>

        </div>

        <h3 class="section-title">Portfolio Information</h3>

        <div class="form-grid">

            <div class="form-group">
                <label>Portfolio Title</label>
                <input type="text" name="portfolioTitle"
                       placeholder="My Portfolio">
            </div>

            <div class="form-group">
                <label>Portfolio URL</label>
                <input type="url" name="portfolioUrl"
                       placeholder="https://example.com">
            </div>

            <div class="form-group full-width">
                <label>Portfolio Description</label>
                <textarea name="portfolioDetails"
                          placeholder="Describe your projects"></textarea>
            </div>

        </div>

        <button type="submit">Create Account</button>

    </form>

    <div class="login-link">
        Already have an account?
        <a href="Login.jsp">Login Here</a>
    </div>

</div>

</body>
</html>
    