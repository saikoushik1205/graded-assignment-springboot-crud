<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Spring Boot CRUD Dashboard</title>
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/css/styles.css"
    />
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
    <main class="container page">
      <section class="dashboard-hero">
        <div>
          <div class="kicker">Spring Boot + JSP + JPA</div>
          <h1>Author and Book Management</h1>
          <p class="lead">
            A clean CRUD application for managing authors, books, relationships,
            validation, and joined records from one simple dashboard.
          </p>
        </div>
        <div class="hero-actions">
          <a class="button" href="${pageContext.request.contextPath}/authors">
            Manage Authors
          </a>
          <a class="button-secondary" href="${pageContext.request.contextPath}/books">
            Manage Books
          </a>
        </div>
      </section>

      <section class="stats-grid">
        <article class="stat-card">
          <span class="stat-icon stat-teal">A</span>
          <div>
            <h2>Authors Module</h2>
            <p>
              Create, read, update, and manage author profiles with email
              validation and biography storage.
            </p>
          </div>
        </article>
        <article class="stat-card">
          <span class="stat-icon stat-blue">B</span>
          <div>
            <h2>Books Module</h2>
            <p>
              Track books with ISBN, publication year, and author association
              through a focused data-entry flow.
            </p>
          </div>
        </article>
        <article class="stat-card">
          <span class="stat-icon stat-amber">J</span>
          <div>
            <h2>Inner Join View</h2>
            <p>
              View books and authors together using a custom repository query
              that demonstrates relational data access.
            </p>
          </div>
        </article>
      </section>

      <section class="quick-panel">
        <div>
          <div class="kicker">Quick Actions</div>
          <h2>Continue working with records</h2>
        </div>
        <div class="toolbar">
          <a class="button" href="${pageContext.request.contextPath}/authors/new">Add Author</a>
          <a class="button-secondary" href="${pageContext.request.contextPath}/books/new">Add Book</a>
          <a class="button-secondary" href="${pageContext.request.contextPath}/books/join">View Joined Data</a>
        </div>
      </section>
    </main>
    <footer class="footer">
      Spring Boot CRUD application for grading submission.
    </footer>
  </body>
</html>
