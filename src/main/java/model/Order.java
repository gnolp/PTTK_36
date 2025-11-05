package model;

import java.time.LocalDateTime;
import java.util.Date;

public class Order {
    private String id;
    private LocalDateTime time;
    private double totalPay;
    private String status;
    private String paymentMethod;
    public Order() {}
    
	public Order(String id, LocalDateTime time, double totalPay, String status, String paymentMethod) {
		super();
		this.id = id;
		this.time = time;
		this.totalPay = totalPay;
		this.status = status;
		this.paymentMethod = paymentMethod;
	}

	public String getId() {
		return id;
	}
	public void setId(String id) {
		this.id = id;
	}
	public LocalDateTime getTime() {
		return time;
	}
	public void setTime(LocalDateTime time) {
		this.time = time;
	}
	public double getTotalPay() {
		return totalPay;
	}
	public void setTotalPay(double totalPay) {
		this.totalPay = totalPay;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getPaymentMethod() {
		return paymentMethod;
	}
	public void setPaymentMethod(String paymentMethod) {
		this.paymentMethod = paymentMethod;
	}
    
}
