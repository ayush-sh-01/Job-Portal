package java_work;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDao {
	private final String DRIVER = "com.mysql.cj.jdbc.Driver";
	private final String URL = "jdbc:mysql://localhost:3306/JOB_PORTAL";
	private final String PASSWORD = "ayush7697";
	private final String USERNAME = "root";

	public Connection getConnection() {

		Connection con = null;

		try {
			Class.forName(DRIVER);
			con = DriverManager.getConnection(URL, USERNAME, PASSWORD);

		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
		}

		return con;
	}

	public List<Employee> getEmployeesByDept(String departmentName) {
		List<Employee> list = new ArrayList<>();
		try (Connection con = getConnection();
				PreparedStatement ps = con.prepareStatement("SELECT * FROM employees WHERE departmentName = ?")) {

			ps.setString(1, departmentName);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Employee e = new Employee();
				e.setId(rs.getInt("id"));
				e.setName(rs.getString("name"));
				e.setEmail(rs.getString("email"));
				e.setPhone(rs.getString("phone"));
				e.setRole(rs.getString("role"));
				e.setDepartmentName(rs.getString("departmentName"));
				list.add(e);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public List<Employee> getAllEmployees() {
		List<Employee> list = new ArrayList<>();
		try (Connection con = getConnection();
				PreparedStatement ps = con.prepareStatement("SELECT * FROM employees");
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {
				Employee e = new Employee();
				e.setId(rs.getInt("id"));
				e.setName(rs.getString("name"));
				e.setEmail(rs.getString("email"));
				e.setPhone(rs.getString("phone"));
				e.setRole(rs.getString("role"));
				e.setDepartmentName(rs.getString("departmentName"));
				list.add(e);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public int countEmployees() {
		int count = 0;
		try (Connection con = getConnection();
				PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM employees");
				ResultSet rs = ps.executeQuery()) {
			if (rs.next())
				count = rs.getInt(1);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return count;
	}

	public int addEmployee(Employee e) {

		int i = 0;
		try (Connection con = getConnection();
				PreparedStatement ps = con.prepareStatement(
						"INSERT INTO employees (name, email, phone, role, departmentName) VALUES (?,?,?,?,?)")) {

			ps.setString(1, e.getName());
			ps.setString(2, e.getEmail());
			ps.setString(3, e.getPhone());
			ps.setString(4, e.getRole());
			ps.setString(5, e.getDepartmentName());

			i = ps.executeUpdate();

			if (i != 0) {
				System.out.println("success");
			} else {
				System.out.println("Error in dao save method");
			}

		} catch (Exception ex) {
			ex.printStackTrace();
		}

		return i;
	}

}
