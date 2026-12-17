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

@WebServlet("/delete")
public class DeleteFreelancerServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private final FreelancerDAO freelancerDAO = new FreelancerDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		resp.sendRedirect(req.getContextPath() + "/dashboard");
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		Integer id = FreelancerRequestHelper.parsePositiveInt(req.getParameter("id"));
		if (id == null) {
			resp.sendRedirect(req.getContextPath() + "/dashboard?msg=notFound");
			return;
		}

		try {
			boolean deleted = freelancerDAO.deleteFreelancer(id);
			if (deleted) {
				HttpSession session = req.getSession(false);
				if (session != null) {
					Object userObj = session.getAttribute("loggedInUser");
					if (userObj instanceof Freelancer && ((Freelancer) userObj).getId() == id) {
						session.removeAttribute("loggedInUser");
					}
				}
				resp.sendRedirect(req.getContextPath() + "/dashboard?msg=deleted");
			} else {
				resp.sendRedirect(req.getContextPath() + "/dashboard?msg=notFound");
			}
		} catch (SQLException e) {
			throw new ServletException("Database error while deleting freelancer profile", e);
		}
	}
}
