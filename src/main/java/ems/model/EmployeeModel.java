package ems.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletContext;

import ems.entity.Employee;

public class EmployeeModel {
	
	public Employee findByEmailAndPassword(ServletContext context, String email, String password) {
		
		try {
			Class.forName("org.sqlite.JDBC");
			Connection conn = DriverManager.getConnection("jdbc:sqlite:" + context.getRealPath("WEB-INF/ems.db"));
			
			String sql = "select * from employee where email = ? and password = ? and status = 1";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setString(1, email);
			stmt.setString(2, password);
			
			ResultSet rs = stmt.executeQuery();
			
			if(rs.next()) {
				Employee emp = new Employee();
				emp.setEmpId(rs.getInt("emp_id"));
				emp.setName(rs.getString("name"));
				emp.setEmail(rs.getString("email"));
				emp.setPassword(rs.getString("password"));
				emp.setRole(rs.getInt("role"));
				emp.setDepartment(rs.getString("department"));
				emp.setPhone(rs.getString("phone"));
				emp.setAddress(rs.getString("address"));
				emp.setStatus(rs.getInt("status"));
				emp.setProfilePicture(rs.getString("profile_picture"));
				emp.setCreatedAt(rs.getString("created_at"));
				
				conn.close();
				return emp;
			}
			conn.close();
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return null;
	}
	
	public List<Employee> findAll(ServletContext context) {
		List<Employee> list = new ArrayList<>();
		
		try {
			Class.forName("org.sqlite.JDBC");
			Connection conn = DriverManager.getConnection("jdbc:sqlite:" + context.getRealPath("WEB-INF/ems.db"));
			
			String sql = "select * from employee order by emp_id";
			PreparedStatement stmt = conn.prepareStatement(sql);
			ResultSet rs = stmt.executeQuery();
			
			while(rs.next()) {
				Employee emp = new Employee();
				emp.setEmpId(rs.getInt("emp_id"));
				emp.setName(rs.getString("name"));
				emp.setEmail(rs.getString("email"));
				emp.setPassword(rs.getString("password"));
				emp.setRole(rs.getInt("role"));
				emp.setDepartment(rs.getString("department"));
				emp.setPhone(rs.getString("phone"));
				emp.setAddress(rs.getString("address"));
				emp.setStatus(rs.getInt("status"));
				emp.setProfilePicture(rs.getString("profile_picture"));
				emp.setCreatedAt(rs.getString("created_at"));
				list.add(emp);
			}
			conn.close();
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	public Employee findById(ServletContext context, int empId) {
		
		try {
			Class.forName("org.sqlite.JDBC");
			Connection conn = DriverManager.getConnection("jdbc:sqlite:" + context.getRealPath("WEB-INF/ems.db"));
			
			String sql = "select * from employee where emp_id = ?";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setInt(1, empId);
			
			ResultSet rs = stmt.executeQuery();
			
			if(rs.next()) {
				Employee emp = new Employee();
				emp.setEmpId(rs.getInt("emp_id"));
				emp.setName(rs.getString("name"));
				emp.setEmail(rs.getString("email"));
				emp.setPassword(rs.getString("password"));
				emp.setRole(rs.getInt("role"));
				emp.setDepartment(rs.getString("department"));
				emp.setPhone(rs.getString("phone"));
				emp.setAddress(rs.getString("address"));
				emp.setStatus(rs.getInt("status"));
				emp.setProfilePicture(rs.getString("profile_picture"));
				emp.setCreatedAt(rs.getString("created_at"));
				
				conn.close();
				return emp;
			}
			conn.close();
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return null;
	}
	
	public boolean isEmailExist(ServletContext context, String email) {
		
		try {
			Class.forName("org.sqlite.JDBC");
			Connection conn = DriverManager.getConnection("jdbc:sqlite:" + context.getRealPath("WEB-INF/ems.db"));
			
			String sql = "select * from employee where email = ?";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setString(1, email);
			
			ResultSet rs = stmt.executeQuery();
			
			if(rs.next()) {
				conn.close();
				return true;
			}
			conn.close();
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return false;
	}
	
	public void insert(ServletContext context, Employee emp) {
		
		try {
			Class.forName("org.sqlite.JDBC");
			Connection conn = DriverManager.getConnection("jdbc:sqlite:" + context.getRealPath("WEB-INF/ems.db"));
			
			String sql = "insert into employee(name, email, password, role, department, phone, address, status, profile_picture) values(?, ?, ?, ?, ?, ?, ?, ?, ?)";
			PreparedStatement stmt = conn.prepareStatement(sql);
			
			stmt.setString(1, emp.getName());
			stmt.setString(2, emp.getEmail());
			stmt.setString(3, emp.getPassword());
			stmt.setInt(4, emp.getRole());
			stmt.setString(5, emp.getDepartment());
			stmt.setString(6, emp.getPhone());
			stmt.setString(7, emp.getAddress());
			stmt.setInt(8, emp.getStatus());
			stmt.setString(9, emp.getProfilePicture());
			
			stmt.executeUpdate();
			conn.close();
			
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	public void update(ServletContext context, Employee emp) {
		
		try {
			Class.forName("org.sqlite.JDBC");
			Connection conn = DriverManager.getConnection("jdbc:sqlite:" + context.getRealPath("WEB-INF/ems.db"));
			
			String sql = "update employee set name = ?, email = ?, password = ?, role = ?, department = ?, phone = ?, address = ?, status = ?, profile_picture = ? where emp_id = ?";
			PreparedStatement stmt = conn.prepareStatement(sql);
			
			stmt.setString(1, emp.getName());
			stmt.setString(2, emp.getEmail());
			stmt.setString(3, emp.getPassword());
			stmt.setInt(4, emp.getRole());
			stmt.setString(5, emp.getDepartment());
			stmt.setString(6, emp.getPhone());
			stmt.setString(7, emp.getAddress());
			stmt.setInt(8, emp.getStatus());
			stmt.setString(9, emp.getProfilePicture());
			stmt.setInt(10, emp.getEmpId());
			
			stmt.executeUpdate();
			conn.close();
			
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	public void delete(ServletContext context, int empId) {
		
		try {
			Class.forName("org.sqlite.JDBC");
			Connection conn = DriverManager.getConnection("jdbc:sqlite:" + context.getRealPath("WEB-INF/ems.db"));
			
			String sql = "update employee set status = 0 where emp_id = ?";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setInt(1, empId);
			
			stmt.executeUpdate();
			conn.close();
			
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
}