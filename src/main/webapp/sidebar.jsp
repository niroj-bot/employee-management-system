<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="ems.entity.Employee" %>
<%
Employee sidebarEmp = (Employee) session.getAttribute("employee");
String profilePic = sidebarEmp.getProfilePicture() != null ? sidebarEmp.getProfilePicture() : "default-avatar.png";
String currentPage = request.getRequestURI();
%>
<div class="col-md-3 bg-light p-3" style="min-height: 100vh;">
	<div class="text-center mb-4">
		<h4>Mypage</h4>
	</div>
	
	<div class="card text-center mb-4">
		<div class="card-body">
			<img src="<%=request.getContextPath()%>/uploads/profiles/<%=profilePic%>" 
			     alt="Profile" class="rounded-circle mb-2" 
			     style="width: 100px; height: 100px; object-fit: cover;" 
			     onerror="this.src='<%=request.getContextPath()%>/uploads/profiles/default-avatar.png'">
			<h6 class="mb-1"><%=sidebarEmp.getName()%></h6>
			<a href="<%=request.getContextPath()%>/LogoutController" class="btn btn-sm btn-outline-danger mt-2">Logout</a>
		</div>
	</div>
	
	<div class="list-group">
		<a href="<%=request.getContextPath()%>/dashboard.jsp" 
		   class="list-group-item list-group-item-action <%=currentPage.contains("dashboard") ? "active" : ""%>">
			Top
		</a>
		<a href="<%=request.getContextPath()%>/LetterboxController" 
		   class="list-group-item list-group-item-action <%=currentPage.contains("letterbox") || currentPage.contains("announcement") ? "active" : ""%>">
			Letterbox
		</a>
		<a href="<%=request.getContextPath()%>/ProfileController" 
		   class="list-group-item list-group-item-action <%=currentPage.contains(" profile") ? "active": ""%>">
			Profile Settings
		</a>
		<%
		if(sidebarEmp.getRole() == 1) {
		%>
		<a href="<%=request.getContextPath()%>/admin/EmployeeListController" 
		   class="list-group-item list-group-item-action list-group-item-warning">
			Employee Management
		</a>
		<%
		}
		%>
	</div>
</div>
