<%@page import="java.text.SimpleDateFormat"%>
<%@page import="cbl.models.Comment"%>
<%@page import="java.util.List"%>
<%@page import="cbl.models.Post"%>
<%@page import="cbl.dao.CommentDAO"%>
<%@page import="cbl.dao.PostDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
int userId = 0;
String userName = "Guest";
if (session.getAttribute("userId") != null) {
	userId = (int) session.getAttribute("userId");
	userName = (String) session.getAttribute("userName");
}
int postId = Integer.parseInt(request.getParameter("id"));
PostDAO postDAO = new PostDAO();
CommentDAO commentDAO = new CommentDAO();

Post post = postDAO.getPostById(postId);
List<Comment> comments = commentDAO.getCommentsByPostId(postId);
SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy hh:mm a");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="/Solvex/css/home.css">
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
			<h4 class="uname">
				User :
				<%=userName%></h4>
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
				<li><a href="/Solvex/jsp/change_password.jsp">Change
						Password</a></li>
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

		<!-- Main Content -->
		<div class="main-content">
			<h1><%=post.getTitle()%></h1>
			<%
			if (post.getImage() != null) {
			%>
			<img src="/Solvex/<%=post.getImage()%>" width="400">
			<%
			}
			%>

			<%
			if (userId == 1 || userId == post.getUserId()) {
			%>
			<div style="float: right;">
				<a href="edit_post.jsp?id=<%=post.getId()%>"><i
					class="fas fa-edit"></i></a> <a href="#"
					onclick="openDeleteDialog(<%=post.getId()%>)"><i
					class="fas fa-trash-alt"></i></a>
			</div>
			<%
			}
			%>

			<p><%=post.getContent()%></p>

			<hr>
			<div class="comments-section">
				<h3>Comments</h3>

				<form class="comment-form" action="../CommentController" method="post">
				<input type="hidden" name="action" value="add" /> <input
										type="hidden" name="postId" value="<%=post.getId()%>" />
					<textarea name="content" placeholder="Write your comment..."
						required></textarea>
					<button type="submit">Add Comment</button>
				</form>

				<ul class="comment-list">
					<%
					for (Comment c : comments) {
					%>
					<li><span class="comment-user"><%=c.getUsername()%></span>
						<p class="comment-text"><%=c.getContent()%></p> <%
 if (userId == 1 || userId == c.getUserId()) {
 %>
						<div class="comment-actions"
							style="text-align: right; margin-top: 5px;">
							<i class="fas fa-edit" style="cursor: pointer;"
								onclick="openEditComment(<%=c.getId()%>, '<%=c.getContent().replace("'", "\\'")%>')"></i>
							<i class="fas fa-trash-alt"
								style="margin-left: 10px; cursor: pointer;"
								onclick="confirmDeleteComment(<%=c.getId()%>)"></i>
						</div> <%
 }
 %></li>
					<%
					}
					%>
				</ul>
			</div>

		</div>
	</div>

	<script>
    function openDialog(id, value = null) {
        const dialog = document.getElementById(id);
        if (dialog) {
            if (value !== null && id === "deleteDialog") {
                document.getElementById("deleteId").value = value;
            }
            dialog.style.display = "flex";
        }
    }

    function closeDialog(id) {
        const dialog = document.getElementById(id);
        if (dialog) {
            dialog.style.display = "none";
        }
    }

    function openDeleteDialog(postId) {
        openDialog("deleteDialog", postId);
    }

    function closeDeleteDialog() {
        closeDialog("deleteDialog");
    }

    function openCommentDialog(postId) {
        openDialog("commentDialog-" + postId);
    }

    function closeCommentDialog(postId) {
        closeDialog("commentDialog-" + postId);
    }

    function openEditComment(commentId, content) {
        const idInput = document.getElementById("editCommentId");
        const contentInput = document.getElementById("editCommentContent");
        const dialog = document.getElementById("editCommentDialog");

        if (idInput && contentInput && dialog) {
            idInput.value = commentId;
            contentInput.value = content;
            dialog.style.display = "flex";
        }
    }

    function closeEditCommentDialog() {
        closeDialog("editCommentDialog");
    }

    function confirmDeleteComment(commentId) {
        const input = document.getElementById("deleteCommentId");
        const dialog = document.getElementById("deleteCommentDialog");

        if (input && dialog) {
            input.value = commentId;
            dialog.style.display = "flex";
        }
    }

    function closeDeleteCommentDialog() {
        closeDialog("deleteCommentDialog");
    }

    function closePostModal() {
        closeDialog("postModal");
    }

    window.addEventListener("click", function (event) {
        const modals = [
            "postModal",
            "deleteDialog",
            "editCommentDialog",
            "deleteCommentDialog"
        ];

        modals.forEach(id => {
            const dialog = document.getElementById(id);
            if (dialog && event.target === dialog) {
                dialog.style.display = "none";
            }
        });

        document.querySelectorAll(".comment-dialog").forEach(dialog => {
            if (event.target === dialog) {
                dialog.style.display = "none";
            }
        });
    });
</script>

	<!-- Global Edit Comment Dialog -->
	<div id="editCommentDialog" class="dialog">
		<div class="dialog-content">
			<h3>Edit Comment</h3>
			<form method="post" action="../CommentController">
				<input type="hidden" name="action" value="update" />
				<input type="hidden" name="page" value="detail">
				<input type="hidden" name="commentId" id="editCommentId" />
				<textarea name="content" id="editCommentContent" required></textarea>
				<div
					style="display: flex; justify-content: flex-end; gap: 10px; margin-top: 10px;">
					<button type="button" class="edit-btn"
						onclick="closeEditCommentDialog()">Cancel</button>
					<button type="submit" class="comment-btn">Update</button>
				</div>
			</form>
		</div>
	</div>

	<!-- Global Delete Comment Dialog -->
	<div id="deleteCommentDialog" class="dialog">
		<div class="dialog-content">
			<h3>Delete Comment</h3>
			<p>Are you sure you want to delete this comment?</p>
			<form method="post" action="/Solvex/CommentController">
				<input type="hidden" name="action" value="delete" />
				<input type="hidden" name="page" value="detail">
				<input
					type="hidden" name="commentId" id="deleteCommentId" />
				<div style="display: flex; justify-content: flex-end; gap: 10px;">
					<button type="button" class="edit-btn"
						onclick="closeDeleteCommentDialog()">Cancel</button>
					<button type="submit" class="delete-btn">Delete</button>
				</div>
			</form>
		</div>
	</div>
</body>
</html>