---
name: Performance & Efficiency
description: Global standards and constraints for Performance & Efficiency.
triggers: ["rule", "performance & efficiency"]
---
# Rule: Performance & Efficiency

## Objective
Maintain high application performance, low latency, and efficient resource utilization throughout the development lifecycle.

## Guidelines

1. **Performance Budgeting**:
   - Establish and adhere to performance budgets (e.g., "JS bundle size < 200kb", "First Contentful Paint < 1.5s").
   - Flag any change that exceeds these budgets during the `AUTO_FLOW` verification step.

2. **Optimization First**:
   - Prioritize efficient algorithms and data structures.
   - Avoid unnecessary computations, redundant network requests, and heavy library imports.

3. **Lazy Loading & Code Splitting**:
   - Use lazy loading for images, videos, and non-critical JS modules.
   - Implement route-based code splitting to minimize initial payload size.

4. **Database Performance**:
   - Use appropriate indexing for all database queries.
   - Avoid "N+1" query patterns.
   - Analyze query execution plans for slow-running operations.

5. **Caching**:
   - Implement intelligent caching strategies (CDN, Redis, Browser Cache) where appropriate.
   - Ensure cache invalidation logic is robust and tested.

6. **Monitoring & Profiling**:
   - Use profiling tools (e.g., Chrome DevTools, Node.js Profiler) to identify bottlenecks in active development.
   - Include performance metrics in any observability reports as per the [Observability Rule](./observability.md).

7. **Scalability**:
   - Design systems to handle horizontal scaling. Avoid stateful components that prevent multi-instance deployment.
