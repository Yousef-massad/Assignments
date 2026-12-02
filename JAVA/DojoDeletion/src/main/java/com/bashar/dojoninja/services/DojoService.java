package com.bashar.dojoninja.services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.bashar.dojoninja.models.Dojo;
import com.bashar.dojoninja.models.Ninja;
import com.bashar.dojoninja.repositories.DojoRepository;
import com.bashar.dojoninja.repositories.NinjaRepository;

@Service
public class DojoService {
	
	private final DojoRepository dojoRepo;
	
	private final NinjaRepository ninjaRepo;
	
	public DojoService(DojoRepository dojoRepo, NinjaRepository ninjaRepo) {
		this.dojoRepo = dojoRepo; 
		this.ninjaRepo = ninjaRepo;
	}
	
	public Dojo addDojo( String name) {
		
		//ArrayList<Dojo> dojos = new ArrayList<>();
		Dojo bashar = new Dojo(name);
		//dojos.add(name);
		
		
		return  dojoRepo.save(bashar);
	}
	
	public List<Dojo> allDojo() {
		return (List<Dojo>) dojoRepo.findAll();
		
	}
	
	public Dojo findDojo(Long id) {
		Optional<Dojo> optionalDojo = dojoRepo.findById(id);
		if (optionalDojo.isPresent()) {
			return optionalDojo.get();
		} else {
			return null;
		}
	}
	
	// Delete a dojo WITHOUT deleting its ninjas.
	// Each ninja that belonged to this dojo is kept in the database, but its
	// dojo_id is set to NULL first. Then only the dojo row is deleted.
	// @Transactional makes all of these steps succeed or fail together,
	// and lets us read the lazy list of ninjas safely.
	@Transactional
	public void deleteDojo(Long id) {
		Dojo dojo = findDojo(id);
		
		// nothing to delete if the dojo does not exist
		if (dojo == null) {
			return;
		}
		
		List<Ninja> ninjas = dojo.getNinja();
		if (ninjas != null) {
			for (Ninja ninja : ninjas) {
				ninja.setDojo(null);
				ninjaRepo.save(ninja);
			}
		}
		
		dojoRepo.delete(dojo);
	}
	
}
