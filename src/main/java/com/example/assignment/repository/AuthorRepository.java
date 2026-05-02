package com.example.assignment.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.assignment.entity.Author;

public interface AuthorRepository extends JpaRepository<Author, Long> {

    Optional<Author> findByEmailIgnoreCase(String email);
}
