package com.example.StoreApp;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
@Repository
public interface RepoLayerForOrderItem extends JpaRepository<OrderItem, Integer> {

}
