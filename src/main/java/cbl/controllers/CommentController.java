package cbl.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import cbl.dao.CommentDAO;
import cbl.models.Comment;

@WebServlet("/CommentController")
public class CommentController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public CommentController() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Optional: you can implement comment retrieval here if needed
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get action parameter
        String action = request.getParameter("action");
        String page = request.getParameter("page");

        int userId = (int) request.getSession().getAttribute("userId");

        CommentDAO commentDAO = new CommentDAO();

        if ("add".equals(action)) {
            int postId = Integer.parseInt(request.getParameter("postId"));
            String content = request.getParameter("content");

            Comment c = new Comment();
            c.setPostId(postId);
            c.setUserId(userId);
            c.setContent(content);

            commentDAO.addComment(c);

        } else if ("update".equals(action)) {
            int commentId = Integer.parseInt(request.getParameter("commentId"));
            String content = request.getParameter("content");
            commentDAO.updateComment(commentId, content);
            if(page!=null && page.equals("detail")) {
            	String referer = request.getHeader("Referer");
            	if (referer != null && !referer.isEmpty()) {
            	    response.sendRedirect(referer);
            	} else {
            	    response.sendRedirect("/Solvex/jsp/home.jsp"); // fallback
            	}
			}else {
				response.sendRedirect("/Solvex/jsp/home.jsp");
			}
            return;

        } else if ("delete".equals(action)) {
            int commentId = Integer.parseInt(request.getParameter("commentId"));
            commentDAO.deleteComment(commentId);
            if(page!=null && page.equals("detail")) {
            	String referer = request.getHeader("Referer");
            	if (referer != null && !referer.isEmpty()) {
            	    response.sendRedirect(referer);
            	} else {
            	    response.sendRedirect("/Solvex/jsp/home.jsp"); // fallback
            	}
			}else {
				response.sendRedirect("/Solvex/jsp/home.jsp");
			}
            return;
        }

        response.sendRedirect("/Solvex/jsp/home.jsp");
    }
}
