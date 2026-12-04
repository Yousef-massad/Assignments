
package com.example.ProjectManager.repositories;

import com.example.ProjectManager.models.Project;
import com.example.ProjectManager.models.Task;
import org.springframework.data.repository.CrudRepository;

import java.util.List;

public interface TaskRepository extends CrudRepository<Task, Long> {

    List<Task> findByProject(Project project);
}
