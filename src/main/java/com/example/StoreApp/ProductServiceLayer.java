package com.example.StoreApp;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.stereotype.Service;

@Service
public class ProductServiceLayer {
	
	private ProductRepoLayer pr;
	@Autowired
	private RepoLayerForCartitem rc;
	
	public List<Product> getAllProducts(){
		return pr.findAll();
	}
	public Product findbyid(int id) {
		 return pr.findById(id).get();
		
	}
	public void updatequantity(Product p,int quantity) {
		p.setQuantity(quantity);
		pr.save(p);
	}
	public void saveCart(Cartitem c) {
		rc.save(c);
	}
	public void removeCart(int id) {
		rc.deleteById(id);	
	}
	public List<Cartitem> getallcart(){
		return rc.findAll();
	}
	public Cartitem findBycartid(int id) {
		return rc.findById(id).orElse(null);
	}
	public void removeAllCart() {
		rc.deleteAll();
	}
}
