package com.demo.servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.demo.dao.FreelancerDAO;
import com.demo.model.Freelancer;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private final FreelancerDAO freelancerDAO = new FreelancerDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		Integer id = FreelancerRequestHelper.resolveFreelancerId(req);
		if (id == null) {
			resp.sendRedirect(req.getContextPath() + "/dashboard");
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
			req.getRequestDispatcher("/ProfileDetails.jsp").forward(req, resp);
		} catch (SQLException e) {
			throw new ServletException("Database error while loading freelancer profile", e);
		}
	}
}
