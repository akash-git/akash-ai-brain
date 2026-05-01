---
name: Infrastructure & Sandbox Safety
description: Global standards and constraints for Infrastructure & Sandbox Safety.
triggers: ["rule", "infrastructure & sandbox safety"]
---
# Rule: Infrastructure & Sandbox Safety

## Objective
Govern the management of cloud infrastructure (IaC) and ensure all dynamic code execution happens within safe, isolated boundaries.

## Guidelines

1. **Infrastructure as Code (IaC)**:
   - Use declarative tools (Terraform, CloudFormation, Ansible) for all infrastructure changes.
   - **No Manual Changes**: Avoid making changes via cloud consoles. Every change must be captured in code.
   - **Plan First**: Always run `terraform plan` or equivalent and present the diff to the user before applying.

2. **Sandbox Isolation**:
   - When running untrusted or newly generated code, use isolated environments:
     - **Docker**: For service execution and integration tests.
     - **gVisor / Firecracker**: For high-risk, untrusted code execution.
   - Restrict network access within sandboxes unless explicitly required.

3. **Resource Limits**:
   - Always define CPU and Memory limits for containers and serverless functions to prevent "runaway" processes.
   - Use timeouts for all long-running tasks.

4. **Least Privilege (IAM)**:
   - Infrastructure components must use the minimal set of permissions required.
   - Use service-linked roles and temporary credentials where possible.

5. **Destructive Action Gates**:
   - Any action that deletes or modifies production databases, storage buckets, or network configurations MUST require explicit human approval.
   - The agent should clearly highlight the "Danger Zone" in its proposal.

6. **Environment Parity**:
   - Maintain strict parity between Development, Staging, and Production environments.
   - Use environment-specific variables for all configuration.
