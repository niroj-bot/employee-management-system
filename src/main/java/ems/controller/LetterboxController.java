package ems.controller;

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

@WebServlet("/LetterboxController")
public class LetterboxController extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		HttpSession session = request.getSession();
		Employee employee = (Employee) session.getAttribute("employee");
		
		
		AnnouncementModel am = new AnnouncementModel();
		List<Announcement> announcements = am.findByRecipient(getServletContext(), employee.getEmpId());
		
		// View
		request.setAttribute("announcements", announcements);
		request.getRequestDispatcher("/letterbox.jsp").forward(request, response);
	}
}