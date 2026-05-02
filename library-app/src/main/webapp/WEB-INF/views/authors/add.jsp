<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Author - Library</title>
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
        input[type=text], input[type=number] { width: 100%; padding: 10px 14px; border: 1.5px solid #d0d7de; border-radius: 6px; font-size: 15px; outline: none; transition: border 0.2s; }
        input:focus { border-color: #2e6da4; box-shadow: 0 0 0 3px rgba(46,109,164,0.1); }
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
        <h2>Add New Author</h2>

        <c:if test="${not empty errorMessage}">
            <div class="alert-error">${errorMessage}</div>
        </c:if>

        <form:form action="/authors/add" method="post" modelAttribute="author">
            <div class="form-group">
                <label for="name">Full Name *</label>
                <form:input path="name" id="name" placeholder="e.g. George Orwell" />
                <form:errors path="name" cssClass="error" />
            </div>
            <div class="form-group">
                <label for="nationality">Nationality</label>
                <form:input path="nationality" id="nationality" placeholder="e.g. British" />
            </div>
            <div class="form-group">
                <label for="birthYear">Birth Year</label>
                <form:input path="birthYear" id="birthYear" type="number" placeholder="e.g. 1903" />
            </div>
            <div class="actions">
                <button type="submit" class="btn-submit">Save Author</button>
                <a href="/authors" class="btn-cancel">Cancel</a>
            </div>
        </form:form>
    </div>
</div>
</body>
</html>
