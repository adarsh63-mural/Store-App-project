package com.example.StoreApp;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class ProductController {
//	@Autowired
//	private Cartitem ci;
//	
	
	@Autowired
	private ServiceLayerForOrder sr;
	
	
	
	@Autowired
	private ProductServiceLayer ps;
	@RequestMapping("/")
	public String home()
	{
		return "home.jsp";
	}
	@RequestMapping("products")
	public String products(Model m) {
		List<Product> l=ps.getAllProducts();
		m.addAttribute("list", l);
		return "products.jsp";
	}
	@RequestMapping("product/{id}")
	public String product(@PathVariable("id") int id, Model m){
	    System.out.println("Product ID: " + id);
	    Product p=ps.findbyid(id);
	    m.addAttribute("product", p);
	   return "forward:/product.jsp";	    }
	
	@RequestMapping("/product/image/{id}")
	@ResponseBody
	public ResponseEntity<byte[]> getImage(@PathVariable int id) {

	    Product p = ps.findbyid(id);

	    return ResponseEntity.ok()
	            .contentType(MediaType.IMAGE_JPEG)
	            .body(p.getImage());
	}
	@ResponseBody
	@RequestMapping("cart/add")
	public String addcart(@RequestParam("productId") int id,@RequestParam("quantity") int quan,Model m) {
		System.out.println("cart add");
		Cartitem ci1=new Cartitem();
		
		Product p=ps.findbyid(id);
		if(quan == 0) {
			return "cannot be null quantity";
		}
		if(quan > p.getQuantity()) {
			
			return "Cannot be greater than actual quantity";
		}
		ps.updatequantity(p, p.getQuantity()-quan);
		System.out.println(p.getProductName());
		ci1.setP(p);
		ci1.setSelectedQuantity(quan);
	    ps.saveCart(ci1);
	    
	    
	    
	    
	    
	    
	    return p.getProductName() + " added to cart successfully!";
	}
	@RequestMapping("cart")
	public String cart(Model m){
		List<Cartitem> list=ps.getallcart();
		m.addAttribute("list",list);
		return "cart.jsp";
		
	}
	@RequestMapping("cart/remove/{id}")
	public String removecart(@PathVariable("id") int id,Model m) {
		System.out.println(id);
		Cartitem c=ps.findBycartid(id);
		 if (c == null) {
		        return "redirect:/cart.jsp";
		    }
		 Product p=c.getP();
		 ps.updatequantity(p,p.getQuantity()+c.getSelectedQuantity());
		 System.out.println(p.getProductName());
		 ps.removeCart(id);
		 System.out.println("Cart item deleted successfully");
		 
		    m.addAttribute("list", ps.getallcart());
		 
		
		return "forward:/cart.jsp";
		
	}
	@RequestMapping("orders")
	public String orders(Model m) {
		m.addAttribute("l", sr.getAllOrders());
		return "orders.jsp";
		
	}
	@RequestMapping("checkout")
	public String checkout() {
	    return "placeorder.jsp";
	}
	@RequestMapping("order/confirm")
	public String confirmOrder(@RequestParam("customerName") String customerName,@RequestParam("customerEmail") String customerEmail,@RequestParam("shippingAddress") String shippingAddress,Model m) {
		double pri=0;
		Order o=new Order();
		List<OrderItem> loi= new ArrayList<>();
		
		o.setCustomerName(customerName);
		o.setCustomerEmail(customerEmail);
		o.setOrderDate(LocalDateTime.now());
		for(Cartitem ci: ps.getallcart() ) {
			OrderItem oi=new OrderItem();
			oi.setOrder(o);
			oi.setProduct(ci.getP());
			oi.setQuantity(ci.getSelectedQuantity());
			oi.setPrice(ci.getP().getPrice());
			oi.setSubtotal((ci.getP().getPrice())*(ci.getSelectedQuantity()));
			pri+=(ci.getP().getPrice())*(ci.getSelectedQuantity());
			loi.add(oi);
			
		}
		o.setOi(loi);
		o.setTotalAmount(pri);
		sr.saveOrder(o);
		ps.removeAllCart();
		
		return "ordersuccess.jsp";
		
		
	}
}
