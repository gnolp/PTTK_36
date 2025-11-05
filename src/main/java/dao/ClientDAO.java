package dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import model.Client;

public class ClientDAO extends DAO {
    
//    public List<Client> getClientStatisticsByRevenue(Date startDate, Date endDate) {
//        List<Client> clients = new ArrayList<>();
//        
//        // Mock data for demonstration
//        clients.add(new Client("1", "Nguyễn Văn A", "nguyenvana@email.com", "0123456789", 1000000000.0));
//        clients.add(new Client("2", "Nguyễn Thị B", "nguyenthib@email.com", "0987654321", 981213243.0));
//        clients.add(new Client("3", "NXXX", "nxxx@email.com", "0123456780", 443311432.0));
//        clients.add(new Client("4", "XXXX", "xxxx@email.com", "0987654320", 110000.0));
//        
//        return clients;
//    }
//    
    public Client getClientById(String clientId) {
        Client c = new Client();
        String sql = "SELECT * FROM tblClient c JOIN tblMember m on c.tblMemberId = m.id where c.tblMemberid = ?";
        try(PreparedStatement ps = conn.prepareStatement(sql)){
        	ps.setString(1, clientId);
        	ResultSet rs = ps.executeQuery();
        	while(rs.next()) {
        		c.setId(rs.getString("id"));
        		c.setActive(rs.getBoolean("active"));
        		c.setName(rs.getString("name"));
        		c.setPhoneNumber(rs.getString("phoneNumber"));
        		c.setAddress(rs.getString("address"));
        	}
        } catch (SQLException e) {
        	e.printStackTrace();
        }
        return c;
    }
    
    
}
