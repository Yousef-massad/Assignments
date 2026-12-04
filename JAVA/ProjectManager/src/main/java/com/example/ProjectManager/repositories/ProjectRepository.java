
package com.example.ProjectManager.repositories;

import com.example.ProjectManager.models.Project;
import com.example.ProjectManager.models.User;
import org.springframework.data.repository.CrudRepository;

import java.util.List;

public interface ProjectRepository extends CrudRepository<Project, Long> {

    List<Project> findByTeamMembersContaining(User user);

    List<Project> findByTeamMembersNotContaining(User user);
}
