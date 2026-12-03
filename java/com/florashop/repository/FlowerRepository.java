package com.florashop.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.florashop.entity.Flower;

public interface FlowerRepository extends JpaRepository<Flower, Integer> {

}
