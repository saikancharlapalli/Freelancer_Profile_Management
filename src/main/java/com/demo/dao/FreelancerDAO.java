package com.demo.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.demo.model.Freelancer;
import com.demo.util.DBConnection;
import com.demo.util.PasswordUtil;

/**
 * JDBC Data Access Object handling CRUD, search, and authentication
 * operations against the MySQL freelancers table.
 */
public class FreelancerDAO {

	private static final String SELECT_COLUMNS =
			"id, full_name, email, title, skills, experience_years, experience_details, "
			+ "portfolio_title, portfolio_url, portfolio_details, hourly_rate";

	public boolean emailExists(String email) throws SQLException {
		String sql = "SELECT 1 FROM freelancers WHERE email = ?";
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, email);
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next();
			}
		}
	}

	public boolean emailExistsForOtherId(String email, int excludeId) throws SQLException {
		String sql = "SELECT 1 FROM freelancers WHERE email = ? AND id <> ?";
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, email);
			ps.setInt(2, excludeId);
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next();
			}
		}
	}

	public boolean registerFreelancer(Freelancer f) throws SQLException {
		String sql = "INSERT INTO freelancers ("
				+ "full_name, email, password, title, skills, experience_years, "
				+ "experience_details, portfolio_title, portfolio_url, portfolio_details, hourly_rate"
				+ ") VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setString(1, f.getFullName());
			ps.setString(2, f.getEmail());
			ps.setString(3, PasswordUtil.sha256(f.getPassword()));
			ps.setString(4, f.getTitle());
			ps.setString(5, f.getSkills());
			ps.setInt(6, f.getExperienceYears());
			ps.setString(7, f.getExperienceDetails());
			ps.setString(8, f.getPortfolioTitle());
			ps.setString(9, f.getPortfolioUrl());
			ps.setString(10, f.getPortfolioDetails());
			ps.setDouble(11, f.getHourlyRate());

			int rows = ps.executeUpdate();
			if (rows > 0) {
				try (ResultSet keys = ps.getGeneratedKeys()) {
					if (keys.next()) {
						f.setId(keys.getInt(1));
					}
				}
				return true;
			}
			return false;
		}
	}

	public Freelancer authenticate(String email, String plainPassword) throws SQLException {
		String sql = "SELECT " + SELECT_COLUMNS + " FROM freelancers WHERE email = ? AND password = ?";
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, email);
			ps.setString(2, PasswordUtil.sha256(plainPassword));
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next() ? mapRow(rs) : null;
			}
		}
	}

	public List<Freelancer> getAllFreelancers() throws SQLException {
		return searchFreelancers(null, null);
	}

	public List<Freelancer> searchFreelancers(String keyword, Double maxRate) throws SQLException {
		StringBuilder sql = new StringBuilder("SELECT ").append(SELECT_COLUMNS).append(" FROM freelancers WHERE 1=1");
		List<Object> params = new ArrayList<>();

		if (keyword != null && !keyword.trim().isEmpty()) {
			String like = "%" + keyword.trim() + "%";
			sql.append(" AND (full_name LIKE ? OR title LIKE ? OR skills LIKE ?)");
			params.add(like);
			params.add(like);
			params.add(like);
		}
		if (maxRate != null && maxRate > 0) {
			sql.append(" AND hourly_rate <= ?");
			params.add(maxRate);
		}
		sql.append(" ORDER BY id DESC");

		List<Freelancer> list = new ArrayList<>();
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(sql.toString())) {
			for (int i = 0; i < params.size(); i++) {
				ps.setObject(i + 1, params.get(i));
			}
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					list.add(mapRow(rs));
				}
			}
		}
		return list;
	}

	public Freelancer getFreelancerById(int id) throws SQLException {
		String sql = "SELECT " + SELECT_COLUMNS + " FROM freelancers WHERE id = ?";
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next() ? mapRow(rs) : null;
			}
		}
	}

	public boolean updateFreelancer(Freelancer f) throws SQLException {
		String sql = "UPDATE freelancers SET "
				+ "full_name = ?, email = ?, title = ?, skills = ?, experience_years = ?, "
				+ "experience_details = ?, portfolio_title = ?, portfolio_url = ?, "
				+ "portfolio_details = ?, hourly_rate = ? "
				+ "WHERE id = ?";

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, f.getFullName());
			ps.setString(2, f.getEmail());
			ps.setString(3, f.getTitle());
			ps.setString(4, f.getSkills());
			ps.setInt(5, f.getExperienceYears());
			ps.setString(6, f.getExperienceDetails());
			ps.setString(7, f.getPortfolioTitle());
			ps.setString(8, f.getPortfolioUrl());
			ps.setString(9, f.getPortfolioDetails());
			ps.setDouble(10, f.getHourlyRate());
			ps.setInt(11, f.getId());
			return ps.executeUpdate() > 0;
		}
	}

	public boolean deleteFreelancer(int id) throws SQLException {
		String sql = "DELETE FROM freelancers WHERE id = ?";
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, id);
			return ps.executeUpdate() > 0;
		}
	}

	private Freelancer mapRow(ResultSet rs) throws SQLException {
		Freelancer f = new Freelancer();
		f.setId(rs.getInt("id"));
		f.setFullName(rs.getString("full_name"));
		f.setEmail(rs.getString("email"));
		f.setTitle(rs.getString("title"));
		f.setSkills(rs.getString("skills"));
		f.setExperienceYears(rs.getInt("experience_years"));
		f.setExperienceDetails(rs.getString("experience_details"));
		f.setPortfolioTitle(rs.getString("portfolio_title"));
		f.setPortfolioUrl(rs.getString("portfolio_url"));
		f.setPortfolioDetails(rs.getString("portfolio_details"));
		f.setHourlyRate(rs.getDouble("hourly_rate"));
		return f;
	}
}
