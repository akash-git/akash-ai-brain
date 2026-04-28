---
name: Docker & Containerization
description: Global standards and constraints for Docker & Containerization.
triggers: ["rule", "docker & containerization"]
---
# Rule: Docker & Containerization

## Objective
Create efficient, secure, and reproducible container images.

## Guidelines
1. **Image Optimization**:
   - Use **Multi-stage builds** to keep final production images small.
   - Use lightweight base images (e.g., `alpine`, `slim`).
   - Group `RUN` commands to minimize layer count.
2. **Security**:
   - **Never run as root**: Always use a non-root user (`USER node`, `USER java`, etc.).
   - Do not include secrets or keys in `Dockerfile` layers.
   - Scan images for vulnerabilities regularly.
3. **Reproducibility**:
   - Pin specific version tags for base images (e.g., `node:20-alpine` instead of `node:latest`).
   - Use `.dockerignore` to exclude `node_modules`, logs, and local configuration.
4. **Configuration**:
   - Use `ENV` for default settings but allow overrides via runtime environment variables.
   - Use `HEALTHCHECK` to ensure container health.
5. **Persistence**:
   - Ensure stateful data is mapped to **Volumes**, as containers are ephemeral.
