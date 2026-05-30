# Architecture

Whisper Core is built on **4 isolated layers**, each with explicit responsibilities.

## Layer 1: Hardware Substrate

**Root of Trust — Physical Invariants**

| Component | Role |
|-----------|------|
| CPU | Execution engine, anti-VM detection |
| TPM | Sealed storage enrichment (optional) |
| BIOS/SMBIOS | Firmware attestation roots |
| ACPI/IOMMU | Virtualization detection |
| Entropy | Audio, syscall, context, orbital |

**Invariants:** HW-01 to HW-11 (11 mandatory security properties)

---

## Layer 2: OS Foundation

**Immutable OS — Reproducible Builds**

- **NixOS** — Declarative, reproducible, immutable
- **LUKS2** — AES-XTS-plain64 512-bit disk encryption
- **systemd** — Atomic lifecycle management
- **No swap** — No plaintext on disk

**Responsibility:** Immutable OS + sealed storage

---

## Layer 3: Runtime Organism

**Wasmtime Sandboxes — Isolated Computation**

MCE / BAL / VOXMESH / VAULT / LEMONADE / DOME / MEMBRANE

Each organ:
- Zero cross-memory access
- Fuel-limited execution
- Explicit capabilities
- WASI imports audited

**Responsibility:** Deterministic, isolated computation

---

## Layer 4: Membrane Sentinel

**Detection + Escalation → IMMEDIATE SHUTDOWN**

**7 Detection Vectors:** Key removal, session close, chassis open, hypervisor, SMBIOS divergence, IOMMU off, BIOS compromise

**4 Escalation Levels:** LOG → ISOLATE → DEGRADE → SHUTDOWN

**Responsibility:** Autonomous threat response

---

## Cross-Layer Invariant

**Any divergence at any layer → Membrane escalation → IMMEDIATE SHUTDOWN**

---

See **[WOS v0.1](WOS-v0.1)** for detailed specification.
