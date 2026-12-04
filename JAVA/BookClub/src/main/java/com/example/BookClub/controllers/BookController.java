
package com.example.BookClub.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.example.BookClub.models.Book;
import com.example.BookClub.models.User;
import com.example.BookClub.services.BookService;
import com.example.BookClub.services.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class BookController {

    private final BookService bookService;
    private final UserService userService;

    public BookController(BookService bookService, UserService userService) {
        this.bookService = bookService;
        this.userService = userService;
    }

    // Display all books
    @GetMapping("/books")
    public String allBooks(HttpSession session, Model model) {

        Long userId = (Long) session.getAttribute("userId");

        if (userId == null) {
            return "redirect:/login";
        }

        User user = userService.findUser(userId);

        model.addAttribute("user", user);
        model.addAttribute("books", bookService.allBooks());

        return "books.jsp";
    }

    // Display the form to add a book
    @GetMapping("/books/new")
    public String newBook(
            @ModelAttribute("book") Book book,
            HttpSession session) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }

        return "newbook.jsp";
    }

    // Process the new book form
    @PostMapping("/books")
    public String createBook(
            @ModelAttribute("book") Book book,
            HttpSession session) {

        Long userId = (Long) session.getAttribute("userId");

        if (userId == null) {
            return "redirect:/login";
        }

        User user = userService.findUser(userId);

        if (user == null) {
            session.invalidate();
            return "redirect:/login";
        }

        bookService.createBook(book, user);

        return "redirect:/books";
    }

    // Display book details
    @GetMapping("/books/{id}")
    public String showBook(
            @PathVariable("id") Long id,
            HttpSession session,
            Model model) {

        Long userId = (Long) session.getAttribute("userId");

        if (userId == null) {
            return "redirect:/login";
        }

        Book book = bookService.findBook(id);

        if (book == null) {
            return "redirect:/books";
        }

        model.addAttribute("book", book);
        model.addAttribute("user", userService.findUser(userId));

        return "showbook.jsp";
    }

    @GetMapping("/books/{id}/edit")
    public String editBook(
            @PathVariable("id") Long id,
            HttpSession session,
            Model model) {

        Long userId = (Long) session.getAttribute("userId");

        if (userId == null) {
            return "redirect:/login";
        }

        Book book = bookService.findBook(id);

        if (book == null || !book.getUser().getId().equals(userId)) {
            return "redirect:/books";
        }

        model.addAttribute("book", book);

        return "editbook.jsp";
    }


    @PostMapping("/books/{id}/edit")
    public String updateBook(
            @PathVariable("id") Long id,
            @ModelAttribute("book") Book updatedBook,
            HttpSession session) {

        Long userId = (Long) session.getAttribute("userId");

        if (userId == null) {
            return "redirect:/login";
        }

        Book book = bookService.findBook(id);

        if (book == null || !book.getUser().getId().equals(userId)) {
            return "redirect:/books";
        }

        book.setTitle(updatedBook.getTitle());
        book.setAuthor(updatedBook.getAuthor());
        book.setThought(updatedBook.getThought());

        bookService.updateBook(book);

        return "redirect:/books/" + id;
    }


    @PostMapping("/books/{id}/delete")
    public String deleteBook(
            @PathVariable("id") Long id,
            HttpSession session) {

        Long userId = (Long) session.getAttribute("userId");

        if (userId == null) {
            return "redirect:/login";
        }

        Book book = bookService.findBook(id);

        if (book == null || !book.getUser().getId().equals(userId)) {
            return "redirect:/books";
        }

        bookService.deleteBook(id);

        return "redirect:/books";
    }
}
