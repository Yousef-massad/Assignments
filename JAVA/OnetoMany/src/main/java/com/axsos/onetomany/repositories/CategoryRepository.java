package com.axsos.onetomany.repositories;

import com.axsos.onetomany.models.Category;
import com.axsos.onetomany.models.Product;
import org.springframework.data.repository.CrudRepository;

import java.util.List;

public interface CategoryRepository extends CrudRepository<Category, Long> {

    List<Category> findAllByProducts(Product product);

    List<Category> findByProductsNotContains(Product product);

}
