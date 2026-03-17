package ems.controller.admin;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import ems.model.EmployeeModel;

@WebServlet("/admin/DeleteEmployeeController")
public class DeleteEmployeeController extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		int empId = Integer.parseInt(request.getParameter("id"));
		
		EmployeeModel em = new EmployeeModel();
		em.delete(getServletContext(), empId);
		
		response.sendRedirect("EmployeeListController");
	}
}