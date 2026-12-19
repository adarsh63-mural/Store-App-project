package com.example.StoreApp;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
@Repository
public interface RepoLayerForOrder extends JpaRepository<Order, Integer> {
	
	

}
