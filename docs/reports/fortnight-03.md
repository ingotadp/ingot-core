# MSc Project: Fortnightly Progress Report 03

<div align="left">

- **Student:** Benjamin Terence Weston (`25030591`) - Tutor Group 1   
- **Supervisor:** Ibrahim   
- **Module:** CSC-44142 - MSc Computer Science Project (Keele University)   
- **Project:** IngotADP - *A Governance-First Modular Hub-and-Spoke Application Delivery Platform*   
- **Reporting Period:** Fortnight 3 (Weeks 5-6: 23 Nov - 06 Dec 2026)   
- **Submission Date:** 08 December 2026   
- **Target Milestone:** Milestone 2 (M2 - Platform MVP Build & Spoke Integration) - **In Progress (On Schedule)**   
- **Repositories:** [`github.com/ingotadp/ingot-core`](https://github.com/ingotadp/ingot-core), [`github.com/ingotadp/ingot-secure`](https://github.com/ingotadp/ingot-secure), [`github.com/ingotadp/ingot-build`](https://github.com/ingotadp/ingot-build), [`github.com/ingotadp/ingot-observe`](https://github.com/ingotadp/ingot-observe), [`github.com/ingotadp/ingot-sandbox`](https://github.com/ingotadp/ingot-sandbox), [`github.com/ingotadp/.github`](https://github.com/ingotadp/.github)   

</div>

---

## 1. Executive Summary

<div align="left">

During Fortnight 3 (Weeks 5-6), the project transitioned into Milestone 2 (Platform MVP Build & Spoke Integration) and completed the formative academic poster submission (`6.3: Formative Assessment - MSc Project Development Poster`) ahead of the 7 December deadline. Centralised Policy-as-Code enforcement from [`ingotadp/ingot-secure`](https://github.com/ingotadp/ingot-secure) (`@9e210d8`) was rolled out across every remaining repository in the organisation - [`github.com/ingotadp/ingot-build`](https://github.com/ingotadp/ingot-build), [`github.com/ingotadp/ingot-observe`](https://github.com/ingotadp/ingot-observe), [`github.com/ingotadp/ingot-sandbox`](https://github.com/ingotadp/ingot-sandbox), and [`github.com/ingotadp/.github`](https://github.com/ingotadp/.github) - alongside uniform `main` branch protection rules mandating `strict` status checks, `enforce_admins`, and ED25519 commit signatures across all six repositories. In addition, the container build and security validation pipeline was scaffolded in `ingot-build`, demonstrating automated pre-merge CVE detection and remediation via Trivy and OPA/Conftest.   

</div>

---

## 2. Activities Undertaken & Commit Ledger

### 2.1 Verified Commit & Pull Request Evidence

<div align="left">

All commits across every repository were cryptographically signed using ED25519 SSH signing key `SHA256:80EUyew0hmXhwh7XChThgafgsB/Tnt2KtNo1WN0rm10`.   

| Repository | Branch / PR | Merge Commit (`main`) | Deliverable & Verification Summary |
| :--- | :--- | :--- | :--- |
| `ingotadp/ingot-build` | `chore/onboard-ingot-secure-gate` (`c72f2c4`) → **PR `#1`** (REST Squash) | `13b0f4056a8ce53d38801e77de7e6546da2e09a3` | Onboarded `ingot-build` to `reusable-security-gate.yml@9e210d8` with IaC scanning enabled; enforced branch protection. |
| `ingotadp/ingot-observe` | `chore/onboard-ingot-secure-gate` (`7b48542`) → **PR `#1`** (REST Squash) | `77ec06de2c807494b45f9e6b1049e482ac591240` | Onboarded `ingot-observe` to `reusable-security-gate.yml@9e210d8` with IaC scanning enabled; enforced branch protection. |
| `ingotadp/ingot-sandbox` | `chore/onboard-ingot-secure-gate` (`0962afd`) → **PR `#1`** (REST Squash) | `402e75b8d1f96d8c971f9564c17e511a2dc40b93` | Onboarded `ingot-sandbox` to `reusable-security-gate.yml@9e210d8` with IaC scanning enabled; enforced branch protection. |
| `ingotadp/.github` | `chore/onboard-ingot-secure-gate` (`c4a9a89`) → **PR `#1`** (REST Squash) | `89d235f46ac1c9ffe7325f2cc29cad75ce8d9a3e` | Onboarded organisation profile repository `.github` to `reusable-security-gate.yml@9e210d8`; enforced branch protection. |
| `ingotadp/ingot-build` | `feat/container-build-pipeline` (`ba1ad1b`) → **PR `#2`** (REST Squash) | `b59f94b7de0520a2a727797c362af8bb89b18dd9` | Scaffolded Go reference service (`cmd/ingot-ref`), non-root multi-stage `Dockerfile`, and `build.yml` (Conftest + Trivy). |
| `ingotadp/ingot-build` | `fix/upgrade-go-builder-1-27` (`f91b25b`) → **PR `#3`** (REST Squash) | `09f6209e0b748eba0cae90bcd7ddfbb816f404ab` | Upgraded builder stage from `golang:1.23-alpine` to `golang:1.27-alpine` to remediate 26 Trivy stdlib CVEs (`Pass`). |

</div>

### 2.2 Organisation-Wide Policy Gate & Branch Protection Rollout

<div align="left">

Completed uniform governance hardening across all six repositories in the `ingotadp` organisation:   

- **Central Policy Engine Hardening (`ingotadp/ingot-secure`):** Enabled `required_status_checks` (`strict: true` requiring `"Format, Test, and Self-Lint Policies"`, `app_id: 15368`), `enforce_admins: true`, and `required_signatures: true` on `main`.   
- **Spoke Security Gate Onboarding:** Deployed `.github/workflows/security-gate.yml` across `ingot-build`, `ingot-observe`, `ingot-sandbox` (`run-iac-scan: true`), and `.github` (`run-iac-scan: false`), pinning `ingotadp/ingot-secure/.github/workflows/reusable-security-gate.yml` to immutable commit `9e210d8c0a35966d24803e6799083ce5dd4ffb95`.   
- **Uniform Branch Protection:** Configured `main` across all four newly onboarded repositories to mandate `"IngotADP Security Gate / IngotADP Pre-Merge Security Gate"` (`strict: true`), cryptographic commit signatures (`required_signatures: true`), and administrator rule enforcement (`enforce_admins: true`).   

</div>

### 2.3 Container Build & Security Validation Pipeline (`ingotadp/ingot-build`)

<div align="left">

Established the hermetic workload build pipeline in `ingot-build` (PR `#2` and PR `#3`) and locked `"Build and Validate Container"` into `ingot-build` `main` branch protection:   

- **Reference Service & Multi-Stage `Dockerfile`:** Implemented a minimal Go HTTP health-check service (`cmd/ingot-ref/main.go`, `/healthz`) compiled statically (`CGO_ENABLED=0`) into a `FROM scratch` runtime image executing as unprivileged UID/GID `65532:65532`.   
- **Shift-Left Container Policy & CVE Gates (`.github/workflows/build.yml`):** Configured a SHA-pinned GitHub Actions workflow (`Build and Validate Container`) that:   
  1. Evaluates `Dockerfile` against `ingot-secure/policies/containers` (`ingot.containers.security`) via Conftest to reject mutable `:latest` tags and root `USER` directives.   
  2. Builds the hermetic container image tagged with `${{ github.sha }}`.   
  3. Scans the compiled binary and image layers with Trivy (`--severity HIGH,CRITICAL --exit-code 1`).   
- **Closed-Loop CVE Remediation Verification (PR `#3`):** When initial pipeline validation (`PR #2`) flagged 26 `HIGH`/`CRITICAL` Go `1.23.12` standard-library CVEs (`CVE-2025-68121`, `CVE-2026-111943`, `CVE-2026-78667`), upgrading the builder stage to `golang:1.27-alpine` (`PR #3`) resolved all findings (`Build and Validate Container` passed in `32s`; `IngotADP Security Gate` passed in `8s`).   

</div>

### 2.4 Formative Assessment Submission (`6.3`)

<div align="left">

- Submitted the completed A1 landscape poster (`25030591_msc_project_development_poster.pdf`) to Canvas for `6.3: Formative Assessment - MSc Project Development Poster` ahead of the Monday, 7 December 2026 (13:00) deadline, documenting the Design Science Research (DSR) methodology, hub-and-spoke architecture, and Goal-Question-Metric (GQM) evaluation targets.   

</div>

---

## 3. Evaluation Against Project Milestones (M1-M5)

<div align="left">

| Milestone | Planned Window | Current Status | Evaluation Notes |
| :--- | :--- | :--- | :--- |
| **M1: Architecture & Baseline Design** | Weeks 1-4 | **Complete (Green)** | Core GCP hub, remote GCS state, keyless WIF, centralised OPA/Rego policy engine (`ingot-secure`), and formative poster (`6.3`) are complete and submitted. |
| **M2: Platform MVP Build & Spoke Integration** | Weeks 5-11 | **In Progress (On Schedule)** | Weeks 5-6 completed organisation-wide `ingot-secure` onboarding, uniform branch protection across all 6 repositories, and the `ingot-build` policy-gated container pipeline. |
| **M3: Telemetry & Testbed Operationalisation** | Weeks 12-15 | **Planned** | Next phase will wire OpenTelemetry/Cloud Logging telemetry in `ingot-observe` and ephemeral TTL-bounded preview environments in `ingot-sandbox`. |
| **M4: Empirical Evaluation & Benchmarking** | Weeks 16-19 | **Planned** | Baseline gate execution latencies (`8s`-`14s` security gate; `32s` container build + Conftest + Trivy scan) are recorded in GitHub Actions logs. |
| **M5: Final Dissertation Synthesis & Submission** | Weeks 20-24 | **Planned** | Fortnightly evidence reports (`fortnight-01.md` through `fortnight-03.md`) maintain a continuous, commit-verified engineering record. |

</div>

---

## 4. Issues & Challenges Encountered

<div align="left">

1. **Transitive Standard-Library CVEs in Initial Builder Base Image:**   
  - *Challenge:* During initial container pipeline validation in `ingot-build` (`PR #2`), compiling the Go reference service with `golang:1.23-alpine` produced a static binary flagged by Trivy for 26 `HIGH` and `CRITICAL` stdlib vulnerabilities (`CVE-2025-68121`, `CVE-2026-111943`, `CVE-2026-78667`), failing the `Build and Validate Container` gate.   
  - *Resolution:* Upgraded the multi-stage builder image to `golang:1.27-alpine` and updated `go.mod` via signed `PR #3` (`09f6209`), eliminating all `HIGH` and `CRITICAL` vulnerabilities and verifying end-to-end gate enforcement on `main`.   
2. **CLI Context Resolution Across Multi-Repository Batch Operations:**   
  - *Challenge:* Executing `gh pr create` from the parent workspace directory outside individual repository `.git` trees failed automatic current-branch detection during multi-repo onboarding.   
  - *Resolution:* Supplied explicit `--repo`, `--base main`, and `--head <branch>` flags alongside REST API squash merges (`PUT /repos/ingotadp/<repo>/pulls/<num>/merge`) to automate deterministic onboarding across all four spoke repositories.   

</div>

---

## 5. Plan for the Upcoming Fortnight (Weeks 7-8: 07 Dec - 20 Dec 2026)

<div align="left">

1. **Extend `ingot-build` Provenance & Registry Integration:** Add Workload Identity Federation (WIF) authentication and Google Artifact Registry push/attestation steps to `ingot-build` so validated container digests can be promoted to downstream spokes without static credentials.   
2. **Scaffold Observability Spoke (`ingot-observe`):** Define Terraform IaC modules and OpenTelemetry/Cloud Logging configuration in `ingot-observe` to capture structured audit logs, CI/CD gate telemetry, and state drift alerts.   
3. **Scaffold Ephemeral Preview Spoke (`ingot-sandbox`):** Implement isolated tenant namespace provisioning and automated Time-to-Live (TTL) cleanup workflows in `ingot-sandbox`, validated against `ingot-secure` Terraform and IAM policies.   

</div>
