
package com.demo.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.demo.dao.FreelancerDAO;
import com.demo.model.Freelancer;

@WebServlet("/admin/freelancers")
public class AdminFreelancerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private FreelancerDAO dao;

    @Override
    public void init() throws ServletException {
        dao = new FreelancerDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check admin login and role
        if (session == null ||
            session.getAttribute("admin") == null ||
            !"ADMIN".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp"
            );
            return;
        }
        
     // Prevent browser caching
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");

        try {
            // Retrieve all freelancers
            List<Freelancer> freelancers = dao.getAllFreelancers();

            // Send freelancer list to JSP
            request.setAttribute("freelancers", freelancers);

            request.getRequestDispatcher(
                "/WEB-INF/admin/AdminFreelancers.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath() + "/error.jsp"
            );
        }
    }
}

