package com.florashop.controller;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.florashop.entity.Customer;
import com.florashop.entity.Flower;
import com.florashop.entity.SaleMainDetails;
import com.florashop.entity.SalesSubItemDetails;
import com.florashop.repository.CustomerRepository;
import com.florashop.repository.FlowerRepository;
import com.florashop.service.SaleService;

@Controller
public class SaleController {
	  @Autowired
	    private SaleService saleService;

	    @Autowired
	    private CustomerRepository customerRepository;

	    @Autowired
	    private FlowerRepository flowerRepository;


	   
	    @GetMapping("/sale")
	    public String showSalePage(Model model) {

	        List<Customer> customers =
	                customerRepository.findAll();

	        List<Flower> flowers =
	                flowerRepository.findAll();

	        model.addAttribute("customers", customers);
	        model.addAttribute("flowers", flowers);

	        return "sale";
	    }


	   
	    @PostMapping("/save-sale")
	    public String saveSale(

	            @RequestParam("billNo") Integer billNo,

	            @RequestParam("customerId") Integer customerId,

	            @RequestParam("saleDate") String saleDate,

	            @RequestParam("flowerId") Integer[] flowerIds,

	            @RequestParam("quantity") Float[] quantities,

	            @RequestParam("flowerRate") Float[] flowerRates) {

	     
	        SaleMainDetails sale =
	                new SaleMainDetails();

	        sale.setBillNo(billNo);
	        sale.setCustomerId(customerId);

	        LocalDateTime dateTime =
	                LocalDateTime.parse(saleDate);

	        sale.setSaleDate(dateTime);


	        // Save sale through service
	        boolean saved = saleService.saveSale(
	                sale,
	                flowerIds,
	                quantities,
	                flowerRates
	        );

	        if (saved) {
	            return "redirect:/sale?success";
	        } else {
	            return "redirect:/sale?error";
	        }
	    }


	   
	    @GetMapping("/sales")
	    public String viewSales(Model model) {

	        List<SaleMainDetails> sales =
	                saleService.getAllSales();

	        model.addAttribute("sales", sales);

	        return "sale-list";
	    }


	    
	    @GetMapping("/sale-details/{saleId}")
	    public String viewSaleDetails(
	            @PathVariable Integer saleId,
	            Model model) {

	        SaleMainDetails sale =
	                saleService.getSaleById(saleId);

	        List<SalesSubItemDetails> items =
	                saleService.getSaleItems(saleId);

	        model.addAttribute("sale", sale);
	        model.addAttribute("items", items);

	        return "sale-details";
	    }

}
