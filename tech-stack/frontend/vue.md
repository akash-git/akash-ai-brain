---
name: Vue Rules
description: Guidelines and best practices for developing Vue.js applications.
triggers: ["vue", "nuxt", "composition api", "frontend"]
---
# Rule: Vue Rules

## Objective
Establish a consistent, reactive standard for Vue.js component development.

## 1. Composition API
- Use the **Composition API** with `<script setup>` for all new components. Avoid the Options API unless maintaining legacy code.
- Group logical concerns using composables (e.g., `useUser()`, `useData()`) instead of mixing concerns within a massive component block.

## 2. Reactivity
- Use `ref` for primitive values and `reactive` for deeply nested objects.
- Use `computed` for derived state to ensure reactivity and caching are utilized correctly.
- Be cautious with `watch` and `watchEffect`; overusing them can lead to unpredictable reactive loops.

## 3. State Management
- Use **Pinia** as the standard state management library instead of Vuex for Vue 3 projects.

## 4. Templates
- Keep templates clean. Move complex logic into computed properties or setup script methods.
- Always use `:key` with `v-for` to ensure proper DOM patching.
