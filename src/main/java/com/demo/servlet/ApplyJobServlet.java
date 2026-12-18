
package com.demo.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.demo.dao.ApplicationDAO;
import com.demo.model.Freelancer;

@WebServlet("/applyJob")
public class ApplyJobServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ApplicationDAO applicationDAO = new ApplicationDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("freelancer") == null ||
            !"FREELANCER".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp?msg=login"
            );
            return;
        }

        try {

            Freelancer freelancer =
                (Freelancer) session.getAttribute("freelancer");

            int freelancerId = freelancer.getId();

            int jobId = Integer.parseInt(
                request.getParameter("jobId")
            );

            if (jobId <= 0 || freelancerId <= 0) {
                response.sendRedirect(
                    request.getContextPath() + "/dashboard?msg=invalid"
                );
                return;
            }

            if (applicationDAO.hasApplied(freelancerId, jobId)) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/dashboard?msg=alreadyApplied"
                );
                return;
            }

            boolean applied =
                applicationDAO.applyForJob(freelancerId, jobId);

            if (applied) {

                response.sendRedirect(
                    request.getContextPath() + "/dashboard?msg=applied"
                );

            } else {

                response.sendRedirect(
                    request.getContextPath() + "/dashboard?msg=failed"
                );
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                request.getContextPath() + "/dashboard?msg=invalid"
            );
        }
    }
}
