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
import org.springframework.web.bind.annotation.ResponseBody;

import com.florashop.entity.Flower;
import com.florashop.entity.FlowerRate;
import com.florashop.repository.FlowerRateRepository;
import com.florashop.repository.FlowerRepository;
import com.florashop.service.FlowerRateService;

@Controller
public class FlowerRateController {
	 @Autowired
	    private FlowerRateService flowerRateService;

	    @Autowired
	    private FlowerRepository flowerRepository;
	    
	    @Autowired
	    private FlowerRateRepository flowerRateRepository;

	    
	    @GetMapping("/flower-rate")
	    public String openFlowerRatePage(Model model) {

	        List<Flower> flowers = flowerRepository.findAll();

	        List<FlowerRate> rates =
	                flowerRateService.getAllFlowerRates();

	        model.addAttribute("flowers", flowers);
	        model.addAttribute("rates", rates);

	        return "flower-rate";
	    }

	    
	    @PostMapping("/save-flower-rate")
	    public String saveFlowerRate(
	            @RequestParam("flowerId") Integer flowerId,
	            @RequestParam("flowerRate") Float flowerRate,
	            @RequestParam("dateFlowerRate") String dateFlowerRate) {

	        if (flowerRate == null || flowerRate <= 0) {
	            return "redirect:/flower-rate?error";
	        }

	        FlowerRate rate = new FlowerRate();

	        rate.setFlowerId(flowerId);
	        rate.setFlowerRate(flowerRate);
	        rate.setDateFlowerRate(
	        LocalDateTime.parse(dateFlowerRate));

	        flowerRateService.saveFlowerRate(rate);

	        return "redirect:/flower-rate?success";
	    }
	    
	    @GetMapping("/flower-rate/latest/{flowerId}")
	    @ResponseBody
	    public Float getLatestFlowerRate(@PathVariable Integer flowerId) {

	        FlowerRate rate = flowerRateRepository
	                .findTopByFlowerIdOrderByDateFlowerRateDesc(flowerId);

	        if (rate == null) {
	            return 0.0f;
	        }

	        return rate.getFlowerRate();
	    }

	    
	    @GetMapping("/delete-flower-rate/{id}")
	    public String deleteFlowerRate(@PathVariable Integer id) {

	        flowerRateService.deleteFlowerRate(id);

	        return "redirect:/flower-rate";
	    }

}
