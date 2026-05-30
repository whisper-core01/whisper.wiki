# WASM Organs

Whisper defines **7 isolated WASM organs**, each running in a sealed Wasmtime sandbox.

## MCE (Digestive)

**Entropy Purification & Key Derivation**

| Property | Value |
|----------|-------|
| Input | Entropy pool (H_audio, H_sys, H_ctx, H_glob) → 4096+ bytes |
| Process | BLAKE3 hash → ChaCha20Poly1305 CSPRNG expansion |
| Output | Master seed (256 bits), derived keys |
| Capabilities | observer() only |
| Fuel | Limited |

---

## BAL (Transport)

**IPC Routing & Message Transport**

| Property | Value |
|----------|-------|
| Input | Inter-organ messages |
| Process | Hash-based routing, round-robin scheduling |
| Output | Dispatched events → target organs |
| Capabilities | Minimal (no stdio, no net) |
| Fuel | Limited |

---

## VOXMESH (Topology)

**Organ Topology & State Aggregation**

| Property | Value |
|----------|-------|
| Input | Organ state snapshots |
| Process | Build voxel lattice of connectivity |
| Output | Topology state → Vault |
| Capabilities | Minimal |
| Fuel | Limited |

---

## VAULT (Persistence)

**Sealed Persistent KV Store**

| Property | Value |
|----------|-------|
| Input | KV operations (write/read/delete/list) |
| Storage | LUKS2 encrypted (/mnt/whisper_vault/) |
| Output | Encrypted state (no cache, direct LUKS reads) |
| Capabilities | Minimal (fs blocked at capability level) |
| Fuel | Limited |

**Hierarchy:**
```
/mnt/whisper_vault/
├── entropy/      (hashes only)
├── keys/         (sealed material)
├── organs/       (state snapshots)
├── vault/        (audit logs)
└── rfc/          (documentation)
```

---

## LEMONADE (Immunity)

**Escalation Monitoring & Threat Response**

| Property | Value |
|----------|-------|
| Input | MembraneEvent queue |
| Process | Escalation counter (0.0 → 1.0), threshold comparison |
| Output | Kill signal or SHUTDOWN command |
| Defense Levels | LEVEL 0 (log) → LEVEL 3 (shutdown) |
| Fuel | Variable (increases at LEVEL 1) |

---

## DOME (Protection)

**Inbound Filtering & Capability Validation**

| Property | Value |
|----------|-------|
| Input | External requests |
| Process | 7-layer inspection (protocol, capability, signature, fuel, rate, quota, source) |
| Output | Accept/reject per layer |
| Capabilities | Minimal (message queue read) |
| Fuel | Limited |

---

## MEMBRANE (Sentinel)

**Attack Detection & Event Generation**

| Property | Value |
|----------|-------|
| Input | System anomalies |
| Detection Vectors | 7 types (key removal, session close, chassis open, hypervisor, SMBIOS divergence, IOMMU off, BIOS compromised) |
| Output | MembraneEvent → BAL → Lemonade |
| Capabilities | Kernel-level (ACPI, udev, systemd) |
| Responsibility | Autonomous threat response |

---

## Organ Invariants

✅ No organ accesses another's memory  
✅ No network access  
✅ No timer access (except via clock capability)  
✅ No direct filesystem access (except VAULT via host bridge)  
✅ Fuel limited (Wasmtime trap on exhaustion)  
✅ Explicit capabilities (minimal() except VAULT/LEMONADE)  
✅ WASI imports audited  
✅ Zeroization on drop (all sensitive buffers)

---

## Isolation Model

```
┌─────────────┐
│    MCE      │  (isolated, fuel-limited)
│ (entropy)   │
└─────────────┘
       ↓
┌─────────────┐
│    BAL      │  (router, isolated)
│ (transport) │
└─────────────┘
       ↓
┌─────────────────────────────────────┐
│ VOXMESH │ VAULT │ LEMONADE │ DOME   │
│ (isolated, fuel-limited, no cross-access)
└─────────────────────────────────────┘
       ↓
┌──────────────┐
│  MEMBRANE    │  (sentinel, detection)
│ (protection) │
└──────────────┘
```

See **[Architecture](Architecture)** for system-level view.
