package com.axsos.onetomany.controllers;

import com.axsos.onetomany.models.Category;
import com.axsos.onetomany.models.Product;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import com.axsos.onetomany.services.HomeService;

@Controller
public class HomeController {
	
	private final HomeService homeservice;
	
	public HomeController(HomeService homeservice) {
		this.homeservice =  homeservice;
	}
	
	@GetMapping("/")
	public String home(Model model) {

		model.addAttribute("products", homeservice.allProducts());
		model.addAttribute("categories", homeservice.allCategories());

		return "home.jsp";
	}

	@GetMapping("/products/{id}")
	public String showProduct(@PathVariable("id") Long productId, Model model) {

		// Find the product
		Product product = homeservice.findProduct(productId);

		// Add product details
		model.addAttribute("product", product);

		// Get categories already assigned to this product
		model.addAttribute("categories", homeservice.findCategoriesByProduct(product));

		// Get categories NOT assigned to this product
		model.addAttribute("notCategories", homeservice.findCategoriesNotContainingProduct(product));

		return "showproduct.jsp";
	}

	@GetMapping("/categories/{id}")
	public String showCategory(@PathVariable("id") Long categoryId, Model model) {

		Category category = homeservice.findCategory(categoryId);

		model.addAttribute("category", category);

		model.addAttribute("products",
				homeservice.findProductsByCategory(category));

		model.addAttribute("notProducts",
				homeservice.findProductsNotContainingCategory(category));

		return "showcategory.jsp";
	}

	@GetMapping("/products/new")
	public String newProduct(Model model){
		model.addAttribute("product", new Product());
		return "newproduct.jsp";
	}

	@PostMapping("/products/create")
	public String createProduct(@ModelAttribute("product") Product product){
		homeservice.createProduct(product);
		return "redirect:/";
	}

	@GetMapping("/categories/new")
	public String newCategory(Model model){
		model.addAttribute("category", new Category());
		return "newcategory.jsp";
	}

	@PostMapping("/categories/create")
	public String createCategory(@ModelAttribute("category") Category category){
		homeservice.createCategory(category);
		return "redirect:/";
	}

	@PostMapping("/products/{productId}/addCategory")
	public String addCategoryToProduct(
			@PathVariable("productId") Long productId,
			@RequestParam("categoryId") Long categoryId) {

		homeservice.addCategoryToProduct(productId, categoryId);

		return "redirect:/products/" + productId;
	}

	@PostMapping("/categories/{categoryId}/addProduct")
	public String addProductToCategory(
			@PathVariable("categoryId") Long categoryId,
			@RequestParam("productId") Long productId) {

		homeservice.addProductToCategory(categoryId, productId);

		return "redirect:/categories/" + categoryId;
	}
	
}
