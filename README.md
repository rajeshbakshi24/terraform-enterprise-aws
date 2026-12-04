# Terraform AWS Network Foundation

Reusable multi-AZ AWS network module with isolated private subnets; no NAT or paid compute by default.

Independent reference implementation for a cloud and DevOps portfolio. Uses synthetic resources and sample data only; not employer code.

## Architecture

```mermaid
flowchart LR
  V[VPC] --> A[Private subnet A]
  V --> B[Private subnet B]
  A --> E[Future ECS or EKS workloads]
  B --> E
```

## Quick start

```bash
terraform -chdir=terraform init
terraform -chdir=terraform validate
# optional, with authorized AWS credentials:
# terraform -chdir=terraform plan
```

## Validate

```bash
python -c "from pathlib import Path; assert Path('terraform/modules/network/main.tf').is_file()"
```

## Engineering decisions

- Keep configuration external and credentials out of Git.
- Validate changes before applying them; prefer reversible operations.
- Log outcomes and record evidence before claiming reliability or cost improvements.

CI includes Terraform init/validate separately. Plan/apply may incur charges if extended. No cloud resources are created by CI.

## Scope

This is a reference lab, not a certified production deployment. Check cloud charges and security requirements before deploying. See [security guidance](SECURITY.md).

[RB CloudOps Academy](https://rajeshbakshi-cloud-devops.vercel.app/)
