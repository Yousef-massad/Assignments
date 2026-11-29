package com.axsos.BurgerTracker.controllers;

import java.util.Optional;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.axsos.BurgerTracker.models.Burger;
import com.axsos.BurgerTracker.services.BurgerService;

import jakarta.validation.Valid;

@Controller
public class BurgerController {
	private final BurgerService burgerService;

	public BurgerController(BurgerService burgerService) {
		this.burgerService = burgerService;
	}

	@GetMapping("/")
	public String index(@ModelAttribute("burger") Burger burger, Model model) {
		model.addAttribute("burgers", burgerService.allBurgers());
		return "index.jsp";
	}

	@PostMapping("/burgers")
	public String create(
			@Valid @ModelAttribute("burger") Burger burger,
			BindingResult result,
			Model model) {
		if (result.hasErrors()) {
			model.addAttribute("burgers", burgerService.allBurgers());
			return "index.jsp";
		}
		burgerService.createBurger(burger);
		return "redirect:/";
	}
	
	@GetMapping("/burgers/edit/{id}")
	public String editBurger(@PathVariable("id") Long id, Model model) {

	    Optional<Burger> burger = burgerService.findBurger(id);

	    if (burger.isEmpty()) {
	        return "redirect:/";
	    }

	    model.addAttribute("burger", burger.get());

	    return "edit.jsp";
	}
	
	@PostMapping("/burgers/edit/{id}")
	public String updateBurger(@PathVariable("id") Long id, @Valid @ModelAttribute("burger") Burger burger, BindingResult result) {

	    if (result.hasErrors()) {
	        return "edit.jsp";
	    }

	    burgerService.updateBurger(id, burger);

	    return "redirect:/";
	}
}