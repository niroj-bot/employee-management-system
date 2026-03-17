<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="ems.entity.Employee"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile - EMS</title>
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
					<div class="mb-3">
						<a href="ProfileController" class="btn btn-secondary">← Back
							to Profile</a>
					</div>

					<h3 class="mb-4">Edit Profile</h3>

					<div class="card">
						<div class="card-body">
							<form action="ProfileController" method="post"
								enctype="multipart/form-data">
								<div class="text-center mb-4">
									<img
										src="<%=request.getContextPath()%>/uploads/profiles/<%=profilePic%>"
										alt="Profile" class="rounded-circle mb-2"
										style="width: 150px; height: 150px; object-fit: cover;"
										onerror="this.src='<%=request.getContextPath()%>/uploads/profiles/default-avatar.png'">
									<div>
										<label class="btn btn-sm btn-outline-primary"> Change
											Picture <input type="file" name="profilePicture"
											accept="image/*" style="display: none;">
										</label>
									</div>
								</div>

								<div class="mb-3">
									<label class="form-label">Name</label> <input type="text"
										class="form-control" name="name" value="<%=emp.getName()%>"
										required>
								</div>
								<div class="mb-3">
									<label class="form-label">Email</label> <input type="email"
										class="form-control" name="email" value="<%=emp.getEmail()%>"
										required>
								</div>
								<div class="mb-3">
									<label class="form-label">Password</label> <input
										type="password" class="form-control" name="password"
										value="<%=emp.getPassword()%>" required>
								</div>
								<div class="mb-3">
									<label class="form-label">Department</label> <select
										class="form-control" name="department">
										<option value="">-- Select Department --</option>
										<option value="IT"
											<%="IT".equals(emp.getDepartment()) ? "selected" : ""%>>IT</option>
										<option value="HR"
											<%="HR".equals(emp.getDepartment()) ? "selected" : ""%>>HR</option>
										<option value="Sales"
											<%="Sales".equals(emp.getDepartment()) ? "selected" : ""%>>Sales</option>
										<option value="Marketing"
											<%="Marketing".equals(emp.getDepartment()) ? "selected" : ""%>>Marketing</option>
										<option value="Finance"
											<%="Finance".equals(emp.getDepartment()) ? "selected" : ""%>>Finance</option>
										<option value="Operations"
											<%="Operations".equals(emp.getDepartment()) ? "selected" : ""%>>Operations</option>
										<option value="Customer Service"
											<%="Customer Service".equals(emp.getDepartment()) ? "selected" : ""%>>Customer
											Service</option>
										<option value="Administration"
											<%="Administration".equals(emp.getDepartment()) ? "selected" : ""%>>Administration</option>
									</select>
								</div>
								<div class="mb-3">
									<label class="form-label">Phone</label> <input type="text"
										class="form-control" name="phone"
										value="<%=emp.getPhone() != null ? emp.getPhone() : ""%>">
								</div>
								<div class="mb-3">
									<label class="form-label">Address</label>
									<textarea class="form-control" name="address" rows="2"><%=emp.getAddress() != null ? emp.getAddress() : ""%></textarea>
								</div>
								<button type="submit" class="btn btn-primary">Update
									Profile</button>
							</form>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
