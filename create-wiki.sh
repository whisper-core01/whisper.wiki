#!/bin/bash

cd "$(dirname "$0")"

# Home.md
cat > Home.md << 'EOF'
# Whisper Wiki

Welcome to the **Whisper Core** wiki.

Whisper is a **decentralized computer organism** — a sovereign, attested, isolated, self-protective runtime implementing **WOS v0.1**.

## Quick Links

- **[Architecture](Architecture)** — 4-layer system design
- **[WOS v0.1](WOS-v0.1)** — Specification overview
- **[WASM Organs](WASM-Organs)** — 7 isolated modules
- **[Cryptography](Cryptography)** — 5-phase crypto pipeline
- **[Attestation](Attestation)** — 4-stage verification chain
- **[Hardware Invariants](Hardware-Invariants)** — HW-01 to HW-11
- **[Contributing](Contributing)** — Development guide
- **[FAQ](FAQ)** — Common questions

## What is Whisper?

Whisper is **not** an application.  
Whisper is an **organism**.

It provides:
- Sealed execution membrane
- Deterministic invariants
- Hardware-anchored attestation
- Non-correlatable state transitions
- Sovereign, reproducible runtime
- Compartmentalized persistence

## Key Principles

- **No cloud** — purely local
- **No telemetry** — zero external communication
- **No identity** — anonymous operation
- **Only systems** — deterministic computation

## Repository

- **Code:** https://github.com/Whisper-core01/whisper
- **License:** GNU AGPL v3.0
- **Specification:** WOS v0.1 (see `docs/WOS-v0.1-ENGLISH.md`)

## Getting Started

1. Read **[Architecture](Architecture)** for system design
2. Review **[WOS v0.1](WOS-v0.1)** specification
3. Explore **[WASM Organs](WASM-Organs)** details
4. See **[Contributing](Contributing)** to get involved

---

**WHISPER Core v0.1**  
Sovereign. Attested. Isolated. Self-protective.
EOF

echo "✅ Home.md"

# Architecture.md
cat > Architecture.md << 'EOF'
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
EOF

echo "✅ Architecture.md"

# WOS-v0.1.md
cat > WOS-v0.1.md << 'EOF'
# WOS v0.1 — Whisper Open Standard

**Whisper Open Standard v0.1** is the minimal specification for WHISPER Core.

## Scope

- ✅ 11 hardware invariants (HW-01 → HW-11)
- ✅ Complete attestation chain (Pre-Boot → Boot → Exec Env → Runtime)
- ✅ 7 isolated WASM organs
- ✅ 5-phase cryptographic pipeline
- ✅ Strict lifecycle (birth → attestation → life → escalation → extinction)
- ✅ Non-correlation rules
- ✅ Reproducibility guarantees

## Key Principles

1. **Deterministic Execution** — Same input → same output, always
2. **Sealed State** — All data encrypted at rest (LUKS2)
3. **Non-Correlation** — No persistent timeline, no UUID, no metadata
4. **Reproducible Builds** — Nix + flake.nix determinism
5. **Zero Cloud** — No external dependencies
6. **Local Sovereignty** — No external calls, no callbacks
7. **Autonomous Response** — Threat detection → escalation → SHUTDOWN

## Hardware Invariants (HW-01 to HW-11)

| ID | Category | Status |
|---|---|---|
| HW-01 | NixOS reproducible | ✅ SPEC |
| HW-02 | LUKS2 encryption | ✅ ACTIVE |
| HW-03 | Wasmtime sandbox | ✅ ACTIVE |
| HW-04 | Anti-VM | 📋 TODO |
| HW-05 | Anti-clone | 📋 TODO |
| HW-06 | BIOS attestation | 📋 TODO |
| HW-07 | ACPI/IOMMU | ✅ ACTIVE |
| HW-08 | TPM optional | 📋 OPT |
| HW-09 | Anti-dump | ✅ ACTIVE |
| HW-10 | Extinction immunity | 📋 TODO |
| HW-11 | Chassis intrusion | 📋 TODO |

## Compliance Criteria

A system is **WOS v0.1 compliant** if:

1. ✅ All 11 hardware invariants are enforced
2. ✅ Attestation chain is complete and atomic
3. ✅ All 7 WASM organs are isolated and fuel-limited
4. ✅ Cryptographic pipeline is fully implemented
5. ✅ Reproducibility is guaranteed
6. ✅ Non-correlation invariants are maintained
7. ✅ Lifecycle is strict (no data survives session end)

## Documentation

See **`docs/WOS-v0.1-ENGLISH.md`** in the repository for the complete formal specification.
EOF

echo "✅ WOS-v0.1.md"

# WASM-Organs.md
cat > WASM-Organs.md << 'EOF'
# WASM Organs

