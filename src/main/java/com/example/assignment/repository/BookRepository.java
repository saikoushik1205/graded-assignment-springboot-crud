package com.example.assignment.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.repository.query.Param;
import org.springframework.data.jpa.repository.Query;

import com.example.assignment.dto.BookAuthorView;
import com.example.assignment.entity.Book;

public interface BookRepository extends JpaRepository<Book, Long> {

    Optional<Book> findByIsbn(String isbn);

    @Query("select b from Book b join fetch b.author order by b.id")
    List<Book> findAllWithAuthor();

    @Query("select b from Book b join fetch b.author where b.id = :id")
    Optional<Book> findByIdWithAuthor(@Param("id") Long id);

    @Query("select new com.example.assignment.dto.BookAuthorView(b.id, b.title, b.isbn, b.publishedYear, a.id, a.name, a.email) "
            + "from Book b inner join b.author a order by b.title")
    List<BookAuthorView> fetchBookAuthorViews();
}
