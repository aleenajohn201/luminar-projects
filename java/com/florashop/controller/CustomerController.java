package com.florashop.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.ModelAndView;

import com.florashop.entity.Customer;
import com.florashop.service.CustomerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CustomerController {

    @Autowired
    CustomerService customerService;

    
  
   
   
    @GetMapping("/register")
    public ModelAndView registerPage() {

        ModelAndView mav = new ModelAndView("register");

        mav.addObject("customer", new Customer());

        return mav;
    }

    // Register customer
    @PostMapping("/register")
    public String registerCustomer(
            @ModelAttribute("customer") Customer customer) {

        customerService.registerCustomer(customer);

        return "redirect:/admin/dashboard";
    }

  
   

  
   

}
