	package com.example.StoreApp;
	
	import org.springframework.beans.factory.annotation.Autowired;
	import org.springframework.stereotype.Component;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OneToOne;
	
	@Component
	@Entity
	public class Cartitem {
		@Id
		@GeneratedValue(strategy = GenerationType.IDENTITY)
		private int cartid;
		@Autowired
		@OneToOne
		private Product p;
		
		private int selectedQuantity;
		public Product getP() {
			return p;
		}
		public void setP(Product p) {
			this.p = p;
		}
		public int getSelectedQuantity() {
			return selectedQuantity;
		}
		public void setSelectedQuantity(int selectedQuantity) {
			this.selectedQuantity = selectedQuantity;
		}
		public Cartitem(Product p, int selectedQuantity) {
			super();
			this.p = p;
			this.selectedQuantity = selectedQuantity;
		}
		public Cartitem() {
			super();
		}
		public int getCartid() {
			return cartid;
		}
		public void setCartid(int cartid) {
			this.cartid = cartid;
		}
		@Override
		public String toString() {
			return "Cartitem [cartid=" + cartid + ", p=" + p + ", selectedQuantity=" + selectedQuantity + "]";
		}
		
	}
