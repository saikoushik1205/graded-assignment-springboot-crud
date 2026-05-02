package com.example.assignment.controller;

import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.validation.Valid;
import com.example.assignment.dto.form.BookForm;
import com.example.assignment.service.BookService;

@Controller
public class BookController {

    private final BookService bookService;

    public BookController(BookService bookService) {
        this.bookService = bookService;
    }

    @GetMapping("/books")
    public String listBooks(Model model) {
        model.addAttribute("books", bookService.findAll());
        return "books/list";
    }

    @GetMapping("/books/join")
    public String joinedBooks(Model model) {
        model.addAttribute("joinedBooks", bookService.fetchJoinedBooks());
        return "books/join";
    }

    @GetMapping("/books/new")
    public String newBook(Model model) {
        model.addAttribute("bookForm", new BookForm());
        model.addAttribute("authors", bookService.findAllAuthors());
        model.addAttribute("formMode", "create");
        return "books/form";
    }

    @PostMapping("/books")
    public String createBook(@Valid @ModelAttribute("bookForm") BookForm bookForm,
            BindingResult bindingResult,
            RedirectAttributes redirectAttributes,
            Model model) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("authors", bookService.findAllAuthors());
            model.addAttribute("formMode", "create");
            return "books/form";
        }
        try {
            bookService.create(bookForm);
            redirectAttributes.addFlashAttribute("successMessage", "Book created successfully.");
            return "redirect:/books";
        } catch (DataIntegrityViolationException exception) {
            model.addAttribute("authors", bookService.findAllAuthors());
            model.addAttribute("formMode", "create");
            model.addAttribute("errorMessage", "ISBN already exists or data integrity constraint was violated.");
            return "books/form";
        }
    }

    @GetMapping("/books/edit/{id}")
    public String editBook(@PathVariable Long id, Model model) {
        var book = bookService.findById(id);
        BookForm form = new BookForm();
        form.setId(book.getId());
        form.setTitle(book.getTitle());
        form.setIsbn(book.getIsbn());
        form.setPublishedYear(book.getPublishedYear());
        form.setAuthorId(book.getAuthor().getId());
        model.addAttribute("bookForm", form);
        model.addAttribute("authors", bookService.findAllAuthors());
        model.addAttribute("formMode", "edit");
        return "books/form";
    }

    @PostMapping("/books/{id}")
    public String updateBook(@PathVariable Long id,
            @Valid @ModelAttribute("bookForm") BookForm bookForm,
            BindingResult bindingResult,
            RedirectAttributes redirectAttributes,
            Model model) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("authors", bookService.findAllAuthors());
            model.addAttribute("formMode", "edit");
            return "books/form";
        }
        try {
            bookService.update(id, bookForm);
            redirectAttributes.addFlashAttribute("successMessage", "Book updated successfully.");
            return "redirect:/books";
        } catch (DataIntegrityViolationException exception) {
            model.addAttribute("authors", bookService.findAllAuthors());
            model.addAttribute("formMode", "edit");
            model.addAttribute("errorMessage", "ISBN already exists or data integrity constraint was violated.");
            return "books/form";
        }
    }
}
