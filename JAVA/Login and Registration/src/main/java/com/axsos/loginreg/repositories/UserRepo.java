package com.axsos.loginreg.repositories;

import java.util.Optional;

import org.springframework.data.repository.CrudRepository;

import com.axsos.loginreg.models.User;

public interface UserRepo extends CrudRepository<User, Long>{
	Optional<User> findByEmail(String email);

}
