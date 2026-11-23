package com.example.counter;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class CounterController {

    @GetMapping("/")
    public String home(HttpSession session) {

        Integer count = (Integer) session.getAttribute("count");

        if (count == null) {
            count = 0;
        }

        count++;

        session.setAttribute("count", count);

        return "index";   // كان "redirect:/counter"
    }

    @GetMapping("/counter")
    public String counter(HttpSession session, Model model) {

        if (session.getAttribute("count") == null) {
            session.setAttribute("count", 0);
        }

        model.addAttribute("count", session.getAttribute("count"));

        return "counter";
    }
}