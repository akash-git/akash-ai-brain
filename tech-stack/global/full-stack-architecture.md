---
name: Full-Stack Architecture
description: End-to-end architecture patterns including BFF, APIs, and scaling boundaries.
triggers: ["architecture", "full stack", "bff", "microservices", "system design"]
---
# Rule: Full-Stack Architecture

## Objective
Establish the baseline system design principles for end-to-end application development.

## 1. API Design Boundaries
- **REST vs. GraphQL**: Use REST for standard resource-oriented APIs. Use GraphQL when clients require flexible, deeply nested data querying.
- **Backend-for-Frontend (BFF)**: When supporting diverse clients (web, mobile iOS, mobile Android), utilize a BFF layer to aggregate backend calls and format data specifically for the requesting UI.

## 2. Monolith vs. Microservices
- Start with a **Modular Monolith**. Separate logic by domain within a single codebase using strict package boundaries.
- Only break into microservices when organizational scaling or specific independent performance scaling mandates it. Avoid distributed monoliths.

## 3. State and Caching
- Keep backend services stateless to allow horizontal scaling. Store session state in distributed caches (e.g., Redis).
- Implement tiered caching: Client-side caching (Browser/Service Worker) -> CDN -> API Gateway/BFF cache -> Database Cache.

## 4. Security
- Enforce authentication at the Gateway or BFF layer.
- Use stateless JWTs for inter-service communication and secure HTTP-only cookies for browser-to-backend communication.
