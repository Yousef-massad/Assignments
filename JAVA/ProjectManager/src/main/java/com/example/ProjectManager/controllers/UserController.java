
package com.example.ProjectManager.controllers;

import com.example.ProjectManager.models.User;
import com.example.ProjectManager.services.UserService;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

@Controller
public class UserController {

    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }

    // Redirect to login page when the user visits the website
    @GetMapping("/")
    public String home(){
        return "redirect:/login";
    }

    // Show registration page
    @GetMapping("/register")
    public String registerPage(@ModelAttribute("user") User user) {
        return "register.jsp";
    }

    // Process registration
    @PostMapping("/register")
    public String register(
            @Valid @ModelAttribute("user") User user,
            BindingResult result,
            @RequestParam("confirmPassword") String confirmPassword,
            Model model) {

        if (result.hasErrors()) {
            return "register.jsp";
        }

        if (!user.getPassword().equals(confirmPassword)) {
            model.addAttribute("error", "Passwords do not match");
            return "register.jsp";
        }

        try {
            userService.registerUser(user);
            return "redirect:/login";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            return "register.jsp";
        }
    }

    // Show login page
    @GetMapping("/login")
    public String loginPage() {
        return "login.jsp";
    }

    // Process login
    @PostMapping("/login")
    public String login(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        return userService.loginUser(email, password)
                .map(user -> {
                    session.setAttribute("userId", user.getId());
                    return "redirect:/dashboard";
                })
                .orElseGet(() -> {
                    model.addAttribute("error", "Invalid email or password");
                    return "login.jsp";
                });
    }

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }

    public boolean isLoggedIn(HttpSession session) {
        return session.getAttribute("userId") != null;
    }
}
