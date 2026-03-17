<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EMS - Login</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<%
String message = (String) request.getAttribute("message");
%>
</head>

<body class="bg-light">

<div class="container d-flex justify-content-center align-items-center" style="min-height: 100vh;">
    <div style="width: 100%; max-width: 400px;">

        
        <div class="card shadow-sm">
            <div class="card-header text-center fw-bold">
                Login
            </div>
            <div class="card-body">
                <form action="LoginController" method="post">
                    <div class="mb-3">
                        <input class="form-control" type="email" name="email" placeholder="Email" required>
                    </div>
                    <div class="mb-3">
                        <input class="form-control" type="password" name="password" placeholder="Password" required>
                    </div>
                    <div class="d-grid">
                        <button class="btn btn-primary" type="submit">Login</button>
                    </div>
                </form>
            </div>
        </div>

        
        <% if (message != null) { %>
        <div class="alert alert-danger mt-3 text-center" role="alert">
            <%=message%>
        </div>
        <% } %>

        <!-- Test Account Card -->
        <div class="card mt-3 border-warning shadow-sm">
            <div class="card-body p-3 text-muted small text-center">
                <strong>テスト用アカウント</strong><br>
                Admin: admin@gmail.com / 1234<br>
                User: user@gmail.com / 1234
            </div>
        </div>

    </div>
</div>

</body>
</html>