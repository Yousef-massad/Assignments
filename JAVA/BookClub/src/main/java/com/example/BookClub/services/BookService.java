
package com.example.BookClub.services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.example.BookClub.models.Book;
import com.example.BookClub.models.User;
import com.example.BookClub.repositories.BookRepository;

@Service
public class BookService {

    private final BookRepository bookRepository;

    public BookService(BookRepository bookRepository) {
        this.bookRepository = bookRepository;
    }

    // Get all books
    public Iterable<Book> allBooks() {
        return bookRepository.findAll();
    }

    // Get one book by ID
    public Book findBook(Long id) {
        Optional<Book> optionalBook = bookRepository.findById(id);
        return optionalBook.orElse(null);
    }

    // Add a book
    public Book createBook(Book book, User user) {
        book.setUser(user);
        return bookRepository.save(book);
    }

    // Get books created by a specific user
    public List<Book> booksByUser(User user) {
        return bookRepository.findByUser(user);
    }

    public Book updateBook(Book book) {
        return bookRepository.save(book);
    }

    public void deleteBook(Long id) {
        bookRepository.deleteById(id);
    }
}
