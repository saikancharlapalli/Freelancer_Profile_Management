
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

@WebServlet("/admin/addJob")
public class AddJobServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    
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

        request.getRequestDispatcher(
            "/WEB-INF/admin/AddJob.jsp"
        ).forward(request, response);
    }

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
            String jobTitle = request.getParameter("jobTitle");
            String jobDescription = request.getParameter("jobDescription");
            String requiredSkills = request.getParameter("requiredSkills");
            String jobType = request.getParameter("jobType");
            String experienceRequired =
                    request.getParameter("experienceRequired");

            double budget = Double.parseDouble(
                    request.getParameter("budget"));

            if (jobTitle == null || jobTitle.trim().isEmpty()
                    || jobTitle.length() > 150
                    || jobDescription == null
                    || jobDescription.trim().isEmpty()
                    || jobType == null
                    || experienceRequired == null
                    || !Double.isFinite(budget)
                    || budget < 0) {

            	response.sendRedirect(
            		    request.getContextPath() + "/admin/addJob?msg=invalid");
            		return;
            }

            Job job = new Job();

            job.setJobTitle(jobTitle.trim());
            job.setJobDescription(jobDescription.trim());
            job.setRequiredSkills(requiredSkills);
            job.setBudget(budget);
            job.setJobType(jobType);
            job.setExperienceRequired(experienceRequired);
            job.setJobStatus("DRAFT");

            JobDAO dao = new JobDAO();

            if (dao.addJob(job)) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/jobs?msg=added");

            } else {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/jobs?msg=error");
            }

        } catch (NumberFormatException e) {

        	response.sendRedirect(
        		    request.getContextPath() + "/admin/addJob?msg=invalid");
        }
    }
}

