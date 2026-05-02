package com.library.repository;

import com.library.entity.Author;
import com.library.entity.Book;
import com.library.entity.BookAuthorDTO;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
class BookRepositoryTest {

    @Autowired
    private BookRepository bookRepository;

    @Autowired
    private AuthorRepository authorRepository;

    @BeforeEach
    void setUp() {
        Author author = new Author("Test Author", "Indian", 1980);
        author = authorRepository.save(author);
        bookRepository.save(new Book("Test Book", "000-111", 2020, "Fiction", author));
    }

    @Test
    void testFindAllBooksWithAuthors_innerJoin() {
        List<BookAuthorDTO> results = bookRepository.findAllBooksWithAuthors();
        assertFalse(results.isEmpty());
        assertEquals("Test Book", results.get(0).getBookTitle());
        assertEquals("Test Author", results.get(0).getAuthorName());
    }

    @Test
    void testFindByGenre() {
        List<Book> books = bookRepository.findByGenre("Fiction");
        assertFalse(books.isEmpty());
        assertEquals("Fiction", books.get(0).getGenre());
    }

    @Test
    void testSaveAndFindBook() {
        List<Book> all = bookRepository.findAll();
        assertFalse(all.isEmpty());
        assertEquals("Test Book", all.get(0).getTitle());
    }
}
