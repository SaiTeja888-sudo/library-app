<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Books - Library</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #f0f4f8; color: #333; }
        header { background: #1a3c5e; color: white; padding: 16px 40px; display: flex; align-items: center; justify-content: space-between; }
        header h1 { font-size: 20px; }
        nav a { color: #a8d0f0; text-decoration: none; margin-left: 20px; }
        nav a:hover { color: white; }
        .container { max-width: 1100px; margin: 36px auto; padding: 0 24px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; }
        .page-header h2 { font-size: 24px; color: #1a3c5e; }
        .btn-add { background: #1a3c5e; color: white; padding: 10px 22px; border-radius: 6px; text-decoration: none; font-size: 14px; font-weight: 600; }
        .btn-add:hover { background: #2e6da4; }
        .alert { padding: 12px 16px; border-radius: 6px; margin-bottom: 20px; font-size: 14px; }
        .alert-success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .alert-error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
        table { width: 100%; background: white; border-radius: 10px; box-shadow: 0 2px 8px rgba(0,0,0,0.07); border-collapse: collapse; overflow: hidden; }
        thead { background: #1a3c5e; color: white; }
        th { padding: 14px 16px; text-align: left; font-size: 13px; font-weight: 600; letter-spacing: 0.5px; }
        td { padding: 13px 16px; font-size: 14px; border-bottom: 1px solid #eef0f3; }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: #f5f9ff; }
        .genre-badge { display: inline-block; padding: 3px 10px; border-radius: 12px; font-size: 12px; font-weight: 600; background: #e8f8f1; color: #196f3d; }
        .author-badge { display: inline-block; padding: 3px 10px; border-radius: 12px; font-size: 12px; background: #eaf0f8; color: #1a3c5e; }
        .btn-edit { background: #2e6da4; color: white; padding: 6px 14px; border-radius: 4px; text-decoration: none; font-size: 13px; }
        .btn-edit:hover { background: #1a3c5e; }
        .empty { text-align: center; padding: 60px; color: #888; }
        .note { font-size: 12px; color: #888; margin-bottom: 12px; font-style: italic; }
    </style>
</head>
<body>
<header>
    <h1>📚 Library Management</h1>
    <nav>
        <a href="/">Home</a>
        <a href="/authors">Authors</a>
        <a href="/books">Books</a>
    </nav>
</header>

<div class="container">
    <div class="page-header">
        <h2>Books Catalog</h2>
        <a href="/books/add" class="btn-add">+ Add Book</a>
    </div>

    <c:if test="${not empty successMessage}">
        <div class="alert alert-success">${successMessage}</div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-error">${errorMessage}</div>
    </c:if>

    <p class="note">Results fetched using INNER JOIN between Books and Authors tables.</p>

    <c:choose>
        <c:when test="${empty bookAuthors}">
            <div class="empty">No books found. <a href="/books/add">Add one now.</a></div>
        </c:when>
        <c:otherwise>
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Title</th>
                        <th>ISBN</th>
                        <th>Year</th>
                        <th>Genre</th>
                        <th>Author</th>
                        <th>Nationality</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="ba" items="${bookAuthors}" varStatus="status">
                        <tr>
                            <td>${status.index + 1}</td>
                            <td><strong>${ba.bookTitle}</strong></td>
                            <td style="font-size:12px;color:#666">${ba.isbn}</td>
                            <td>${ba.publishedYear}</td>
                            <td><span class="genre-badge">${ba.genre}</span></td>
                            <td><span class="author-badge">${ba.authorName}</span></td>
                            <td>${ba.nationality}</td>
                            <td><a href="/books/edit/${ba.bookId}" class="btn-edit">Edit</a></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>
</div>
</body>
</html>
