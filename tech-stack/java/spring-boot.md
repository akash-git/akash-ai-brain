---
name: Spring Boot Rules
description: Guidelines and architectural standards for Spring Boot applications.
triggers: ["spring boot", "java", "jpa", "mvc", "backend"]
---
# Rule: Spring Boot Rules

## Objective
Define standard practices for high-performance, maintainable Spring Boot applications.

## 1. Dependency Injection
- Use **Constructor Injection** universally. Avoid Field Injection (`@Autowired` on fields) to ensure testability and immutability.
- Keep configuration centralized in `@Configuration` classes or `application.yml` rather than scattered annotations.

## 2. Architecture & MVC
- Follow a strict layered architecture: Controllers -> Services -> Repositories.
- Controllers should only handle HTTP concerns (routing, validation, DTO mapping) and delegate business logic to Services.
- Use DTOs (Data Transfer Objects) for API requests and responses. Do not expose internal entity models directly to the client.

## 3. Data Access (JPA/Hibernate)
- Avoid the N+1 select problem by using `JOIN FETCH` or EntityGraphs for eager loading of necessary associations.
- Use pagination (`Pageable`) for any queries that could return a large dataset.
- Keep `@Transactional` boundaries at the Service layer, not the Controller or Repository layer.

## 4. Observability
- Enable and configure Spring Boot Actuator (`/actuator/health`, `/actuator/metrics`).
- Integrate Micrometer for distributed tracing and metric collection.
