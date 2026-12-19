package com.example.StoreApp;

import org.springframework.data.jpa.repository.JpaRepository;

public interface RepoLayerForCartitem extends JpaRepository<Cartitem, Integer>{

}
