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

```
MCE    → Entropy digestion, key derivation
BAL    → IPC routing, message transport
VOXMESH → Topology, state aggregation
VAULT  → Sealed persistent KV store
LEMONADE → Escalation monitoring, threat response
DOME   → Inbound filtering, capability validation
MEMBRANE → Attack detection, event generation
```

**Properties:**
- Zero cross-organ memory access
- Fuel-limited execution (Wasmtime trap on exhaustion)
- Explicit capabilities (minimal privilege)
- WASI imports audited

**Responsibility:** Deterministic, isolated computation

---

## Layer 4: Membrane Sentinel

**Detection + Escalation → IMMEDIATE SHUTDOWN**

**7 Detection Vectors:**
1. KEY_REMOVED (udev /dev/sdb*)
2. SESSION_CLOSED (systemd signal)
3. CHASSIS_OPEN (ACPI event)
4. HYPERVISOR_DETECTED (HW-04)
5. SMBIOS_DIVERGENCE (HW-06)
6. IOMMU_OFF (HW-07)
7. BIOS_COMPROMISED (TPM mismatch)

**4 Escalation Levels:**
- LEVEL 0 (0.0–0.25) → LOG + MONITOR
- LEVEL 1 (0.25–0.5) → ISOLATE + ALERT
- LEVEL 2 (0.5–0.75) → DEGRADE + LOCK
- LEVEL 3 (0.75–1.0) → IMMEDIATE SHUTDOWN (microseconds)

**Responsibility:** Autonomous threat response

---

## Cross-Layer Invariant

**Any divergence at any layer → Membrane escalation → IMMEDIATE SHUTDOWN**

---

## Data Flow

```
Hardware Substrate
    ↓ (Attestation)
NixOS + LUKS2
    ↓ (Boot → Exec Env)
Wasmtime Organs (7 isolated)
    ↓ (Runtime)
Membrane Sentinel
    ↓ (Detection → Escalation)
IMMEDIATE SHUTDOWN (if threat detected)
```

---

## Guarantees

- ✅ Full attestation chain
- ✅ Deterministic invariants
- ✅ Non-correlatable execution
- ✅ Sealed persistence
- ✅ Zero cloud dependency
- ✅ Reproducible builds

See **[WOS v0.1](WOS-v0.1)** for detailed specification.
