package com.example.ProjectManager.services;

import com.example.ProjectManager.models.Project;
import com.example.ProjectManager.models.Task;
import com.example.ProjectManager.models.User;
import com.example.ProjectManager.repositories.TaskRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class TaskService {

    private final TaskRepository taskRepository;

    public TaskService(TaskRepository taskRepository) {
        this.taskRepository = taskRepository;
    }

    public List<Task> getTasksByProject(Project project) {
        return taskRepository.findByProject(project);
    }

    public Task createTask(Task task, Project project, User user) {

        task.setId(null);

        task.setProject(project);
        task.setCreator(user);

        return taskRepository.save(task);
    }
}