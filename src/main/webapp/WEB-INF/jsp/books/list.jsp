<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Books</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css" />
</head>
<body>
<header class="navbar">
    <div class="container">
        <strong>Graded Assignment</strong>
        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/authors">Authors</a>
            <a href="${pageContext.request.contextPath}/books">Books</a>
            <a href="${pageContext.request.contextPath}/books/join">Join View</a>
        </nav>
    </div>
</header>
<main class="container hero">
    <section class="panel">
        <div class="toolbar" style="justify-content: space-between; align-items: center;">
            <div>
                <div class="kicker">Book records</div>
                <h1 style="margin-top: 10px;">Books</h1>
            </div>
            <div class="toolbar" style="margin-top: 0;">
                <a class="button-secondary" href="${pageContext.request.contextPath}/books/join">Joined View</a>
                <a class="button" href="${pageContext.request.contextPath}/books/new">Add Book</a>
            </div>
        </div>

        <c:if test="${not empty successMessage}">
            <div class="alert alert-success">${successMessage}</div>
        </c:if>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>ISBN</th>
                    <th>Published Year</th>
                    <th>Author</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${books}" var="book">
                    <tr>
                        <td>${book.id}</td>
                        <td>${book.title}</td>
                        <td>${book.isbn}</td>
                        <td>${book.publishedYear}</td>
                        <td>${book.author.name}</td>
                        <td>
                            <a class="button-secondary" href="${pageContext.request.contextPath}/books/edit/${book.id}">Edit</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </section>
</main>
</body>
</html>
