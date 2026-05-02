<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Book - Library</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #f0f4f8; color: #333; }
        header { background: #1a3c5e; color: white; padding: 16px 40px; display: flex; align-items: center; justify-content: space-between; }
        header h1 { font-size: 20px; }
        nav a { color: #a8d0f0; text-decoration: none; margin-left: 20px; }
        nav a:hover { color: white; }
        .container { max-width: 560px; margin: 48px auto; padding: 0 24px; }
        .card { background: white; border-radius: 12px; box-shadow: 0 2px 12px rgba(0,0,0,0.08); padding: 36px; }
        h2 { font-size: 22px; color: #1a3c5e; margin-bottom: 24px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; font-size: 13px; font-weight: 600; color: #444; margin-bottom: 7px; }
        input[type=text], input[type=number], select { width: 100%; padding: 10px 14px; border: 1.5px solid #d0d7de; border-radius: 6px; font-size: 15px; outline: none; transition: border 0.2s; background: white; }
        input:focus, select:focus { border-color: #2e6da4; box-shadow: 0 0 0 3px rgba(46,109,164,0.1); }
        .error { color: #c0392b; font-size: 12px; margin-top: 5px; }
        .alert-error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; padding: 12px 16px; border-radius: 6px; margin-bottom: 20px; font-size: 14px; }
        .actions { display: flex; gap: 12px; margin-top: 28px; }
        .btn-submit { background: #1a3c5e; color: white; padding: 11px 28px; border: none; border-radius: 6px; font-size: 15px; font-weight: 600; cursor: pointer; }
        .btn-submit:hover { background: #2e6da4; }
        .btn-cancel { background: white; color: #555; padding: 11px 24px; border: 1.5px solid #ccc; border-radius: 6px; text-decoration: none; font-size: 15px; }
        .btn-cancel:hover { background: #f5f5f5; }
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
    <div class="card">
        <h2>Add New Book</h2>

        <c:if test="${not empty errorMessage}">
            <div class="alert-error">${errorMessage}</div>
        </c:if>

        <form:form action="/books/add" method="post" modelAttribute="book">
            <div class="form-group">
                <label for="title">Title *</label>
                <form:input path="title" id="title" placeholder="e.g. 1984" />
                <form:errors path="title" cssClass="error" />
            </div>
            <div class="form-group">
                <label for="isbn">ISBN</label>
                <form:input path="isbn" id="isbn" placeholder="e.g. 978-0451524935" />
            </div>
            <div class="form-group">
                <label for="publishedYear">Published Year</label>
                <form:input path="publishedYear" id="publishedYear" type="number" placeholder="e.g. 1949" />
            </div>
            <div class="form-group">
                <label for="genre">Genre</label>
                <form:input path="genre" id="genre" placeholder="e.g. Dystopian" />
            </div>
            <div class="form-group">
                <label for="authorId">Author *</label>
                <select name="authorId" id="authorId" required>
                    <option value="">-- Select Author --</option>
                    <c:forEach var="author" items="${authors}">
                        <option value="${author.id}">${author.name}</option>
                    </c:forEach>
                </select>
            </div>
            <div class="actions">
                <button type="submit" class="btn-submit">Save Book</button>
                <a href="/books" class="btn-cancel">Cancel</a>
            </div>
        </form:form>
    </div>
</div>
</body>
</html>
