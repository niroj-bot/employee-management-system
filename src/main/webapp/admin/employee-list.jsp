<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="ems.entity.Employee"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee List - EMS</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">
<%
List<Employee> employees = (List<Employee>) request.getAttribute("employees");
%>
</head>
<body>
	<div class="container-fluid">
		<div class="row">
			<jsp:include page="../sidebar.jsp" />

			<div class="col-md-9 p-4">
				<jsp:include page="../banner.jsp" />

				 <div class="p-4">
					<div class="d-flex justify-content-between align-items-center mb-4">
						<h3>Employee Management</h3>
						<a href="AddEmployeeController" class="btn btn-primary">Add
							Employee</a>
					</div>

					<table class="table table-striped table-bordered">
						<thead>
							<tr>
								<th>ID</th>
								<th>Name</th>
								<th>Email</th>
								<th>Role</th>
								<th>Department</th>
								<th>Phone</th>
								<th>Status</th>
								<th>Actions</th>
							</tr>
						</thead>
						<tbody>
							<%
							if (employees != null) {
								for (Employee e : employees) {
							%>
							<tr>
								<td><%=e.getEmpId()%></td>
								<td><%=e.getName()%></td>
								<td><%=e.getEmail()%></td>
								<td><%=e.getRole() == 1 ? "Admin" : "Employee"%></td>
								<td><%=e.getDepartment()%></td>
								<td><%=e.getPhone()%></td>
								<td><%=e.getStatus() == 1 ? "Active" : "Inactive"%></td>
								<td><a href="EditEmployeeController?id=<%=e.getEmpId()%>"
									class="btn btn-sm btn-warning">Edit</a> <a
									href="DeleteEmployeeController?id=<%=e.getEmpId()%>"
									class="btn btn-sm btn-danger"
									onclick="return confirm('Deactivate this employee?')">Deactivate</a>
								</td>
							</tr>
							<%
							}
							}
							%>
						</tbody>
					</table>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
