
package com.example.ProjectManager.services;

import com.example.ProjectManager.models.Project;
import com.example.ProjectManager.models.User;
import com.example.ProjectManager.repositories.ProjectRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class ProjectService {

    private final ProjectRepository projectRepository;

    public ProjectService(ProjectRepository projectRepository) {
        this.projectRepository = projectRepository;
    }

    // Get projects the user is participating in
    public List<Project> getJoinedProjects(User user) {
        return projectRepository.findByTeamMembersContaining(user);
    }

    // Get projects the user is NOT participating in
    public List<Project> getAvailableProjects(User user) {
        return projectRepository.findByTeamMembersNotContaining(user);
    }

    // Get all projects
    public List<Project> getAllProjects() {
        return (List<Project>) projectRepository.findAll();
    }

    // Get one project by ID
    public Optional<Project> getProject(Long id) {
        return projectRepository.findById(id);
    }

    // Create project
    public Project createProject(Project project, User user) {
        project.setTeamLead(user);
        project.getTeamMembers().add(user);
        return projectRepository.save(project);
    }

    // Update project
    public Project updateProject(Project project) {
        return projectRepository.save(project);
    }

    // Check if user is the project creator
    public boolean isTeamLead(Project project, User user) {
        return project.getTeamLead().getId().equals(user.getId());
    }

    // Join project
    public void joinProject(Project project, User user) {
        project.getTeamMembers().add(user);
        projectRepository.save(project);
    }

    // Leave project
    public void leaveProject(Project project, User user) {
        if (!isTeamLead(project, user)) {
            project.getTeamMembers().remove(user);
            projectRepository.save(project);
        }
    }

    // Delete project
    public void deleteProject(Project project, User user) {
        if (isTeamLead(project, user)) {
            projectRepository.delete(project);
        }
    }
}
