---
name: Rust Tech-Stack
description: Standards for Tokio Async, anyhow/thiserror, and memory safety.
triggers: ["rust", "cargo", "tokio"]
---
# Rule: Rust Standards

## 1. Async & Tokio
- Use `tokio` for the runtime.
- **Non-blocking**: Never perform blocking I/O inside an `async` function. Use `spawn_blocking` if necessary.

## 2. Error Management
- **Binaries**: Use `anyhow` for flexible error reporting.
- **Libraries**: Use `thiserror` for structured, type-safe errors.

## 3. Ownership & Lifetimes
- Minimize the use of `unsafe` code.
- Prefer `Box`, `Arc`, and `Mutex` for shared state management over raw pointers.
