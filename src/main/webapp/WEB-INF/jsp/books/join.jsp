<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Joined Books</title>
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
        <div class="kicker">Inner join query</div>
        <h1 style="margin-top: 10px;">Books with Authors</h1>
        <p class="lead">This table is populated by the custom repository query that performs an inner join across the two entities.</p>
        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>Book ID</th>
                    <th>Title</th>
                    <th>ISBN</th>
                    <th>Year</th>
                    <th>Author</th>
                    <th>Author Email</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${joinedBooks}" var="row">
                    <tr>
                        <td>${row.bookId}</td>
                        <td>${row.bookTitle}</td>
                        <td>${row.isbn}</td>
                        <td>${row.publishedYear}</td>
                        <td>${row.authorName}</td>
                        <td>${row.authorEmail}</td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </section>
</main>
</body>
</html>
