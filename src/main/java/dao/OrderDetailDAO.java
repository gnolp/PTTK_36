package dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Goods;
import model.OrderDetail;

public class OrderDetailDAO extends DAO {

	public List<OrderDetail> getOrderDetailsByOrderId(String orderId) {
		List<OrderDetail> list = new ArrayList<>();
		String sql = "SELECT * FROM tblorderdetail od join tblgoods g on od.tblgoodsid = g.id where od.tblorderid = ?";
		try(PreparedStatement ps = conn.prepareStatement(sql)){
			ps.setString(1,orderId);
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				Goods goods = new Goods();
				goods.setName(rs.getString("name"));
				goods.setImage(rs.getString("srcimage"));
				OrderDetail od = new OrderDetail();
				od.setGoods(goods);
				od.setPriceOfOne(rs.getBigDecimal("priceOfOne"));
				od.setQuantity(rs.getInt("quantity"));
				list.add(od);
			}
			
		} catch(SQLException e) {
			e.printStackTrace();
		}
		return list;
	}
	
}
