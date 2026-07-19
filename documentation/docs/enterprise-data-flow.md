# Enterprise Data Flow

```mermaid
flowchart TD
    A[Business / Platform Request] --> B[Terraform Input Variables]
    B --> C[Common Module]
    C --> D[Resource Group Module]
    C --> E[Network Module]
    D --> F[Azure Resource Group]
    E --> G[Virtual Network]
    E --> H[Subnets]
    E --> I[NSGs]
    E --> J[Route Tables]
    G --> K[Workload Connectivity]
    H --> K
    I --> L[Security Enforcement]
    J --> M[Routing Policy]
    K --> N[Application / Service Layer]
    L --> N
    M --> N
```

- This view shows the logical flow from requirements to Azure resources.
- Inputs are normalized through the common module before provisioning begins.
- Network resources form the control plane for connectivity and security.
- The resulting foundation supports later workload deployment.
