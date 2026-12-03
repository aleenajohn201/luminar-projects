package com.florashop.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.florashop.entity.Payment;

public interface PaymentRepository extends JpaRepository<Payment,Integer>{

}
