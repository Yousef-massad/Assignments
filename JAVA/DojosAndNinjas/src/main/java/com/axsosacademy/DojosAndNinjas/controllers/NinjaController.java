package com.axsosacademy.DojosAndNinjas.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.axsosacademy.DojosAndNinjas.models.Ninja;
import com.axsosacademy.DojosAndNinjas.services.DojoService;
import com.axsosacademy.DojosAndNinjas.services.NinjaService;

import jakarta.validation.Valid;

@Controller
public class NinjaController {
	private final NinjaService ninjaService;
	private final DojoService dojoService;
	

	NinjaController(NinjaService ninjaService, DojoService dojoService) {
		this.ninjaService = ninjaService;
		this.dojoService = dojoService;
	}
	
	@GetMapping("/ninja")
	public String ninjas(@ModelAttribute("ninja") Ninja ninja, Model model) {
		System.out.println("######## I am Here");
		model.addAttribute("dojos", dojoService.allDojos());
		return "ninja.jsp";
	}
	
	@PostMapping("/ninja/addNinja")
	public String createNinja(@Valid @ModelAttribute("ninja") Ninja ninja,
			BindingResult result) {
		if (result.hasErrors()) {
            return "ninja.jsp";
        } else {
            ninjaService.createNinja(ninja);
            return "redirect:/ninja";
        }	
	}
	
	@GetMapping("/ninja/burbank")
	public String burBank(Model model) {
		model.addAttribute("ninja", ninjaService.allNinja());
		return "burbank.jsp";
	}
}
