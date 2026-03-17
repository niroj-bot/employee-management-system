package ems.controller.admin;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import ems.entity.Employee;
import ems.model.EmployeeModel;

@WebServlet("/admin/EmployeeListController")
public class EmployeeListController extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		// Model
		EmployeeModel em = new EmployeeModel();
		List<Employee> employees = em.findAll(getServletContext());
		
		// View
		request.setAttribute("employees", employees);
		request.getRequestDispatcher("/admin/employee-list.jsp").forward(request, response);
	}
}