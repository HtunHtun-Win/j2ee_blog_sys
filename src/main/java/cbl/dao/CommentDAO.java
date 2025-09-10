package cbl.dao;

import java.sql.*;
import java.util.*;
import cbl.models.Comment;
import cbl.util.DBUtil;

public class CommentDAO {

	public List<Comment> getCommentsByPostId(int postId) {
		List<Comment> list = new ArrayList<>();
		try (Connection conn = DBUtil.getConnection()) {
			String sql = "SELECT c.*, u.username FROM comments c JOIN users u ON c.user_id = u.id WHERE c.post_id = ? ORDER BY c.created_at DESC";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setInt(1, postId);
			ResultSet rs = stmt.executeQuery();
			while (rs.next()) {
				Comment comment = new Comment();
				comment.setId(rs.getInt("id"));
				comment.setPostId(rs.getInt("post_id"));
				comment.setUserId(rs.getInt("user_id"));
				comment.setContent(rs.getString("content"));
				comment.setCreatedAt(rs.getTimestamp("created_at"));
				comment.setUsername(rs.getString("username"));
				list.add(comment);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public void addComment(Comment comment) {
		try (Connection conn = DBUtil.getConnection()) {
			String sql = "INSERT INTO comments (post_id, user_id, content) VALUES (?, ?, ?)";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setInt(1, comment.getPostId());
			stmt.setInt(2, comment.getUserId());
			stmt.setString(3, comment.getContent());
			stmt.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	// UPDATE COMMENT
	public boolean updateComment(int commentId, String newContent) {

		try (Connection conn = DBUtil.getConnection()) {
			String sql = "UPDATE comments SET content = ? WHERE id = ?";
			PreparedStatement stmt = conn.prepareStatement(sql);

			stmt.setString(1, newContent);
			stmt.setInt(2, commentId);

			int rowsAffected = stmt.executeUpdate();
			return rowsAffected > 0;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	public boolean deleteComment(int commentId) {

		try (Connection conn = DBUtil.getConnection()) {
			String sql = "DELETE FROM comments WHERE id = ?";
			PreparedStatement stmt = conn.prepareStatement(sql);

			stmt.setInt(1, commentId);

			int rowsAffected = stmt.executeUpdate();
			return rowsAffected > 0;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}

	}
	
	public boolean deleteCommentByPost(int postid) {

		try (Connection conn = DBUtil.getConnection()) {
			String sql = "DELETE FROM comments WHERE post_id = ?";
			PreparedStatement stmt = conn.prepareStatement(sql);

			stmt.setInt(1, postid);

			int rowsAffected = stmt.executeUpdate();
			return rowsAffected > 0;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}

	}
}
