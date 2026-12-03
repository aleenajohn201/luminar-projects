package com.florashop.service;

import java.util.List;

import com.florashop.entity.Payment;

public interface PaymentService {
	 public Payment savePayment(Payment payment);
	 public List<Payment> getAllPayments();
	 public Payment getPaymentById(Integer paymentId);

}
