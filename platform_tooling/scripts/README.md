# Scripts

Operational utilities used by the platform.

## Available Scripts

| Script               | Purpose                                                          |
| -------------------- | ---------------------------------------------------------------- |
| terraform-backend.sh | Create, destroy and inspect the Terraform backend infrastructure |

## Principles

- One script, one responsibility.
- Idempotent where possible.
- Configuration lives in `/config`.
- Scripts should be safe to rerun.
