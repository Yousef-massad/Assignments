package com.bashar.burgertracker.repositories;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.bashar.burgertracker.model.Burger;

@Repository
public interface BurgerRepositories extends CrudRepository <Burger, Long> {

}
