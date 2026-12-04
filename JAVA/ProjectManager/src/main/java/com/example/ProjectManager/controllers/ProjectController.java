package com.example.ProjectManager.controllers;

import com.example.ProjectManager.models.Project;
import com.example.ProjectManager.models.User;
import com.example.ProjectManager.services.ProjectService;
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
public class ProjectController {

    private final ProjectService projectService;
    private final UserService userService;

    public ProjectController(ProjectService projectService, UserService userService) {
        this.projectService = projectService;
        this.userService = userService;
    }

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }

        Long userId = (Long) session.getAttribute("userId");

        User user = userService.findUserById(userId).orElse(null);

        if (user == null) {
            session.invalidate();
            return "redirect:/login";
        }

        model.addAttribute("joinedProjects",
                projectService.getJoinedProjects(user));

        model.addAttribute("availableProjects",
                projectService.getAvailableProjects(user));

        model.addAttribute("currentUser", user);

        return "dashboard.jsp";
    }

    @GetMapping("/projects/new")
    public String newProject(HttpSession session, Model model) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }

        model.addAttribute("project", new Project());

        return "newProject.jsp";
    }

    @PostMapping("/projects/new")
    public String createProject(
            @Valid @ModelAttribute("project") Project project,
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
        if (result.hasErrors()) {
            model.addAttribute("errors", result.getAllErrors());
            model.addAttribute("project", project);
            return "newProject.jsp";
        }



        projectService.createProject(project, user);

        return "redirect:/dashboard";
    }

    @PostMapping("/projects/{id}/join")
    public String joinProject(
            @PathVariable("id") Long id,
            HttpSession session) {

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

        projectService.joinProject(project, user);

        return "redirect:/dashboard";
    }

    @PostMapping("/projects/{id}/leave")
    public String leaveProject(
            @PathVariable("id") Long id,
            HttpSession session) {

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

        projectService.leaveProject(project, user);

        return "redirect:/dashboard";
    }

    @GetMapping("/projects/{id}")
    public String projectDetails(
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

        model.addAttribute("project", project);
        model.addAttribute("currentUser", user);

        return "projectDetails.jsp";
    }

    @PostMapping("/projects/{id}/delete")
    public String deleteProject(
            @PathVariable("id") Long id,
            HttpSession session) {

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

        projectService.deleteProject(project, user);

        return "redirect:/dashboard";
    }

    @GetMapping("/projects/{id}/edit")
    public String editProject(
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

        if (!projectService.isTeamLead(project, user)) {
            return "redirect:/dashboard";
        }

        model.addAttribute("project", project);

        return "editProject.jsp";
    }

    @PostMapping("/projects/{id}/edit")
    public String updateProject(
            @PathVariable("id") Long id,
            @Valid @ModelAttribute("project") Project formProject,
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

        Project existingProject = projectService.getProject(id).orElse(null);

        if (existingProject == null) {
            return "redirect:/dashboard";
        }

        if (!projectService.isTeamLead(existingProject, user)) {
            return "redirect:/dashboard";
        }

        if (result.hasErrors()) {
            formProject.setId(id);
            model.addAttribute("project", formProject);
            model.addAttribute("errors", result.getAllErrors());
            return "editProject.jsp";
        }

        existingProject.setTitle(formProject.getTitle());
        existingProject.setDescription(formProject.getDescription());
        existingProject.setDueDate(formProject.getDueDate());

        projectService.updateProject(existingProject);

        return "redirect:/projects/" + id;
    }

}
