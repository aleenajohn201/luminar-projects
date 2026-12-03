package com.florashop.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="stock_details")
public class StockDetails {
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	@Column(name="stock_id")
	private int stockId;
	@Column(name="flower_id")
	private int flowerId;
	@Column(name="flower_qty")
	private float flowerQty;
	
	public StockDetails() {
		
	}

	public int getStockId() {
		return stockId;
	}

	public void setStockId(int stockId) {
		this.stockId = stockId;
	}

	public int getFlowerId() {
		return flowerId;
	}

	public void setFlowerId(int flowerId) {
		this.flowerId = flowerId;
	}

	public float getFlowerQty() {
		return flowerQty;
	}

	public void setFlowerQty(float flowerQty) {
		this.flowerQty = flowerQty;
	}

}
