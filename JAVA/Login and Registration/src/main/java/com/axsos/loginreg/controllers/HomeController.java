package com.axsos.loginreg.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.axsos.loginreg.models.Login;
import com.axsos.loginreg.models.User;
import com.axsos.loginreg.services.UserService;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
 
@Controller
public class HomeController {
 
	private final UserService userService;
 
	public HomeController(UserService userService) {
		this.userService = userService;
	}
 
	@GetMapping("/")
	public String index(Model model) {
		model.addAttribute("newUser", new User());
		model.addAttribute("newLogin", new Login());
		return "index.jsp";
	}
 
	@PostMapping("/register")
	public String register(@Valid @ModelAttribute("newUser") User newUser,
			BindingResult result, Model model, HttpSession session) {
 
		User user = userService.register(newUser, result);
 
		if (result.hasErrors()) {
			model.addAttribute("newLogin", new Login());
			return "index.jsp";
		}
 
		
		session.setAttribute("userId", user.getId());
		return "redirect:/home";
	}
 
	@PostMapping("/login")
	public String login(@Valid @ModelAttribute("newLogin") Login newLogin,
			BindingResult result, Model model, HttpSession session) {
 
		User user = userService.login(newLogin, result);
 
		if (result.hasErrors()) {
			model.addAttribute("newUser", new User());
			return "index.jsp";
		}
 
		session.setAttribute("userId", user.getId());
		return "redirect:/home";
	}
 
	@GetMapping("/home")
	public String home(Model model, HttpSession session) {
 
		
		Long userId = (Long) session.getAttribute("userId");
		if (userId == null) {
			return "redirect:/";
		}
 
		model.addAttribute("user", userService.findById(userId));
		return "home.jsp";
	}
 
	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate(); 
		return "redirect:/";
	}
}
