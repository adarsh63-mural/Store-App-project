package com.example.StoreApp;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.stereotype.Component;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
@Component
@Entity
public class Order {


    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long orderId;

    private LocalDateTime orderDate;

    private double totalAmount;
    
    @OneToMany
    private List<OrderItem> oi;

    

    public Order(Long orderId, LocalDateTime orderDate, double totalAmount, OrderItem oi, String customerName,
			String customerEmail, String shippingAddress) {
		super();
		this.orderId = orderId;
		this.orderDate = orderDate;
		this.totalAmount = totalAmount;
		
		this.customerName = customerName;
		this.customerEmail = customerEmail;
		this.shippingAddress = shippingAddress;
	}

	
	public List<OrderItem> getOi() {
		return oi;
	}

	public void setOi(List<OrderItem> oi) {
		this.oi = oi;
	}


	private String customerName;

    private String customerEmail;

    private String shippingAddress;

	public Long getOrderId() {
		return orderId;
	}

	public void setOrderId(Long orderId) {
		this.orderId = orderId;
	}

	public LocalDateTime getOrderDate() {
		return orderDate;
	}

	public void setOrderDate(LocalDateTime orderDate) {
		this.orderDate = orderDate;
	}

	public double getTotalAmount() {
		return totalAmount;
	}

	public void setTotalAmount(double totalAmount) {
		this.totalAmount = totalAmount;
	}

	public String getCustomerName() {
		return customerName;
	}

	public void setCustomerName(String customerName) {
		this.customerName = customerName;
	}

	public String getCustomerEmail() {
		return customerEmail;
	}

	public void setCustomerEmail(String customerEmail) {
		this.customerEmail = customerEmail;
	}

	public String getShippingAddress() {
		return shippingAddress;
	}

	public void setShippingAddress(String shippingAddress) {
		this.shippingAddress = shippingAddress;
	}

	public Order(Long orderId, LocalDateTime orderDate, double totalAmount, String customerName, String customerEmail,
			String shippingAddress) {
		super();
		this.orderId = orderId;
		this.orderDate = orderDate;
		this.totalAmount = totalAmount;
		this.customerName = customerName;
		this.customerEmail = customerEmail;
		this.shippingAddress = shippingAddress;
	}

	public Order() {
		super();
	}

	@Override
	public String toString() {
		return "Order [orderId=" + orderId + ", orderDate=" + orderDate + ", totalAmount=" + totalAmount
				+ ", customerName=" + customerName + ", customerEmail=" + customerEmail + ", shippingAddress="
				+ shippingAddress + "]";
	}
    
}
