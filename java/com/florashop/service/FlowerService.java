package com.florashop.service;

import java.util.List;

import com.florashop.entity.Flower;

public interface FlowerService {
	 
	public List<Flower> getAllFlowers();

	public Flower saveFlower(Flower flower);

	public Flower getFlowerById(Integer id);

	public void deleteFlower(Flower flower);

	public Flower updateFlower(Integer id, Flower flower);

}
