<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
Integer userId = (Integer) session.getAttribute("userId");
if (userId != null) {
	response.sendRedirect("/Solvex/jsp/dashboard.jsp");
	return;
}
%>
<!DOCTYPE html>
<html>
<head>
<title>Login</title>
<link rel="stylesheet" href="/Solvex/css/login.css">
</head>
<body>
	<h2>Login</h2>
	<form action="../AuthController" method="post">
		<input type="hidden" name="action" value="login" /> <label>Username:</label><br>
		<input type="text" name="username" required><br> <label>Password:</label><br>
		<input type="password" name="password" required><br>

		<button type="submit">Login</button>
	</form>

	<p>
		Don't have an account? <a href="register.jsp">Register</a>
	</p>

</body>
</html>