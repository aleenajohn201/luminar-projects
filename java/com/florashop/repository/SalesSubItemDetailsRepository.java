package com.florashop.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.florashop.entity.SalesSubItemDetails;

public interface SalesSubItemDetailsRepository extends JpaRepository<SalesSubItemDetails,Integer> {
	List<SalesSubItemDetails> findBySaleId(Integer saleId);

}
