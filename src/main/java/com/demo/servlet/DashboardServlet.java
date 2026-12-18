
package com.demo.servlet;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.demo.dao.FreelanceJobDAO;
import com.demo.dao.ApplicationDAO;
import com.demo.model.FreelanceJob;
import com.demo.model.Freelancer;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private FreelanceJobDAO jobDAO = new FreelanceJobDAO();
    private ApplicationDAO applicationDAO = new ApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("freelancer") == null ||
            !"FREELANCER".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp?msg=login");
            return;
        }

        Freelancer freelancer =
            (Freelancer) session.getAttribute("freelancer");

        int freelancerId = freelancer.getId();

        // Get all published jobs
        List<FreelanceJob> jobs = jobDAO.getPublishedJobs();

        // Get application statuses for this freelancer
        Map<Integer, String> applicationStatuses =
            applicationDAO.getApplicationStatuses(freelancerId);

        request.setAttribute("publishedJobs", jobs);

        request.setAttribute("applicationStatuses", applicationStatuses);

        request.getRequestDispatcher("/DashBoard.jsp")
               .forward(request, response);
    }
}
