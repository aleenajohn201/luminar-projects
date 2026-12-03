package com.florashop.service;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.florashop.entity.FlowerStockHistory;
import com.florashop.entity.StockDetails;
import com.florashop.repository.FlowerStockHistoryRepository;
import com.florashop.repository.StockDetailsRepository;

@Service
public class StockService {
	 @Autowired
	    private StockDetailsRepository stockDetailsRepository;

	    @Autowired
	    private FlowerStockHistoryRepository flowerStockHistoryRepository;

	    
	    public void addHarvest(Integer flowerId,
	                          Float quantity,
	                          LocalDateTime stockDate) {

	        
	        FlowerStockHistory history = new FlowerStockHistory();

	        history.setFlowerId(flowerId);
	        history.setStockDate(stockDate);
	        history.setStockPerDate(quantity);

	        flowerStockHistoryRepository.save(history);

	        
	        StockDetails stock =
	                stockDetailsRepository.findByFlowerId(flowerId);

	        if (stock != null) {

	            Float currentQty = stock.getFlowerQty();

	            if (currentQty == null) {
	                currentQty = 0.0f;
	            }

	            stock.setFlowerQty(currentQty + quantity);

	        } else {

	            stock = new StockDetails();

	            stock.setFlowerId(flowerId);
	            stock.setFlowerQty(quantity);
	        }

	       
	        stockDetailsRepository.save(stock);
	    }

	   
	    public List<StockDetails> getAllStock() {
	        return stockDetailsRepository.findAll();
	    }

	   
	    public List<FlowerStockHistory> getAllHarvestHistory() {
	        return flowerStockHistoryRepository
	                .findAllByOrderByStockDateDesc();
	    }

}
