package com.florashop.entity;

import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="sale_main_details")
public class SaleMainDetails {
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	@Column(name="sale_id")
	private int saleId;
	@Column(name="customer_id")
	private int customerId;
	@Column(name="bill_no")
	private int billNo;
	@Column(name="sale_date")
	private LocalDateTime saleDate;
	@Column(name="sale_total_amt")
	private float saleTotalAmt;
	
	public SaleMainDetails() {
		
	}
	
	public int getSaleId() {
		return saleId;
	}

	public void setSaleId(int saleId) {
		this.saleId = saleId;
	}

	public int getCustomerId() {
		return customerId;
	}

	public void setCustomerId(int customerId) {
		this.customerId = customerId;
	}

	public int getBillNo() {
		return billNo;
	}

	public void setBillNo(int billNo) {
		this.billNo = billNo;
	}

	public LocalDateTime getSaleDate() {
		return saleDate;
	}

	public void setSaleDate(LocalDateTime saleDate) {
		this.saleDate = saleDate;
	}

	public float getSaleTotalAmt() {
		return saleTotalAmt;
	}

	public void setSaleTotalAmt(float saleTotalAmt) {
		this.saleTotalAmt = saleTotalAmt;
	}
	
	

}
