package com.florashop.entity;

import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="flower_stock_history")
public class FlowerStockHistory {
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	@Column(name="stock_history_id")
	private int stockHistoryId;
	@Column(name="flower_id")
	private int flowerId;
	@Column(name="stock_date")
	private LocalDateTime stockDate;
	@Column(name="stock_per_date")
	private float stockPerDate;
	
	public FlowerStockHistory() {
		
	}

	public int getStockHistoryId() {
		return stockHistoryId;
	}

	public void setStockHistoryId(int stockHistoryId) {
		this.stockHistoryId = stockHistoryId;
	}

	public int getFlowerId() {
		return flowerId;
	}

	public void setFlowerId(int flowerId) {
		this.flowerId = flowerId;
	}

	public LocalDateTime getStockDate() {
		return stockDate;
	}

	public void setStockDate(LocalDateTime stockDate) {
		this.stockDate = stockDate;
	}

	public float getStockPerDate() {
		return stockPerDate;
	}

	public void setStockPerDate(float stockPerDate) {
		this.stockPerDate = stockPerDate;
	}

}
