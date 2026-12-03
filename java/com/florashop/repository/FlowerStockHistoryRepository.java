package com.florashop.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.florashop.entity.FlowerStockHistory;

public interface FlowerStockHistoryRepository extends JpaRepository<FlowerStockHistory,Integer>{
	 List<FlowerStockHistory> findAllByOrderByStockDateDesc();

}
