
package com.demo.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.demo.dao.ApplicationDAO;

@WebServlet("/admin/applications")
public class AdminApplicationsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ApplicationDAO dao = new ApplicationDAO();

    // CHECK ADMIN ACCESS
    private boolean isAdmin(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        return session != null
                && session.getAttribute("admin") != null
                && "ADMIN".equals(session.getAttribute("role"));
    }

    // GET - DISPLAY ALL APPLICATIONS
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request)) {
            response.sendRedirect(
                request.getContextPath() + "/Login.jsp"
            );
            return;
        }

        request.setAttribute(
            "applications",
            dao.getAllApplications()
        );

        request.getRequestDispatcher(
            "/WEB-INF/admin/Applications.jsp"
        ).forward(request, response);
    }

    // POST - UPDATE APPLICATION STATUS
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request)) {
            response.sendRedirect(
                request.getContextPath() + "/Login.jsp"
            );
            return;
        }

        try {

            int applicationId = Integer.parseInt(
                request.getParameter("applicationId")
            );

            String status = request.getParameter("status");

            if (applicationId <= 0 ||
                status == null ||
                !(status.equals("PENDING")
                || status.equals("ACCEPTED")
                || status.equals("REJECTED"))) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/applications?msg=invalid"
                );
                return;
            }

            boolean updated = dao.updateApplicationStatus(
                applicationId, status
            );

            if (updated) {
                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/applications?msg=success"
                );
            } else {
                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/applications?msg=failed"
                );
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/applications?msg=invalid"
            );
        }
    }
}

