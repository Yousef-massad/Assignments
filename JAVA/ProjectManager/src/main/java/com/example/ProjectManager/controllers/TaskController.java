package com.example.ProjectManager.controllers;

import com.example.ProjectManager.models.Project;
import com.example.ProjectManager.models.Task;
import com.example.ProjectManager.models.User;
import com.example.ProjectManager.services.ProjectService;
import com.example.ProjectManager.services.TaskService;
import com.example.ProjectManager.services.UserService;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class TaskController {

    private final TaskService taskService;
    private final ProjectService projectService;
    private final UserService userService;

    public TaskController(
            TaskService taskService,
            ProjectService projectService,
            UserService userService) {

        this.taskService = taskService;
        this.projectService = projectService;
        this.userService = userService;
    }

    @GetMapping("/projects/{id}/tasks")
    public String showTasks(
            @PathVariable("id") Long id,
            HttpSession session,
            Model model) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }

        Long userId = (Long) session.getAttribute("userId");

        User user = userService.findUserById(userId).orElse(null);

        if (user == null) {
            session.invalidate();
            return "redirect:/login";
        }

        Project project = projectService.getProject(id).orElse(null);

        if (project == null) {
            return "redirect:/dashboard";
        }

        if (!project.getTeamMembers().contains(user)) {
            return "redirect:/dashboard";
        }

        model.addAttribute("project", project);
        model.addAttribute("tasks", taskService.getTasksByProject(project));
        model.addAttribute("currentUser", user);

        return "tasks.jsp";
    }

    @PostMapping("/projects/{id}/tasks/new")
    public String createTask(
            @PathVariable("id") Long id,
            @Valid @ModelAttribute("task") Task task,
            BindingResult result,
            HttpSession session,
            Model model) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }

        Long userId = (Long) session.getAttribute("userId");

        User user = userService.findUserById(userId).orElse(null);

        if (user == null) {
            session.invalidate();
            return "redirect:/login";
        }

        Project project = projectService.getProject(id).orElse(null);

        if (project == null) {
            return "redirect:/dashboard";
        }

        if (!project.getTeamMembers().contains(user)) {
            return "redirect:/dashboard";
        }

        if (result.hasErrors()) {
            model.addAttribute("project", project);
            model.addAttribute("tasks", taskService.getTasksByProject(project));
            model.addAttribute("currentUser", user);
            model.addAttribute("errors", result.getAllErrors());

            return "tasks.jsp";
        }

        taskService.createTask(task, project, user);

        return "redirect:/projects/" + id + "/tasks";
    }

}