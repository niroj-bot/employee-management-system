package ems.filter;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import ems.entity.Employee;

@WebFilter("/*")
public class AuthFilter implements Filter {

	public void init(FilterConfig filterConfig) throws ServletException {
	}

	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
			throws IOException, ServletException {
		
		HttpServletRequest req = (HttpServletRequest) request;
		HttpServletResponse res = (HttpServletResponse) response;
		
		String uri = req.getRequestURI();
		HttpSession session = req.getSession(false);
		
		// Public pages and resources
		if(uri.endsWith("login.jsp") || uri.endsWith("LoginController") || uri.contains("/uploads/")) {
			chain.doFilter(request, response);
			return;
		}
		
		// Check if user is logged in
		if(session == null || session.getAttribute("employee") == null) {
			res.sendRedirect("login.jsp");
			return;
		}
		
		Employee emp = (Employee) session.getAttribute("employee");
		
		// Admin-only pages
		if(uri.contains("admin/") && emp.getRole() != 1) {
			req.setAttribute("message", "Access denied. Admin only.");
			req.getRequestDispatcher("/dashboard.jsp").forward(request, response);
			return;
		}
		
		chain.doFilter(request, response);
	}

	public void destroy() {
	}
}