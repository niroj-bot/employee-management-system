package ems.controller.admin;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import ems.entity.Announcement;
import ems.entity.Employee;
import ems.model.AnnouncementModel;
import ems.model.EmployeeModel;

@WebServlet("/admin/CreateAnnouncementController")
public class CreateAnnouncementController extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
	
		EmployeeModel em = new EmployeeModel();
		List<Employee> employees = em.findAll(getServletContext());
		
		request.setAttribute("employees", employees);
		request.getRequestDispatcher("/admin/create-announcement.jsp").forward(request, response);
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		// 1. Parameter
		request.setCharacterEncoding("UTF-8");
		
		HttpSession session = request.getSession();
		Employee admin = (Employee) session.getAttribute("employee");
		
		String recipientId = request.getParameter("recipientId");
		String title = request.getParameter("title");
		String content = request.getParameter("content");
		
	
		if(recipientId == null || recipientId.trim().isEmpty()) {
		
			EmployeeModel em = new EmployeeModel();
			List<Employee> employees = em.findAll(getServletContext());
			
			request.setAttribute("employees", employees);
			request.setAttribute("errorMessage", "Please select a recipient");
			request.getRequestDispatcher("/admin/create-announcement.jsp").forward(request, response);
			return;
		}
		
		// 2. Model
		AnnouncementModel am = new AnnouncementModel();
		
	
		if("all".equals(recipientId)) {
		
			EmployeeModel em = new EmployeeModel();
			List<Employee> employees = em.findAll(getServletContext());
			
			for(Employee e : employees) {
				if(e.getRole() == 0) {
					Announcement announcement = new Announcement();
					announcement.setSenderId(admin.getEmpId());
					announcement.setRecipientId(e.getEmpId());
					announcement.setTitle(title);
					announcement.setContent(content);
					am.insert(getServletContext(), announcement);
				}
			}
			
			
			Announcement adminCopy = new Announcement();
			adminCopy.setSenderId(admin.getEmpId());
			adminCopy.setRecipientId(admin.getEmpId());
			adminCopy.setTitle("[TO: All Employees] " + title);
			adminCopy.setContent(content);
			am.insert(getServletContext(), adminCopy);
			
		} else {
		
			EmployeeModel em = new EmployeeModel();
			Employee recipient = em.findById(getServletContext(), Integer.parseInt(recipientId));
			
			Announcement announcement = new Announcement();
			announcement.setSenderId(admin.getEmpId());
			announcement.setRecipientId(Integer.parseInt(recipientId));
			announcement.setTitle(title);
			announcement.setContent(content);
			am.insert(getServletContext(), announcement);
			
			
			Announcement adminCopy = new Announcement();
			adminCopy.setSenderId(admin.getEmpId());
			adminCopy.setRecipientId(admin.getEmpId());
			adminCopy.setTitle("[TO: " + recipient.getName() + "] " + title);
			adminCopy.setContent(content);
			am.insert(getServletContext(), adminCopy);
		}
		
		// 3. View
		response.sendRedirect("../LetterboxController");
	}
}