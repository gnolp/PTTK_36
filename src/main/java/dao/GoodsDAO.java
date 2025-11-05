package dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Goods;

public class GoodsDAO extends DAO {
	public Goods getDetailGoodsByGoodsId(String id) {
		String sql = "Select * from tblGoods where id =?";
		Goods goods = new Goods();
		try(PreparedStatement p = conn.prepareStatement(sql)){
			p.setString(1,id);
			ResultSet rs = p.executeQuery();
			
			while(rs.next()) {
				goods.setId(rs.getString("id"));
				goods.setDescription(rs.getString("descriptions"));
				goods.setImage(rs.getString("srcImage"));
				goods.setName(rs.getString("name"));
				goods.setPrice(rs.getBigDecimal("price"));
			}
		} catch (Exception e) {
			return null;
		}
		return goods;
	}
	public List<Goods> getGoodsByKeyword(String keyword) {
		String query = keyword.toLowerCase();
		System.out.println("Query: " + query);
		List<Goods> goodss = new ArrayList<>();
		String sql = "SELECT * FROM tblgoods g WHERE g.name LIKE ?";
		try(PreparedStatement p = conn.prepareStatement(sql)){
			p.setString(1, "%" + query + "%");
			ResultSet rs = p.executeQuery();
			
			while(rs.next()) {
				Goods goods = new Goods();
				goods.setId(rs.getString("id"));
				goods.setDescription(rs.getString("descriptions"));
				goods.setImage(rs.getString("srcImage"));
				goods.setName(rs.getString("name"));
				goods.setPrice(rs.getBigDecimal("price"));
				goodss.add(goods);
			}
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
		return goodss;
	}
}