Whisper defines **7 isolated WASM organs**, each running in a sealed Wasmtime sandbox.

## The Seven Organs

| Organ | Responsibility | Input | Output |
|-------|---|---|---|
| **MCE** | Entropy purification, key derivation | Entropy pool | Master seed |
| **BAL** | IPC routing, message transport | Inter-organ messages | Routed events |
| **VOXMESH** | Organ topology, state aggregation | Organ snapshots | Topology graph |
| **VAULT** | Sealed persistent KV store | KV operations | Encrypted state |
| **LEMONADE** | Escalation monitoring | MembraneEvent queue | Defense actions |
| **DOME** | Inbound filtering, capability validation | External requests | Accept/reject |
| **MEMBRANE** | Attack detection, event generation | System anomalies | MembraneEvent stream |

## Organ Invariants

✅ No organ accesses another's memory  
✅ No network access  
✅ Fuel-limited execution  
✅ Explicit capabilities (minimal privilege)  
✅ WASI imports audited  
✅ Zeroization on drop  

---

See **[Architecture](Architecture)** for system-level view.
EOF

echo "✅ WASM-Organs.md"

# Cryptography.md
cat > Cryptography.md << 'EOF'
# Cryptographic Pipeline

Whisper defines a **5-phase deterministic encryption pipeline**.

## Phases

1. **Entropy Harvesting** — Audio, syscall, context, orbital sources (4096+ bytes)
2. **BLAKE3 Digestion** — Hash entropy → 256-bit master seed
3. **CSPRNG Expansion** — ChaCha20Poly1305 RNG
4. **Sealed Storage** — LUKS2 AES-XTS-plain64 512-bit encryption
5. **Runtime Operational State** — Session-scoped keys, auto zeroization

## Cryptographic Invariants

✅ Local entropy only  
✅ No persistent keys (session-scoped)  
✅ Automatic zeroization (Rust drop)  
✅ Mandatory sealed storage (LUKS2)  
✅ Argon2id KDF derivation  
✅ AES-XTS 512-bit encryption  
✅ Deterministic key schedule  

## Zeroization Model

All cryptographic buffers use:
```rust
#[derive(Zeroize, ZeroizeOnDrop)]
```

Automatically wiped when dropped — no manual management.

---

See **[WASM Organs](WASM-Organs)** for MCE (entropy engine) implementation.
EOF

echo "✅ Cryptography.md"

# Attestation.md
cat > Attestation.md << 'EOF'
# Attestation Chain

Whisper implements a **4-stage cryptographic attestation chain** from firmware to runtime.

## 4 Stages

| Stage | Timing | Verified | Success | Failure |
|-------|--------|----------|---------|---------|
| **Pre-Boot** | BIOS → kernel load | HW-04,05,06,07,08,11 | Continue | SHUTDOWN |
| **Boot** | Kernel → systemd | HW-01,02 | Continue | SHUTDOWN |
| **Exec Env** | systemd → Wasmtime | HW-03,04,05 | Continue | SHUTDOWN |
| **Runtime** | Organs operational | HW-09,10,11 | OPERATIONAL | SHUTDOWN |

## Final States

| State | Condition | Action |
|-------|-----------|--------|
| **OPERATIONAL** | All attestations passed | Continue normal operation |
| **SHUTDOWN** | Any divergence | Kill WASM + zeroize + LUKS close (microseconds) |

## Invariant: Attestation is Atomic

- All 4 stages must complete successfully
- Any failure → immediate, complete shutdown
- No partial operational state
- No recovery attempts

---

See **[Hardware Invariants](Hardware-Invariants)** for detailed HW checks.
EOF

echo "✅ Attestation.md"

# Hardware-Invariants.md
cat > Hardware-Invariants.md << 'EOF'
# Hardware Invariants (HW-01 to HW-11)

Whisper mandates **11 hardware invariants** across 4 layers.

## Summary

| ID | Category | Invariant | Status |
|---|---|---|---|
| HW-01 | SUBSTRATE | NixOS mandatory — reproducible build | ✅ SPEC |
| HW-02 | ENCRYPTION | LUKS2 — AES-XTS-plain64, 512-bit, Argon2id | ✅ ACTIVE |
| HW-03 | SANDBOX | Wasmtime isolated sandbox per organ | ✅ ACTIVE |
| HW-04 | ANTI-VM | Refuse execution in any VM | 📋 TODO |
| HW-05 | ANTI-CLONE | Hardware profile locked at install | 📋 TODO |
| HW-06 | BIOS ATTEST | SMBIOS/DMI attestation at launch | 📋 TODO |
| HW-07 | ACPI/IOMMU | Real IOMMU active, not emulated | ✅ ACTIVE |
| HW-08 | TPM OPT | TPM optional — enrichment only | 📋 OPT |
| HW-09 | ANTI-DUMP | Zeroize all secrets on drop | ✅ ACTIVE |
| HW-10 | EXTINCTION | Immune extinction on key removal | 📋 TODO |
| HW-11 | CHASSIS | Physical intrusion detection | 📋 TODO |

