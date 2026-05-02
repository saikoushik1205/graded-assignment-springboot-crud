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
import com.example.assignment.dto.form.AuthorForm;
import com.example.assignment.service.AuthorService;

@Controller
public class AuthorController {

    private final AuthorService authorService;

    public AuthorController(AuthorService authorService) {
        this.authorService = authorService;
    }

    @GetMapping("/authors")
    public String listAuthors(Model model) {
        model.addAttribute("authors", authorService.findAll());
        return "authors/list";
    }

    @GetMapping("/authors/new")
    public String newAuthor(Model model) {
        model.addAttribute("authorForm", new AuthorForm());
        model.addAttribute("formMode", "create");
        return "authors/form";
    }

    @PostMapping("/authors")
    public String createAuthor(@Valid @ModelAttribute("authorForm") AuthorForm authorForm,
            BindingResult bindingResult,
            RedirectAttributes redirectAttributes,
            Model model) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("formMode", "create");
            return "authors/form";
        }
        try {
            authorService.create(authorForm);
            redirectAttributes.addFlashAttribute("successMessage", "Author created successfully.");
            return "redirect:/authors";
        } catch (DataIntegrityViolationException exception) {
            model.addAttribute("formMode", "create");
            model.addAttribute("errorMessage", "Email already exists or data integrity constraint was violated.");
            return "authors/form";
        }
    }

    @GetMapping("/authors/edit/{id}")
    public String editAuthor(@PathVariable Long id, Model model) {
        AuthorForm form = new AuthorForm();
        var author = authorService.findById(id);
        form.setId(author.getId());
        form.setName(author.getName());
        form.setEmail(author.getEmail());
        form.setBiography(author.getBiography());
        model.addAttribute("authorForm", form);
        model.addAttribute("formMode", "edit");
        return "authors/form";
    }

    @PostMapping("/authors/{id}")
    public String updateAuthor(@PathVariable Long id,
            @Valid @ModelAttribute("authorForm") AuthorForm authorForm,
            BindingResult bindingResult,
            RedirectAttributes redirectAttributes,
            Model model) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("formMode", "edit");
            return "authors/form";
        }
        try {
            authorService.update(id, authorForm);
            redirectAttributes.addFlashAttribute("successMessage", "Author updated successfully.");
            return "redirect:/authors";
        } catch (DataIntegrityViolationException exception) {
            model.addAttribute("formMode", "edit");
            model.addAttribute("errorMessage", "Email already exists or data integrity constraint was violated.");
            return "authors/form";
        }
    }
}
