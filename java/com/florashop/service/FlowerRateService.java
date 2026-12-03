package com.florashop.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.florashop.entity.FlowerRate;
import com.florashop.repository.FlowerRateRepository;

@Service
public class FlowerRateService {

    @Autowired
    private FlowerRateRepository flowerRateRepository;

   
    public FlowerRate saveFlowerRate(FlowerRate flowerRate) {
        return flowerRateRepository.save(flowerRate);
    }

    
    public List<FlowerRate> getAllFlowerRates() {
        return flowerRateRepository.findAll();
    }

    
    public FlowerRate getFlowerRateById(Integer id) {
        return flowerRateRepository.findById(id)
                .orElseThrow(() ->
                        new RuntimeException("Flower rate not found"));
    }

   
    public void deleteFlowerRate(Integer id) {
        flowerRateRepository.deleteById(id);
    }

}
