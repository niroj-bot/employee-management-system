<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="aiwa.entity.Employee" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Employee</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<%
	String message = (String) request.getAttribute("message");
	Employee emp = (Employee) session.getAttribute("employee");
%>
</head>
<body>
	<div class="container mt-4">
		<div class="d-flex justify-content-between align-items-center mb-3">
			<h3>Add New Employee</h3>
			<a href="EmployeeListController" class="btn btn-secondary">Back</a>
		</div>
		
		<%
		if (message != null) {
		%>
		<div class="alert alert-danger" role="alert">
			<%=message%>
		</div>
		<%
		}
		%>
		
		<div class="card">
			<div class="card-body">
				<form action="AddEmployeeController" method="post">
					<div class="mb-3">
						<label class="form-label">Name</label>
						<input type="text" class="form-control" name="name" required>
					</div>
					<div class="mb-3">
						<label class="form-label">Email</label>
						<input type="email" class="form-control" name="email" required>
					</div>
					<div class="mb-3">
						<label class="form-label">Password</label>
						<input type="password" class="form-control" name="password" required>
					</div>
					<div class="mb-3">
						<label class="form-label">Role</label>
						<select class="form-control" name="role" required>
							<option value="0">Employee</option>
							<option value="1">Admin</option>
						</select>
					</div>
					<div class="mb-3">
						<label class="form-label">Department</label>
						<input type="text" class="form-control" name="department">
					</div>
					<div class="mb-3">
						<label class="form-label">Phone</label>
						<input type="text" class="form-control" name="phone">
					</div>
					<div class="mb-3">
						<label class="form-label">Address</label>
						<textarea class="form-control" name="address" rows="2"></textarea>
					</div>
					<button type="submit" class="btn btn-primary">Add Employee</button>
				</form>
			</div>
		</div>
	</div>
</body>
</html>
