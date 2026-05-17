# Test Specification: [Title]

## 🎯 Target Overview
- **Feature ID**: FEAT-XXX
- **Backlog ID**: BKLG-XXX
- **Target Component**: [Class / Service / Endpoint]
- **Test Type**: [Unit / Integration / E2E]

## 🧪 Scenarios
<!-- One scenario per AC from the Feature Spec. Use the same AC-ID. -->

### AC-001: [Short description — mirrors Feature Spec AC-001]
- **Given**: [Preconditions / Setup state]
- **When**: [Action taken]
- **Then**: [Expected outcome / Assertions]
- **Dependencies Mocked**: [e.g., Repository, External API, Kafka Producer]

### AC-002: [Short description]
- **Given**: [Preconditions / Setup state]
- **When**: [Action taken]
- **Then**: [Expected outcome / Assertions]
- **Dependencies Mocked**: [e.g., Exception thrown by external service]

## ⚙️ Test Data / Mocks
- **Input Payload**:
  ```json
  {
    "field": "value"
  }
  ```
- **Expected Mock Return**: [Describe mock behaviour]
- **Expected DB State**: [Describe post-condition in DB if applicable]

## 📝 Notes
- [Infrastructure notes — e.g., Testcontainers for PostgreSQL, embedded Kafka]
- [Any test ordering requirements or environment prerequisites]
- [Reference to integration test path: `src/test/java/.../`]
