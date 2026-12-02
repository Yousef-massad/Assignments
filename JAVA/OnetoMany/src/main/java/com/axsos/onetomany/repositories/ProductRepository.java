package com.axsos.onetomany.repositories;

import com.axsos.onetomany.models.Product;
import com.axsos.onetomany.models.Category;
import org.springframework.data.repository.CrudRepository;

import java.util.List;

public interface ProductRepository extends CrudRepository<Product, Long> {

    List<Product> findAllByCategories(Category category);

    List<Product> findByCategoriesNotContains(Category category);
}