package com.florashop.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.florashop.entity.SaleMainDetails;
import com.florashop.entity.SalesSubItemDetails;
import com.florashop.entity.StockDetails;
import com.florashop.repository.SaleMainDetailsRepository;
import com.florashop.repository.SalesSubItemDetailsRepository;
import com.florashop.repository.StockDetailsRepository;

@Service
public class SaleService {

	@Autowired
    private SaleMainDetailsRepository saleRepository;

    @Autowired
    private SalesSubItemDetailsRepository saleItemRepository;

    @Autowired
    private StockDetailsRepository stockRepository;


 
    public boolean saveSale(
            SaleMainDetails sale,
            Integer[] flowerIds,
            Float[] quantities,
            Float[] rates) {

        if (flowerIds == null || quantities == null || rates == null) {
            return false;
        }

        if (flowerIds.length == 0 ||
                flowerIds.length != quantities.length ||
                flowerIds.length != rates.length) {
            return false;
        }

        float totalAmount = 0;

        // Validate sale items and calculate total
        for (int i = 0; i < flowerIds.length; i++) {

            if (flowerIds[i] == null ||
                    quantities[i] == null ||
                    rates[i] == null ||
                    quantities[i] <= 0 ||
                    rates[i] <= 0) {

                return false;
            }

            StockDetails stock =
                    stockRepository.findByFlowerId(flowerIds[i]);

            if (stock == null ||
                    stock.getFlowerQty() < quantities[i]) {

                return false;
            }

            totalAmount += quantities[i] * rates[i];
        }

        
        sale.setSaleTotalAmt(totalAmount);

        
        SaleMainDetails savedSale =
                saleRepository.save(sale);

        
        for (int i = 0; i < flowerIds.length; i++) {

            SalesSubItemDetails item =
                    new SalesSubItemDetails();

            item.setSaleId(savedSale.getSaleId());
            item.setFlowerId(flowerIds[i]);
            item.setQuantity(quantities[i]);

            saleItemRepository.save(item);

            // Reduce stock
            StockDetails stock =
                    stockRepository.findByFlowerId(flowerIds[i]);

            stock.setFlowerQty(
                    stock.getFlowerQty() - quantities[i]);

            stockRepository.save(stock);
        }

        return true;
    }


  
    public List<SaleMainDetails> getAllSales() {

        return saleRepository.findAll();
    }


   
    public SaleMainDetails getSaleById(Integer saleId) {

        return saleRepository.findById(saleId).orElse(null);
    }


   
    public List<SalesSubItemDetails> getSaleItems(Integer saleId) {

        return saleItemRepository.findBySaleId(saleId);
    }
}
