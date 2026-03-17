package ems.controller;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import ems.entity.Employee;
import ems.model.EmployeeModel;

@WebServlet("/ProfileController")
@MultipartConfig
public class ProfileController extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		String action = request.getParameter("action");
		
		if("edit".equals(action)) {
			request.getRequestDispatcher("/profile-edit.jsp").forward(request, response);
		} else {
			request.getRequestDispatcher("/profile.jsp").forward(request, response);
		}
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		// 1. Parameter
		request.setCharacterEncoding("UTF-8");
		
		HttpSession session = request.getSession();
		Employee currentEmp = (Employee) session.getAttribute("employee");
		
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String department = request.getParameter("department");
		String phone = request.getParameter("phone");
		String address = request.getParameter("address");
		
		
		Part filePart = request.getPart("profilePicture");
		String fileName = currentEmp.getProfilePicture();
		
		if(filePart != null && filePart.getSize() > 0) {
			fileName = "profile_" + currentEmp.getEmpId() + "_" + System.currentTimeMillis() + ".jpg";
			String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads" + File.separator + "profiles";
			
			File uploadDir = new File(uploadPath);
			if (!uploadDir.exists()) {
				uploadDir.mkdirs();
			}
			
			filePart.write(uploadPath + File.separator + fileName);
		}
		
		// 2. Model
		currentEmp.setName(name);
		currentEmp.setEmail(email);
		currentEmp.setPassword(password);
		currentEmp.setDepartment(department);
		currentEmp.setPhone(phone);
		currentEmp.setAddress(address);
		currentEmp.setProfilePicture(fileName);
		
		EmployeeModel em = new EmployeeModel();
		em.update(getServletContext(), currentEmp);
		
		// Update session
		session.setAttribute("employee", currentEmp);
		
		// 3. View
		response.sendRedirect("ProfileController");
	}
}