<a href="https://github.com/ingotadp/ingot-core">
    <img
        src="/assets/banners/main-banner.png"
        alt="A Modern, Highly Modular Hub-and-Spoke Application Delivery Platform (ADP)"
        width="1100"
        height="250"
        loading="lazy"
    />
</a>

# Ingot - Core

[![CI](https://github.com/ingotadp/ingot-core/actions/workflows/lint.yml/badge.svg)](https://github.com/ingotadp/ingot-core/actions/workflows/lint.yml)
[![Licence: MIT](https://img.shields.io/badge/Licence-MIT-green.svg)](https://github.com/ingotadp/ingot-core/blob/main/LICENSE)

<div align="justify">

> Foundational control plane and cloud governance hub for [**IngotADP**](https://github.com/ingotadp).   

</div>

## Overview

<div align="justify">

`ingot-core` is the central hub of the IngotADP Hub-and-Spoke architecture. It establishes the shared Google Cloud Platform foundation consumed by every downstream spoke ([`ingot-secure`](https://github.com/ingotadp/ingot-secure), [`ingot-observe`](https://github.com/ingotadp/ingot-observe), [`ingot-build`](https://github.com/ingotadp/ingot-build), and [`ingot-sandbox`](https://github.com/ingotadp/ingot-sandbox)), provisioning versioned remote Terraform state storage and keyless GitHub Actions authentication via Google Cloud Workload Identity Federation (WIF). It also serves as the canonical home for platform Architecture Decision Records (ADRs), style guides, and engineering progress logs.   

</div>

## Repository Structure

```text
ingot-core/
├── .github/workflows/          # Terraform linting, validation, and speculative plan pipelines
├── docs/
│   ├── adr/                    # Architecture Decision Records (ADRs)
│   ├── references/             # Platform standards and Google Terraform style guide
│   └── reports/                # Fortnightly engineering and governance progress logs
├── environments/
│   └── bootstrap/              # Root Terraform configuration for core cloud bootstrap
├── modules/
│   ├── state-bucket/           # Reusable Terraform module for hardened GCS remote state buckets
│   └── workload-identity/      # Reusable Terraform module for GCP WIF pools, providers, and IAM bindings
└── Makefile                    # Local formatting, validation, and workflow automation targets
```

## CI/CD & Governance Workflows

| Workflow | Trigger | Purpose |
| :--- | :--- | :--- |
| `lint.yml` | Pull Request | Runs `terraform fmt` and `terraform validate` across `environments/` and `modules/`. |
| `plan.yml` | Pull Request | Generates a speculative Terraform plan against the core control plane state backend. |

# Licence

<div align="justify">

The `ingot-core` repository is open source and provided under the [MIT License](https://github.com/ingotadp/ingot-core/blob/main/LICENSE).   

</div>
