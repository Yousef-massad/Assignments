package com.example.BookClub.repositories;

import java.util.List;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.example.BookClub.models.Book;
import com.example.BookClub.models.User;

@Repository
public interface BookRepository extends CrudRepository<Book, Long> {

    List<Book> findByUser(User user);

}