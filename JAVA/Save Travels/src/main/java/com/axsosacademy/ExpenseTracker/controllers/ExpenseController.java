
package com.axsosacademy.ExpenseTracker.controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;

import com.axsosacademy.ExpenseTracker.models.Expense;
import com.axsosacademy.ExpenseTracker.services.ExpenseService;

import jakarta.validation.Valid;

@Controller
public class ExpenseController {

    @Autowired
    private ExpenseService expenseService;

    
    @GetMapping("/expenses")
    public String expenses(@ModelAttribute("expense") Expense expense,
                           Model model) {

        model.addAttribute("expenses", expenseService.allExpenses());

        return "expenses.jsp";
    }

    
    @PostMapping("/expenses")
    public String createExpense(
            @Valid @ModelAttribute("expense") Expense expense,
            BindingResult result,
            Model model) {

        if (result.hasErrors()) {
            model.addAttribute("expenses", expenseService.allExpenses());
            return "expenses.jsp";
        }

        expenseService.saveExpense(expense);

        return "redirect:/expenses";
    }

    
    @GetMapping("/expenses/{id}")
    public String showExpense(@PathVariable("id") Long id, Model model) {

        Expense expense = expenseService.findExpense(id);

        if (expense == null) {
            return "redirect:/expenses";
        }

        model.addAttribute("expense", expense);

        return "show.jsp";
    }

    
    @GetMapping("/expenses/{id}/edit")
    public String editExpense(@PathVariable("id") Long id, Model model) {

        Expense expense = expenseService.findExpense(id);

        if (expense == null) {
            return "redirect:/expenses";
        }

        model.addAttribute("expense", expense);

        return "edit.jsp";
    }

    
    @PostMapping("/expenses/{id}/update")
    public String updateExpense(
            @PathVariable("id") Long id,
            @Valid @ModelAttribute("expense") Expense expense,
            BindingResult result,
            Model model) {

        if (result.hasErrors()) {
            expense.setId(id);
            return "edit.jsp";
        }

        expense.setId(id);
        expenseService.saveExpense(expense);

        return "redirect:/expenses/" + id;
    }

    
    @PostMapping("/expenses/{id}/delete")
    public String deleteExpense(@PathVariable("id") Long id) {

        expenseService.deleteExpense(id);

        return "redirect:/expenses";
    }
}
