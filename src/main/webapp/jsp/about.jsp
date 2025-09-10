<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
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
    <title>About Us - Solvex</title>
    <link rel="stylesheet" href="/Solvex/css/home.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    <style>
        .about-container {
            background: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            max-width: 900px;
            margin: 20px auto;
            line-height: 1.6;
        }
        .about-container h1 {
            font-size: 2em;
            margin-bottom: 10px;
            color: #333;
        }
        .about-container h2 {
            margin-top: 20px;
            color: #444;
        }
        .about-container p {
            margin: 10px 0;
            color: #555;
        }
        .team-section {
            margin-top: 20px;
        }
        .team-member {
            display: flex;
            align-items: center;
            gap: 15px;
            margin: 10px 0;
        }
        .team-member img {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            object-fit: cover;
        }
    </style>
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
            <% if (userId != 0) { %>
                <li><a href="home.jsp?userId=<%=userId%>">My Posts</a></li>
                <li><a href="/Solvex/jsp/usersearch.jsp">Search By User</a></li>
                <% if (userId == 1) { %>
                    <li><a href="/Solvex/jsp/pending_list.jsp">Pending Post</a></li>
                    <li><a href="/Solvex/jsp/user.jsp">Users</a></li>
                <% } %>
                <li><a href="/Solvex/jsp/change_password.jsp">Change Password</a></li>
                <li><a href="about.jsp" class="active">About Us</a></li>
                <li><a href="../LogoutController">Logout</a></li>
            <% } else { %>
                <li><a href="/Solvex/">Login</a></li>
            <% } %>
        </ul>
    </nav>

    <!-- Main Content -->
    <div class="main-content">
        <div class="about-container">
            <h1>About Solvex</h1>
            <p>Welcome to <strong>Solvex</strong>, a space where ideas, stories, and knowledge come together. Our mission is to provide a platform for sharing valuable content with a passionate community of readers and writers.</p>

            <h2>Our Mission</h2>
            <p>We believe in creating a friendly and engaging environment where anyone can share their voice. Whether you're here to read inspiring articles or publish your own, Solvex is for you.</p>

            <h2>How It Works</h2>
            <p>Simply create an account, start writing, and share your thoughts with the world. Readers can engage by leaving comments and joining the conversation.</p>

            <h2>Meet the Creator</h2>
            <div class="team-section">
                <div class="team-member">
                    <img src="/Solvex/img/Solvex.png" alt="Creator">
                    <div>
                        <strong>PU Students(Maubin)</strong><br>
                        Founder & Developer<br>
                        Passionate about web development and creating platforms for meaningful conversations.
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