## Doctrine

**If a realistic defense exists, WHISPER implements it.**  
**If no realistic defense exists, WHISPER names the limit cleanly.**

---

See **[Attestation](Attestation)** for integration into verification chain.
EOF

echo "✅ Hardware-Invariants.md"

# Contributing.md
cat > Contributing.md << 'EOF'
# Contributing to Whisper

Whisper welcomes contributions that align with **WOS v0.1**.

## What Whisper Accepts

✅ Hardware invariants (HW-01 to HW-11)  
✅ Tests (unit, integration, compliance)  
✅ Specifications (WOS extensions)  
✅ Blueprints (architecture, design)  
✅ WASM organs (new modules)  
✅ Nix modules (build improvements)  

## What Whisper Does NOT Accept

❌ Telemetry  
❌ Analytics  
❌ Cloud integrations  
❌ Semantic layers  
❌ Personal data collection  

## Code Style

**Rust:**
- rustfmt + clippy (mandatory)
- Comments explain *why*, not *what*
- Zeroization: `#[derive(Zeroize, ZeroizeOnDrop)]`

**Commits:**
## Testing Requirements

- ✅ Unit tests for new functions
- ✅ Integration tests (if multi-module)
- ✅ Compliance test (WOS v0.1 conditions)
- ✅ WASM isolation test (if applicable)
- ✅ Determinism check (nix build twice → identical)

## Running Tests

```bash
cargo test --all
cargo clippy --all -- -D warnings
nix build .#whisper
```

---

See **CONTRIBUTING.md** in the main repository for details.

**Thank you for contributing to Whisper Core.**
EOF

echo "✅ Contributing.md"

# FAQ.md
cat > FAQ.md << 'EOF'
# FAQ — Frequently Asked Questions

## What is Whisper?

Whisper is a **decentralized computer organism** — a sovereign, attested, isolated, self-protective runtime implementing **WOS v0.1**.

It's **not** an application.  
It **is** a sovereign system.

## How is Whisper different?

| Feature | Whisper | Traditional |
|---------|---------|---|
| **No cloud** | ✅ | ❌ |
| **No telemetry** | ✅ | ❌ |
| **No identity** | ✅ | ❌ |
| **Deterministic** | ✅ | ❌ |
| **Sealed state** | ✅ | ⚠️ |
| **Autonomous** | ✅ | ❌ |

## What are WASM organs?

**7 isolated WASM modules** with explicit responsibilities:
- MCE, BAL, VOXMESH, VAULT, LEMONADE, DOME, MEMBRANE

Each is deterministic, isolated, fuel-limited, and auditable.

## How does Whisper protect against attacks?

**4-layer defense + autonomous response:**
- Hardware: Anti-VM, anti-clone, attestation
- OS: Immutable NixOS, encrypted LUKS2
- Runtime: Isolated WASM organs
- Membrane: Detection → escalation → SHUTDOWN

## What happens if Whisper detects a threat?

Escalation chain:
- LEVEL 0 → Log
- LEVEL 1 → Isolate
- LEVEL 2 → Degrade
- LEVEL 3 → **IMMEDIATE SHUTDOWN** (microseconds)

## Can Whisper run applications?

No. Whisper is a **sovereign system**, not an app runtime.

## How reproducible is Whisper?

**Bit-for-bit reproducible** via Nix determinism.

```bash
nix build .#whisper
nix build .#whisper
# Output 1 == Output 2 (byte-identical)
```

## What's the license?

**GNU AGPL v3.0**
- ✅ Free to use, modify, distribute
- ✅ Source code must be published
- ❌ Cannot keep proprietary modifications private

## How do I contribute?

See **[Contributing](Contributing)** page.

1. Read WOS v0.1
2. Choose a TODO invariant
3. Implement + test
4. Submit PR

## Is Whisper production-ready?

**Current:** WOS v0.1 (Draft)  
**v1.0 target:** 2027 (production-ready)

## Can Whisper run offline?

**Yes, entirely.** No internet required, no cloud dependencies.

## More questions?

Open an issue: https://github.com/Whisper-core01/whisper/issues

**Whisper Core v0.1**  
Sovereign. Attested. Isolated. Self-protective.
EOF

echo "✅ FAQ.md"

echo ""
echo "=== Wiki pages created ==="
ls -1 *.md
echo ""
echo "✅ 9 pages ready to commit"

