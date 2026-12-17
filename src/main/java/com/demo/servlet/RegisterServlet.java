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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private final FreelancerDAO freelancerDAO = new FreelancerDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		req.getRequestDispatcher("/Register.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		Freelancer f = new Freelancer();
		String validationError = FreelancerRequestHelper.populateFromRequest(req, f, true);
		if (validationError != null) {
			req.setAttribute("errorMessage", validationError);
			req.setAttribute("freelancer", f);
			req.getRequestDispatcher("/Register.jsp").forward(req, resp);
			return;
		}

		try {
			if (freelancerDAO.emailExists(f.getEmail())) {
				req.setAttribute("errorMessage", "An account with this email already exists.");
				req.setAttribute("freelancer", f);
				req.getRequestDispatcher("/Register.jsp").forward(req, resp);
				return;
			}

			if (freelancerDAO.registerFreelancer(f)) {
				f.setPassword(null);
				HttpSession session = req.getSession(true);
				session.setAttribute("loggedInUser", f);
				resp.sendRedirect(req.getContextPath() + "/profile?id=" + f.getId() + "&msg=registered");
			} else {
				req.setAttribute("errorMessage", "Registration failed. Please try again.");
				req.setAttribute("freelancer", f);
				req.getRequestDispatcher("/Register.jsp").forward(req, resp);
			}
		} catch (SQLException e) {
			throw new ServletException("Database error during freelancer registration", e);
		}
	}
}
