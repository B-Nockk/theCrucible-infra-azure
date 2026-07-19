# Architecture

- This repository is a Terraform-based Azure platform starter.
- It separates concerns into clear modules:
  - common: shared naming, tags, and region metadata
  - resource_group: base resource group creation
  - network: virtual network, subnets, NSGs, and route tables
- The environment layer wires these modules together with environment-specific values.
- Current deployment flow:
  - inputs -> common standards -> resource group -> network foundation -> workload-ready platform
- This pattern is useful for:
  - landing zones
  - shared platform services
  - enterprise networking foundations
