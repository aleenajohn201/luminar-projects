package com.florashop.controller;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.florashop.entity.Flower;
import com.florashop.entity.FlowerStockHistory;
import com.florashop.entity.StockDetails;
import com.florashop.repository.FlowerRepository;
import com.florashop.service.StockService;

@Controller
public class StockController {
	@Autowired
    private StockService stockService;

    @Autowired
    private FlowerRepository flowerRepository;

    
    @GetMapping("/stock")
    public String showStockPage(Model model) {

        List<Flower> flowers = flowerRepository.findAll();

        List<StockDetails> stockList =
                stockService.getAllStock();

        List<FlowerStockHistory> historyList =
                stockService.getAllHarvestHistory();

        model.addAttribute("flowers", flowers);
        model.addAttribute("stockList", stockList);
        model.addAttribute("historyList", historyList);

        return "stock";
    }

    
    @PostMapping("/save-harvest")
    public String saveHarvest(
            @RequestParam("flowerId") Integer flowerId,
            @RequestParam("quantity") Float quantity,
            @RequestParam("stockDate") String stockDate) {

        // Validate input
        if (flowerId == null || quantity == null || quantity <= 0
                || stockDate == null || stockDate.isEmpty()) {

            return "redirect:/stock?error";
        }

        try {
            LocalDateTime dateTime =
                    LocalDateTime.parse(stockDate);

            stockService.addHarvest(
                    flowerId,
                    quantity,
                    dateTime
            );

            return "redirect:/stock?success";

        } catch (Exception e) {
            e.printStackTrace();
            return "redirect:/stock?error";
        }
    }

}
