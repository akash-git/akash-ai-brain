---
name: Java Development
description: Global standards and constraints for Java Development.
triggers: ["rule", "java development"]
---
# Rule: Java Development

## Objective
Produce type-safe, robust, and enterprise-grade Java applications.

## Guidelines
1. **Naming Conventions**:
   - Classes: `PascalCase` (e.g., `UserService`).
   - Methods/Variables: `camelCase` (e.g., `calculateTotal`).
   - Constants: `UPPER_SNAKE_CASE` (e.g., `MAX_RETRY_COUNT`).
2. **Standard Practices**:
   - Favor **Composition over Inheritance**.
   - Use `Optional<T>` to avoid `NullPointerException` (avoid returning `null`).
   - Use **Lombok** `@Data` or `@Value` annotations to reduce boilerplate (if project allows).
3. **Concurrency**:
   - Use `java.util.concurrent` utilities (`ExecutorService`, `CompletableFuture`) instead of raw `Thread` objects.
   - Ensure thread safety for shared resources.
4. **Build Tools**:
   - Maintain clean `pom.xml` (Maven) or `build.gradle` (Gradle) files.
   - Use dependency management for transitive dependency conflicts.
5. **Memory Management**:
   - Close resources using **try-with-resources** blocks.
   - Be mindful of heap usage; avoid creating unnecessary objects in tight loops.
