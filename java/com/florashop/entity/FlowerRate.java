package com.florashop.entity;

import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="flower_rate_history")
public class FlowerRate {
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
    @Column(name = "flower_rate_id")
    private Integer flowerRateId;

    
    @Column(name = "flower_id")
    private int flowerId;

    @Column(name = "date_flower_rate")
    private LocalDateTime dateFlowerRate;

    @Column(name = "flower_rate")
    private Float flowerRate;
    public FlowerRate() {
    	
    }
	public Integer getFlowerRateId() {
		return flowerRateId;
	}
	public void setFlowerRateId(Integer flowerRateId) {
		this.flowerRateId = flowerRateId;
	}
	public int getFlowerId() {
		return flowerId;
	}
	public void setFlowerId(int flowerId) {
		this.flowerId = flowerId;
	}
	public LocalDateTime getDateFlowerRate() {
		return dateFlowerRate;
	}
	public void setDateFlowerRate(LocalDateTime dateFlowerRate) {
		this.dateFlowerRate = dateFlowerRate;
	}
	public Float getFlowerRate() {
		return flowerRate;
	}
	public void setFlowerRate(Float flowerRate) {
		this.flowerRate = flowerRate;
	}
	

}
