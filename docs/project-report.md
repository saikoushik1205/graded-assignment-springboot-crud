# Project Report: Spring Boot Author and Book Management

## 1. Approach

The project uses two entities, `Author` and `Book`, with a one-to-many / many-to-one relationship. Each author can have multiple books, and each book belongs to exactly one author.

The application follows a standard Spring Boot layered design:

- Entity layer for JPA mappings.
- Repository layer for persistence access and a custom JPQL inner join query.
- Service layer for business logic and entity-to-form mapping.
- Controller layer for HTTP request handling and JSP view binding.
- View layer for forms, lists, and joined output.

## 2. Entity Relationship Design

- `Author`
  - `id`
  - `name`
  - `email`
  - `biography`
- `Book`
  - `id`
  - `title`
  - `isbn`
  - `publishedYear`
  - `author`

Relationship:

- One author to many books.
- Each book stores a foreign key to its author.

## 3. CRUD Implementation

### Create

- JSP forms collect author and book data.
- Controllers validate input and call service methods.
- Database integrity violations such as duplicate email or ISBN are caught and shown to the user.

### Read

- List pages show all authors and books.
- The join view uses a repository query to show books with author data in one result set.

### Update

- Edit pages load the existing record into the form.
- Submit handlers update the database through the service layer.

## 4. Sample Data

A startup data loader inserts 10 authors and 10 books so the application is immediately demonstrable after launch.

## 5. Testing

- Repository tests verify basic finder methods and the inner join query.
- Service tests verify create, read, and update behavior using Mockito.

## 6. Challenges and Resolution

- JSP form binding was handled with dedicated form objects instead of binding directly to JPA entities.
- Integrity violations are surfaced as friendly form errors so the user can correct duplicate values.
- The join result is projected into a dedicated DTO to keep the view layer simple.

## 7. Screenshots to Include in PDF

- Home dashboard
- Author list page with seed data
- Author create form
- Book list page with seed data
- Book create/edit form
- Inner join view
- Test results

## 8. GitHub URL

https://github.com/saikoushik1205/graded-assignment-springboot-crud
