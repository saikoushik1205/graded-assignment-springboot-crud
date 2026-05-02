<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title><c:choose><c:when test="${formMode == 'edit'}">Edit Author</c:when><c:otherwise>Add Author</c:otherwise></c:choose></title>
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
        </nav>
    </div>
</header>
<main class="container hero">
    <section class="panel">
        <div class="kicker">Author form</div>
        <h1 style="margin-top: 10px;"><c:choose><c:when test="${formMode == 'edit'}">Edit Author</c:when><c:otherwise>Add Author</c:otherwise></c:choose></h1>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">${errorMessage}</div>
        </c:if>

        <c:choose>
            <c:when test="${formMode == 'edit'}">
                <c:url var="formAction" value="/authors/${authorForm.id}" />
            </c:when>
            <c:otherwise>
                <c:url var="formAction" value="/authors" />
            </c:otherwise>
        </c:choose>

        <form:form modelAttribute="authorForm" method="post" action="${formAction}" class="grid">
            <div class="form-grid">
                <div class="form-field">
                    <label for="name">Name</label>
                    <form:input path="name" id="name" />
                    <form:errors path="name" cssClass="validation-error" />
                </div>
                <div class="form-field">
                    <label for="email">Email</label>
                    <form:input path="email" id="email" />
                    <form:errors path="email" cssClass="validation-error" />
                </div>
                <div class="form-field full">
                    <label for="biography">Biography</label>
                    <form:textarea path="biography" id="biography" />
                    <form:errors path="biography" cssClass="validation-error" />
                </div>
            </div>
            <form:hidden path="id" />
            <div class="actions">
                <button type="submit" class="button"><c:choose><c:when test="${formMode == 'edit'}">Update Author</c:when><c:otherwise>Save Author</c:otherwise></c:choose></button>
                <a class="button-secondary" href="${pageContext.request.contextPath}/authors">Back to List</a>
            </div>
        </form:form>
    </section>
</main>
</body>
</html>
