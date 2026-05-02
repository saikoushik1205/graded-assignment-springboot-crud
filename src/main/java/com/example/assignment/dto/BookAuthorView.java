package com.example.assignment.dto;

public class BookAuthorView {

    private final Long bookId;
    private final String bookTitle;
    private final String isbn;
    private final Integer publishedYear;
    private final Long authorId;
    private final String authorName;
    private final String authorEmail;

    public BookAuthorView(Long bookId, String bookTitle, String isbn, Integer publishedYear, Long authorId, String authorName, String authorEmail) {
        this.bookId = bookId;
        this.bookTitle = bookTitle;
        this.isbn = isbn;
        this.publishedYear = publishedYear;
        this.authorId = authorId;
        this.authorName = authorName;
        this.authorEmail = authorEmail;
    }

    public Long getBookId() {
        return bookId;
    }

    public String getBookTitle() {
        return bookTitle;
    }

    public String getIsbn() {
        return isbn;
    }

    public Integer getPublishedYear() {
        return publishedYear;
    }

    public Long getAuthorId() {
        return authorId;
    }

    public String getAuthorName() {
        return authorName;
    }

    public String getAuthorEmail() {
        return authorEmail;
    }
}
