
package com.demo.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.HashSet;
import java.util.Set;
import java.util.HashMap;
import java.util.Map;

import com.demo.model.Application;
import com.demo.util.DBConnection;

public class ApplicationDAO {

    // 1. GET ALL APPLICATIONS
    public List<Application> getAllApplications() {

        List<Application> list = new ArrayList<>();

        String sql =
            "SELECT a.application_id, a.freelancer_id, a.job_id, " +
            "a.application_date, a.status, " +
            "f.full_name, f.email, " +
            "j.job_title " +
            "FROM applications a " +
            "JOIN freelancers f ON a.freelancer_id = f.id " +
            "JOIN freelance_jobs j ON a.job_id = j.job_id " +
            "ORDER BY a.application_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Application app = new Application();

                app.setApplicationId(
                    rs.getInt("application_id"));

                app.setFreelancerId(
                    rs.getInt("freelancer_id"));

                app.setJobId(
                    rs.getInt("job_id"));

                app.setFreelancerName(
                    rs.getString("full_name"));

                app.setFreelancerEmail(
                    rs.getString("email"));

                app.setJobTitle(
                    rs.getString("job_title"));

                app.setApplicationDate(
                    rs.getTimestamp("application_date"));

                app.setStatus(
                    rs.getString("status"));

                list.add(app);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }


    // 2. UPDATE APPLICATION STATUS
    public boolean updateApplicationStatus(
            int applicationId, String status) {

        String sql =
            "UPDATE applications SET status = ? " +
            "WHERE application_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, applicationId);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }
    
    public boolean applyForJob(int freelancerId, int jobId) {

        String sql = "INSERT INTO applications "
                   + "(freelancer_id, job_id, application_date, status) "
                   + "SELECT ?, ?, NOW(), 'PENDING' "
                   + "FROM freelance_jobs "
                   + "WHERE job_id = ? AND job_status = 'PUBLISHED' "
                   + "AND NOT EXISTS ("
                   + "SELECT 1 FROM applications "
                   + "WHERE freelancer_id = ? AND job_id = ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, freelancerId);
            ps.setInt(2, jobId);
            ps.setInt(3, jobId);
            ps.setInt(4, freelancerId);
            ps.setInt(5, jobId);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }
    
    public boolean hasApplied(int freelancerId, int jobId) {

        String sql = "SELECT application_id FROM applications "
                   + "WHERE freelancer_id = ? AND job_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, freelancerId);
            ps.setInt(2, jobId);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }
    public Set<Integer> getAppliedJobIds(int freelancerId) {

        Set<Integer> appliedJobIds = new HashSet<>();

        String sql = "SELECT job_id FROM applications WHERE freelancer_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, freelancerId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    appliedJobIds.add(rs.getInt("job_id"));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return appliedJobIds;
    }
 // GET APPLICATION STATUS FOR LOGGED-IN FREELANCER

    public Map<Integer, String> getApplicationStatuses(int freelancerId) {

        Map<Integer, String> statuses = new HashMap<>();

        String sql = "SELECT job_id, status FROM applications "
                   + "WHERE freelancer_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, freelancerId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    int jobId = rs.getInt("job_id");

                    String status = rs.getString("status");

                    statuses.put(jobId, status);
                }
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return statuses;
    }

}

