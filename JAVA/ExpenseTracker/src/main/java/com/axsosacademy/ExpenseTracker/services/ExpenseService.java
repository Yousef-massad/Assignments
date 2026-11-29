
package com.axsosacademy.ExpenseTracker.services;

import java.util.List;

import org.springframework.stereotype.Service;

import com.axsosacademy.ExpenseTracker.models.Expense;
import com.axsosacademy.ExpenseTracker.repositories.ExpenseRepository;

@Service
public class ExpenseService {

    private final ExpenseRepository expenseRepository;

    public ExpenseService(ExpenseRepository expenseRepository) {
        this.expenseRepository = expenseRepository;
    }

    // Get all expenses
    public List<Expense> allExpenses() {
        return expenseRepository.findAll();
    }

    // Create or update an expense
    public Expense saveExpense(Expense expense) {
        return expenseRepository.save(expense);
    }

    // Find one expense
    public Expense findExpense(Long id) {
        return expenseRepository.findById(id).orElse(null);
    }

    // Delete an expense
    public void deleteExpense(Long id) {
        expenseRepository.deleteById(id);
    }
}
