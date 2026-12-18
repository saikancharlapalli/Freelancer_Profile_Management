package com.demo.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.demo.dao.FreelancerDAO;
import com.demo.model.Freelancer;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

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

        try {

            Freelancer f = new Freelancer();

            f.setFullName(request.getParameter("fullName"));
            f.setEmail(request.getParameter("email"));
            f.setPassword(request.getParameter("password"));
            f.setTitle(request.getParameter("title"));
            f.setSkills(request.getParameter("skills"));

            String experience = request.getParameter("experienceYears");

            if (experience == null || experience.trim().isEmpty()) {
                f.setExperienceYears(0);
            } else {
                f.setExperienceYears(Integer.parseInt(experience));
            }

            f.setExperienceDetails(
                    request.getParameter("experienceDetails"));

            f.setPortfolioTitle(
                    request.getParameter("portfolioTitle"));

            f.setPortfolioUrl(
                    request.getParameter("portfolioUrl"));

            f.setPortfolioDetails(
                    request.getParameter("portfolioDetails"));

         // Hourly rate will be assigned by Admin.
            f.setHourlyRate(0.0);

            boolean status = dao.addFreelancer(f);

            if (status) {
            	response.sendRedirect(
            		    request.getContextPath() + "/Login.jsp?msg=success"
            		);
            } else {
            	response.sendRedirect(
            		    request.getContextPath() + "/Register.jsp?msg=failed"
            		);
            }

        } catch (NumberFormatException e) {

        	response.sendRedirect(
        		    request.getContextPath() + "/Register.jsp?msg=invalid"
        		);

        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect(
            	    request.getContextPath() + "/Register.jsp?msg=error"
            	);
        }
    }
}
