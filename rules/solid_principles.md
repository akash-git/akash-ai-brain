---
name: SOLID Principles
description: Global standards and constraints for SOLID Principles.
triggers: ["rule", "solid principles"]
---
# Rule: SOLID Principles

## Objective
Apply SOLID design principles to ensure software is robust, flexible, and maintainable.

## Principles

1. **Single Responsibility (SRP)**: A class/module should have one, and only one, reason to change.
   - *Example*: Decouple data fetching from data presentation.
2. **Open/Closed (OCP)**: Software entities should be open for extension but closed for modification.
   - *Example*: Use plugins or inheritance instead of editing core logic for new features.
3. **Liskov Substitution (LSP)**: Subtypes must be substitutable for their base types without breaking the application.
   - *Example*: Ensure derived classes don't throw unexpected exceptions for inherited methods.
4. **Interface Segregation (ISP)**: Clients should not be forced to depend on methods they do not use.
   - *Example*: Split large interfaces into smaller, specific ones.
5. **Dependency Inversion (DIP)**: Depend on abstractions, not concretions.
   - *Example*: Inject dependencies (e.g., an API client) rather than hardcoding them.
