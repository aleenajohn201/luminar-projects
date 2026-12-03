package com.florashop.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.florashop.entity.FlowerRate;

public interface FlowerRateRepository extends JpaRepository<FlowerRate,Integer>{
	FlowerRate findTopByFlowerIdOrderByDateFlowerRateDesc(
            Integer flowerId);

}
