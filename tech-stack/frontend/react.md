---
name: React Rules
description: Guidelines and best practices for developing React applications.
triggers: ["react", "jsx", "tsx", "hooks", "nextjs", "frontend"]
---
# Rule: React Rules

## Objective
Establish a consistent and performant standard for React component development.

## 1. Component Architecture
- Prioritize **Functional Components** with Hooks over Class Components.
- For Next.js or modern React environments, utilize **React Server Components (RSC)** where data fetching occurs, leaving interactive parts as Client Components (`"use client"`).

## 2. Hooks and State Management
- Adhere strictly to the **Rules of Hooks**: Only call Hooks at the top level, and only from React functions.
- Keep `useState` lean. If state logic becomes complex, migrate to `useReducer` or external state managers (Zustand, Redux).
- Avoid unnecessary `useEffect` calls. Derive state during render when possible.

## 3. Performance
- Use `useMemo` and `useCallback` strategically to prevent expensive re-renders, but do not overuse them prematurely.
- Employ React.memo for heavy UI components that receive stable props.

## 4. Styling
- Prefer scoped styling solutions (e.g., CSS Modules, Styled Components, or Tailwind CSS) to prevent global style conflicts.
