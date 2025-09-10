<%@page import="cbl.dao.PostDAO"%>
<%@page import="cbl.models.Post"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
int postId = Integer.parseInt(request.getParameter("id"));
/*Post post = new PostDAO().getPostsByUserId((int) session.getAttribute("userId")).stream()
		.filter(p -> p.getId() == postId).findFirst().orElse(null);*/
Post post = new PostDAO().getPostById(postId);
int userId = (int) session.getAttribute("userId");
%>
<html>
<head>
<title>Edit Post</title>
<link rel="stylesheet" href="/Solvex/css/edit.css">
</head>
<body>

	<% if(post!=null && (post.getUserId()==userId || userId==1)){%>
	<form action="../PostController?action=edit" method="post"
		enctype="multipart/form-data">
		<h2>Edit Post</h2>
		<input type="hidden" name="action" value="edit"> <input
			type="hidden" name="id" value="<%=post.getId()%>" /> Title: <input
			type="text" name="title" value="<%=post.getTitle()%>" required><br>
		Content:<br>
		<textarea name="content" required><%=post.getContent()%></textarea>
		<br>
		<%
		if (post.getImage() != null) {
		%>
		Current Image: <img src="../<%=post.getImage()%>" width="100">
		<%}%>
		<br> New Image: <input type="file" name="image"><br>
		<button type="submit">Update Post</button>
	</form>
	<% } else{
		response.sendRedirect("/Solvex/jsp/dashboard.jsp");
	}%>
</body>
</html>