package cbl.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

import cbl.dao.CommentDAO;
import cbl.dao.PostDAO;
import cbl.models.Post;

/**
 * Servlet implementation class PostController
 */
@WebServlet("/PostController")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10)
public class PostController extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");
		HttpSession session = request.getSession();
		int userId = (int) session.getAttribute("userId");

		if ("create".equals(action)) {
			String title = request.getParameter("title");
			String content = request.getParameter("content");

			Part filePart = request.getPart("image");
			Post post = new Post();
//			if (filePart != null && filePart.getSize() > 0) {
//				String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
//				String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
//				filePart.write(uploadPath + File.separator + fileName);
//				post.setImage("uploads/" + fileName);
//			}

			if (filePart != null && filePart.getSize() > 0) {
			    String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();

			    String projectPath = System.getProperty("user.dir");
			    String localUploadPath = projectPath + File.separator + "server" + File.separator + "Solvex" + File.separator + "uploads";
			    String serverUploadPath = getServletContext().getRealPath("") + File.separator + "uploads";

			    new File(localUploadPath).mkdirs();
			    new File(serverUploadPath).mkdirs();

			    try (InputStream inputStream = filePart.getInputStream()) {
			        Files.copy(inputStream, Paths.get(serverUploadPath, fileName), StandardCopyOption.REPLACE_EXISTING);
			    }

			    Files.copy(Paths.get(serverUploadPath, fileName),
			               Paths.get(localUploadPath, fileName),
			               StandardCopyOption.REPLACE_EXISTING);

			    post.setImage("uploads/" + fileName);
			}


			post.setTitle(title);
			post.setContent(content);
			post.setUserId(userId);

			new PostDAO().createPost(post);
		} else if ("edit".equals(action)) {
			int id = Integer.parseInt(request.getParameter("id"));
			String title = request.getParameter("title");
			String content = request.getParameter("content");

			// Fetch existing post
			PostDAO dao = new PostDAO();
			Post post = dao.getPostById(id);
			if (post != null && (post.getUserId() == userId || userId == 1)) {
				post.setTitle(title);
				post.setContent(content);

				Part filePart = request.getPart("image");
				if (filePart != null && filePart.getSize() > 0) {
					String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
					String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
					File uploadDir = new File(uploadPath);
					if (!uploadDir.exists())
						uploadDir.mkdir();

					filePart.write(uploadPath + File.separator + fileName);
					post.setImage("uploads/" + fileName); // Update image only if a new one is uploaded
				}

				dao.updatePost(post); // Update post in DB
			}
		} else if ("approve".equals(action)) {
			int id = Integer.parseInt(request.getParameter("id"));
			new PostDAO().approvePost(id, "approve");
			response.sendRedirect("/Solvex/jsp/pending_list.jsp");
			return;
		} else if ("denial".equals(action)) {
			int id = Integer.parseInt(request.getParameter("id"));
			new PostDAO().approvePost(id, "denial");
			response.sendRedirect("/Solvex/jsp/pending_list.jsp");
			return;
		}

		response.sendRedirect("/Solvex/jsp/home.jsp?userId=" + userId);
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");
		String page = request.getParameter("page");
		int id = Integer.parseInt(request.getParameter("id"));
		if ("delete".equals(action)) {
			new CommentDAO().deleteCommentByPost(id);
			new PostDAO().deletePost(id);
			if(page!=null && page.equals("pending")) {
				response.sendRedirect("/Solvex/jsp/pending_list.jsp");
			}else {
				response.sendRedirect("/Solvex/jsp/home.jsp");
			}
			
		}
	}
}
