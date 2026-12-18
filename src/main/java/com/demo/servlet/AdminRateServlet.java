
package com.demo.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.demo.dao.FreelancerDAO;

@WebServlet("/admin/rates")
public class AdminRateServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private FreelancerDAO dao = new FreelancerDAO();

    // CHECK ADMIN ACCESS
    private boolean isAdmin(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        return session != null
                && session.getAttribute("admin") != null
                && "ADMIN".equals(session.getAttribute("role"));
    }

    // GET - DISPLAY ALL FREELANCERS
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
            "freelancers",
            dao.getAllFreelancers()
        );

        request.getRequestDispatcher(
            "/WEB-INF/admin/HourlyRateManagement.jsp"
        ).forward(request, response);
    }

    // POST - UPDATE HOURLY RATE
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

            int id = Integer.parseInt(
                request.getParameter("id")
            );

            double hourlyRate = Double.parseDouble(
                request.getParameter("hourlyRate")
            );

            if (id <= 0 || !Double.isFinite(hourlyRate)
                    || hourlyRate <= 0) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/rates?msg=invalid"
                );
                return;
            }

            boolean updated = dao.updateHourlyRate(
                id, hourlyRate
            );

            if (updated) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/rates?msg=success"
                );

            } else {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/rates?msg=failed"
                );
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/rates?msg=invalid"
            );
        }
    }
}

