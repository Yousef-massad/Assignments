package com.axsos.onetomany.services;

import com.axsos.onetomany.models.Category;
import com.axsos.onetomany.models.Product;
import com.axsos.onetomany.repositories.CategoryRepository;
import com.axsos.onetomany.repositories.ProductRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class HomeService {

    private final ProductRepository productRepository;
    private final CategoryRepository categoryRepository;

    public HomeService(ProductRepository productRepository, CategoryRepository categoryRepository){
        this.categoryRepository=categoryRepository;
        this.productRepository=productRepository;
    }

    public List<Product> allProducts() {
        return (List<Product>) productRepository.findAll();
    }

    public List<Category> allCategories() {
        return (List<Category>) categoryRepository.findAll();
    }

    public Product findProduct(Long id) {
        return productRepository.findById(id).orElse(null);
    }

    public Category findCategory(Long id) {
        return categoryRepository.findById(id).orElse(null);
    }

    public Product createProduct(Product product) {
        return productRepository.save(product);
    }

    public Category createCategory(Category category) {
        return categoryRepository.save(category);
    }

    public void addCategoryToProduct(Long productId, Long categoryId) {
        Product product = findProduct(productId);
        Category category = findCategory(categoryId);
        product.getCategories().add(category);
        productRepository.save(product);
    }

    public void addProductToCategory(Long categoryId, Long productId) {
        Category category = findCategory(categoryId);
        Product product = findProduct(productId);
        category.getProducts().add(product);
        categoryRepository.save(category);
    }

    public List<Category> findCategoriesByProduct(Product product) {
        return categoryRepository.findAllByProducts(product);
    }

    public List<Category> findCategoriesNotContainingProduct(Product product) {
        return categoryRepository.findByProductsNotContains(product);
    }

    public List<Product> findProductsByCategory(Category category) {
        return productRepository.findAllByCategories(category);
    }

    public List<Product> findProductsNotContainingCategory(Category category) {
        return productRepository.findByCategoriesNotContains(category);
    }

}
