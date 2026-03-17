<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="ems.entity.Employee"%>
<%@ page import="ems.entity.Announcement"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Letterbox - EMS</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">
<%
Employee emp = (Employee) session.getAttribute("employee");
List<Announcement> announcements = (List<Announcement>) request.getAttribute("announcements");
%>
</head>
<body>
	<div class="container-fluid">
		<div class="row">
			<jsp:include page="sidebar.jsp" />

			<div class="col-md-9 p-4">
				<jsp:include page="banner.jsp" />

				 <div class="p-4">
					<div class="d-flex justify-content-between align-items-center mb-4">
						<h3>Letterbox</h3>
						<%
						if (emp.getRole() == 1) {
						%>
						<a
							href="<%=request.getContextPath()%>/admin/CreateAnnouncementController"
							class="btn btn-primary">Create Announcement</a>
						<%
						}
						%>
					</div>

					<div class="card">
						<div class="card-header">
							<strong>Inbox</strong>
						</div>
						<div class="list-group list-group-flush">
							<%
							if (announcements != null && announcements.size() > 0) {
								for (Announcement announcement : announcements) {
							%>
							<a
								href="ViewAnnouncementController?id=<%=announcement.getAnnouncementId()%>"
								class="list-group-item list-group-item-action">
								<div class="d-flex justify-content-between">
									<div>
										<h6 class="mb-1"><%=announcement.getTitle()%></h6>
										<small class="text-muted">From: <%=announcement.getSenderName()%></small>
									</div>
									<small class="text-muted"><%=announcement.getCreatedAt()%></small>
								</div>
							</a>
							<%
							}
							} else {
							%>
							<div class="list-group-item">
								<p class="text-muted mb-0">No announcements yet.</p>
							</div>
							<%
							}
							%>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
