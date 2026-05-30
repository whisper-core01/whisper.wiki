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
