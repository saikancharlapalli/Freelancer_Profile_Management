<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.demo.model.Freelancer" %>

<%
    Freelancer profile = (Freelancer) request.getAttribute("profile");

    if (profile == null) {
        response.sendRedirect(request.getContextPath() + "/profile");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FreelancerHub | My Profile</title>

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
        max-width: 900px;
        margin: 20px auto;
        animation: fadeIn 0.8s ease;
    }

    .profile-card {
        background: white;
        padding: 35px;
        border-radius: 12px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.08);
    }

    .heading {
        text-align: center;
        margin-bottom: 30px;
    }

    .heading h1 {
        margin-bottom: 10px;
    }

    .heading p {
        color: #64748B;
    }

    .section {
        margin-bottom: 28px;
    }

    .section h2 {
        font-size: 20px;
        padding-bottom: 10px;
        margin-bottom: 16px;
        border-bottom: 2px solid #EAF0F8;
    }

    .details {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 18px;
    }

    .detail {
        background: #F4F7FC;
        padding: 17px;
        border-radius: 8px;
        overflow-wrap: anywhere;
    }

    .detail span {
        display: block;
        color: #64748B;
        font-size: 13px;
        margin-bottom: 8px;
    }

    .detail strong {
        font-size: 15px;
    }

    .description {
        background: #F4F7FC;
        padding: 18px;
        border-radius: 8px;
        line-height: 1.7;
        white-space: pre-wrap;
        overflow-wrap: anywhere;
    }

    .portfolio-link {
        color: #173B70;
        font-weight: bold;
        overflow-wrap: anywhere;
    }

    .buttons {
        display: flex;
        gap: 15px;
        margin-top: 30px;
        flex-wrap: wrap;
    }

    .btn {
        padding: 13px 23px;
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

    .secondary {
        background: white;
        color: #173B70;
        border: 1px solid #173B70;
    }

    .secondary:hover {
        background: #EAF0F8;
    }

    .delete-btn {
        background: #64748B;
        border: none;
        cursor: pointer;
        font-size: 15px;
    }

    .delete-btn:hover {
        background: #475569;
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
        .details {
            grid-template-columns: 1fr;
        }

        .profile-card {
            padding: 22px;
        }
    }
</style>
</head>

<body>

<div class="container">

    <div class="profile-card">

        <div class="heading">
            <h1>My Freelancer Profile</h1>
            <p>Your professional information and portfolio</p>
        </div>

        <!-- Personal Information -->
        <div class="section">

            <h2>Personal Information</h2>

            <div class="details">

                <div class="detail">
                    <span>Full Name</span>
                    <strong><%= profile.getFullName() %></strong>
                </div>

                <div class="detail">
                    <span>Email Address</span>
                    <strong><%= profile.getEmail() %></strong>
                </div>

                <div class="detail">
                    <span>Professional Title</span>
                    <strong><%= profile.getTitle() == null ? "Not provided" : profile.getTitle() %></strong>
                </div>

                <div class="detail">
                    <span>Hourly Rate</span>
                    <strong>₹<%= profile.getHourlyRate() %></strong>
                </div>

            </div>
        </div>

        <!-- Skills -->
        <div class="section">

            <h2>Skills</h2>

            <div class="description">
                <%= profile.getSkills() == null ? "Not provided" : profile.getSkills() %>
            </div>

        </div>

        <!-- Experience -->
        <div class="section">

            <h2>Professional Experience</h2>

            <div class="detail">
                <span>Experience</span>
                <strong><%= profile.getExperienceYears() %> Years</strong>
            </div>

            <br>

            <div class="description">
                <%= profile.getExperienceDetails() == null ? "No experience details added." : profile.getExperienceDetails() %>
            </div>

        </div>

        <!-- Portfolio -->
        <div class="section">

            <h2>Portfolio Information</h2>

            <div class="details">

                <div class="detail">
                    <span>Portfolio Title</span>
                    <strong><%= profile.getPortfolioTitle() == null ? "Not provided" : profile.getPortfolioTitle() %></strong>
                </div>

                <div class="detail">
                    <span>Portfolio URL</span>

                    <% if (profile.getPortfolioUrl() != null
                            && !profile.getPortfolioUrl().trim().isEmpty()) { %>

                        <a class="portfolio-link"
                           href="<%= profile.getPortfolioUrl() %>"
                           target="_blank" rel="noopener noreferrer">
                            Visit Portfolio
                        </a>

                    <% } else { %>

                        <strong>Not provided</strong>

                    <% } %>
                </div>

            </div>

            <br>

            <div class="description">
                <%= profile.getPortfolioDetails() == null ? "No portfolio details added." : profile.getPortfolioDetails() %>
            </div>

        </div>

        <!-- Action Buttons -->
        <div class="buttons">

            <a class="btn"
               href="<%= request.getContextPath() %>/ProfileForm.jsp">
                Edit Profile
            </a>

            <a class="btn secondary"
               href="<%= request.getContextPath() %>/dashboard">
                Dashboard
            </a>

            <form action="<%= request.getContextPath() %>/deleteFreelancer"
                  method="post"
                  onsubmit="return confirm('Are you sure you want to delete your account permanently?');">

                <button type="submit" class="btn delete-btn">
                    Delete Account
                </button>

            </form>

        </div>

    </div>

</div>

</body>
</html>
    