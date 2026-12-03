package com.florashop.controller;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.florashop.entity.Payment;
import com.florashop.repository.SaleMainDetailsRepository;
import com.florashop.service.PaymentService;

@Controller
public class PaymentController {
	@Autowired
	PaymentService paymentService;
	
	@Autowired
	SaleMainDetailsRepository saleMainDetailsRepository;
	
	 @GetMapping("/payment")
	    public String showPaymentPage(Model model) {

	        model.addAttribute("sales", saleMainDetailsRepository.findAll());

	        return "payment";
	    }
	 
	 @PostMapping("/save-payment")
	    public String savePayment(
	            @RequestParam("saleId") Integer saleId,
	            @RequestParam("paymentDate") String paymentDate,
	            @RequestParam("paymentMode") String paymentMode) {

	        Payment payment = new Payment();

	        payment.setSaleId(saleId);

	        LocalDateTime dateTime = LocalDateTime.parse(
	                paymentDate,
	                DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm"));

	        payment.setPaymentDate(dateTime);

	        payment.setPaymentMode(paymentMode);

	        paymentService.savePayment(payment);

	        return "redirect:/payment?success";
	    }
	 
	 @GetMapping("/payments")
	    public String viewPayments(Model model) {

	        model.addAttribute(
	                "payments",
	                paymentService.getAllPayments());

	        return "payment-list";
	    }
	

}
