package ems.controller.admin;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import ems.entity.Employee;
import ems.model.EmployeeModel;

@WebServlet("/admin/AddEmployeeController")
public class AddEmployeeController extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		request.getRequestDispatcher("/admin/add-employee.jsp").forward(request, response);
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		// 1. Parameter
		request.setCharacterEncoding("UTF-8");
		
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String role = request.getParameter("role");
		String department = request.getParameter("department");
		String phone = request.getParameter("phone");
		String address = request.getParameter("address");
		
		// 2. Model
		EmployeeModel em = new EmployeeModel();
		
		if(em.isEmailExist(getServletContext(), email)) {
			request.setAttribute("message", "Email already exists");
			request.getRequestDispatcher("/admin/add-employee.jsp").forward(request, response);
			return;
		}
		
		Employee employee = new Employee();
		employee.setName(name);
		employee.setEmail(email);
		employee.setPassword(password);
		employee.setRole(Integer.parseInt(role));
		employee.setDepartment(department);
		employee.setPhone(phone);
		employee.setAddress(address);
		employee.setProfilePicture("default-avatar.png");
		employee.setStatus(1);
		
		em.insert(getServletContext(), employee);
		
		// 3. View
		response.sendRedirect("EmployeeListController");
	}
}