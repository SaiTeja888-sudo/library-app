package com.library.service;

import com.library.entity.Author;
import com.library.entity.Book;
import com.library.repository.AuthorRepository;
import com.library.repository.BookRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataSeeder implements CommandLineRunner {

    @Autowired
    private AuthorRepository authorRepository;

    @Autowired
    private BookRepository bookRepository;

    @Override
    public void run(String... args) {
        // Seed 10 Authors
        Author a1 = authorRepository.save(new Author("George Orwell", "British", 1903));
        Author a2 = authorRepository.save(new Author("J.K. Rowling", "British", 1965));
        Author a3 = authorRepository.save(new Author("Mark Twain", "American", 1835));
        Author a4 = authorRepository.save(new Author("Leo Tolstoy", "Russian", 1828));
        Author a5 = authorRepository.save(new Author("Agatha Christie", "British", 1890));
        Author a6 = authorRepository.save(new Author("Gabriel Garcia Marquez", "Colombian", 1927));
        Author a7 = authorRepository.save(new Author("Ernest Hemingway", "American", 1899));
        Author a8 = authorRepository.save(new Author("Jane Austen", "British", 1775));
        Author a9 = authorRepository.save(new Author("Fyodor Dostoevsky", "Russian", 1821));
        Author a10 = authorRepository.save(new Author("Charles Dickens", "British", 1812));

        // Seed 10 Books
        bookRepository.save(new Book("1984", "978-0451524935", 1949, "Dystopian", a1));
        bookRepository.save(new Book("Harry Potter and the Philosopher's Stone", "978-0439708180", 1997, "Fantasy", a2));
        bookRepository.save(new Book("The Adventures of Tom Sawyer", "978-0143107616", 1876, "Adventure", a3));
        bookRepository.save(new Book("War and Peace", "978-0140447934", 1869, "Historical Fiction", a4));
        bookRepository.save(new Book("Murder on the Orient Express", "978-0062693662", 1934, "Mystery", a5));
        bookRepository.save(new Book("One Hundred Years of Solitude", "978-0060883287", 1967, "Magical Realism", a6));
        bookRepository.save(new Book("The Old Man and the Sea", "978-0684801223", 1952, "Literary Fiction", a7));
        bookRepository.save(new Book("Pride and Prejudice", "978-0141439518", 1813, "Romance", a8));
        bookRepository.save(new Book("Crime and Punishment", "978-0143107637", 1866, "Psychological Fiction", a9));
        bookRepository.save(new Book("A Tale of Two Cities", "978-0141439600", 1859, "Historical Fiction", a10));

        System.out.println(">>> Database seeded with 10 authors and 10 books.");
    }
}
