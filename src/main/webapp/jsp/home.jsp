<%@page import="cbl.models.Comment"%>
<%@page import="cbl.dao.PostDAO"%>
<%@page import="java.util.List"%>
<%@page import="cbl.models.Post"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page session="true"%>
<%
int userId = 0;
String userName = "Guest";
if (session.getAttribute("userId") != null) {
	userId = (int) session.getAttribute("userId");
	userName = (String) session.getAttribute("userName");
}
SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy hh:mm a");
List<Post> posts = null;
String search = request.getParameter("search");
if (search != null && !search.trim().isEmpty()) {
	posts = new PostDAO().searchPosts(search);
} else if (request.getParameter("userId") == null) {
	posts = new PostDAO().getAllPosts();
} else {
	posts = new PostDAO().getPostsByUserId(Integer.parseInt(request.getParameter("userId")));
}
%>
<!DOCTYPE html>
<html>
<head>
<title>Home</title>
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
			<!-- Modal Form -->
			<div id="postModal" class="modal">
				<div class="modal-content">
					<span class="close"
						onclick="document.getElementById('postModal').style.display='none'">&times;</span>
					<form action="/Solvex/PostController" method="post"
						enctype="multipart/form-data">
						<input type="hidden" name="action" value="create" /> <label>Title:</label><br>
						<input type="text" name="title" required><br> <label>Content:</label><br>
						<textarea name="content" required></textarea>
						<br> <label>Image:</label> <input type="file" name="image"><br>
						<button type="submit">Create Post</button>
					</form>
				</div>
			</div>

			<!-- Delete Confirmation Dialog -->
			<div id="deleteDialog" class="dialog">
				<div class="dialog-content">
					<h3>Confirm Delete</h3>
					<p>Are you sure you want to delete this post?</p>
					<form method="get" action="../PostController">
						<input type="hidden" name="action" value="delete" /> <input
							type="hidden" name="id" id="deleteId" />
						<div style="display: flex; justify-content: flex-end; gap: 10px;">
							<button type="button" class="edit-btn"
								onclick="closeDeleteDialog()">Cancel</button>
							<button type="submit" class="delete-btn">Delete</button>
						</div>
					</form>
				</div>
			</div>


			<!-- Search Bar -->
			<form action="home.jsp" method="get" class="search-form">
				<input type="text" name="search" placeholder="Search posts..."
					value="<%=request.getParameter("search") != null ? request.getParameter("search") : ""%>" />
				<button type="submit">Search</button>

				<%
				if (userId != 0) {
				%>
				<span class="add-btn"
					onclick="document.getElementById('postModal').style.display='block'">
					+</span>
				<%
				}
				%>

			</form>

			<!-- Post List -->
			<%
			if (posts.size() != 0) {
			%>
			<ul>
				<%
				for (Post post : posts) {
					if (post.getState().equals("approve") || (userId == post.getUserId())) {
				%>
				<li>
					<div class="postHeader">
						<div>
							<strong> <a href="post_detail.jsp?id=<%=post.getId()%>">
									<%=post.getTitle()%>
							</a>
							</strong>
							<%
							if (request.getParameter("userId") != null && userId == post.getUserId()) {
							%>
							<%
							if (post.getState().equals("pending")) {
							%>
							<span class="badge pending">Pending</span>
							<%
							} else if (post.getState().equals("approve")) {
							%>
							<span class="badge approved">Approved</span>
							<%
							} else {
							%>
							<span class="badge cancelled">Denialed</span>
							<%
							}
							%>
							<%}%>

							<br> <small style="color: #777;">By <a
								href="/Solvex/jsp/home.jsp?userId=<%=post.getUserId()%>"><%=post.getUsername()%></a>on
								<%=sdf.format(post.getCreatedAt())%></small>
						</div>
						<%
						if (userId == 1 || userId == post.getUserId()) {
						%>
						<div class="postAction">
							<a href="edit_post.jsp?id=<%=post.getId()%>"> <i
								class="fas fa-edit"></i></a> <a href="#"
								onclick="openDeleteDialog(<%=post.getId()%>)"><i
								class="fas fa-trash-alt"></i></a>
						</div>
						<%
						}
						%>
					</div> <%
 if (post.getImage() != null) {
 %> <img src="/Solvex/<%=post.getImage()%>" width="150"> <%
 }
 %>
					<p class="post-preview"><%=post.getContent()%></p>
					<div class="comment-section">
						<%
						List<Comment> comments = new cbl.dao.CommentDAO().getCommentsByPostId(post.getId());
						int commentCount = comments.size();
						%>
						<!-- Comment Button -->
						<button type="button" class="comment-btn"
							onclick="openCommentDialog(<%=post.getId()%>)">
							💬
							<%=comments.size()%>
							Comment<%=comments.size() != 1 ? "s" : ""%>
						</button>

						<!-- Comment Dialog -->
						<div id="commentDialog-<%=post.getId()%>"
							class="dialog comment-dialog">
							<div class="dialog-content">
								<h3>Comments</h3>
								<ul class="comment-list">
									<%
									for (cbl.models.Comment comment : comments) {
										boolean isOwner = userId == comment.getUserId(); // Make sure `userId` is available
									%>
									<li><strong><%=comment.getUsername()%></strong> <small
										style="color: #777;"> - <%=comment.getCreatedAt()%></small> <br>
										<span id="comment-content-<%=comment.getId()%>"><%=comment.getContent()%></span>

										<%
										if (isOwner) {
										%>
										<div class="comment-actions"
											style="text-align: right; margin-top: 5px;">
											<i class="fas fa-edit" style="cursor: pointer;"
												onclick="openEditComment(<%=comment.getId()%>, '<%=comment.getContent().replace("'", "\\'")%>')"></i>
											<i class="fas fa-trash-alt"
												style="margin-left: 10px; cursor: pointer;"
												onclick="confirmDeleteComment(<%=comment.getId()%>)"></i>
										</div> <%
 }
 %></li>
									<%
}
%>
								</ul>
								<!-- Add Comment Form -->
								<%
								if (userId != 0) {
								%>
								<form action="../CommentController" method="post"
									class="comment-form">
									<input type="hidden" name="action" value="add" /> <input
										type="hidden" name="postId" value="<%=post.getId()%>" />
									<textarea name="content" placeholder="Write a comment..."
										required></textarea>
									<br>

									<div
										style="display: flex; justify-content: flex-end; gap: 10px;">
										<button type="button" class="edit-btn"
											onclick="closeCommentDialog(<%=post.getId()%>)">Cancel</button>
										<button type="submit" class="comment-btn">Comment</button>
									</div>

								</form>
								<%
								} else {
								%>
								<h5>You need to be logined user to leave comment!</h5>
								<%
								}
								%>
							</div>
						</div>
					</div>
				</li>
				<hr>
				<%
				}
				}
				%>
			</ul>
			<%
			} else {
			%>
			<h1>No Post</h1>
			<%
			}
			%>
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
				<input type="hidden" name="action" value="update" /> <input
					type="hidden" name="commentId" id="editCommentId" />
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
				<input type="hidden" name="action" value="delete" /> <input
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
