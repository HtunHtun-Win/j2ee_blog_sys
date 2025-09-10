package cbl.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import cbl.models.User;
import cbl.util.DBUtil;
import cbl.util.PassHash;

public class UserDAO {
	public boolean validateUser(String username, String password) {
		try (Connection conn = DBUtil.getConnection()) {
			String sql = "SELECT * FROM users WHERE username=? AND password=?";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setString(1, username);
			stmt.setString(2, PassHash.getMD5Hash(password));
			ResultSet rs = stmt.executeQuery();
			return rs.next();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public List<User> getAllUsers() {
		List<User> users = new ArrayList<User>();
		try (Connection conn = DBUtil.getConnection()) {
			String sql = "SELECT * FROM users where isdeleted=0 ORDER BY id";
			PreparedStatement stmt = conn.prepareStatement(sql);
			ResultSet rs = stmt.executeQuery();
			while (rs.next()) {
				User u = new User();
				u.setId(rs.getInt("id"));
				u.setUsername(rs.getString("username"));
				u.setPassword(rs.getString("password"));
				users.add(u);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return users;
	}
	
	public List<User> searchUsers(String keyword) {
		List<User> users = new ArrayList<User>();
		try (Connection conn = DBUtil.getConnection()) {
			String sql = "SELECT * FROM users where isdeleted=0 AND username LIKE ? ORDER BY username";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setString(1, "%"+keyword+"%");
			ResultSet rs = stmt.executeQuery();
			while (rs.next()) {
				User u = new User();
				u.setId(rs.getInt("id"));
				u.setUsername(rs.getString("username"));
				u.setPassword(rs.getString("password"));
				users.add(u);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return users;
	}

	// check duplicate username
	public boolean isUsernameExists(String username) {
		try (Connection conn = DBUtil.getConnection()) {
			String sql = "SELECT id FROM users WHERE username = ?";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setString(1, username);
			ResultSet rs = stmt.executeQuery();
			return rs.next();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	// Update user by ID
	public boolean updateUser(int id, String username) {
		String sql = "UPDATE users SET username = ? WHERE id = ?";
		try (Connection conn = DBUtil.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setString(1, username);
			stmt.setInt(2, id);
			return stmt.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	// Update user password by ID
	public boolean updateUserPassword(int id, String password) {
		String sql = "UPDATE users SET password = ? WHERE id = ?";
		try (Connection conn = DBUtil.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setString(1, PassHash.getMD5Hash(password));
			stmt.setInt(2, id);
			return stmt.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}
	
	//check current pass
	public boolean isValidCurrentPassword(int id, String password) {
		try (Connection conn = DBUtil.getConnection()) {
			String sql = "SELECT * FROM users WHERE id=? AND password=?";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setInt(1, id);
			stmt.setString(2, PassHash.getMD5Hash(password));
			ResultSet rs = stmt.executeQuery();
			return rs.next();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}
	
	//change user password
	public boolean changeUserPassword(int id,String cPass, String nPass) {
		if(isValidCurrentPassword(id, cPass)) {
			return updateUserPassword(id, nPass);
		}
		return false;
	}

	public int getUserId(String username) {
		try (Connection conn = DBUtil.getConnection()) {
			String sql = "SELECT id FROM users WHERE username=?";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setString(1, username);
			ResultSet rs = stmt.executeQuery();
			if (rs.next())
				return rs.getInt("id");
		} catch (Exception e) {
			e.printStackTrace();
		}
		return -1;
	}

	public void registerUser(User user) {
		try (Connection conn = DBUtil.getConnection()) {
			String sql = "INSERT INTO users (username, password) VALUES (?, ?)";
			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setString(1, user.getUsername());
			stmt.setString(2, PassHash.getMD5Hash(user.getPassword()));
			stmt.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	// Update user by ID
	public boolean delUser(int id) {
		String sql = "UPDATE users SET isdeleted = 1 WHERE id = ?";
		try (Connection conn = DBUtil.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
			stmt.setInt(1, id);
			return stmt.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}
}
