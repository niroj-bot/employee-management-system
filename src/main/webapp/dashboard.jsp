<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="ems.entity.Employee"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard - EMS</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">
<%
Employee emp = (Employee) session.getAttribute("employee");
%>
</head>
<body>
	<div class="container-fluid">
		<div class="row">
			<jsp:include page="sidebar.jsp" />

			<div class="col-md-9 p-4">
				<jsp:include page="banner.jsp" />

				 <div class="p-4">
					<h3 class="mb-4">Top</h3>

					<div class="card">
						<div class="card-body">
							<h4 class="card-title">
								Welcome to Employee Management System,
								<%=emp.getName()%>!
							</h4>
							<p class="card-text mt-3">We're pleased to have you in our
								system. This is your personal dashboard where you can manage
								your profile and stay updated with company announcements.</p>

							<div class="mt-4">
								<h6>
									<strong>📬 Letterbox:</strong>
								</h6>
								<p>Check your letterbox for important notifications and
									announcements from management. Stay informed about company
									updates and events.</p>

								<h6 class="mt-3">
									<strong>👤 Profile Settings:</strong>
								</h6>
								<p>Update your personal information, change your password,
									and manage your profile picture. Keep your contact details up
									to date.</p>

								<%
							if (emp.getRole() == 1) {
							%>
								<h6 class="mt-3">
									<strong>👥 Employee Management:</strong>
								</h6>
								<p>As an admin, you can view all employees, add new staff
									members, update employee information, and send announcements to
									the team.</p>
								<%
							}
							%>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
