<!-- user.jsp -->
<%@ page import="java.util.List"%>
<%@ page import="cbl.models.User"%>
<%@ page import="cbl.dao.UserDAO"%>
<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<%
String message = request.getParameter("msg");
List<User> users = new UserDAO().getAllUsers();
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
			<h2>User Management</h2>

			<%
			if (message != null) {
			%>
			<p><%=message%></p>
			<%
			}
			%>

			<form class="user-form" action="/Solvex/AuthController" method="post">
				<input type="hidden" name="action" value="create" /> <input
					type="text" name="username" placeholder="UserName" required><br>
				<input type="password" name="password" placeholder="Password"
					required />
				<button type="submit">Add User</button>
			</form>

			<table>
				<thead>
					<tr>
						<th>ID</th>
						<th>Username</th>
						<th>Actions</th>
					</tr>
				</thead>
				<tbody>
					<%
					for (User u : users) {
					%>
					<tr>
						<td><%=u.getId()%></td>
						<td><%=u.getUsername()%></td>
						<td class="actions"><i class="fas fa-edit"
							onclick="editUser(<%=u.getId()%>, '<%=u.getUsername()%>')"></i> <i
							class="fas fa-trash-alt" onclick="confirmDelete(<%=u.getId()%>)"></i></td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>
		</div>
	</div>
	<!-- Delete Confirmation Dialog -->
	<div id="deleteDialog" class="dialog">
		<div class="dialog-content">
			<h3>Confirm Delete</h3>
			<p>Are you sure you want to delete this user?</p>
			<form method="post" action="../UserController">
				<input type="hidden" name="action" value="delete" /> <input
					type="hidden" id="deleteId" name="id" />
				<button type="button" onclick="closeDeleteDialog()">Cancel</button>
				<button type="submit">Delete</button>
			</form>
		</div>
	</div>

	<!-- Edit Dialog -->
	<div id="editDialog" class="dialog">
		<div class="dialog-content">
			<h3>Edit User</h3>
			<form action="../UserController" method="post">
				<input type="hidden" name="action" value="update" /> <input
					type="hidden" name="id" id="editId" /> <input type="text"
					name="username" id="editUsername" placeholder="Username" required /> <br>
					<input type="password"
					name="password" placeholder="Password (Optional)"/>
				<!-- Optional: Add password update here if needed -->
				<div
					style="display: flex; justify-content: flex-end; gap: 10px; margin-top: 15px;">
					<button type="button" class="edit-btn" onclick="closeEditDialog()">Cancel</button>
					<button type="submit" class="comment-btn">Update</button>
				</div>
			</form>
		</div>
	</div>


	<script>
	
	let editIdInput, editUsernameInput;
	
    function confirmDelete(id) {
        document.getElementById('deleteId').value = id;
        document.getElementById('deleteDialog').style.display = 'flex';
    }
    function closeDeleteDialog() {
        document.getElementById('deleteDialog').style.display = 'none';
    }
    
	function editUser(id, username) {
		document.getElementById('editDialog').style.display = 'flex';
		editIdInput.value = id;
		editUsernameInput.value = username;
	}

	function closeEditDialog() {
		document.getElementById('editDialog').style.display = 'none';
	}

	window.onload = () => {
		editIdInput = document.getElementById('editId');
		editUsernameInput = document.getElementById('editUsername');
	};
</script>
</body>
</html>
