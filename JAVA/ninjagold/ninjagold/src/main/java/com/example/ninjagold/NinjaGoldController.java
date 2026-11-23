package com.example.ninjagold;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Random;

@Controller
public class NinjaGoldController {

    // Method 1: show the page. Start the game with 0 gold and an empty log if this is a new visitor.
    @GetMapping("/")
    public String index(HttpSession session) {

        if (session.getAttribute("gold") == null) {
            session.setAttribute("gold", 0);
        }

        if (session.getAttribute("activities") == null) {
            session.setAttribute("activities", new ArrayList<Activity>());
        }

        return "index";
    }

    // Method 2: all four forms post here. The hidden input "building" says which form was submitted.
    @PostMapping("/process_money")
    @SuppressWarnings("unchecked")
    public String processMoney(@RequestParam("building") String building, HttpSession session) {

        Integer gold = (Integer) session.getAttribute("gold");
        List<Activity> activities = (List<Activity>) session.getAttribute("activities");

        if (gold == null) {
            gold = 0;
        }
        if (activities == null) {
            activities = new ArrayList<>();
        }

        Random random = new Random();
        String time = LocalDateTime.now()
                .format(DateTimeFormatter.ofPattern("MMMM d yyyy h:mm a", Locale.ENGLISH));

        int amount;
        String message;

        if (building.equals("farm")) {
            amount = random.nextInt(11) + 10;          // 10 to 20
            message = "You entered a farm and earned " + amount + " gold. (" + time + ")";
        } else if (building.equals("cave")) {
            amount = random.nextInt(6) + 5;            // 5 to 10
            message = "You entered a cave and earned " + amount + " gold. (" + time + ")";
        } else if (building.equals("house")) {
            amount = random.nextInt(4) + 2;            // 2 to 5
            message = "You entered a house and earned " + amount + " gold. (" + time + ")";
        } else if (building.equals("quest")) {
            amount = random.nextInt(101) - 50;         // -50 to 50
            if (amount >= 0) {
                message = "You completed a quest and earned " + amount + " gold. (" + time + ")";
            } else {
                message = "You failed a quest and lost " + (-amount) + " gold. Ouch. (" + time + ")";
            }
        } else {
            return "redirect:/";                       // unknown value: change nothing
        }

        gold = gold + amount;

        activities.add(0, new Activity(message, amount >= 0));   // newest first

        session.setAttribute("gold", gold);
        session.setAttribute("activities", activities);

        return "redirect:/";   // redirect so refreshing the page doesn't re-submit the form
    }
}
