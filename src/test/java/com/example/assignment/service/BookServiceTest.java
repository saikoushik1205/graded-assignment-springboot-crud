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

import com.example.assignment.dto.BookAuthorView;
import com.example.assignment.dto.form.BookForm;
import com.example.assignment.entity.Author;
import com.example.assignment.entity.Book;
import com.example.assignment.exception.ResourceNotFoundException;
import com.example.assignment.repository.AuthorRepository;
import com.example.assignment.repository.BookRepository;

@ExtendWith(MockitoExtension.class)
class BookServiceTest {

    @Mock
    private BookRepository bookRepository;

    @Mock
    private AuthorRepository authorRepository;

    @InjectMocks
    private BookService bookService;

    @Test
    void createSavesBookWithAuthor() {
        Author author = new Author();
        author.setId(1L);
        author.setName("Author One");
        author.setEmail("author1@example.com");
        author.setBiography("Biography");

        BookForm form = new BookForm();
        form.setTitle("Book One");
        form.setIsbn("ISBN-1");
        form.setPublishedYear(2024);
        form.setAuthorId(1L);

        when(authorRepository.findById(1L)).thenReturn(Optional.of(author));
        when(bookRepository.save(org.mockito.ArgumentMatchers.any(Book.class)))
                .thenAnswer(invocation -> invocation.getArgument(0));

        Book saved = bookService.create(form);

        assertThat(saved.getAuthor().getId()).isEqualTo(1L);
        verify(bookRepository).save(org.mockito.ArgumentMatchers.any(Book.class));
    }

    @Test
    void fetchJoinedBooksReturnsRepositoryResults() {
        when(bookRepository.fetchBookAuthorViews())
                .thenReturn(List.of(new BookAuthorView(1L, "Book One", "ISBN-1", 2024, 1L, "Author One", "author1@example.com")));

        assertThat(bookService.fetchJoinedBooks()).hasSize(1);
    }

    @Test
    void updateThrowsWhenAuthorMissing() {
        BookForm form = new BookForm();
        form.setTitle("Book One");
        form.setIsbn("ISBN-1");
        form.setPublishedYear(2024);
        form.setAuthorId(9L);

        Book existing = new Book();
        existing.setId(4L);
        existing.setTitle("Old Book");
        existing.setIsbn("ISBN-OLD");
        existing.setPublishedYear(2020);

        when(bookRepository.findByIdWithAuthor(4L)).thenReturn(Optional.of(existing));
        when(authorRepository.findById(9L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class, () -> bookService.update(4L, form));
    }
}
