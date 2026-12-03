package com.florashop.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.florashop.entity.Customer;

public interface CustomerRepository extends JpaRepository<Customer,Integer>{


	

}
