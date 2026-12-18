
package com.demo.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.demo.model.FreelanceJob;
import com.demo.util.DBConnection;

public class FreelanceJobDAO {

    public List<FreelanceJob> getPublishedJobs() {

        List<FreelanceJob> jobs = new ArrayList<>();

        String sql = "SELECT job_id, job_title, job_description, "
                   + "required_skills, budget, job_type, "
                   + "experience_required, job_status, created_at "
                   + "FROM freelance_jobs "
                   + "WHERE job_status = 'PUBLISHED' "
                   + "ORDER BY created_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                FreelanceJob job = new FreelanceJob();

                job.setJobId(rs.getInt("job_id"));
                job.setJobTitle(rs.getString("job_title"));
                job.setJobDescription(
                        rs.getString("job_description"));
                job.setRequiredSkills(
                        rs.getString("required_skills"));
                job.setBudget(rs.getBigDecimal("budget"));
                job.setJobType(rs.getString("job_type"));
                job.setExperienceRequired(
                        rs.getString("experience_required"));
                job.setJobStatus(rs.getString("job_status"));
                job.setCreatedAt(rs.getTimestamp("created_at"));

                jobs.add(job);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return jobs;
    }
}
