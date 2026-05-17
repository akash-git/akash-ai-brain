# Feature: [Feature Name]

## 🌟 Vision
- **ID**: FEAT-XXX
- **Status**: [Discovery / Design / Implementation / Validation / Done]
- **Goal**: What is the primary value this feature provides?

## 👤 User Stories
- **As a** [user type], **I want to** [action], **so that** [value].

## ✅ Acceptance Criteria
<!-- Each AC must have a unique ID and use Given/When/Then format. -->
<!-- These IDs are the 1:1 mapping keys for test specs (TEST-XXX). -->

### AC-001: [Short description]
- **Given**: [Precondition / system state]
- **When**: [Action performed]
- **Then**: [Expected outcome]

### AC-002: [Short description]
- **Given**: ...
- **When**: ...
- **Then**: ...

## 🚫 Non-Goals
<!-- Explicitly state what this feature will NOT do. Prevents scope creep. -->
- This feature does NOT handle [X].
- Out of scope: [Y].

---
<!-- The sections below are populated in Phase 2 (Plan) after Phase 1 spec is approved. -->

## 🛠️ Technical Design

### Onion Architecture Layers
- **Domain**: Entities, value objects, and Domain Events.
- **Application**: Use cases, orchestration, and `@Transactional` boundaries.
- **Infrastructure**: Persistence (JPA/Flyway), Messaging (Kafka), External Clients.
- **API**: REST Controllers, request/response DTOs.

### 🔌 API Specification (REST)
| Method | Path | Request Body | Response | Description |
|---|---|---|---|---|
| GET | /api/v1/... | — | `200 OK` | ... |
| POST | /api/v1/... | `{ ... }` | `201 Created` | ... |

### 📨 Messaging Specification (Kafka)
- **Topic**: `ecomm.<service>.<domain>.v1`
- **Schema**: [Avro/JSON Schema Name]
- **Event Type**: [StateChanged / Command]
- **Key**: [Partition key field]

### 🗄️ Data Model
<!-- Table structure, JPA entity notes, Flyway migration reference -->
- **Migration**: `infra/db/migration/<service>/VX__<description>.sql`
- **Key fields**: ...

## 🧪 Testing Strategy
- **Unit Tests**: Coverage for Domain and Application logic.
  - Test file: `src/test/java/.../unit/`
- **Integration Tests**: DB persistence (Testcontainers) and Kafka connectivity.
  - Test file: `src/test/java/.../integration/`
- **Test Spec**: [TEST-XXX](../../tests/<domain>/TEST-XXX-<name>.md)

## 🛡️ Security & Observability
- **Auth**: [Role required / Public]
- **Metrics**: Key counters/timers to expose (e.g., `feature.operation.count`).
- **PII**: Does this feature handle sensitive data? [Yes / No]
- **Tracing**: Trace ID propagation via `_metadata` field / HTTP header.
