package com.florashop.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.florashop.entity.StockDetails;

public interface StockDetailsRepository extends JpaRepository<StockDetails,Integer>{
	StockDetails findByFlowerId(Integer flowerId);
	

}
