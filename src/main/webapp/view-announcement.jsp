<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="ems.entity.Employee"%>
<%@ page import="ems.entity.Announcement"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Announcement - EMS</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">
<%
Announcement announcement = (Announcement) request.getAttribute("announcement");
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
						<a href="<%=request.getContextPath()%>/LetterboxController"
							class="btn btn-secondary">← Back to Letterbox</a>
					</div>

					<div class="card">
						<div class="card-header">
							<h5 class="mb-0"><%=announcement.getTitle()%></h5>
						</div>
						<div class="card-body">
							<div class="mb-3">
								<small class="text-muted"> <strong>From:</strong> <%=announcement.getSenderName()%>
									| <strong>Date:</strong> <%=announcement.getCreatedAt()%>
								</small>
							</div>
							<hr>
							<div style="white-space: pre-wrap;"><%=announcement.getContent()%></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
