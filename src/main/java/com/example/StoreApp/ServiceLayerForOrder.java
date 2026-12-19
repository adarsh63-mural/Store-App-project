package com.example.StoreApp;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class ServiceLayerForOrder {
	@Autowired
	private RepoLayerForOrder ro;
	@Autowired
	private RepoLayerForOrderItem oir;
	@Autowired
	
	
	public List<Order> getAllOrders(){
		return ro.findAll();
	}
	public void saveOrderitem(OrderItem oi) {
		oir.save(oi);
		}
	public void saveOrder(Order o) {
		ro.save(o);
		}
}
