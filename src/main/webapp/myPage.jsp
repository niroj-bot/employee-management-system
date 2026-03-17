<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="aiwa.entity.Employee" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Page</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<%
Employee employee = (Employee) session.getAttribute("employee");
String message = (String) request.getAttribute("message");
%>
</head>
<body>
	<div class="container mt-4">
		<div class="d-flex justify-content-between align-items-center mb-3">
			<h3>My Page</h3>
			<div>
				<span class="me-3">Welcome, <%=employee.getName()%></span>
				<a href="../LogoutController" class="btn btn-sm btn-danger">Logout</a>
			</div>
		</div>
		
		<%
		if (message != null) {
		%>
		<div class="alert alert-success" role="alert">
			<%=message%>
		</div>
		<%
		}
		%>
		
		<div class="card">
			<div class="card-body">
				<form action="MyPageController" method="post">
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
					<button type="submit" class="btn btn-primary">Update Profile</button>
				</form>
			</div>
		</div>
	</div>
</body>
</html>
