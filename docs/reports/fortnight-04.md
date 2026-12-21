# MSc Project: Fortnightly Progress Report 04

<div align="left">

* **Student:** Benjamin Terence Weston (`25030591`) - Tutor Group 1   
* **Module:** CSC-44142 - MSc Computer Science Project (Keele University)   
* **Project:** IngotADP - *A Governance-First Modular Hub-and-Spoke Application Delivery Platform*   
* **Reporting Period:** Fortnight 4 (Weeks 7-8: 07 Dec - 20 Dec 2026)
* **Reporting Date:** 21 December 2026
* **Status:** Core implementation frozen; transitioning to evaluation and dissertation drafting

</div>

---

## Summary of Progress

<div align="left">

- **Governance & Standards:** All 7 repositories in the `ingotadp` organisation verified clean, standardised with `10/10` topics and `https://ingotadp.io` homepage metadata, and protected on `main` (`4` required checks on `ingot-core`, `ingot-observe`, `ingot-build`, and `ingot-sandbox`; `1` on `.github` and `ingot-secure`; `ingotadp.github.io` unprotected for GitHub Pages).
- **CI/CD Baseline Captured:** Latest `main` workflow runs all passed with `0.0s` queue latency. Active execution across the 5 operational stages (`observe` -> `build` -> `sandbox` -> `verify` -> `ttl-cleanup`) totalled **179.0 seconds (~3 minutes)**.
- **Runtime Verification:** Confirmed `ingot-preview-baseline` deployed via keyless WIF (`ingot-sandbox-runner@...`) using immutable digest `sha256:c518686e...`. Pulling that exact digest locally returned `HTTP/1.1 200 OK` (`{"status":"ok","service":"ingot-ref"}`).
- **Scope Freeze:** Formally paused new platform feature work (including onboarding `ingotadp.io` into the spokes) to keep focus on the dissertation.

</div>

---

## Issues or Challenges Encountered

<div align="left">

- **Cloud Run Ingress Blocking Local Proxy:** Direct requests to `ingot-preview-baseline` (even via authenticated `gcloud run services proxy`) returned a Google edge `404` because `run.googleapis.com/ingress` is locked to `internal-and-cloud-load-balancing`. Confirmed this as intended defense-in-depth; verified the workload response by pulling and running the exact Artifact Registry digest locally.
- **Local Port Conflict:** Docker failed to bind `127.0.0.1:8080` while `gcloud run services proxy` was still active; resolved by mapping the local container test to port `18080`.
- **Local Signature Check Discrepancy:** Squash-merged commits reported `unsigned(E)` locally because GitHub signs them with its `web-flow` key rather than a local SSH key (still displayed as **Verified** in the GitHub UI).
- **Scope Creep Risk:** Wiring `ingotadp.io` to dogfood the build/runtime spokes was assessed as beyond core dissertation requirements and deferred to *Future Work*.

</div>

---

## Plan for the Upcoming Two Weeks (Weeks 9-10: 21 Dec 2026 - 03 Jan 2027)

<div align="left">

- **Dissertation Drafting:** Map repositories, ADRs, Rego policies, Mermaid architecture diagrams, and the 179.0s baseline into the Design, Implementation, and Evaluation chapters.
- **Targeted Evaluation Evidence:**
  - Run controlled negative-path PR tests against `ingot-secure` (unpinned action SHA, `USER root` Dockerfile, permissive IAM plan) to capture rejection logs.
  - Execute repeated `workflow_dispatch` runs to report mean/variance alongside the initial baseline.
  - Verify telemetry ingestion in `ingot-observe`'s Google Cloud sink and run a live `ttl-cleanup.yml` teardown (`dry_run=false`).

</div>
