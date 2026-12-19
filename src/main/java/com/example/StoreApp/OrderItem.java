package com.example.StoreApp;

import org.springframework.stereotype.Component;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
@Component
@Entity
public class OrderItem {
	

	    @Id
	    @GeneratedValue(strategy = GenerationType.IDENTITY)
	    private Long orderItemId;

	    @ManyToOne
	    private Order order;

	    @ManyToOne
	    private Product product;

	    private int quantity;

	    private double price;

	    private double subtotal;

		public Long getOrderItemId() {
			return orderItemId;
		}

		public void setOrderItemId(Long orderItemId) {
			this.orderItemId = orderItemId;
		}

		public Order getOrder() {
			return order;
		}

		public void setOrder(Order order) {
			this.order = order;
		}

		public Product getProduct() {
			return product;
		}

		public void setProduct(Product product) {
			this.product = product;
		}

		public int getQuantity() {
			return quantity;
		}

		public void setQuantity(int quantity) {
			this.quantity = quantity;
		}

		public double getPrice() {
			return price;
		}

		public void setPrice(double price) {
			this.price = price;
		}

		public double getSubtotal() {
			return subtotal;
		}

		public void setSubtotal(double subtotal) {
			this.subtotal = subtotal;
		}

		public OrderItem(Long orderItemId, Order order, Product product, int quantity, double price, double subtotal) {
			super();
			this.orderItemId = orderItemId;
			this.order = order;
			this.product = product;
			this.quantity = quantity;
			this.price = price;
			this.subtotal = subtotal;
		}

		public OrderItem() {
			super();
		}

		@Override
		public String toString() {
			return "OrderItem [orderItemId=" + orderItemId + ", order=" + order + ", product=" + product + ", quantity="
					+ quantity + ", price=" + price + ", subtotal=" + subtotal + "]";
		}
	}
	

