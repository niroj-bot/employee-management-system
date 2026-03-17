<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="ems.entity.Employee"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee - EMS</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">
<%
Employee employee = (Employee) request.getAttribute("employee");
%>
</head>
<body>
	<div class="container-fluid">
		<div class="row">
			<jsp:include page="../sidebar.jsp" />

			<div class="col-md-9 p-4">
				<jsp:include page="../banner.jsp" />

				 <div class="p-4">
					<div class="mb-3">
						<a href="EmployeeListController" class="btn btn-secondary">←
							Back to List</a>
					</div>

					<h3 class="mb-4">Edit Employee</h3>

					<div class="card">
						<div class="card-body">
							<form action="EditEmployeeController" method="post">
								<input type="hidden" name="empId"
									value="<%=employee.getEmpId()%>"> <input type="hidden"
									name="profilePicture" value="<%=employee.getProfilePicture()%>">

								<div class="mb-3">
									<label class="form-label">Name</label> <input type="text"
										class="form-control" name="name"
										value="<%=employee.getName()%>" required>
								</div>
								<div class="mb-3">
									<label class="form-label">Email</label> <input type="email"
										class="form-control" name="email"
										value="<%=employee.getEmail()%>" required>
								</div>
								<div class="mb-3">
									<label class="form-label">Password</label> <input
										type="password" class="form-control" name="password"
										value="<%=employee.getPassword()%>" required>
								</div>
								<div class="mb-3">
									<label class="form-label">Role</label> <select
										class="form-control" name="role" required>
										<option value="0"
											<%=employee.getRole() == 0 ? "selected" : ""%>>Employee</option>
										<option value="1"
											<%=employee.getRole() == 1 ? "selected" : ""%>>Admin</option>
									</select>
								</div>
								<div class="mb-3">
									<label class="form-label">Department</label> <select
										class="form-control" name="department">
										<option value="">-- Select Department --</option>
										<option value="IT"
											<%="IT".equals(employee.getDepartment()) ? "selected" : ""%>>IT</option>
										<option value="HR"
											<%="HR".equals(employee.getDepartment()) ? "selected" : ""%>>HR</option>
										<option value="Sales"
											<%="Sales".equals(employee.getDepartment()) ? "selected" : ""%>>Sales</option>
										<option value="Marketing"
											<%="Marketing".equals(employee.getDepartment()) ? "selected" : ""%>>Marketing</option>
										<option value="Finance"
											<%="Finance".equals(employee.getDepartment()) ? "selected" : ""%>>Finance</option>
										<option value="Operations"
											<%="Operations".equals(employee.getDepartment()) ? "selected" : ""%>>Operations</option>
										<option value="Customer Service"
											<%="Customer Service".equals(employee.getDepartment()) ? "selected" : ""%>>Customer
											Service</option>
										<option value="Administration"
											<%="Administration".equals(employee.getDepartment()) ? "selected" : ""%>>Administration</option>
									</select>
								</div>
								<div class="mb-3">
									<label class="form-label">Phone</label> <input type="text"
										class="form-control" name="phone"
										value="<%=employee.getPhone()%>">
								</div>
								<div class="mb-3">
									<label class="form-label">Address</label>
									<textarea class="form-control" name="address" rows="2"><%=employee.getAddress()%></textarea>
								</div>
								<div class="mb-3">
									<label class="form-label">Status</label> <select
										class="form-control" name="status" required>
										<option value="1"
											<%=employee.getStatus() == 1 ? "selected" : ""%>>Active</option>
										<option value="0"
											<%=employee.getStatus() == 0 ? "selected" : ""%>>Inactive</option>
									</select>
								</div>
								<button type="submit" class="btn btn-primary">Update
									Employee</button>
							</form>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
