---
name: Java Testing Strategy
description: Guidelines for JUnit 5, Mockito, and Testcontainers in Java projects.
triggers: ["java testing", "junit", "mockito", "testcontainers", "integration test"]
---
# Rule: Java Testing Strategy

## Objective
Standardize the testing stack and patterns for Java/Spring applications.

## 1. Unit Testing
- Use **JUnit 5** (Jupiter) as the standard test runner.
- Use **Mockito** for mocking dependencies.
- Follow the Arrange-Act-Assert (Given-When-Then) pattern for all test methods.
- Name tests descriptively (e.g., `shouldReturnUserWhenValidIdProvided`).

## 2. Integration Testing
- Use **Testcontainers** for any integration test that requires a database, message broker (Kafka), or external cache (Redis). Do not rely on local installed services or in-memory databases like H2 for testing Postgres/MySQL specifics.
- Use `@SpringBootTest` sparingly and only when the full context is necessary. Use slicing annotations (`@WebMvcTest`, `@DataJpaTest`) for faster focused integration tests.

## 3. Assertions
- Prefer **AssertJ** (`assertThat(user.getName()).isEqualTo("John")`) over standard JUnit assertions for readability and fluent API capabilities.
