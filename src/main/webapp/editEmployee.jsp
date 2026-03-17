<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="aiwa.entity.Employee" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<%
Employee employee = (Employee) request.getAttribute("employee");
%>
</head>
<body>
	<div class="container mt-4">
		<div class="d-flex justify-content-between align-items-center mb-3">
			<h3>Edit Employee</h3>
			<a href="EmployeeListController" class="btn btn-secondary">Back</a>
		</div>
		
		<div class="card">
			<div class="card-body">
				<form action="EditEmployeeController" method="post">
					<input type="hidden" name="empId" value="<%=employee.getEmpId()%>">
					
					<div class="mb-3">
						<label class="form-label">Name</label>
						<input type="text" class="form-control" name="name" value="<%=employee.getName()%>" required>
					</div>
					<div class="mb-3">
						<label class="form-label">Email</label>
						<input type="email" class="form-control" name="email" value="<%=employee.getEmail()%>" required>
					</div>
					<div class="mb-3">
						<label class="form-label">Password</label>
						<input type="password" class="form-control" name="password" value="<%=employee.getPassword()%>" required>
					</div>
					<div class="mb-3">
						<label class="form-label">Role</label>
						<select class="form-control" name="role" required>
							<option value="0" <%=employee.getRole() == 0 ? "selected" : ""%>>Employee</option>
							<option value="1" <%=employee.getRole() == 1 ? "selected" : ""%>>Admin</option>
						</select>
					</div>
					<div class="mb-3">
						<label class="form-label">Department</label>
						<input type="text" class="form-control" name="department" value="<%=employee.getDepartment()%>">
					</div>
					<div class="mb-3">
						<label class="form-label">Phone</label>
						<input type="text" class="form-control" name="phone" value="<%=employee.getPhone()%>">
					</div>
					<div class="mb-3">
						<label class="form-label">Address</label>
						<textarea class="form-control" name="address" rows="2"><%=employee.getAddress()%></textarea>
					</div>
					<div class="mb-3">
						<label class="form-label">Status</label>
						<select class="form-control" name="status" required>
							<option value="1" <%=employee.getStatus() == 1 ? "selected" : ""%>>Active</option>
							<option value="0" <%=employee.getStatus() == 0 ? "selected" : ""%>>Inactive</option>
						</select>
					</div>
					<button type="submit" class="btn btn-primary">Update Employee</button>
				</form>
			</div>
		</div>
	</div>
</body>
</html>
