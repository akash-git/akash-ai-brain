---
name: Accessibility (A11y)
description: Global standards and constraints for Accessibility.
triggers: ["rule", "accessibility"]
---
# Rule: Accessibility (A11y)

## Objective
Ensure all user interfaces are inclusive, accessible, and compliant with WCAG 2.2 Level AA standards.

## Guidelines

1. **Semantic HTML**:
   - Always use semantic HTML elements (e.g., `<button>`, `<nav>`, `<main>`, `<article>`) instead of generic `<div>` or `<span>` for interactive components.
   - Maintain a logical heading hierarchy (`<h1>` through `<h6>`).

2. **Aria Labels & Roles**:
   - Use `aria-label`, `aria-labelledby`, and `aria-describedby` to provide context for screen readers when visual cues are insufficient.
   - Use appropriate `role` attributes for non-standard components (e.g., `role="dialog"`, `role="tablist"`).

3. **Keyboard Navigation**:
   - Every interactive element MUST be reachable and operable via keyboard alone (`Tab`, `Enter`, `Space`).
   - Ensure a visible focus indicator is present for all focusable elements.
   - Do not use `tabindex` greater than 0.

4. **Color & Contrast**:
   - Maintain a minimum contrast ratio of 4.5:1 for normal text and 3:1 for large text.
   - Do not use color as the only means of conveying information (e.g., use icons or text labels alongside color changes).

5. **Images & Media**:
   - Provide descriptive `alt` text for all non-decorative images. Use `alt=""` for purely decorative images.
   - Ensure videos have captions or transcripts available.

6. **Forms**:
   - Every input must have a programmatically associated `<label>`.
   - Provide clear error messages that are announced by screen readers (`aria-live="polite"` or `aria-errormessage`).

7. **Verification**:
   - Run accessibility audits (e.g., `axe-core`, `Lighthouse`) as part of the `AUTO_FLOW` verification step.
