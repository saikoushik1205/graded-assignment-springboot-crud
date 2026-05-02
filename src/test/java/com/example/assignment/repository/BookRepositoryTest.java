package com.example.assignment.repository;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.List;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import com.example.assignment.dto.BookAuthorView;
import com.example.assignment.entity.Author;
import com.example.assignment.entity.Book;

@DataJpaTest
class BookRepositoryTest {

    @Autowired
    private AuthorRepository authorRepository;

    @Autowired
    private BookRepository bookRepository;

    @BeforeEach
    void setUp() {
        Author author = new Author();
        author.setName("Test Author");
        author.setEmail("test-author@example.com");
        author.setBiography("Biography");
        author = authorRepository.save(author);

        Book book = new Book();
        book.setTitle("Test Book");
        book.setIsbn("ISBN-TEST-1");
        book.setPublishedYear(2024);
        book.setAuthor(author);
        bookRepository.save(book);
    }

    @Test
    void fetchBookAuthorViewsReturnsJoinedRows() {
        List<BookAuthorView> rows = bookRepository.fetchBookAuthorViews();

        assertThat(rows).hasSize(1);
        assertThat(rows.get(0).getBookTitle()).isEqualTo("Test Book");
        assertThat(rows.get(0).getAuthorName()).isEqualTo("Test Author");
    }
}
