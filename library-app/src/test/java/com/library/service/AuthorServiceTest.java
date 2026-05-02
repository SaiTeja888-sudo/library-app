package com.library.service;

import com.library.entity.Author;
import com.library.repository.AuthorRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class AuthorServiceTest {

    @Mock
    private AuthorRepository authorRepository;

    @InjectMocks
    private AuthorService authorService;

    private Author author;

    @BeforeEach
    void setUp() {
        author = new Author("George Orwell", "British", 1903);
        author.setId(1L);
    }

    @Test
    void testGetAllAuthors() {
        when(authorRepository.findAll()).thenReturn(Arrays.asList(author));
        List<Author> authors = authorService.getAllAuthors();
        assertEquals(1, authors.size());
        assertEquals("George Orwell", authors.get(0).getName());
        verify(authorRepository, times(1)).findAll();
    }

    @Test
    void testGetAuthorById_found() {
        when(authorRepository.findById(1L)).thenReturn(Optional.of(author));
        Optional<Author> result = authorService.getAuthorById(1L);
        assertTrue(result.isPresent());
        assertEquals("George Orwell", result.get().getName());
    }

    @Test
    void testGetAuthorById_notFound() {
        when(authorRepository.findById(99L)).thenReturn(Optional.empty());
        Optional<Author> result = authorService.getAuthorById(99L);
        assertFalse(result.isPresent());
    }

    @Test
    void testSaveAuthor() {
        when(authorRepository.save(any(Author.class))).thenReturn(author);
        Author saved = authorService.saveAuthor(author);
        assertNotNull(saved);
        assertEquals("George Orwell", saved.getName());
        verify(authorRepository, times(1)).save(author);
    }

    @Test
    void testUpdateAuthor() {
        Author updated = new Author("Eric Blair", "British", 1903);
        when(authorRepository.findById(1L)).thenReturn(Optional.of(author));
        when(authorRepository.save(any(Author.class))).thenReturn(updated);
        Author result = authorService.updateAuthor(1L, updated);
        assertEquals("Eric Blair", result.getName());
    }

    @Test
    void testUpdateAuthor_notFound() {
        when(authorRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(RuntimeException.class, () -> authorService.updateAuthor(99L, author));
    }

    @Test
    void testDeleteAuthor() {
        doNothing().when(authorRepository).deleteById(1L);
        authorService.deleteAuthor(1L);
        verify(authorRepository, times(1)).deleteById(1L);
    }
}
