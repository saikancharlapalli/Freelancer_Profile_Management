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

@WebServlet("/deleteFreelancer")
public class DeleteFreelancerServlet extends HttpServlet {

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

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("freelancer") == null) {
            response.sendRedirect("Login.jsp?msg=login");
            return;
        }

        Freelancer loggedIn =
                (Freelancer) session.getAttribute("freelancer");

        boolean status = dao.deleteFreelancer(loggedIn.getId());

        if (status) {
            session.invalidate();
            response.sendRedirect("Login.jsp?msg=deleted");
        } else {
            response.sendRedirect("ProfileDetails.jsp?msg=failed");
        }
    }
}
