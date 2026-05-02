<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Authors</title>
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
                <div class="kicker">Author records</div>
                <h1 style="margin-top: 10px;">Authors</h1>
            </div>
            <a class="button" href="${pageContext.request.contextPath}/authors/new">Add Author</a>
        </div>

        <c:if test="${not empty successMessage}">
            <div class="alert alert-success">${successMessage}</div>
        </c:if>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Biography</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${authors}" var="author">
                    <tr>
                        <td>${author.id}</td>
                        <td>${author.name}</td>
                        <td>${author.email}</td>
                        <td>${author.biography}</td>
                        <td>
                            <a class="button-secondary" href="${pageContext.request.contextPath}/authors/edit/${author.id}">Edit</a>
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
