
package com.demo.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.demo.dao.AdminDAO;
import com.demo.dao.FreelancerDAO;
import com.demo.model.Admin;
import com.demo.model.Freelancer;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private AdminDAO adminDAO;
    private FreelancerDAO freelancerDAO;

    @Override
    public void init() throws ServletException {
        adminDAO = new AdminDAO();
        freelancerDAO = new FreelancerDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null ||
            email.trim().isEmpty() || password.isEmpty()) {

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp?msg=empty"
            );
            return;
        }

        try {

            // First check Admin account
            Admin admin = adminDAO.login(email.trim(), password);

            if (admin != null) {

                HttpSession oldSession = request.getSession(false);

                if (oldSession != null) {
                    oldSession.invalidate();
                }

                HttpSession session = request.getSession(true);

                session.setAttribute("admin", admin);
                session.setAttribute("role", "ADMIN");

                response.sendRedirect(
                    request.getContextPath() + "/admin/dashboard"
                );

                return;
            }

            // If not Admin, check Freelancer account
            Freelancer freelancer =
                freelancerDAO.login(email.trim(), password);

            if (freelancer != null) {

                HttpSession oldSession = request.getSession(false);

                if (oldSession != null) {
                    oldSession.invalidate();
                }

                HttpSession session = request.getSession(true);

                session.setAttribute("freelancer", freelancer);
                session.setAttribute("role", "FREELANCER");

                response.sendRedirect(
                    request.getContextPath() + "/dashboard"
                );

            } else {

                response.sendRedirect(
                    request.getContextPath() + "/Login.jsp?msg=invalid"
                );
                return;
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp?msg=error"
            );
        }
    }
}
