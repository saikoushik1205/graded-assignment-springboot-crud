package com.example.assignment.service;

import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.example.assignment.dto.BookAuthorView;
import com.example.assignment.dto.form.BookForm;
import com.example.assignment.entity.Author;
import com.example.assignment.entity.Book;
import com.example.assignment.exception.ResourceNotFoundException;
import com.example.assignment.repository.AuthorRepository;
import com.example.assignment.repository.BookRepository;

@Service
@Transactional
public class BookService {

    private final BookRepository bookRepository;
    private final AuthorRepository authorRepository;

    public BookService(BookRepository bookRepository, AuthorRepository authorRepository) {
        this.bookRepository = bookRepository;
        this.authorRepository = authorRepository;
    }

    @Transactional(readOnly = true)
    public List<Book> findAll() {
        return bookRepository.findAllWithAuthor();
    }

    @Transactional(readOnly = true)
    public Book findById(Long id) {
        return bookRepository.findByIdWithAuthor(id)
                .orElseThrow(() -> new ResourceNotFoundException("Book not found with id " + id));
    }

    public Book create(BookForm form) {
        Book book = new Book();
        applyForm(book, form);
        return bookRepository.save(book);
    }

    public Book update(Long id, BookForm form) {
        Book book = findById(id);
        applyForm(book, form);
        return bookRepository.save(book);
    }

    @Transactional(readOnly = true)
    public List<BookAuthorView> fetchJoinedBooks() {
        return bookRepository.fetchBookAuthorViews();
    }

    @Transactional(readOnly = true)
    public List<Author> findAllAuthors() {
        return authorRepository.findAll();
    }

    private void applyForm(Book book, BookForm form) {
        Author author = authorRepository.findById(form.getAuthorId())
                .orElseThrow(() -> new ResourceNotFoundException("Author not found with id " + form.getAuthorId()));
        book.setTitle(form.getTitle());
        book.setIsbn(form.getIsbn());
        book.setPublishedYear(form.getPublishedYear());
        book.setAuthor(author);
    }
}
