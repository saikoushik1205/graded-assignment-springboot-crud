<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Error</title>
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
        <div class="kicker">Application Error</div>
        <h1 style="margin-top: 10px;">Unable to complete the request</h1>
        <p class="lead">${errorMessage}</p>
        <div class="toolbar">
            <a class="button" href="${pageContext.request.contextPath}/">Back to home</a>
        </div>
    </section>
</main>
</body>
</html>
