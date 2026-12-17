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

@WebServlet("/update-profile")
public class UpdateProfileServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private final FreelancerDAO freelancerDAO = new FreelancerDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		Integer id = FreelancerRequestHelper.resolveFreelancerId(req);
		if (id == null) {
			resp.sendRedirect(req.getContextPath() + "/Login.jsp?msg=loginRequired");
			return;
		}

		try {
			Freelancer f = freelancerDAO.getFreelancerById(id);
			if (f == null) {
				resp.sendRedirect(req.getContextPath() + "/dashboard?msg=notFound");
				return;
			}
			req.setAttribute("freelancer", f);
			req.setAttribute("loaded", Boolean.TRUE);
			req.getRequestDispatcher("/ProfileForm.jsp").forward(req, resp);
		} catch (SQLException e) {
			throw new ServletException("Database error while loading edit profile form", e);
		}
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		Integer id = FreelancerRequestHelper.parsePositiveInt(req.getParameter("id"));
		if (id == null) {
			resp.sendRedirect(req.getContextPath() + "/dashboard?msg=notFound");
			return;
		}

		Freelancer f = new Freelancer();
		f.setId(id);
		String validationError = FreelancerRequestHelper.populateFromRequest(req, f, false);
		if (validationError != null) {
			req.setAttribute("errorMessage", validationError);
			req.setAttribute("freelancer", f);
			req.setAttribute("loaded", Boolean.TRUE);
			req.getRequestDispatcher("/ProfileForm.jsp").forward(req, resp);
			return;
		}

		try {
			if (freelancerDAO.emailExistsForOtherId(f.getEmail(), f.getId())) {
				req.setAttribute("errorMessage", "Another account already uses this email address.");
				req.setAttribute("freelancer", f);
				req.setAttribute("loaded", Boolean.TRUE);
				req.getRequestDispatcher("/ProfileForm.jsp").forward(req, resp);
				return;
			}

			if (freelancerDAO.updateFreelancer(f)) {
				HttpSession session = req.getSession(false);
				if (session != null) {
					Object userObj = session.getAttribute("loggedInUser");
					if (userObj instanceof Freelancer && ((Freelancer) userObj).getId() == f.getId()) {
						f.setPassword(null);
						session.setAttribute("loggedInUser", f);
					}
				}
				resp.sendRedirect(req.getContextPath() + "/profile?id=" + f.getId() + "&msg=updated");
			} else {
				resp.sendRedirect(req.getContextPath() + "/dashboard?msg=notFound");
			}
		} catch (SQLException e) {
			throw new ServletException("Database error while updating freelancer profile", e);
		}
	}
}
