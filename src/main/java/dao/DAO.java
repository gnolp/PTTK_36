package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public abstract class DAO {
    protected Connection conn;
    public DAO() {
    	try {
    		Class.forName("com.mysql.cj.jdbc.Driver");
        	String url = "jdbc:mysql://localhost:3306/pttk?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
        	String user = "root";
        	String pass = "123456";
            conn = DriverManager.getConnection(url, user, pass);
            System.out.println("Connected with database!");
        } catch (Exception e) {
            System.err.println("Database connection failed: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
