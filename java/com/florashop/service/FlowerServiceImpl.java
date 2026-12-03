package com.florashop.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.florashop.entity.Flower;
import com.florashop.repository.FlowerRepository;

@Service
public class FlowerServiceImpl implements FlowerService {
	

	@Autowired
	FlowerRepository flowerRepository;

	@Override
	public Flower saveFlower(Flower flower) {
		return flowerRepository.save(flower);
	}

	@Override
	public List<Flower> getAllFlowers() {
	    return flowerRepository.findAll();
	}
	
	public Flower updateFlower(Integer id, Flower flower) {

	    Flower existingFlower = flowerRepository.findById(id).get();

	    existingFlower.setFlowerName(flower.getFlowerName());

	    return flowerRepository.save(existingFlower);
	}

	@Override
	public Flower getFlowerById(Integer id) {
		return flowerRepository.findById(id).get();
	}

	
	public void deleteFlower(Flower flower) {
	    flowerRepository.delete(flower);
	}
	



}
