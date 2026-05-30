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
