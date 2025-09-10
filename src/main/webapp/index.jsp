<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" session="true"%>
<%
Integer userId = (Integer) session.getAttribute("userId");
if (userId != null) {
	response.sendRedirect("jsp/home.jsp");
	return;
}
%>
<!DOCTYPE html>
<html>
<head>
<title>Welcome</title>
<link rel="stylesheet" href="css/login.css">
</head>
<body>
	<h1>Welcome to the Blog</h1>
	<h2>Creat your own community. Share your idea. Get feedback.</h2>
	<a href="jsp/login.jsp">Login</a> |
	<a href="jsp/register.jsp">Register</a> |
	<a href="jsp/home.jsp">Check</a>
</body>
</html>
