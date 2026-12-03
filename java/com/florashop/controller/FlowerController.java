package com.florashop.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.ModelAndView;

import com.florashop.entity.Flower;
import com.florashop.service.FlowerService;

@Controller

public class FlowerController {

	  @Autowired
	    FlowerService flowerService;

	  
	  
	 
	  @GetMapping("/flowers")
	    public ModelAndView getAllFlowers() {

	        ModelAndView mav = new ModelAndView("flower");

	        List<Flower> flowerList = flowerService.getAllFlowers();

	        mav.addObject("flowers", flowerList);

	        return mav;
	    }
	 
	  @GetMapping("/add-flower")
	  public ModelAndView addFlower() {

	      ModelAndView mav = new ModelAndView("flower-form");

	      mav.addObject("flower", new Flower());

	      return mav;
	  }

	 
	  @PostMapping("/save-flower")
	  public String saveFlower(@ModelAttribute Flower flower) {

	      flowerService.saveFlower(flower);

	      return "redirect:/flowers";
	  }

	 
	  @GetMapping("/flower-update/{id}")
	  public ModelAndView editFlower(@PathVariable("id") Integer id) {

	      ModelAndView mav = new ModelAndView("edit-flower");

	      Flower flower = flowerService.getFlowerById(id);

	      mav.addObject("flower", flower);

	      return mav;
	  }

	  
	  @PostMapping("/flower-update/{id}")
	  public String updateFlower(
	          @PathVariable("id") Integer id,
	          @ModelAttribute Flower flower) {

	      flowerService.updateFlower(id, flower);

	      return "redirect:/flowers";
	  }
	   
	    @GetMapping("/flower-delete/{id}")
	    public String deleteFlower(@PathVariable("id") Integer id) {

	        Flower flower = flowerService.getFlowerById(id);

	        flowerService.deleteFlower(flower);

	        return "redirect:/flowers";
	    }
}
