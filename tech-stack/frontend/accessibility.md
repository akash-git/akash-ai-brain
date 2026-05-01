---
name: Frontend Accessibility
description: Guidelines for implementing ARIA and semantic HTML in UI frameworks.
triggers: ["accessibility", "a11y", "aria", "wcag", "frontend"]
---
# Rule: Frontend Accessibility

## Objective
Ensure that web applications are fully accessible and adhere to WCAG standards across all modern UI frameworks.

## 1. Semantic HTML First
- Always prioritize native, semantic HTML elements (`<button>`, `<nav>`, `<main>`, `<dialog>`) over custom elements with ARIA roles (e.g., `<div role="button">`).
- Ensure every page has a single, main `<h1>` and a logical heading hierarchy (`<h2>`, `<h3>`).

## 2. ARIA Attributes
- When building custom interactive components (dropdowns, modals, tabs), strictly adhere to the WAI-ARIA Authoring Practices.
- Manage focus properly. For modals, trap focus within the modal and restore focus to the triggering element upon closing.
- Use `aria-live` regions for dynamic content updates (e.g., form validation errors, toast notifications).

## 3. Visual Accessibility
- Maintain a minimum contrast ratio of 4.5:1 for normal text and 3:1 for large text.
- Do not rely solely on color to convey information (e.g., use an icon + color for error states).
- Support `prefers-reduced-motion` CSS media queries to disable non-essential animations.

## 4. Keyboard Navigation
- Every interactive element must be reachable and operable via the keyboard (`Tab`, `Enter`, `Space`, `Arrow Keys`).
- Ensure a visible `:focus-visible` state for all interactive elements.
