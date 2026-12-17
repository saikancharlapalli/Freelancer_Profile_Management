package com.demo.servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.demo.dao.FreelancerDAO;
import com.demo.model.Freelancer;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private final FreelancerDAO freelancerDAO = new FreelancerDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		req.getRequestDispatcher("/Login.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		String email = FreelancerRequestHelper.trimParam(req, "email");
		String password = FreelancerRequestHelper.trimParam(req, "password");

		if (FreelancerRequestHelper.isBlank(email) || FreelancerRequestHelper.isBlank(password)) {
			req.setAttribute("errorMessage", "Email and password are required.");
			req.getRequestDispatcher("/Login.jsp").forward(req, resp);
			return;
		}

		try {
			Freelancer user = freelancerDAO.authenticate(email, password);
			if (user != null) {
				HttpSession session = req.getSession(true);
				session.setAttribute("loggedInUser", user);
				resp.sendRedirect(req.getContextPath() + "/dashboard?msg=welcome");
			} else {
				req.setAttribute("errorMessage", "Invalid email or password.");
				req.getRequestDispatcher("/Login.jsp").forward(req, resp);
			}
		} catch (SQLException e) {
			throw new ServletException("Database error during login", e);
		}
	}
}
