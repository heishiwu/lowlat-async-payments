# Security Policy

**Reporting a Vulnerability**
Please open a private security advisory or email security@example.org.

**Scope & Assumptions**
This repo is for research and demonstration and is **not** a complete PCI DSS implementation.
- No PAN storage; PAN should be tokenized upstream.
- TLS termination assumed at ingress.
- Secrets managed via env vars or K8s secrets for demos only.

**Hardening Checklist**
See `/docs/checklists/security-pci.md`.
(Last updated: 2025-10-23)
