package com.florashop.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.florashop.entity.Customer;
import com.florashop.repository.CustomerRepository;

@Service
public class CustomerService {
	 @Autowired
	    CustomerRepository customerRepository;

	 
	    public Customer registerCustomer(Customer customer) {

	        return customerRepository.save(customer);
	    }

	   
	  

}
