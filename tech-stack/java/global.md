---
name: Java Global Standards
description: Core naming conventions, architectural patterns, and SOLID principles for all Java versions.
triggers: ["java", "standards", "naming", "solid"]
---
# Rule: Java Global

## 1. Naming Conventions
- **Classes**: PascalCase (e.g., `UserService`)
- **Interfaces**: PascalCase, do NOT prefix with `I` (e.g., `UserRepository`, not `IUserRepository`)
- **Methods/Variables**: camelCase (e.g., `findUserById`)
- **Constants**: SCREAMING_SNAKE_CASE (e.g., `MAX_RETRY_COUNT`)
- **Packages**: lowercase, reverse domain (e.g., `com.akash.brain.service`)

## 2. Project Structure (Standard Maven/Gradle)
- `src/main/java`: Source code
- `src/main/resources`: Config files (YAML/Properties)
- `src/test/java`: Unit/Integration tests

## 3. Core Principles (SOLID & Clean Code)
- **Single Responsibility**: Each class handles one business concern.
- **Dependency Injection**: Use constructor injection, avoid `@Autowired` on fields.
- **Exceptions**: Use custom RuntimeExceptions for business logic errors; avoid checked exceptions.
- **Optionals**: Return `Optional<T>` from repositories, never `null`.

## 4. Documentation
- Mandatory Javadoc for public APIs.
- Use `{@code ...}` for code snippets in docs.
