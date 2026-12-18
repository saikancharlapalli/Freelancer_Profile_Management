
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.demo.model.Admin" %>
<%@ page import="com.demo.model.Job" %>

<%
    Admin admin = (Admin) session.getAttribute("admin");

    if (admin == null ||
        !"ADMIN".equals(session.getAttribute("role"))) {

        response.sendRedirect(request.getContextPath() + "/Login.jsp");
        return;
    }

    response.setHeader("Cache-Control",
        "no-cache, no-store, must-revalidate");

    Job job = (Job) request.getAttribute("job");

    if (job == null) {
        response.sendRedirect(
            request.getContextPath() + "/admin/jobs");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Job | FreelancerHub</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f3f5f9;
    color: #172b4d;
}

.container {
    max-width: 750px;
    margin: 40px auto;
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
}

h2 {
    text-align: center;
    color: #0b1f44;
    margin-bottom: 25px;
}

label {
    display: block;
    margin-top: 15px;
    margin-bottom: 7px;
    font-weight: bold;
}

input, textarea, select {
    width: 100%;
    padding: 12px;
    border: 1px solid #ccd3df;
    border-radius: 6px;
    font-size: 15px;
}

textarea {
    resize: vertical;
    min-height: 100px;
}

button {
    width: 100%;
    margin-top: 25px;
    padding: 13px;
    background: #0b1f44;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #16376f;
}

.back {
    display: inline-block;
    margin-top: 20px;
    color: #0b1f44;
    text-decoration: none;
    font-weight: bold;
}
</style>
</head>

<body>

<div class="container">

    <h2>Edit Freelance Job</h2>

    <form action="<%= request.getContextPath() %>/admin/editJob"
          method="post">

        <input type="hidden" name="jobId"
               value="<%= job.getJobId() %>">

        <label>Job Title</label>
        <input type="text" name="jobTitle"
               value="<%= job.getJobTitle() %>"
               maxlength="150" required>

        <label>Job Description</label>
        <textarea name="jobDescription" required><%= job.getJobDescription() %></textarea>

        <label>Required Skills</label>
        <input type="text" name="requiredSkills"
               value="<%= job.getRequiredSkills() == null ? "" : job.getRequiredSkills() %>">

        <label>Budget (INR)</label>
        <input type="number" name="budget"
               value="<%= job.getBudget() %>"
               min="0" step="0.01" required>

        <label>Job Type</label>
        <select name="jobType" required>
            <option value="Freelance"
                <%= "Freelance".equals(job.getJobType()) ? "selected" : "" %>>
                Freelance
            </option>

            <option value="Full-Time"
                <%= "Full-Time".equals(job.getJobType()) ? "selected" : "" %>>
                Full-Time
            </option>

            <option value="Part-Time"
                <%= "Part-Time".equals(job.getJobType()) ? "selected" : "" %>>
                Part-Time
            </option>

            <option value="Contract"
                <%= "Contract".equals(job.getJobType()) ? "selected" : "" %>>
                Contract
            </option>
        </select>

        <label>Experience Required</label>
        <select name="experienceRequired" required>
            <option value="Fresher"
                <%= "Fresher".equals(job.getExperienceRequired()) ? "selected" : "" %>>
                Fresher
            </option>

            <option value="0-1 Years"
                <%= "0-1 Years".equals(job.getExperienceRequired()) ? "selected" : "" %>>
                0-1 Years
            </option>

            <option value="1-3 Years"
                <%= "1-3 Years".equals(job.getExperienceRequired()) ? "selected" : "" %>>
                1-3 Years
            </option>

            <option value="3-5 Years"
                <%= "3-5 Years".equals(job.getExperienceRequired()) ? "selected" : "" %>>
                3-5 Years
            </option>

            <option value="5+ Years"
                <%= "5+ Years".equals(job.getExperienceRequired()) ? "selected" : "" %>>
                5+ Years
            </option>
        </select>

        <button type="submit">Update Job</button>

    </form>

    <a class="back"
       href="<%= request.getContextPath() %>/admin/jobs">
       ← Back to Manage Jobs
    </a>

</div>

</body>
</html>
