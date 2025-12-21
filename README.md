# eCommerce Mobile App

This project implements the core domain and data layers for an eCommerce mobile application using **Clean Architecture** and **Test-Driven Development (TDD)**.

## 🏗 Architecture & Folder Setup
The project structure is organized according to Clean Architecture principles to ensure better separation of concerns and maintainability:
* **core**: Contains the shared core components, entities, and error handling logic.
* **features**: Includes feature-specific modules.
* **features/product**: This is the main module for the Ecommerce feature.
* **test**: Contains all the unit and widget tests.

## 🏗 Repository & Data Source Contracts
This update introduces formal contracts for the data layer to ensure maintainability and separation of concerns:
* **ProductRemoteDataSource**: Abstract class defining methods for remote API calls, including CRUD operations and data retrieval.
* **ProductLocalDataSource**: Abstract class for managing local caching and offline data access.
* **Repository Implementation**: Refactored `ProductRepositoryImpl` to depend on these abstract data sources via dependency injection to maintain a clean structure.



## 🔄 Data Flow
The application follows a structured data flow to ensure clear separation between data sources and business logic:
1. **Data Models**: Located in `features/product/data/models`, the `ProductModel` class mirrors the `Product` entity.
2. **Conversion Logic**: The model includes conversion logic to and from JSON using `fromJson` and `toJson` methods.
3. **Coordination**: The repository coordinates between remote and local sources; it fetches data as a `ProductModel`, caches it locally, and returns it to the domain layer as a `Product` entity.
4. **Domain Interaction**: Use cases interact with repository interfaces in the Domain layer, which are implemented in the Data layer using these models.

## 🚀 Features (CRUD Operations)
Implemented the following core business logic for product management:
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
This project follows TDD practices to ensure correctness and error-free execution:
* **Domain Tests**: Unit tests for all CRUD use cases.
* **Model Tests**: Comprehensive unit tests for the `ProductModel` to ensure its correctness.
* **Repository Tests**: Tests verifying that the repository correctly interacts with its data source dependencies.

To run the tests, use:
```bash
flutter test