# WOS v0.1 — Whisper Open Standard

**Whisper Open Standard v0.1** is the minimal specification for WHISPER Core.

## Scope

WOS v0.1 covers:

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

## Attestation Chain

**4 mandatory stages:**

1. **Pre-Boot** — BIOS/SMBIOS/TPM checks (HW-04,05,06,07,08,11)
2. **Boot** — NixOS + LUKS2 verification (HW-01,02)
3. **Exec Env** — Wasmtime sandbox launch (HW-03,04,05)
4. **Runtime** — Organ attestation (HW-09,10,11)

**Result:** OPERATIONAL or IMMEDIATE SHUTDOWN (atomic)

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

## Roadmap

- **v0.1** (current) — Specification + minimal implementation
- **v0.2** (Q3 2026) — Advanced organs, fractal correlation
- **v0.3** (Q4 2026) — Formal proofs (TLA+), full threat model
- **v1.0** (2027) — Production release

## Documentation

See **`docs/WOS-v0.1-ENGLISH.md`** in the repository for the complete formal specification.

Also available:
- `docs/WOS-v0.1-CORRECTED.md` (French)
- `docs/WOS_v0.1_ENGLISH_with_Blueprints.pdf` (with 9 technical blueprints)

---

**WOS v0.1** — Specification complete, ready for implementation.
