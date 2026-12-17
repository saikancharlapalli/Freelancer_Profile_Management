package com.demo.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.demo.dao.FreelancerDAO;
import com.demo.model.Freelancer;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private final FreelancerDAO freelancerDAO = new FreelancerDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		String keyword = FreelancerRequestHelper.trimParam(req, "keyword");
		String maxRateRaw = FreelancerRequestHelper.trimParam(req, "maxRate");
		Double maxRate = FreelancerRequestHelper.parsePositiveDouble(maxRateRaw);

		try {
			List<Freelancer> freelancers = freelancerDAO.searchFreelancers(keyword, maxRate);
			req.setAttribute("freelancerList", freelancers);
			req.setAttribute("keyword", keyword);
			req.setAttribute("maxRate", maxRateRaw);
			req.setAttribute("loaded", Boolean.TRUE);
			req.getRequestDispatcher("/DashBoard.jsp").forward(req, resp);
		} catch (SQLException e) {
			throw new ServletException("Database error while loading freelancer dashboard", e);
		}
	}
}
