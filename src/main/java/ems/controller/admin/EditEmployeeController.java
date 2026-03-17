package ems.controller.admin;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import ems.entity.Employee;
import ems.model.EmployeeModel;

@WebServlet("/admin/EditEmployeeController")
public class EditEmployeeController extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		int empId = Integer.parseInt(request.getParameter("id"));
		
		EmployeeModel em = new EmployeeModel();
		Employee employee = em.findById(getServletContext(), empId);
		
		request.setAttribute("employee", employee);
		request.getRequestDispatcher("/admin/edit-employee.jsp").forward(request, response);
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		// 1. Parameter
		request.setCharacterEncoding("UTF-8");
		
		int empId = Integer.parseInt(request.getParameter("empId"));
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String role = request.getParameter("role");
		String department = request.getParameter("department");
		String phone = request.getParameter("phone");
		String address = request.getParameter("address");
		String status = request.getParameter("status");
		String profilePicture = request.getParameter("profilePicture");
		
		// 2. Model
		Employee employee = new Employee();
		employee.setEmpId(empId);
		employee.setName(name);
		employee.setEmail(email);
		employee.setPassword(password);
		employee.setRole(Integer.parseInt(role));
		employee.setDepartment(department);
		employee.setPhone(phone);
		employee.setAddress(address);
		employee.setProfilePicture(profilePicture);
		employee.setStatus(Integer.parseInt(status));
		
		EmployeeModel em = new EmployeeModel();
		em.update(getServletContext(), employee);
		
		// 3. View
		response.sendRedirect("EmployeeListController");
	}
}