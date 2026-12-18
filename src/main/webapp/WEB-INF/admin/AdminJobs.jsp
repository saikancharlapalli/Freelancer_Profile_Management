
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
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

    List<Job> jobs = (List<Job>) request.getAttribute("jobs");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Jobs | FreelancerHub</title>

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

.header {
    background: #0b1f44;
    color: white;
    padding: 20px 35px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
}

.header h2 {
    margin: 0;
}

.container {
    padding: 30px;
    max-width: 1300px;
    margin: auto;
}

.top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 25px;
}

.add-btn {
    background: #0b1f44;
    color: white;
    padding: 12px 20px;
    text-decoration: none;
    border-radius: 6px;
}

.add-btn:hover {
    background: #16376f;
}

.table-box {
    background: white;
    padding: 20px;
    border-radius: 10px;
    overflow-x: auto;
    box-shadow: 0 4px 12px rgba(0,0,0,0.06);
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 950px;
}

th, td {
    padding: 13px;
    border-bottom: 1px solid #e1e5ec;
    text-align: left;
}

th {
    background: #0b1f44;
    color: white;
}

.status {
    font-weight: bold;
}

.published {
    color: green;
}

.draft {
    color: #d97706;
}

.empty {
    text-align: center;
    padding: 30px;
    color: #777;
}

.back {
    display: inline-block;
    margin-top: 25px;
    color: #0b1f44;
    text-decoration: none;
    font-weight: bold;
}
</style>
</head>

<body>

<div class="header">
    <h2>FreelancerHub - Manage Jobs</h2>
    <span>Welcome, <%= admin.getUsername() %></span>
</div>

<div class="container">

    <div class="top">
        <h2>All Freelance Jobs</h2>

        <a class="add-btn"
           href="<%= request.getContextPath() %>/admin/addJob">
           + Add New Job
        </a>
    </div>

    <div class="table-box">

        <table>
            <tr>
                <th>ID</th>
                <th>Job Title</th>
                <th>Required Skills</th>
                <th>Budget (₹)</th>
                <th>Job Type</th>
                <th>Experience</th>
                <th>Status</th>
                <th>Action</th>
            </tr>

            <%
                if (jobs != null && !jobs.isEmpty()) {

                    for (Job job : jobs) {
            %>

            <tr>
                <td><%= job.getJobId() %></td>
                <td><%= job.getJobTitle() %></td>
                <td><%= job.getRequiredSkills() %></td>
                <td><%= job.getBudget() %></td>
                <td><%= job.getJobType() %></td>
                <td><%= job.getExperienceRequired() %></td>

                <td class="status <%= "PUBLISHED".equals(job.getJobStatus())
                    ? "published" : "draft" %>">
                    <%= job.getJobStatus() %>
                </td>
               
<td>
    <!-- Edit Job -->
    <a href="<%= request.getContextPath() %>/admin/editJob?id=<%= job.getJobId() %>"
       style="display:inline-block;
              background:#2563eb;
              color:white;
              padding:8px 12px;
              text-decoration:none;
              border-radius:5px;
              margin:3px;">
        Edit
    </a>

    <!-- Publish Job -->
    <% if (!"PUBLISHED".equals(job.getJobStatus())) { %>

        <form action="<%= request.getContextPath() %>/admin/publishJob"
              method="post"
              style="display:inline-block;">

            <input type="hidden" name="jobId"
                   value="<%= job.getJobId() %>">

            <button type="submit"
                    style="background:#0b1f44;
                           color:white;
                           padding:8px 12px;
                           border:none;
                           border-radius:5px;
                           cursor:pointer;
                           margin:3px;">
                Publish
            </button>
        </form>

    <% } else { %>

        <span style="color:green;font-weight:bold;">
            Published
        </span>

    <% } %>

    <!-- Delete Job -->
    <form action="<%= request.getContextPath() %>/admin/deleteJob"
          method="post"
          style="display:inline-block;"
          onsubmit="return confirm('Are you sure you want to delete this job?');">

        <input type="hidden" name="jobId"
               value="<%= job.getJobId() %>">

        <button type="submit"
                style="background:#dc2626;
                       color:white;
                       padding:8px 12px;
                       border:none;
                       border-radius:5px;
                       cursor:pointer;
                       margin:3px;">
            Delete
        </button>
    </form>
</td>
               
            </tr>

            <%
                    }

                } else {
            %>

            <tr>
                <td colspan="8" class="empty">
                    No jobs available. Click Add New Job to create one.
                </td>
            </tr>

            <%
                }
            %>

        </table>

    </div>

    <a class="back"
       href="<%= request.getContextPath() %>/admin/dashboard">
       ← Back to Admin Dashboard
    </a>

</div>

</body>
</html>
