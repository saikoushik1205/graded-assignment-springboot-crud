package com.example.assignment.config;

import java.util.ArrayList;
import java.util.List;

import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Profile;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.example.assignment.entity.Author;
import com.example.assignment.entity.Book;
import com.example.assignment.repository.AuthorRepository;
import com.example.assignment.repository.BookRepository;

@Component
@Profile("!test")
public class DataLoader implements CommandLineRunner {

    private final AuthorRepository authorRepository;
    private final BookRepository bookRepository;

    public DataLoader(AuthorRepository authorRepository, BookRepository bookRepository) {
        this.authorRepository = authorRepository;
        this.bookRepository = bookRepository;
    }

    @Override
    @Transactional
    public void run(String... args) {
        if (authorRepository.count() > 0 || bookRepository.count() > 0) {
            return;
        }

        List<Author> authors = new ArrayList<>();
        for (int index = 1; index <= 10; index++) {
            Author author = new Author();
            author.setName("Author " + index);
            author.setEmail("author" + index + "@example.com");
            author.setBiography("Sample biography for author " + index);
            authors.add(author);
        }
        authors = authorRepository.saveAll(authors);

        List<Book> books = new ArrayList<>();
        for (int index = 1; index <= 10; index++) {
            Book book = new Book();
            book.setTitle("Book " + index);
            book.setIsbn("ISBN-1000-" + index);
            book.setPublishedYear(2010 + index);
            book.setAuthor(authors.get(index - 1));
            books.add(book);
        }
        bookRepository.saveAll(books);
    }
}
