package com.axsos.BurgerTracker.services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;
import com.axsos.BurgerTracker.models.Burger;
import com.axsos.BurgerTracker.repositories.BurgerRepository;

@Service
public class BurgerService {
	private final BurgerRepository burgerRepository;

	public BurgerService(BurgerRepository burgerRepository) {
		this.burgerRepository = burgerRepository;
	}

	public List<Burger> allBurgers() {
		return burgerRepository.findAll();
	}

	public Burger createBurger(Burger burger) {
		return burgerRepository.save(burger);
	}
	
	public Optional<Burger> findBurger(Long id) {
	    return burgerRepository.findById(id);
	}
	
	public Burger updateBurger(Long id, Burger updatedBurger) {

	    Burger existingBurger = burgerRepository.findById(id)
	            .orElseThrow(() -> new RuntimeException("Burger not found"));

	    existingBurger.setName(updatedBurger.getName());
	    existingBurger.setRestaurantName(updatedBurger.getRestaurantName());
	    existingBurger.setRating(updatedBurger.getRating());
	    existingBurger.setNotes(updatedBurger.getNotes());

	    return burgerRepository.save(existingBurger);
	}
}