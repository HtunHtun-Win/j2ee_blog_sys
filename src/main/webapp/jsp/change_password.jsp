<!-- user.jsp -->
<%@ page import="java.util.List"%>
<%@ page import="cbl.models.User"%>
<%@ page import="cbl.dao.UserDAO"%>
<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<%
String message = request.getParameter("msg");
int userId = 0;
String userName = "Guest";
if (session.getAttribute("userId") != null) {
	userId = (int) session.getAttribute("userId");
	userName = (String) session.getAttribute("userName");
}
%>
<!DOCTYPE html>
<html>
<head>
<title>User Management</title>
<link rel="stylesheet" href="/Solvex/css/home.css">
<link rel="stylesheet" href="/Solvex/css/user.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
</head>
<body>
	<div class="container">
		<!-- Sidebar -->
		<nav class="sidebar">
			<div class="logo-container">
				<img alt="logo" src="/Solvex/img/Solvex.png" class="logo">
			</div>
			<h4 class="uname">User : <%= userName %></h4>
			<ul>
				<li><a href="home.jsp">Home</a></li>
				<%
				if (userId != 0) {
				%>
				<li><a href="home.jsp?userId=<%=userId%>">My Posts</a></li>
				<li><a href="/Solvex/jsp/usersearch.jsp">Search By User</a></li>
				<%
				if (userId == 1) {
				%>
				<li><a href="/Solvex/jsp/pending_list.jsp">Pending Post</a></li>
				<li><a href="/Solvex/jsp/user.jsp">Users</a></li>
				<%
				}
				%>
				<li><a href="/Solvex/jsp/change_password.jsp">Change Password</a></li>
				<li><a href="about.jsp">About Us</a></li>
				<li><a href="../LogoutController">Logout</a></li>
				<%
				} else {
				%>
				<li><a href="/Solvex/">Login</a></li>
				<%
				}
				%>
			</ul>
		</nav>

		<div class="main-content">
			<h2>Change Password</h2>

			<%
			if (message != null) {
			%>
			<p><%=message%></p>
			<%
			}
			%>

			<form class="user-form" action="/Solvex/AuthController" method="post">
				<input type="hidden" name="action" value="change" />
				<input type="hidden" name="uid" value="<%=userId%>" />
				<input type="password" name="cpass" placeholder="Current Password" required><br>
				<input type="password" name="password" placeholder="New Password"
					required />
				<button type="submit">Change</button>
			</form>
		</div>
	</div>

</body>
</html>
