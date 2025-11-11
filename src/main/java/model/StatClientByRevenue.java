package model;

import java.math.BigDecimal;

public class StatClientByRevenue {
	private String name;
	private String id;
	private BigDecimal totalRevenue;
	private String phone;
	public StatClientByRevenue(String name, String id, BigDecimal totalRevenue) {
		super();
		this.name = name;
		this.id = id;
		this.totalRevenue = totalRevenue;
	}
	public StatClientByRevenue() {
		// TODO Auto-generated constructor stub
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getId() {
		return id;
	}
	public void setId(String id) {
		this.id = id;
	}
	public BigDecimal getTotalRevenue() {
		return totalRevenue;
	}
	public void setTotalRevenue(BigDecimal totalRevenue) {
		this.totalRevenue = totalRevenue;
	}
	
}
