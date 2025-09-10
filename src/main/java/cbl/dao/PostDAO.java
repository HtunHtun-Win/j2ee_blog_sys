package cbl.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import cbl.models.Post;
import cbl.util.DBUtil;

public class PostDAO {
	public void createPost(Post post) {
		try (Connection conn = DBUtil.getConnection()) {
			String sql = "INSERT INTO posts (user_id, title, content, image) VALUES (?, ?, ?, ?)";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setInt(1, post.getUserId());
			stmt.setString(2, post.getTitle());
			stmt.setString(3, post.getContent());
			stmt.setString(4, post.getImage());
			stmt.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public List<Post> getAllPosts() {
		List<Post> list = new ArrayList<>();
		try (Connection conn = DBUtil.getConnection()) {
	        String sql = "SELECT p.*, u.username FROM posts p JOIN users u ON p.user_id = u.id WHERE p.state='approve' ORDER BY p.id DESC";
	        PreparedStatement stmt = conn.prepareStatement(sql);
	        ResultSet rs = stmt.executeQuery();
	        while (rs.next()) {
	            Post p = new Post();
	            p.setId(rs.getInt("id"));
	            p.setUserId(rs.getInt("user_id"));
	            p.setTitle(rs.getString("title"));
	            p.setContent(rs.getString("content"));
	            p.setImage(rs.getString("image"));
	            p.setState(rs.getString("state"));
	            p.setCreatedAt(rs.getTimestamp("created_at"));
	            p.setUsername(rs.getString("username"));
	            list.add(p);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
		return list;
	}
	
	public List<Post> getPendingPosts() {
		List<Post> list = new ArrayList<>();
		try (Connection conn = DBUtil.getConnection()) {
	        String sql = "SELECT p.*, u.username FROM posts p JOIN users u ON p.user_id = u.id WHERE p.state='pending' ORDER BY p.id DESC";
	        PreparedStatement stmt = conn.prepareStatement(sql);
	        ResultSet rs = stmt.executeQuery();
	        while (rs.next()) {
	            Post p = new Post();
	            p.setId(rs.getInt("id"));
	            p.setUserId(rs.getInt("user_id"));
	            p.setTitle(rs.getString("title"));
	            p.setContent(rs.getString("content"));
	            p.setImage(rs.getString("image"));
	            p.setState(rs.getString("state"));
	            p.setCreatedAt(rs.getTimestamp("created_at"));
	            p.setUsername(rs.getString("username"));
	            list.add(p);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
		return list;
	}

	public List<Post> searchPosts(String keyword) {
		List<Post> posts = new ArrayList<>();
		String sql = "SELECT p.*, u.username FROM posts p JOIN users u ON p.user_id = u.id WHERE title LIKE ? OR content LIKE ? ORDER BY id DESC";

		try (Connection conn = DBUtil.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

			String searchTerm = "%" + keyword + "%";
			stmt.setString(1, searchTerm);
			stmt.setString(2, searchTerm);

			ResultSet rs = stmt.executeQuery();

			while (rs.next()) {
				Post post = new Post();
				post.setId(rs.getInt("id"));
				post.setUserId(rs.getInt("user_id"));
				post.setTitle(rs.getString("title"));
				post.setContent(rs.getString("content"));
				post.setImage(rs.getString("image"));
				post.setUserId(rs.getInt("user_id"));
				post.setState(rs.getString("state"));
				post.setCreatedAt(rs.getTimestamp("created_at"));
				post.setUsername(rs.getString("username"));
				posts.add(post);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return posts;
	}

	public Post getPostById(int id) {
		Post post = null;
		String sql = "SELECT * FROM posts WHERE id = ? ORDER BY id DESC";

		try (Connection conn = DBUtil.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setInt(1, id);
			ResultSet rs = stmt.executeQuery();

			if (rs.next()) {
				post = new Post();
				post.setId(rs.getInt("id"));
				post.setTitle(rs.getString("title"));
				post.setContent(rs.getString("content"));
				post.setImage(rs.getString("image"));
				post.setUserId(rs.getInt("user_id"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return post;
	}

	public void updatePost(Post post) {
		String sql = "UPDATE posts SET title = ?, content = ?, image = ? WHERE id = ?";

		try (Connection conn = DBUtil.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setString(1, post.getTitle());
			stmt.setString(2, post.getContent());
			stmt.setString(3, post.getImage());
			stmt.setInt(4, post.getId());

			stmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public List<Post> getPostsByUserId(int userId) {
		List<Post> list = new ArrayList<>();
		try (Connection conn = DBUtil.getConnection()) {
			String sql = "SELECT p.*, u.username FROM posts p JOIN users u ON p.user_id = u.id WHERE user_id=? ORDER BY id DESC";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setInt(1, userId);
			ResultSet rs = stmt.executeQuery();
			while (rs.next()) {
				Post p = new Post();
				p.setId(rs.getInt("id"));
				p.setUserId(rs.getInt("user_id"));
				p.setTitle(rs.getString("title"));
				p.setContent(rs.getString("content"));
				p.setImage(rs.getString("image"));
				p.setState(rs.getString("state"));
				p.setCreatedAt(rs.getTimestamp("created_at"));
				p.setUsername(rs.getString("username"));
				list.add(p);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	public void approvePost(int id,String state) {
		try (Connection conn = DBUtil.getConnection()) {
			String sql = "UPDATE posts SET state = ? WHERE id = ?";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setString(1, state);
			stmt.setInt(2, id);
			stmt.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public void deletePost(int id) {
		try (Connection conn = DBUtil.getConnection()) {
			String sql = "DELETE FROM posts WHERE id=?";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setInt(1, id);
			stmt.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
