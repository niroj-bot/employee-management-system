<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="ems.entity.Employee"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile Settings - EMS</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">
<%
Employee emp = (Employee) session.getAttribute("employee");
String profilePic = emp.getProfilePicture() != null ? emp.getProfilePicture() : "default-avatar.png";
%>
</head>
<body>
	<div class="container-fluid">
		<div class="row">
			<jsp:include page="sidebar.jsp" />

			<div class="col-md-9 p-4">
				<jsp:include page="banner.jsp" />

				 <div class="p-4">
					<h3 class="mb-4">Profile Settings</h3>

					<div class="card">
						<div class="card-body">
							<div class="text-center mb-4">
								<img
									src="<%=request.getContextPath()%>/uploads/profiles/<%=profilePic%>"
									alt="Profile" class="rounded-circle"
									style="width: 150px; height: 150px; object-fit: cover;"
									onerror="this.src='<%=request.getContextPath()%>/uploads/profiles/default-avatar.png'">
							</div>

							<table class="table table-borderless">
								<tr>
									<th width="200">Name:</th>
									<td><%=emp.getName()%></td>
								</tr>
								<tr>
									<th>Email:</th>
									<td><%=emp.getEmail()%></td>
								</tr>
								<tr>
									<th>Role:</th>
									<td><%=emp.getRole() == 1 ? "Admin" : "Employee"%></td>
								</tr>
								<tr>
									<th>Department:</th>
									<td><%=emp.getDepartment() != null ? emp.getDepartment() : "-"%></td>
								</tr>
								<tr>
									<th>Phone:</th>
									<td><%=emp.getPhone() != null ? emp.getPhone() : "-"%></td>
								</tr>
								<tr>
									<th>Address:</th>
									<td><%=emp.getAddress() != null ? emp.getAddress() : "-"%></td>
								</tr>
							</table>

							<div class="text-center mt-4">
								<a href="ProfileController?action=edit" class="btn btn-primary">Edit
									Profile</a>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
