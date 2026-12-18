
package com.demo.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.demo.dao.JobDAO;

@WebServlet("/admin/publishJob")
public class PublishJobServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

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

            if (jobId <= 0) {
                response.sendRedirect(
                    request.getContextPath() + "/admin/jobs?msg=error");
                return;
            }

            JobDAO dao = new JobDAO();

            boolean published = dao.publishJob(jobId);

            if (published) {
                response.sendRedirect(
                    request.getContextPath() + "/admin/jobs?msg=published");
            } else {
                response.sendRedirect(
                    request.getContextPath() + "/admin/jobs?msg=error");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(
                request.getContextPath() + "/admin/jobs?msg=error");
        }
    }
}

