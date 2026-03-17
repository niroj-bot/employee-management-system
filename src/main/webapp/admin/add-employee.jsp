<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Employee - EMS</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">
<%
String message = (String) request.getAttribute("message");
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

					<h3 class="mb-4">Add New Employee</h3>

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
									<label class="form-label">Name</label> <input type="text"
										class="form-control" name="name" required>
								</div>
								<div class="mb-3">
									<label class="form-label">Email</label> <input type="email"
										class="form-control" name="email" required>
								</div>
								<div class="mb-3">
									<label class="form-label">Password</label> <input
										type="password" class="form-control" name="password" required>
								</div>
								<div class="mb-3">
									<label class="form-label">Role</label> <select
										class="form-control" name="role" required>
										<option value="0">Employee</option>
										<option value="1">Admin</option>
									</select>
								</div>
								<div class="mb-3">
									<label class="form-label">Department</label> <select
										class="form-control" name="department">
										<option value="">-- Select Department --</option>
										<option value="IT">IT</option>
										<option value="HR">HR</option>
										<option value="Sales">Sales</option>
										<option value="Marketing">Marketing</option>
										<option value="Finance">Finance</option>
										<option value="Operations">Operations</option>
										<option value="Customer Service">Customer Service</option>
										<option value="Administration">Administration</option>
									</select>
								</div>
								<div class="mb-3">
									<label class="form-label">Phone</label> <input type="text"
										class="form-control" name="phone">
								</div>
								<div class="mb-3">
									<label class="form-label">Address</label>
									<textarea class="form-control" name="address" rows="2"></textarea>
								</div>
								<button type="submit" class="btn btn-primary">Add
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
