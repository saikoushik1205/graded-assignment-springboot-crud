<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title><c:choose><c:when test="${formMode == 'edit'}">Edit Book</c:when><c:otherwise>Add Book</c:otherwise></c:choose></title>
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
        <div class="kicker">Book form</div>
        <h1 style="margin-top: 10px;"><c:choose><c:when test="${formMode == 'edit'}">Edit Book</c:when><c:otherwise>Add Book</c:otherwise></c:choose></h1>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">${errorMessage}</div>
        </c:if>

        <c:choose>
            <c:when test="${formMode == 'edit'}">
                <c:url var="formAction" value="/books/${bookForm.id}" />
            </c:when>
            <c:otherwise>
                <c:url var="formAction" value="/books" />
            </c:otherwise>
        </c:choose>

        <form:form modelAttribute="bookForm" method="post" action="${formAction}" class="grid">
            <div class="form-grid">
                <div class="form-field">
                    <label for="title">Title</label>
                    <form:input path="title" id="title" />
                    <form:errors path="title" cssClass="validation-error" />
                </div>
                <div class="form-field">
                    <label for="isbn">ISBN</label>
                    <form:input path="isbn" id="isbn" />
                    <form:errors path="isbn" cssClass="validation-error" />
                </div>
                <div class="form-field">
                    <label for="publishedYear">Published Year</label>
                    <form:input path="publishedYear" id="publishedYear" type="number" />
                    <form:errors path="publishedYear" cssClass="validation-error" />
                </div>
                <div class="form-field">
                    <label for="authorId">Author</label>
                    <form:select path="authorId" id="authorId">
                        <form:option value="" label="Choose an author" />
                        <form:options items="${authors}" itemValue="id" itemLabel="name" />
                    </form:select>
                    <form:errors path="authorId" cssClass="validation-error" />
                </div>
            </div>
            <form:hidden path="id" />
            <div class="actions">
                <button type="submit" class="button"><c:choose><c:when test="${formMode == 'edit'}">Update Book</c:when><c:otherwise>Save Book</c:otherwise></c:choose></button>
                <a class="button-secondary" href="${pageContext.request.contextPath}/books">Back to List</a>
            </div>
        </form:form>
    </section>
</main>
</body>
</html>
