<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.demo.model.Freelancer" %>

<%
    Freelancer freelancer = (Freelancer) session.getAttribute("freelancer");

    if (freelancer == null) {
        response.sendRedirect(request.getContextPath() + "/Login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FreelancerHub | Edit Profile</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: Arial, sans-serif;
    }

    body {
        background: #F4F7FC;
        color: #173B70;
        padding: 30px 15px;
    }

    .container {
        max-width: 850px;
        margin: 20px auto;
        background: white;
        padding: 35px;
        border-radius: 12px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        animation: fadeIn 0.7s ease;
    }

    h1 {
        text-align: center;
        margin-bottom: 10px;
    }

    .subtitle {
        text-align: center;
        color: #64748B;
        margin-bottom: 30px;
    }

    .form-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 20px;
    }

    .form-group {
        margin-bottom: 18px;
    }

    .full-width {
        grid-column: 1 / -1;
    }

    label {
        display: block;
        font-weight: bold;
        margin-bottom: 8px;
    }

    input, textarea {
        width: 100%;
        padding: 12px;
        border: 1px solid #CBD5E1;
        border-radius: 7px;
        outline: none;
        font-size: 14px;
    }

    input:focus, textarea:focus {
        border-color: #173B70;
        box-shadow: 0 0 5px rgba(23,59,112,0.2);
    }

    textarea {
        resize: vertical;
        min-height: 90px;
    }

    .buttons {
        display: flex;
        gap: 15px;
        margin-top: 15px;
        flex-wrap: wrap;
    }

    button, .back-btn {
        padding: 13px 25px;
        border-radius: 7px;
        border: none;
        cursor: pointer;
        text-decoration: none;
        font-size: 15px;
        transition: 0.3s;
    }

    button {
        background: #173B70;
        color: white;
    }

    button:hover {
        background: #24569A;
        transform: translateY(-2px);
    }

    .back-btn {
        background: #EAF0F8;
        color: #173B70;
    }

    .back-btn:hover {
        background: #D8E3F2;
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

    @media(max-width: 600px) {
        .form-grid {
            grid-template-columns: 1fr;
        }

        .full-width {
            grid-column: auto;
        }

        .container {
            padding: 22px;
        }
    }
</style>
</head>

<body>

<div class="container">

    <h1>Edit Your Profile</h1>
    <p class="subtitle">Update your professional information</p>

    <form action="<%= request.getContextPath() %>/updateProfile"
          method="post">

        <div class="form-grid">

            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="fullName"
                       value="<%= freelancer.getFullName() %>" required>
            </div>

            <div class="form-group">
                <label>Professional Title</label>
                <input type="text" name="title"
                       value="<%= freelancer.getTitle() == null ? "" : freelancer.getTitle() %>"
                       placeholder="Example: Java Full Stack Developer">
            </div>

            <div class="form-group full-width">
                <label>Skills</label>
                <textarea name="skills"
                          placeholder="Java, JDBC, Servlets, JSP, MySQL"><%= freelancer.getSkills() == null ? "" : freelancer.getSkills() %></textarea>
            </div>

            <div class="form-group">
                <label>Experience (Years)</label>
                <input type="number" name="experienceYears"
                       min="0"
                       value="<%= freelancer.getExperienceYears() %>" required>
            </div>

            <div class="form-group">
                <label>Hourly Rate (₹)</label>
                <input type="number" name="hourlyRate"
                       min="0" step="0.01"
                       value="<%= freelancer.getHourlyRate() %>" required>
            </div>

            <div class="form-group full-width">
                <label>Experience Details</label>
                <textarea name="experienceDetails"
                          placeholder="Describe your professional experience"><%= freelancer.getExperienceDetails() == null ? "" : freelancer.getExperienceDetails() %></textarea>
            </div>

            <div class="form-group full-width">
                <label>Portfolio Title</label>
                <input type="text" name="portfolioTitle"
                       value="<%= freelancer.getPortfolioTitle() == null ? "" : freelancer.getPortfolioTitle() %>"
                       placeholder="Enter your project or portfolio title">
            </div>

            <div class="form-group full-width">
                <label>Portfolio URL</label>
                <input type="url" name="portfolioUrl"
                       value="<%= freelancer.getPortfolioUrl() == null ? "" : freelancer.getPortfolioUrl() %>"
                       placeholder="https://example.com">
            </div>

            <div class="form-group full-width">
                <label>Portfolio Details</label>
                <textarea name="portfolioDetails"
                          placeholder="Describe your projects and achievements"><%= freelancer.getPortfolioDetails() == null ? "" : freelancer.getPortfolioDetails() %></textarea>
            </div>

        </div>

        <div class="buttons">
            <button type="submit">Update Profile</button>

            <a class="back-btn"
               href="<%= request.getContextPath() %>/dashboard">
                Back to Dashboard
            </a>
        </div>

    </form>

</div>

</body>
</html>
    