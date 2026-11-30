package com.bashar.burgertracker.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.bashar.burgertracker.model.Burger;
import com.bashar.burgertracker.repositories.BurgerRepositories;

@Service
public class BurgerService {
	
	private final BurgerRepositories burgerRepo;
	
	public BurgerService(BurgerRepositories burgerRepo) {
		this.burgerRepo = burgerRepo;
	}
	
	public List<Burger> allBurger(){
		return (List<Burger>) burgerRepo.findAll();
	}
	
	public Burger createBurger(Burger burger) {
		return burgerRepo.save(burger);
	}
	
	public Burger findBurger(Long id) {
	    Optional<Burger> optionalBurger = burgerRepo.findById(id);
	    return optionalBurger.orElse(null);
	}
	
	public Burger updateBurger(Burger burger) {
	    return burgerRepo.save(burger);
	}

}
