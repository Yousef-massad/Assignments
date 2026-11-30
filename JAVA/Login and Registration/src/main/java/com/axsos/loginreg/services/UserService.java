package com.axsos.loginreg.services;

import java.util.Optional;

import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.validation.BindingResult;

import com.axsos.loginreg.models.Login;
import com.axsos.loginreg.models.User;
import com.axsos.loginreg.repositories.UserRepo;
    
@Service
public class UserService {
    
    @Autowired
    private UserRepo userRepo;
    
    // TO-DO: Write register and login methods!
    public User register(User newUser, BindingResult result) {
        // TO-DO: Additional validations!
    	Optional<User> myuser = userRepo.findByEmail(newUser.getEmail());
    	if (myuser.isPresent()) {
    		result.rejectValue("email", "matches", "email already exists");
    	}
    	if (newUser.getPassword() != null && !newUser.getPassword().equals(newUser.getConfirm())) {
			result.rejectValue("confirm", "matches", "The confirm password must match the password!");
		}
 
		if (result.hasErrors()) {
			return null;
		}
 
		
		String hashed = BCrypt.hashpw(newUser.getPassword(), BCrypt.gensalt());
		newUser.setPassword(hashed);
 
		return userRepo.save(newUser);
    }
    
    public User login(Login newLogin, BindingResult result) {
    	 
		Optional<User> potentialUser = userRepo.findByEmail(newLogin.getEmail());
 
		if (!potentialUser.isPresent()) {
			result.rejectValue("email", "Matches", "User not found!");
			return null;
		}
 
		User user = potentialUser.get();
 
		if (!BCrypt.checkpw(newLogin.getPassword(), user.getPassword())) {
			result.rejectValue("password", "Matches", "Invalid password!");
		}
 
		if (result.hasErrors()) {
			return null;
		}
 
		return user;
	}
 
	public User findById(Long id) {
		Optional<User> optionalUser = userRepo.findById(id);
		return optionalUser.isPresent() ? optionalUser.get() : null;
	}
}