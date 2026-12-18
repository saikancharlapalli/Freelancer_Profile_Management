
package com.demo.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.demo.model.Admin;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check Admin login
        if (session == null) {

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp"
            );
            return;
        }

        // Check Admin object and role
        Admin admin = (Admin) session.getAttribute("admin");
        String role = (String) session.getAttribute("role");

        if (admin == null || !"ADMIN".equals(role)) {

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp?msg=invalid"
            );
            return;
        }
        
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");

        // Forward to Admin Dashboard
        request.getRequestDispatcher(
            "/WEB-INF/admin/AdminDashboard.jsp"
        ).forward(request, response);
    }
}
