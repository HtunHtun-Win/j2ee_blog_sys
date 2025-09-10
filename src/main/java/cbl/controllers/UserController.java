package cbl.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

import cbl.dao.UserDAO;
import cbl.models.User;

/**
 * Servlet implementation class UserController
 */
@WebServlet("/UserController")
public class UserController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public UserController() {
		super();
		// TODO Auto-generated constructor stub
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String username = request.getParameter("username");
		UserDAO dao = new UserDAO();
		List<User> users = new UserDAO().searchUsers(username);
		HttpSession session = request.getSession();
        session.setAttribute("users", users);
		response.sendRedirect("jsp/usersearch.jsp");
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");
		String userId = request.getParameter("id");
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		UserDAO dao = new UserDAO();

		if ("update".equals(action)) {
			dao.updateUser(Integer.parseInt(userId), username);
			if (password.length()>0) {
				dao.updateUserPassword(Integer.parseInt(userId), password);
			}
			response.sendRedirect("jsp/user.jsp");
		} else if ("delete".equals(action)) {
			dao.delUser(Integer.parseInt(userId));
			response.sendRedirect("jsp/user.jsp");
		}
	}

}
