package com.florashop.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="flowers")
public class Flower {
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	@Column(name="flower_id")
	private int flowerId;
	@Column(name="flower_name")
	private String flowerName;
	
	public Flower() {
		
	}

	public int getFlowerId() {
		return flowerId;
	}

	public void setFlowerId(int flowerId) {
		this.flowerId = flowerId;
	}

	public String getFlowerName() {
		return flowerName;
	}

	public void setFlowerName(String flowerName) {
		this.flowerName = flowerName;
	}
	
	

}
