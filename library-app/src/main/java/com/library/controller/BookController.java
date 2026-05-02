package com.library.controller;

import com.library.entity.Author;
import com.library.entity.Book;
import com.library.service.AuthorService;
import com.library.service.BookService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/books")
public class BookController {

    @Autowired
    private BookService bookService;

    @Autowired
    private AuthorService authorService;

    // List all books with authors (uses INNER JOIN query)
    @GetMapping
    public String listBooks(Model model) {
        model.addAttribute("bookAuthors", bookService.getAllBooksWithAuthors());
        return "books/list";
    }

    // Show add form
    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("book", new Book());
        model.addAttribute("authors", authorService.getAllAuthors());
        return "books/add";
    }

    // Handle add form submission
    @PostMapping("/add")
    public String addBook(@Valid @ModelAttribute("book") Book book,
                          BindingResult result,
                          @RequestParam Long authorId,
                          RedirectAttributes redirectAttributes,
                          Model model) {
        if (result.hasErrors()) {
            model.addAttribute("authors", authorService.getAllAuthors());
            return "books/add";
        }
        try {
            Author author = authorService.getAuthorById(authorId)
                .orElseThrow(() -> new RuntimeException("Author not found"));
            book.setAuthor(author);
            bookService.saveBook(book);
            redirectAttributes.addFlashAttribute("successMessage", "Book added successfully!");
            return "redirect:/books";
        } catch (DataIntegrityViolationException e) {
            model.addAttribute("errorMessage", "Integrity violation: " + e.getMostSpecificCause().getMessage());
            model.addAttribute("authors", authorService.getAllAuthors());
            return "books/add";
        }
    }

    // Show edit form
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        return bookService.getBookById(id).map(book -> {
            model.addAttribute("book", book);
            model.addAttribute("authors", authorService.getAllAuthors());
            return "books/edit";
        }).orElseGet(() -> {
            redirectAttributes.addFlashAttribute("errorMessage", "Book not found.");
            return "redirect:/books";
        });
    }

    // Handle update form submission
    @PostMapping("/edit/{id}")
    public String updateBook(@PathVariable Long id,
                             @Valid @ModelAttribute("book") Book book,
                             BindingResult result,
                             @RequestParam Long authorId,
                             RedirectAttributes redirectAttributes,
                             Model model) {
        if (result.hasErrors()) {
            model.addAttribute("authors", authorService.getAllAuthors());
            return "books/edit";
        }
        try {
            Author author = authorService.getAuthorById(authorId)
                .orElseThrow(() -> new RuntimeException("Author not found"));
            book.setAuthor(author);
            bookService.updateBook(id, book);
            redirectAttributes.addFlashAttribute("successMessage", "Book updated successfully!");
            return "redirect:/books";
        } catch (DataIntegrityViolationException e) {
            model.addAttribute("errorMessage", "Update failed: " + e.getMostSpecificCause().getMessage());
            model.addAttribute("authors", authorService.getAllAuthors());
            return "books/edit";
        }
    }
}
