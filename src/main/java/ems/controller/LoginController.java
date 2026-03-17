package ems.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import ems.entity.Employee;
import ems.model.EmployeeModel;

@WebServlet("/LoginController")
public class LoginController extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		// 1. Parameter
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		
		// 2. Model
		EmployeeModel em = new EmployeeModel();
		Employee employee = em.findByEmailAndPassword(getServletContext(), email, password);
		
		// 3. View
		if(employee == null) {
			request.setAttribute("message", "Invalid email or password");
			request.getRequestDispatcher("/login.jsp").forward(request, response);
		} else {
			HttpSession session = request.getSession();
			session.setAttribute("employee", employee);
			
			response.sendRedirect("dashboard.jsp");
			
			
		}
	}
}