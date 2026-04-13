package java_work;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class jobdao {

	private Connection getConnection() throws Exception {
		Class.forName("com.mysql.cj.jdbc.Driver");
		return DriverManager.getConnection("jdbc:mysql://localhost:3306/job_portal", "root", "ayush7697");
	}

	public List<job> getAllJobs() {
		List<job> list = new ArrayList<>();
		String sql = "select * from jobs";

		try (Connection con = getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {
				job j = new job();
				j.setId(rs.getInt("id"));
				j.setTitle(rs.getString("title"));
				j.setLocation(rs.getString("location"));
				j.setJobType(rs.getString("job_type"));
				j.setStatus(rs.getString("status"));
				list.add(j);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public boolean addJob(job j) {
		String sql = "INSERT INTO jobs (title, location, job_type, status) "
				+ "VALUES (?,?,?,?)";

		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, j.getTitle());
			ps.setString(2, j.getLocation());
			ps.setString(3, j.getJobType());
			ps.setString(4, j.getStatus());

			return ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	
	 public boolean deleteJob(int id) {
	        String sql = "DELETE FROM jobs WHERE id = ?";

	        try (Connection con = getConnection();
	        		PreparedStatement ps = con.prepareStatement(sql)) {

	            ps.setInt(1, id);
	            return ps.executeUpdate() > 0;

	        } catch (Exception e) {
	            e.printStackTrace();
	            return false;
	        }
	    }

	    public int countJobs() {
	        String sql = "SELECT COUNT(*) FROM jobs";
	        try (Connection con = getConnection();
	             PreparedStatement ps = con.prepareStatement(sql);
	             ResultSet rs = ps.executeQuery()) {
	            if (rs.next()) return rs.getInt(1);
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return 0;
	    }
}
