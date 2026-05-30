# FAQ — Frequently Asked Questions

## What is Whisper?

Whisper is a **decentralized computer organism** — a sovereign, attested, isolated, self-protective runtime implementing **WOS v0.1**.

It's **not** an application.  
It **is** a sovereign system.

---

## How is Whisper different from other secure systems?

| Feature | Whisper | Traditional OS |
|---------|---------|---|
| **No cloud** | ✅ Pure local | ❌ Requires cloud |
| **No telemetry** | ✅ Zero external calls | ❌ Always phones home |
| **No identity** | ✅ Anonymous operation | ❌ Requires login |
| **Deterministic** | ✅ Nix reproducible | ❌ Varies per build |
| **Sealed state** | ✅ LUKS2 encrypted | ⚠️ Optional |
| **Autonomous** | ✅ Self-protective | ❌ Requires operator |

---

## What are WASM organs?

**7 isolated WASM modules**, each with explicit responsibilities:

- **MCE** — Entropy digestion, key derivation
- **BAL** — IPC routing, message transport
- **VOXMESH** — Topology, state aggregation
- **VAULT** — Sealed persistent storage
- **LEMONADE** — Escalation monitoring
- **DOME** — Inbound filtering
- **MEMBRANE** — Attack detection

Each organ is:
- Deterministic
- Isolated (no cross-organ memory access)
- Fuel-limited (Wasmtime trap on exhaustion)
- Auditable

---

## How does Whisper protect against attacks?

**4-layer defense:**

1. **Hardware Layer** — Anti-VM, anti-clone, BIOS attestation
2. **OS Layer** — Immutable NixOS, encrypted LUKS2 disk
3. **Runtime Layer** — Isolated WASM organs, zero shared state
4. **Membrane Layer** — 7 detection vectors, 4 escalation levels

**Response:** Detection → escalation → IMMEDIATE SHUTDOWN (microseconds)

---

## What happens if Whisper detects a threat?

**Escalation chain:**

- **LEVEL 0** (0.0–0.25) → Log + monitor
- **LEVEL 1** (0.25–0.5) → Isolate + alert
- **LEVEL 2** (0.5–0.75) → Degrade + lock
- **LEVEL 3** (0.75–1.0) → **IMMEDIATE SHUTDOWN**

On LEVEL 3:
1. Kill all WASM processes (trap on fuel exhaustion)
2. Zeroize all secrets (automatic via #[derive(Zeroize)])
3. Close LUKS2 volume
4. Halt system

**Total time:** Microseconds (faster than physical extraction)

---

## Can Whisper run applications?

No. Whisper is **not** an application runtime.

Whisper is a **sovereign system** that operates independently. It does not run "apps" in the traditional sense.

Future versions may support constrained computation through organ extensions.

---

## How reproducible is Whisper?

**Bit-for-bit reproducible.**

All builds via Nix deterministically produce identical binaries:

```bash
nix build .#whisper
nix build .#whisper
# Output 1 == Output 2 (byte-identical)
```

This enables:
- Supply chain transparency
- Auditability
- Verification
- Compliance

---

## What's the licensing model?

**GNU AGPL v3.0**

- ✅ Free to use, modify, distribute
- ✅ Source code must be published
- ✅ Modifications must be shared
- ❌ Cannot keep proprietary modifications private

See **LICENSE** for full terms.

---

## How do I contribute?

See **[Contributing](Contributing)** wiki page.

**Quick start:**
1. Read WOS v0.1 specification
2. Choose a TODO hardware invariant
3. Implement per spec + tests
4. Submit PR with commit message referencing spec

---

## Is Whisper production-ready?

**Current Status:** WOS v0.1 (Draft specification)

| Component | Status |
|-----------|--------|
| Specification | ✅ Complete |
| Architecture | ✅ Designed |
| Core organs | 🚧 In progress |
| Hardware invariants | 📋 Partial (6/11 TODO) |

**v1.0 target:** 2027 (production-ready)

---

## How do I report a security issue?

1. **Do NOT** file a public GitHub issue
2. Email maintainer (contact in repository)
3. Include:
   - Description of vulnerability
   - Steps to reproduce
   - Potential impact
   - Suggested fix (if any)

---

## Can Whisper run offline?

**Yes, entirely.**

- ✅ No internet required
- ✅ No cloud dependencies
- ✅ No external calls
- ✅ Purely local operation

This is a core design principle.

---

## What about quantum attacks?

Whisper does **not** implement post-quantum cryptography (WOS v0.1).

Future versions (v0.3+) will address quantum-resistant algorithms as standardized by NIST.

---

## Can I modify Whisper's code?

Yes, under **GNU AGPL v3.0**:

- ✅ Modify locally
- ✅ Modify for your organization
- ⚠️ Must share modifications if distributed

See **LICENSE** for details.

---

## How do I run Whisper?

```bash
git clone https://github.com/Whisper-core01/whisper.git
cd whisper

# With Nix (reproducible)
nix build .#whisper

# With Cargo (native)
cargo build --release

# Test
cargo test --all
```

---

## What is WOS v0.1?

**Whisper Open Standard v0.1** — The formal specification defining:

- 11 hardware invariants
- 4-stage attestation chain
- 7 WASM organs
- 5-phase crypto pipeline
- Strict lifecycle rules
- Reproducibility guarantees

See **[WOS v0.1](WOS-v0.1)** wiki page for overview.

---

## More questions?

Open an issue on GitHub: https://github.com/Whisper-core01/whisper/issues

**Whisper Core v0.1**  
Sovereign. Attested. Isolated. Self-protective.
