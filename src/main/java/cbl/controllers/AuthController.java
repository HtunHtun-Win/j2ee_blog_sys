package cbl.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

import cbl.dao.UserDAO;
import cbl.models.User;

@WebServlet("/AuthController")
public class AuthController extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String uid = request.getParameter("uid");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String cpass = request.getParameter("cpass");
        UserDAO dao = new UserDAO();

        if ("register".equals(action)) {
            User user = new User();
            user.setUsername(username);
            user.setPassword(password);
            dao.registerUser(user);
            response.sendRedirect("jsp/login.jsp");
        }else if ("create".equals(action)) {
            User user = new User();
            user.setUsername(username);
            user.setPassword(password);
            if(!dao.isUsernameExists(username)) {
            	dao.registerUser(user);
            }
            response.sendRedirect("jsp/user.jsp");
        } else if ("login".equals(action)) {
            if (dao.validateUser(username, password)) {
            	String projectPath = System.getProperty("user.dir");
            	String localUploadPath = projectPath + File.separator + "server" + File.separator + "Solvex" + File.separator + "uploads";
            	String serverUploadPath = getServletContext().getRealPath("") + File.separator + "uploads";

            	File localDir = new File(localUploadPath);
            	File serverDir = new File(serverUploadPath);

            	// Create server folder if missing
            	if (!serverDir.exists()) {
            	    serverDir.mkdirs();
            	}

            	// List all files in local upload folder
            	File[] localFiles = localDir.listFiles();
            	if (localFiles != null) {
            	    for (File localFile : localFiles) {
            	        File serverFile = new File(serverDir, localFile.getName());

            	        // If file doesn't exist on the server, copy it
            	        if (!serverFile.exists()) {
            	            try (InputStream in = new FileInputStream(localFile);
            	                 OutputStream out = new FileOutputStream(serverFile)) {

            	                byte[] buffer = new byte[1024];
            	                int bytesRead;
            	                while ((bytesRead = in.read(buffer)) != -1) {
            	                    out.write(buffer, 0, bytesRead);
            	                }
            	                System.out.println("Restored missing image: " + localFile.getName());
            	            } catch (IOException e) {
            	                e.printStackTrace();
            	            }
            	        }
            	    }
            	}
                HttpSession session = request.getSession();
                session.setAttribute("userId", dao.getUserId(username));
                session.setAttribute("userName", username);
                response.sendRedirect("jsp/home.jsp");
            } else {
                response.sendRedirect("jsp/login.jsp?error=1");
            }
        }else if ("change".equals(action)) {
            if(dao.changeUserPassword(Integer.parseInt(uid), cpass, password)) {
            	response.sendRedirect("jsp/change_password.jsp?msg=Success");
            }else {
            	response.sendRedirect("jsp/change_password.jsp?msg=Old_Password_is_incorrect");
            }
        }
    }
}
