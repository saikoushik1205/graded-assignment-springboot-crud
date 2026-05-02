package com.example.assignment.repository;

import static org.assertj.core.api.Assertions.assertThat;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import com.example.assignment.entity.Author;

@DataJpaTest
class AuthorRepositoryTest {

    @Autowired
    private AuthorRepository authorRepository;

    @BeforeEach
    void setUp() {
        Author author = new Author();
        author.setName("Test Author");
        author.setEmail("author@test.com");
        author.setBiography("Sample biography");
        authorRepository.save(author);
    }

    @Test
    void findByEmailIgnoreCaseReturnsAuthor() {
        assertThat(authorRepository.findByEmailIgnoreCase("AUTHOR@TEST.COM")).isPresent();
    }
}
