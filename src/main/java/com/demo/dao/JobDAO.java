
package com.demo.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.demo.model.Job;
import com.demo.util.DBConnection;

public class JobDAO {

    // Add new job
    public boolean addJob(Job job) {

        String sql = "INSERT INTO freelance_jobs "
                + "(job_title, job_description, required_skills, "
                + "budget, job_type, experience_required, job_status) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, job.getJobTitle());
            ps.setString(2, job.getJobDescription());
            ps.setString(3, job.getRequiredSkills());
            ps.setDouble(4, job.getBudget());
            ps.setString(5, job.getJobType());
            ps.setString(6, job.getExperienceRequired());
            ps.setString(7, job.getJobStatus());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // View all jobs for Admin
    public List<Job> getAllJobs() {

        List<Job> jobs = new ArrayList<>();

        String sql = "SELECT * FROM freelance_jobs ORDER BY created_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Job job = new Job();

                job.setJobId(rs.getInt("job_id"));
                job.setJobTitle(rs.getString("job_title"));
                job.setJobDescription(rs.getString("job_description"));
                job.setRequiredSkills(rs.getString("required_skills"));
                job.setBudget(rs.getDouble("budget"));
                job.setJobType(rs.getString("job_type"));
                job.setExperienceRequired(rs.getString("experience_required"));
                job.setJobStatus(rs.getString("job_status"));
                job.setCreatedAt(rs.getTimestamp("created_at"));

                jobs.add(job);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return jobs;
    }

    // Find job by ID
    public Job getJobById(int jobId) {

        Job job = null;

        String sql = "SELECT * FROM freelance_jobs WHERE job_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, jobId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    job = new Job();

                    job.setJobId(rs.getInt("job_id"));
                    job.setJobTitle(rs.getString("job_title"));
                    job.setJobDescription(rs.getString("job_description"));
                    job.setRequiredSkills(rs.getString("required_skills"));
                    job.setBudget(rs.getDouble("budget"));
                    job.setJobType(rs.getString("job_type"));
                    job.setExperienceRequired(rs.getString("experience_required"));
                    job.setJobStatus(rs.getString("job_status"));
                    job.setCreatedAt(rs.getTimestamp("created_at"));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return job;
    }

    // Update job
    public boolean updateJob(Job job) {

        String sql = "UPDATE freelance_jobs SET "
                + "job_title = ?, job_description = ?, "
                + "required_skills = ?, budget = ?, job_type = ?, "
                + "experience_required = ? WHERE job_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, job.getJobTitle());
            ps.setString(2, job.getJobDescription());
            ps.setString(3, job.getRequiredSkills());
            ps.setDouble(4, job.getBudget());
            ps.setString(5, job.getJobType());
            ps.setString(6, job.getExperienceRequired());
            ps.setInt(7, job.getJobId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Delete job
    public boolean deleteJob(int jobId) {

        String sql = "DELETE FROM freelance_jobs WHERE job_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, jobId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Publish job
    public boolean publishJob(int jobId) {

        String sql = "UPDATE freelance_jobs SET job_status = 'PUBLISHED' "
                + "WHERE job_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, jobId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}

