
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.demo.model.Freelancer" %>
<%@ page import="com.demo.model.FreelanceJob" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%
    Freelancer freelancer =
        (Freelancer) session.getAttribute("freelancer");

    List<FreelanceJob> jobs =
        (List<FreelanceJob>) request.getAttribute("publishedJobs");

    Map<Integer, String> applicationStatuses =
        (Map<Integer, String>) request.getAttribute("applicationStatuses");

    if (freelancer == null) {
        response.sendRedirect(
            request.getContextPath() + "/Login.jsp?msg=login");
        return;
    }

    String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>FreelancerHub | Dashboard</title>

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
}

.navbar {
    background: #173B70;
    color: white;
    padding: 20px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 24px;
    font-weight: bold;
}

.navbar a {
    color: white;
    text-decoration: none;
    margin-left: 20px;
    font-weight: bold;
}

.container {
    width: 85%;
    max-width: 1100px;
    margin: 45px auto;
    animation: fadeIn 0.8s ease;
}

.welcome {
    margin-bottom: 30px;
}

.welcome h1 {
    font-size: 30px;
    margin-bottom: 10px;
}

.welcome p {
    color: #64748B;
}

.profile-card {
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.07);
    margin-bottom: 30px;
}

.profile-card h2 {
    margin-bottom: 22px;
    border-bottom: 2px solid #EAF0F8;
    padding-bottom: 12px;
}

.details {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 22px;
}

.detail {
    background: #F4F7FC;
    padding: 16px;
    border-radius: 8px;
}

.detail span {
    display: block;
    color: #64748B;
    font-size: 13px;
    margin-bottom: 7px;
}

.detail strong {
    font-size: 16px;
    overflow-wrap: anywhere;
}

.actions {
    display: flex;
    gap: 15px;
    flex-wrap: wrap;
    margin-top: 20px;
}

.btn {
    padding: 13px 22px;
    background: #173B70;
    color: white;
    text-decoration: none;
    border: none;
    border-radius: 7px;
    cursor: pointer;
    display: inline-block;
    font-weight: bold;
    transition: 0.3s;
}

.btn:hover {
    background: #24569A;
    transform: translateY(-2px);
}

.btn:disabled {
    cursor: not-allowed;
    opacity: 1;
    transform: none;
}

.secondary {
    background: white;
    color: #173B70;
    border: 1px solid #173B70;
}

.secondary:hover {
    background: #EAF0F8;
}

.jobs-section {
    margin-top: 35px;
}

.jobs-section h2 {
    margin-bottom: 20px;
}

.job-card {
    background: white;
    padding: 25px;
    border-radius: 12px;
    margin-bottom: 20px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.07);
    border-left: 5px solid #173B70;
}

.job-card h3 {
    margin-bottom: 12px;
    font-size: 21px;
}

.job-card p {
    color: #64748B;
    line-height: 1.6;
    margin-bottom: 12px;
}

.job-info {
    margin-bottom: 10px;
    font-size: 14px;
}

.job-status {
    display: inline-block;
    background: #EAF0F8;
    color: #173B70;
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 12px;
    margin-top: 8px;
}

.applied {
    background: #DCFCE7;
    color: #166534;
}

.pending {
    background: #FEF3C7;
    color: #92400E;
}

.rejected {
    background: #FEE2E2;
    color: #991B1B;
}

.no-jobs {
    background: white;
    padding: 25px;
    border-radius: 12px;
    color: #64748B;
}

.message {
    padding: 14px;
    border-radius: 8px;
    margin-bottom: 20px;
    font-weight: bold;
}

.success {
    background: #DCFCE7;
    color: #166534;
}

