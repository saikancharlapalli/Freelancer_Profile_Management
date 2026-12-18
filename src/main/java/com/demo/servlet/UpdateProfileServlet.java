
package com.demo.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.demo.dao.FreelancerDAO;
import com.demo.model.Freelancer;

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private FreelancerDAO dao;

    @Override
    public void init() throws ServletException {
        dao = new FreelancerDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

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

            Freelancer loggedIn =
                (Freelancer) session.getAttribute("freelancer");

            Freelancer f = new Freelancer();

            // Freelancer can update only their own profile
            f.setId(loggedIn.getId());

            f.setFullName(request.getParameter("fullName"));
            f.setTitle(request.getParameter("title"));
            f.setSkills(request.getParameter("skills"));

            f.setExperienceYears(
                Integer.parseInt(request.getParameter("experienceYears"))
            );

            f.setExperienceDetails(
                request.getParameter("experienceDetails")
            );

            f.setPortfolioTitle(
                request.getParameter("portfolioTitle")
            );

            f.setPortfolioUrl(
                request.getParameter("portfolioUrl")
            );

            f.setPortfolioDetails(
                request.getParameter("portfolioDetails")
            );

            // Hourly rate is controlled by Admin only.
            // Do not accept hourlyRate from freelancer.

            boolean status = dao.updateFreelancer(f);

            if (status) {

                session.setAttribute(
                    "freelancer",
                    dao.getFreelancerById(f.getId())
                );

                response.sendRedirect(
                    request.getContextPath() + "/profile?msg=updated"
                );

            } else {

                response.sendRedirect(
                    request.getContextPath() + "/ProfileForm.jsp?msg=failed"
                );
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                request.getContextPath() + "/ProfileForm.jsp?msg=invalid"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath() + "/error.jsp"
            );
        }
    }
}
