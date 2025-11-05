package model;

import java.math.BigDecimal;

public class OrderDetail {
    private Goods goods;
    private int quantity;
    private BigDecimal priceOfOne;
	public OrderDetail(Goods goods, int quantity, BigDecimal priceOfOne) {
		super();
		this.goods = goods;
		this.quantity = quantity;
		this.priceOfOne = priceOfOne;
	}
	public OrderDetail() {
		// TODO Auto-generated constructor stub
	}
	public Goods getGoods() {
		return goods;
	}
	public void setGoods(Goods goods) {
		this.goods = goods;
	}
	public int getQuantity() {
		return quantity;
	}
	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}
	public BigDecimal getPriceOfOne() {
		return priceOfOne;
	}
	public void setPriceOfOne(BigDecimal priceOfOne) {
		this.priceOfOne = priceOfOne;
	}
    
}
