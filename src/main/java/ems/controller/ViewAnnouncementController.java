package ems.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import ems.entity.Announcement;
import ems.model.AnnouncementModel;

@WebServlet("/ViewAnnouncementController")
public class ViewAnnouncementController extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		int announcementId = Integer.parseInt(request.getParameter("id"));
		
		// Model
		AnnouncementModel am = new AnnouncementModel();
		Announcement announcement = am.findById(getServletContext(), announcementId);
		
		// View
		request.setAttribute("announcement", announcement);
		request.getRequestDispatcher("/view-announcement.jsp").forward(request, response);
	}
}