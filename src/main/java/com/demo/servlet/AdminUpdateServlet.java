
package com.demo.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.demo.dao.FreelancerDAO;
import com.demo.model.Admin;
import com.demo.model.Freelancer;

@WebServlet("/admin/updateFreelancer")
public class AdminUpdateServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private FreelancerDAO dao = new FreelancerDAO();

    // Display freelancer administrative details
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        Admin admin = (session == null) ? null
                : (Admin) session.getAttribute("admin");

        String role = (session == null) ? null
                : (String) session.getAttribute("role");

        if (admin == null || !"ADMIN".equals(role)) {
            response.sendRedirect(
                request.getContextPath() + "/Login.jsp");
            return;
        }

        try {
            int id = Integer.parseInt(request.getParameter("id"));

            Freelancer freelancer = dao.getFreelancerById(id);

            if (freelancer == null) {
                response.sendRedirect(
                    request.getContextPath() + "/admin/freelancers");
                return;
            }

            request.setAttribute("freelancer", freelancer);
            request.setAttribute(
                "accountStatus", freelancer.getAccountStatus());

            request.getRequestDispatcher(
                "/WEB-INF/admin/AdminUpdateFreelancer.jsp")
                .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(
                request.getContextPath() + "/admin/freelancers");
        }
    }

    // Update only hourly rate and account status
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        Admin admin = (session == null) ? null
                : (Admin) session.getAttribute("admin");

        String role = (session == null) ? null
                : (String) session.getAttribute("role");

        if (admin == null || !"ADMIN".equals(role)) {
            response.sendRedirect(
                request.getContextPath() + "/Login.jsp");
            return;
        }
        
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");

        try {
            int id = Integer.parseInt(request.getParameter("id"));

            double hourlyRate = Double.parseDouble(
                request.getParameter("hourlyRate"));

            String accountStatus = request.getParameter("accountStatus");

            if (hourlyRate < 0 ||
                !("ACTIVE".equals(accountStatus) ||
                  "INACTIVE".equals(accountStatus))) {

                response.sendRedirect(
                    request.getContextPath() + "/admin/freelancers");
                return;
            }

            boolean updated = dao.updateAdminDetails(
                id, hourlyRate, accountStatus);

            response.sendRedirect(
                request.getContextPath() +
                "/admin/freelancers?msg=" +
                (updated ? "updated" : "error"));

        } catch (NumberFormatException e) {
            response.sendRedirect(
                request.getContextPath() + "/admin/freelancers?msg=error");
        }
    }
}
