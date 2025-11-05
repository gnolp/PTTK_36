package dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import model.Order;
import model.OrderDetail;

public class OrderDAO extends DAO {
    public List<Order> getOrderInTimeByClientId(String clientId, Date startDate, Date endDate) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM tblOrder WHERE tblclientId = ? AND time BETWEEN ? AND ? ORDER BY time DESC";
        
        try (PreparedStatement p = conn.prepareStatement(sql)) {
            p.setString(1, clientId);
            p.setDate(2, new java.sql.Date(startDate.getTime()));
            p.setDate(3, new java.sql.Date(endDate.getTime()));
            ResultSet rs = p.executeQuery();
            
            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getString("id"));
                System.out.println("OrderDAO: " + order.getId());
                order.setTime(rs.getTimestamp("time").toLocalDateTime());
                order.setTotalPay(rs.getDouble("totalPay"));
                order.setStatus(rs.getString("status"));
                order.setPaymentMethod(rs.getString("paymentMethod"));
                orders.add(order);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return orders;
    }
}
