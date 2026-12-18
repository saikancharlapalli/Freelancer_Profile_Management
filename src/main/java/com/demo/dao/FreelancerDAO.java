package com.demo.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.demo.model.Freelancer;
import com.demo.util.DBConnection;

public class FreelancerDAO {

    // 1. CREATE - Add Freelancer
    public boolean addFreelancer(Freelancer f) {

        String sql = "INSERT INTO freelancers "
                + "(full_name, email, password, title, skills, "
                + "experience_years, experience_details, "
                + "portfolio_title, portfolio_url, "
                + "portfolio_details, hourly_rate) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, f.getFullName());
            ps.setString(2, f.getEmail());
            ps.setString(3, f.getPassword());
            ps.setString(4, f.getTitle());
            ps.setString(5, f.getSkills());
            ps.setInt(6, f.getExperienceYears());
            ps.setString(7, f.getExperienceDetails());
            ps.setString(8, f.getPortfolioTitle());
            ps.setString(9, f.getPortfolioUrl());
            ps.setString(10, f.getPortfolioDetails());
            ps.setDouble(11, f.getHourlyRate());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // 2. READ - Get All Freelancers
    public List<Freelancer> getAllFreelancers() {

        List<Freelancer> list = new ArrayList<>();

        String sql = "SELECT * FROM freelancers";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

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
                f.setAccountStatus(rs.getString("account_status"));

                list.add(f);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    // 3. READ - Get Freelancer By ID
    public Freelancer getFreelancerById(int id) {

        Freelancer f = null;

        String sql = "SELECT * FROM freelancers WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    f = new Freelancer();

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
                    f.setAccountStatus(rs.getString("account_status"));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return f;
    }

    // 4. UPDATE - Update Freelancer

public boolean updateFreelancer(Freelancer f) {

    String sql = "UPDATE freelancers SET "
            + "full_name = ?, title = ?, skills = ?, "
            + "experience_years = ?, experience_details = ?, "
            + "portfolio_title = ?, portfolio_url = ?, "
            + "portfolio_details = ? "
            + "WHERE id = ?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, f.getFullName());
        ps.setString(2, f.getTitle());
        ps.setString(3, f.getSkills());
        ps.setInt(4, f.getExperienceYears());
        ps.setString(5, f.getExperienceDetails());
        ps.setString(6, f.getPortfolioTitle());
        ps.setString(7, f.getPortfolioUrl());
        ps.setString(8, f.getPortfolioDetails());
        ps.setInt(9, f.getId());

        return ps.executeUpdate() > 0;

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return false;
}


    // 5. DELETE - Delete Freelancer
    public boolean deleteFreelancer(int id) {

        String sql = "DELETE FROM freelancers WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // LOGIN - Verify Freelancer Credentials
    public Freelancer login(String email, String password) {

        Freelancer f = null;

        String sql = "SELECT * FROM freelancers WHERE email = ? AND password = ? AND account_status = 'ACTIVE'";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    f = new Freelancer();

                    f.setId(rs.getInt("id"));
                    f.setFullName(rs.getString("full_name"));
                    f.setEmail(rs.getString("email"));
                    f.setTitle(rs.getString("title"));
                    f.setSkills(rs.getString("skills"));
                    f.setExperienceYears(rs.getInt("experience_years"));
                    f.setHourlyRate(rs.getDouble("hourly_rate"));
                    f.setAccountStatus(rs.getString("account_status"));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return f;
    }
    



public boolean updateHourlyRate(int id, double hourlyRate) {

    String sql = "UPDATE freelancers SET hourly_rate = ? WHERE id = ?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setDouble(1, hourlyRate);
        ps.setInt(2, id);

        return ps.executeUpdate() > 0;

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return false;
}


public boolean updateAdminDetails(int id, double hourlyRate,
                                  String accountStatus) {

    String sql = "UPDATE freelancers SET hourly_rate = ?, " +
                 "account_status = ? WHERE id = ?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setDouble(1, hourlyRate);
        ps.setString(2, accountStatus);
        ps.setInt(3, id);

        int rows = ps.executeUpdate();

        return rows > 0;

    } catch (Exception e) {
        e.printStackTrace();
    }

    return false;
}



    
}
