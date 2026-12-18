<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.demo.model.Admin" %>

<%
    Admin admin = (Admin) session.getAttribute("admin");

    if (admin == null ||
        !"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/Login.jsp");
        return;
    }

    response.setHeader("Cache-Control",
        "no-cache, no-store, must-revalidate");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Freelance Job</title>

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

    <h2>Add New Freelance Job</h2>

    <form action="<%= request.getContextPath() %>/admin/addJob"
          method="post">

        <label>Job Title</label>
        <input type="text" name="jobTitle" required
               maxlength="150"
               placeholder="Example: Java Developer">

        <label>Job Description</label>
        <textarea name="jobDescription" required
                  placeholder="Enter job description"></textarea>

        <label>Required Skills</label>
        <input type="text" name="requiredSkills"
               placeholder="Java, MySQL, JDBC">

        <label>Budget (INR)</label>
        <input type="number" name="budget" required
               min="0" step="0.01" placeholder="15000">

        <label>Job Type</label>
        <select name="jobType" required>
            <option value="">Select Job Type</option>
            <option value="Freelance">Freelance</option>
            <option value="Full-Time">Full-Time</option>
            <option value="Part-Time">Part-Time</option>
            <option value="Contract">Contract</option>
        </select>

        <label>Experience Required</label>
        <select name="experienceRequired" required>
            <option value="">Select Experience</option>
            <option value="Fresher">Fresher</option>
            <option value="0-1 Years">0-1 Years</option>
            <option value="1-3 Years">1-3 Years</option>
            <option value="3-5 Years">3-5 Years</option>
            <option value="5+ Years">5+ Years</option>
        </select>

        <button type="submit">Add Job</button>

    </form>

    <a class="back"
       href="<%= request.getContextPath() %>/admin/dashboard">
       ← Back to Admin Dashboard
    </a>

</div>

</body>
</html>
    