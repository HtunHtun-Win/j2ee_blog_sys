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
<title>Register</title>
<link rel="stylesheet" type="text/css" href="../css/register.css">
</head>
<body>
	<h2>User Registration</h2>
	<form action="../AuthController" method="post">
		<input type="hidden" name="action" value="register" /> <label>Username:</label><br>
		<input type="text" name="username" required><br> <label>Password:</label><br>
		<input type="password" name="password" required><br>

		<button type="submit">Register</button>
	</form>

	<p>
		Already have an account? <a href="login.jsp">Login here</a>
	</p>
</body>
</html>
