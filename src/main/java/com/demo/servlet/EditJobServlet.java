
package com.demo.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.demo.dao.JobDAO;
import com.demo.model.Job;

@WebServlet("/admin/editJob")
public class EditJobServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Display existing job details
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("admin") == null ||
            !"ADMIN".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp");
            return;
        }

        response.setHeader("Cache-Control",
                "no-cache, no-store, must-revalidate");

        try {
            int jobId = Integer.parseInt(
                    request.getParameter("id"));

            JobDAO dao = new JobDAO();
            Job job = dao.getJobById(jobId);

            if (job == null) {
                response.sendRedirect(
                    request.getContextPath() + "/admin/jobs?msg=notfound");
                return;
            }

            request.setAttribute("job", job);

            request.getRequestDispatcher(
                "/WEB-INF/admin/EditJob.jsp"
            ).forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(
                request.getContextPath() + "/admin/jobs?msg=error");
        }
    }

    // Update job details
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("admin") == null ||
            !"ADMIN".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp");
            return;
        }

        response.setHeader("Cache-Control",
                "no-cache, no-store, must-revalidate");

        try {
            int jobId = Integer.parseInt(
                    request.getParameter("jobId"));

            String jobTitle = request.getParameter("jobTitle");
            String jobDescription = request.getParameter("jobDescription");
            String requiredSkills = request.getParameter("requiredSkills");
            String jobType = request.getParameter("jobType");
            String experienceRequired =
                    request.getParameter("experienceRequired");

            double budget = Double.parseDouble(
                    request.getParameter("budget"));

            if (jobId <= 0 ||
                jobTitle == null || jobTitle.trim().isEmpty() ||
                jobTitle.trim().length() > 150 ||
                jobDescription == null || jobDescription.trim().isEmpty() ||
                jobType == null ||
                experienceRequired == null ||
                !Double.isFinite(budget) || budget < 0) {

                response.sendRedirect(
                    request.getContextPath() + "/admin/jobs?msg=invalid");
                return;
            }

            Job job = new Job();

            job.setJobId(jobId);
            job.setJobTitle(jobTitle.trim());
            job.setJobDescription(jobDescription.trim());
            job.setRequiredSkills(requiredSkills);
            job.setBudget(budget);
            job.setJobType(jobType);
            job.setExperienceRequired(experienceRequired);

            JobDAO dao = new JobDAO();

            if (dao.updateJob(job)) {
                response.sendRedirect(
                    request.getContextPath() + "/admin/jobs?msg=updated");
            } else {
                response.sendRedirect(
                    request.getContextPath() + "/admin/jobs?msg=error");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(
                request.getContextPath() + "/admin/jobs?msg=invalid");
        }
    }
}

