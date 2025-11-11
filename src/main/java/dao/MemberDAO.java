package dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class MemberDAO extends DAO {
	public String Login(String username, String password) {
		String sql = "SELECT m.role FROM tblMember m where m.username =? and password =?";
		try (PreparedStatement ps = conn.prepareStatement(sql)){
			ps.setString(1, username);
			ps.setString(2, password);
			ResultSet rs = ps.executeQuery();
			if(!rs.next()) return null;
			
			return rs.getString("role");
			
		} catch (SQLException e){
			e.printStackTrace();
		}
		return null;
	}
}
