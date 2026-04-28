---
name: Node.js Development
description: Global standards and constraints for Node.js Development.
triggers: ["rule", "node.js development"]
---
# Rule: Node.js Development

## Objective
Write high-performance, asynchronous, and scalable Node.js applications.

## Guidelines
1. **Asynchronous Patterns**:
   - Always prefer `async/await` over callbacks or raw `.then()` chains.
   - Use `Promise.all()` for concurrent operations that don't depend on each other.
2. **Error Handling**:
   - Use `try/catch` blocks around asynchronous code.
   - Implement global error handlers for Express/Fastify apps.
   - Avoid `process.on('uncaughtException')` for normal flow; use proper logging.
3. **Package Management**:
   - Keep `node_modules` clean; regularly audit for vulnerable dependencies (`npm audit`).
   - Use `package-lock.json` or `yarn.lock` for deterministic builds.
   - Prefer lightweight dependencies (e.g., `axios` over `request`, `dayjs` over `moment`).
4. **Performance**:
   - Avoid blocking the Event Loop with heavy synchronous computations.
   - Use `Stream` for large file processing or data transfers.
5. **Environment**:
   - Use `.env` or `environment variables` for configuration; never hardcode secrets.
