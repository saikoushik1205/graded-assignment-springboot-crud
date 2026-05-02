package com.example.assignment.service;

import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.example.assignment.dto.form.AuthorForm;
import com.example.assignment.entity.Author;
import com.example.assignment.exception.ResourceNotFoundException;
import com.example.assignment.repository.AuthorRepository;

@Service
@Transactional
public class AuthorService {

    private final AuthorRepository authorRepository;

    public AuthorService(AuthorRepository authorRepository) {
        this.authorRepository = authorRepository;
    }

    @Transactional(readOnly = true)
    public List<Author> findAll() {
        return authorRepository.findAll();
    }

    @Transactional(readOnly = true)
    public Author findById(Long id) {
        return authorRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Author not found with id " + id));
    }

    public Author create(AuthorForm form) {
        Author author = new Author();
        applyForm(author, form);
        return authorRepository.save(author);
    }

    public Author update(Long id, AuthorForm form) {
        Author author = findById(id);
        applyForm(author, form);
        return authorRepository.save(author);
    }

    @Transactional(readOnly = true)
    public List<Author> findAllByName(String keyword) {
        if (keyword == null || keyword.isBlank()) {
            return findAll();
        }
        return authorRepository.findAll().stream()
                .filter(author -> author.getName() != null && author.getName().toLowerCase().contains(keyword.toLowerCase()))
                .toList();
    }

    private void applyForm(Author author, AuthorForm form) {
        author.setName(form.getName());
        author.setEmail(form.getEmail());
        author.setBiography(form.getBiography());
    }
}
