<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="ems.entity.Employee"%>
<%@ page import="java.util.List"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Announcement - EMS</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">
<%
List<Employee> employees = (List<Employee>) request.getAttribute("employees");
String errorMessage = (String) request.getAttribute("errorMessage");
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
						<a href="<%=request.getContextPath()%>/LetterboxController"
							class="btn btn-secondary">← Back to Letterbox</a>
					</div>

					<h3 class="mb-4">Create Announcement</h3>

					<%
					if (errorMessage != null) {
					%>
					<div class="alert alert-danger" role="alert">
						<%=errorMessage%>
					</div>
					<%
					}
					%>

					<div class="card">
						<div class="card-body">
							<form action="CreateAnnouncementController" method="post">
								<div class="mb-3">
									<label class="form-label">Send To <span
										class="text-danger">*</span></label> <select class="form-control"
										name="recipientId" required>
										<option value="">-- Select Recipient --</option>
										<option value="all">📢 All Employees</option>
										<option disabled>───────────────</option>
										<%
										if (employees != null && employees.size() > 0) {
											boolean hasEmployees = false;
											for (Employee e : employees) {
												if (e.getRole() == 0) { 
											hasEmployees = true;
										%>
										<option value="<%=e.getEmpId()%>">👤
											<%=e.getName()%> (<%=e.getEmail()%>)
										</option>
										<%
										}
										}
										if (!hasEmployees) {
										%>
										<option value="" disabled>No employees found</option>
										<%
										}
										} else {
										%>
										<option value="" disabled>No employees available</option>
										<%
										}
										%>
									</select> <small class="text-muted">Select "All Employees" to
										broadcast or choose a specific employee</small>
								</div>
								<div class="mb-3">
									<label class="form-label">Title <span
										class="text-danger">*</span></label> <input type="text"
										class="form-control" name="title" required>
								</div>
								<div class="mb-3">
									<label class="form-label">Content <span
										class="text-danger">*</span></label>
									<textarea class="form-control" name="content" rows="10"
										required></textarea>
								</div>
								<button type="submit" class="btn btn-primary">Send
									Message</button>
							</form>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
