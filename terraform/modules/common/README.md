# Common Module

## Purpose

This module defines the organization-wide platform standards used throughout the Terraform repository.

It provisions no Azure resources.

It provides:

- Naming conventions
- Standard resource tags
- Azure region metadata
- Platform-wide outputs

Every infrastructure module should consume outputs from this module rather than defining its own standards.
