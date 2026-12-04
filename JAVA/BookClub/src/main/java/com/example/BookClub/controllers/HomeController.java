
package com.example.BookClub.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.BookClub.models.User;
import com.example.BookClub.services.UserService;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
public class HomeController {

    private final UserService userService;

    public HomeController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/")
    public String home() {
        return "redirect:/login";
    }

    // Registration page
    @GetMapping("/register")
    public String registerPage(@ModelAttribute("newUser") User user) {
        return "register.jsp";
    }

    // Process registration
    @PostMapping("/register")
    public String register(
            @Valid @ModelAttribute("newUser") User user,
            BindingResult result,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (result.hasErrors()) {
            return "register.jsp";
        }

        if (userService.emailExists(user.getEmail())) {
            result.rejectValue("email", "Duplicate", "Email is already registered!");
            return "register.jsp";
        }

        User savedUser = userService.registerUser(user);

        session.setAttribute("userId", savedUser.getId());

        return "redirect:/books";
    }

    // Login page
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
            RedirectAttributes redirectAttributes) {

        User user = userService.loginUser(email, password);

        if (user == null) {
            redirectAttributes.addFlashAttribute(
                    "error", "Invalid email or password!"
            );
            return "redirect:/login";
        }

        session.setAttribute("userId", user.getId());

        return "redirect:/books";
    }

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
