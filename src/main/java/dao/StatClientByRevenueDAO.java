package dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

import model.Client;
import model.StatClientByRevenue;

public class StatClientByRevenueDAO extends DAO{
	public List<StatClientByRevenue> getStatisticInTime(Date startDate, Date endDate){
		List<StatClientByRevenue> list = new  ArrayList<>();
		String sql = "SELECT\r\n"
				+ "    m.id AS client_id,\r\n"
				+ "    m.name AS client_name,\r\n"
				+ "    m.phoneNumber,\r\n"
				+ "    SUM(o.totalPay) AS revenue\r\n"
				+ "FROM\r\n"
				+ "    tblClient c\r\n"
				+ "JOIN\r\n"
				+ "    tblMember m ON c.tblMemberId = m.id\r\n"
				+ "LEFT JOIN\r\n"
				+ "    tblOrder o ON o.tblClientId = c.tblMemberId\r\n"
				+ "WHERE\r\n"
				+ "    o.time BETWEEN ? AND ?\r\n"
				+ "GROUP BY\r\n"
				+ "    m.id, m.name, m.phoneNumber\r\n"
				+ "ORDER BY\r\n"
				+ "    revenue DESC;";
		try (PreparedStatement p = conn.prepareStatement(sql)) {
			Calendar cal = Calendar.getInstance();
			cal.setTime(endDate);
			cal.add(Calendar.DATE, 1); // cộng thêm 1 ngày
			p.setDate(1, new java.sql.Date(startDate.getTime()));
			p.setDate(2, new java.sql.Date(cal.getTimeInMillis()));

            ResultSet rs = p.executeQuery();
            while(rs.next()) {
                StatClientByRevenue client = new StatClientByRevenue();
                client.setId(rs.getString("client_id"));
                client.setName(rs.getString("client_name"));
                client.setTotalRevenue(rs.getBigDecimal("revenue"));
                
                client.setPhone(rs.getString("phoneNumber"));
                System.out.println(client.getId() + " " + client.getName() + " " + client.getPhone() +" " + String.valueOf(client.getTotalRevenue()));
                list.add(client);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
