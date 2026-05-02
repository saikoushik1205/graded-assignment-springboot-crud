# Spring Boot Author and Book Management

This project is a Spring Boot web application built with JSP, JPA, and H2. It demonstrates two related entities, create/read/update operations, a custom inner join query, and tests for the repository and service layers.

## Features

- `Author` and `Book` entities with a one-to-many relationship.
- JSP pages for listing, adding, and editing records.
- Sample data loader that inserts 10 authors and 10 books on startup.
- Inner join repository query that returns book-author view rows.
- Repository and service unit tests using JUnit 5, Mockito, and Spring Data JPA test support.

## Run

1. Open the project in VS Code or your IDE.
2. Run `mvn spring-boot:run`.
3. Open the app in the browser and use the navigation menu.

## Pages

- `/` dashboard
- `/authors` author list
- `/authors/new` author form
- `/books` book list
- `/books/new` book form
- `/books/join` inner join view

## Notes for Submission

A PDF report can be created from `docs/project-report.md` with screenshots of the running application, the database seed data, and the join view.
