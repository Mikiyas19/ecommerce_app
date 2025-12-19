# eCommerce Mobile App - Task 9

This project implements the core domain logic for an eCommerce mobile application using **Clean Architecture** and **Test-Driven Development (TDD)**.



## 🏗 Architecture
The project follows Clean Architecture principles to ensure separation of concerns:
- **Domain Layer**: Contains the core business logic (Entities, Use Cases, and Repository interfaces).
- **Data Layer**: Handles data retrieval from remote or local sources (to be implemented).
- **Presentation Layer**: UI and state management (to be implemented).

## 🚀 Features (CRUD Operations)
Implemented the following use cases for product management:
* **InsertProduct**: Logic for adding new products to the catalog.
* **GetProduct**: Logic for retrieving specific product details.
* **UpdateProduct**: Logic for modifying existing product information.
* **DeleteProduct**: Logic for removing products.

## 🛠 Tech Stack
- **Flutter/Dart**
- **Dartz**: For functional error handling (Either type).
- **Equatable**: For value-based object comparison.
- **Mockito**: For mocking dependencies in unit tests.

## 🧪 Testing
This project uses TDD. To run the unit tests for the domain layer, use:

```bash
flutter test