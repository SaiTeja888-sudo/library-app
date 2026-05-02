<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Library Management System</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #f0f4f8; color: #333; }
        header { background: #1a3c5e; color: white; padding: 20px 40px; display: flex; align-items: center; justify-content: space-between; }
        header h1 { font-size: 24px; }
        nav a { color: #a8d0f0; text-decoration: none; margin-left: 20px; font-size: 15px; }
        nav a:hover { color: white; }
        .hero { background: linear-gradient(135deg, #1a3c5e, #2e6da4); color: white; padding: 60px 40px; text-align: center; }
        .hero h2 { font-size: 36px; margin-bottom: 12px; }
        .hero p { font-size: 18px; opacity: 0.85; margin-bottom: 30px; }
        .btn { display: inline-block; padding: 12px 28px; border-radius: 6px; text-decoration: none; font-size: 15px; font-weight: 600; margin: 6px; }
        .btn-white { background: white; color: #1a3c5e; }
        .btn-outline { border: 2px solid white; color: white; }
        .btn-white:hover { background: #e8f0f8; }
        .btn-outline:hover { background: rgba(255,255,255,0.1); }
        .cards { display: flex; gap: 24px; padding: 48px 40px; justify-content: center; flex-wrap: wrap; }
        .card { background: white; border-radius: 10px; padding: 32px; width: 280px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); text-align: center; }
        .card .icon { font-size: 48px; margin-bottom: 16px; }
        .card h3 { font-size: 20px; color: #1a3c5e; margin-bottom: 10px; }
        .card p { color: #666; font-size: 14px; margin-bottom: 20px; line-height: 1.6; }
        .card a { display: inline-block; background: #1a3c5e; color: white; padding: 10px 22px; border-radius: 5px; text-decoration: none; font-size: 14px; }
        .card a:hover { background: #2e6da4; }
        footer { text-align: center; padding: 20px; color: #888; font-size: 13px; background: #fff; border-top: 1px solid #e0e0e0; }
    </style>
</head>
<body>
<header>
    <h1>📚 Library Management</h1>
    <nav>
        <a href="/authors">Authors</a>
        <a href="/books">Books</a>
        <a href="/h2-console">DB Console</a>
    </nav>
</header>

<div class="hero">
    <h2>Welcome to the Library System</h2>
    <p>Manage your books and authors with ease — create, view, and update records.</p>
    <a href="/authors" class="btn btn-white">View Authors</a>
    <a href="/books" class="btn btn-outline">View Books</a>
</div>

<div class="cards">
    <div class="card">
        <div class="icon">👤</div>
        <h3>Authors</h3>
        <p>Browse all authors, add new ones, or update existing author details.</p>
        <a href="/authors">Manage Authors</a>
    </div>
    <div class="card">
        <div class="icon">📖</div>
        <h3>Books</h3>
        <p>View the full book catalog with author info, genres, and publication years.</p>
        <a href="/books">Manage Books</a>
    </div>
    <div class="card">
        <div class="icon">➕</div>
        <h3>Add New</h3>
        <p>Quickly add a new author or book to the library database.</p>
        <a href="/books/add">Add a Book</a>
    </div>
</div>

<footer>Library Management System &copy; 2024 | Built with Spring Boot &amp; JPA</footer>
</body>
</html>
