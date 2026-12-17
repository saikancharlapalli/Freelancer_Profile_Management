package com.demo.servlet;

import java.io.UnsupportedEncodingException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import com.demo.model.Freelancer;

/**
 * Shared request parsing and validation helpers for Freelancer servlets.
 */
final class FreelancerRequestHelper {

	private FreelancerRequestHelper() {
	}

	static String populateFromRequest(HttpServletRequest req, Freelancer f, boolean requirePassword)
			throws UnsupportedEncodingException {
		req.setCharacterEncoding("UTF-8");

		String fullName = trimParam(req, "fullName");
		String email = trimParam(req, "email");
		String password = trimParam(req, "password");
		String title = trimParam(req, "title");
		String skills = trimParam(req, "skills");
		String expYearsRaw = trimParam(req, "experienceYears");
		String expDetails = trimParam(req, "experienceDetails");
		String portfolioTitle = trimParam(req, "portfolioTitle");
		String portfolioUrl = trimParam(req, "portfolioUrl");
		String portfolioDetails = trimParam(req, "portfolioDetails");
		String hourlyRateRaw = trimParam(req, "hourlyRate");

		f.setFullName(fullName);
		f.setEmail(email);
		f.setPassword(password);
		f.setTitle(title);
		f.setSkills(skills);
		f.setExperienceDetails(expDetails);
		f.setPortfolioTitle(portfolioTitle);
		f.setPortfolioUrl(portfolioUrl);
		f.setPortfolioDetails(portfolioDetails);

		if (isBlank(fullName) || isBlank(email) || isBlank(title) || isBlank(skills)
				|| isBlank(expDetails) || isBlank(portfolioTitle) || isBlank(portfolioDetails)) {
			return "Please fill in all required profile, skills, experience, and portfolio fields.";
		}
		if (requirePassword && isBlank(password)) {
			return "Password is required for registration.";
		}

		Integer years = parseNonNegativeInt(expYearsRaw);
		if (years == null) {
			return "Experience years must be a valid whole number (0 or greater).";
		}
		f.setExperienceYears(years);

		Double rate = parsePositiveDouble(hourlyRateRaw);
		if (rate == null) {
			return "Hourly rate must be a positive number greater than 0.";
		}
		f.setHourlyRate(rate);

		return null;
	}

	static Integer parsePositiveInt(String raw) {
		if (isBlank(raw)) {
			return null;
		}
		try {
			int value = Integer.parseInt(raw.trim());
			return value > 0 ? value : null;
		} catch (NumberFormatException e) {
			return null;
		}
	}

	static Integer parseNonNegativeInt(String raw) {
		if (isBlank(raw)) {
			return null;
		}
		try {
			int value = Integer.parseInt(raw.trim());
			return value >= 0 ? value : null;
		} catch (NumberFormatException e) {
			return null;
		}
	}

	static Double parsePositiveDouble(String raw) {
		if (isBlank(raw)) {
			return null;
		}
		try {
			double value = Double.parseDouble(raw.trim());
			return value > 0 ? value : null;
		} catch (NumberFormatException e) {
			return null;
		}
	}

	static String trimParam(HttpServletRequest req, String name) {
		String val = req.getParameter(name);
		return val == null ? "" : val.trim();
	}

	static boolean isBlank(String val) {
		return val == null || val.trim().isEmpty();
	}

	static Integer resolveFreelancerId(HttpServletRequest req) {
		Integer paramId = parsePositiveInt(req.getParameter("id"));
		if (paramId != null) {
			return paramId;
		}
		HttpSession session = req.getSession(false);
		if (session != null) {
			Object userObj = session.getAttribute("loggedInUser");
			if (userObj instanceof Freelancer) {
				int sessionId = ((Freelancer) userObj).getId();
				return sessionId > 0 ? sessionId : null;
			}
		}
		return null;
	}
}
