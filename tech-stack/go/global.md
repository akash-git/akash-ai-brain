---
name: Go Tech-Stack
description: Standards for RORO patterns, Go 1.22+ ServeMux, and performance.
triggers: ["go", "golang", "servemux"]
---
# Rule: Go Standards

## 1. RORO (Receive an Object, Return an Object)
- **Pattern**: Function parameters and return values should ideally be structured as objects/structs to enhance readability and maintainability.
- **Completeness**: Ensure all fields in the return object are initialized.

## 2. Go 1.22+ `ServeMux`
- Use the new routing patterns in `http.ServeMux` (e.g., method-specific routes `GET /path`).
- Avoid external routing libraries (like `gorilla/mux`) unless complex middleware is required.

## 3. Error Handling
- Never ignore errors (`_ = ...`).
- Use `fmt.Errorf` with `%w` for error wrapping.