.error {
    background: #FEE2E2;
    color: #991B1B;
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

@media(max-width: 650px) {

    .navbar {
        flex-direction: column;
        gap: 15px;
    }

    .navbar a {
        margin: 5px;
    }

    .details {
        grid-template-columns: 1fr;
    }

    .container {
        width: 92%;
    }
}

</style>

</head>

<body>

<!-- NAVBAR -->

<div class="navbar">

    <div class="logo">FreelancerHub</div>

    <div>
        <a href="<%= request.getContextPath() %>/dashboard">Dashboard</a>

        <a href="<%= request.getContextPath() %>/profile">My Profile</a>

        <a href="<%= request.getContextPath() %>/logout">Logout</a>
    </div>

</div>


<div class="container">

    <!-- WELCOME -->

    <div class="welcome">

        <h1>
            Welcome, <%= freelancer.getFullName() %>!
        </h1>

        <p>
            Manage your freelancer profile and professional information.
        </p>

    </div>


    <!-- APPLICATION MESSAGES -->

    <% if ("applied".equals(msg)) { %>

        <div class="message success">
            Successfully applied for the job!
        </div>

    <% } else if ("alreadyApplied".equals(msg)) { %>

        <div class="message error">
            You have already applied for this job.
        </div>

    <% } else if ("failed".equals(msg)) { %>

        <div class="message error">
            Unable to apply. Please try again.
        </div>

    <% } else if ("invalid".equals(msg)) { %>

        <div class="message error">
            Invalid job request.
        </div>

    <% } %>


    <!-- PROFILE OVERVIEW -->

    <div class="profile-card">

        <h2>Profile Overview</h2>

        <div class="details">

            <div class="detail">
                <span>Full Name</span>
                <strong><%= freelancer.getFullName() %></strong>
            </div>

            <div class="detail">
                <span>Email Address</span>
                <strong><%= freelancer.getEmail() %></strong>
            </div>

            <div class="detail">
                <span>Professional Title</span>
                <strong><%= freelancer.getTitle() %></strong>
            </div>

            <div class="detail">
                <span>Skills</span>
                <strong><%= freelancer.getSkills() %></strong>
            </div>

            <div class="detail">
                <span>Experience</span>
                <strong><%= freelancer.getExperienceYears() %> Years</strong>
            </div>

            <div class="detail">
                <span>Hourly Rate</span>
                <strong>₹<%= freelancer.getHourlyRate() %></strong>
            </div>

        </div>

        <div class="actions">

            <a class="btn"
               href="<%= request.getContextPath() %>/profile">
                View Full Profile
            </a>

            <a class="btn secondary"
               href="<%= request.getContextPath() %>/ProfileForm.jsp">
                Edit Profile
            </a>

        </div>

    </div>


    <!-- AVAILABLE JOBS -->

    <div class="jobs-section">

        <h2>Available Freelance Jobs</h2>

        <%

            if (jobs != null && !jobs.isEmpty()) {

                for (FreelanceJob job : jobs) {

                    String applicationStatus = null;

                    if (applicationStatuses != null) {

                        applicationStatus =
                            applicationStatuses.get(job.getJobId());

                    }

        %>

        <div class="job-card">

            <h3><%= job.getJobTitle() %></h3>

            <p><%= job.getJobDescription() %></p>

            <div class="job-info">

                <strong>Required Skills:</strong>

                <%= job.getRequiredSkills() != null
                    ? job.getRequiredSkills() : "Not specified" %>

            </div>

            <div class="job-info">

                <strong>Budget:</strong>

                <%= job.getBudget() != null
                    ? "₹" + job.getBudget() : "Not specified" %>

            </div>

            <div class="job-info">

                <strong>Job Type:</strong>

                <%= job.getJobType() != null
                    ? job.getJobType() : "Not specified" %>

            </div>

            <div class="job-info">

                <strong>Experience Required:</strong>

                <%= job.getExperienceRequired() != null
                    ? job.getExperienceRequired() : "Not specified" %>

            </div>

            <div class="job-info">

                <strong>Posted Date:</strong>

                <%= job.getCreatedAt() != null
                    ? job.getCreatedAt() : "Not available" %>

            </div>

            <span class="job-status">PUBLISHED</span>


            <!-- APPLICATION STATUS -->

            <div class="actions">

                <% if ("PENDING".equalsIgnoreCase(applicationStatus)) { %>

                    <button class="btn pending" disabled>
                        PENDING
                    </button>

                <% } else if ("ACCEPTED".equalsIgnoreCase(applicationStatus)) { %>

                    <button class="btn applied" disabled>
                        ACCEPTED
                    </button>

                <% } else if ("REJECTED".equalsIgnoreCase(applicationStatus)) { %>

                    <button class="btn rejected" disabled>
                        REJECTED
                    </button>

                <% } else { %>

                    <form action="<%= request.getContextPath() %>/applyJob"
                          method="post">

                        <input type="hidden"
                               name="jobId"
                               value="<%= job.getJobId() %>">

                        <button type="submit" class="btn">
                            Apply Now
                        </button>

                    </form>

                <% } %>

            </div>

        </div>

        <%

                }

            } else {

        %>

        <div class="no-jobs">

            <p>No published jobs available right now.</p>

            Please check again later.

        </div>

        <%

            }

        %>

    </div>

</div>


<!-- FOOTER -->

<jsp:include page="footer.jsp" />

</body>
</html>
