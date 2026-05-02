package com.example.assignment.service;

import static org.assertj.core.api.Assertions.assertThat;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.util.List;
import java.util.Optional;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import com.example.assignment.dto.form.AuthorForm;
import com.example.assignment.entity.Author;
import com.example.assignment.exception.ResourceNotFoundException;
import com.example.assignment.repository.AuthorRepository;

@ExtendWith(MockitoExtension.class)
class AuthorServiceTest {

    @Mock
    private AuthorRepository authorRepository;

    @InjectMocks
    private AuthorService authorService;

    @Test
    void createSavesAuthor() {
        AuthorForm form = new AuthorForm();
        form.setName("Author One");
        form.setEmail("author1@example.com");
        form.setBiography("Biography");

        when(authorRepository.save(org.mockito.ArgumentMatchers.any(Author.class)))
                .thenAnswer(invocation -> invocation.getArgument(0));

        Author saved = authorService.create(form);

        assertThat(saved.getName()).isEqualTo("Author One");
        verify(authorRepository).save(org.mockito.ArgumentMatchers.any(Author.class));
    }

    @Test
    void findAllReturnsAuthors() {
        Author author = new Author();
        author.setName("Author One");
        author.setEmail("author1@example.com");
        author.setBiography("Biography");
        when(authorRepository.findAll()).thenReturn(List.of(author));

        assertThat(authorService.findAll()).hasSize(1);
    }

    @Test
    void updateThrowsWhenMissing() {
        AuthorForm form = new AuthorForm();
        form.setName("Updated");
        form.setEmail("updated@example.com");
        form.setBiography("Updated bio");
        when(authorRepository.findById(99L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class, () -> authorService.update(99L, form));
    }
}
