# Contributing to Whisper

Whisper welcomes contributions that align with **WOS v0.1** and **RFC Security v1.3**.

## Development Philosophy

1. **Specification-First** — Code follows WOS v0.1 exactly
2. **Determinism** — All builds reproducible via Nix
3. **Isolation** — WASM organs completely isolated (no shared memory)
4. **Auditability** — All crypto operations testable
5. **Zeroization** — All sensitive buffers auto-wiped on drop

---

## What Whisper Accepts

✅ Hardware invariants (HW-01 to HW-11)  
✅ Tests (unit, integration, compliance)  
✅ Specifications (WOS extensions)  
✅ Blueprints (architecture, design)  
✅ WASM organs (new modules)  
✅ Nix modules (build improvements)  

---

## What Whisper Does NOT Accept

❌ Telemetry  
❌ Analytics  
❌ Cloud integrations  
❌ Semantic layers  
❌ Personal data collection  
❌ Non-deterministic builds  
❌ Cross-organ memory access  

---

## Contribution Process

1. **Read WOS v0.1** — Understand specification (`docs/WOS-v0.1-ENGLISH.md`)
2. **Check open issues** — Avoid duplicate work
3. **Fork & branch** — Create topic branch
4. **Code** — Follow style + invariants
5. **Test** — 90%+ coverage required
6. **Commit** — Atomic, descriptive messages
7. **PR** — Reference spec section + invariant
8. **Review** — At least 1 maintainer approval

---

## Code Style

**Rust:**
- rustfmt + clippy (mandatory)
- Comments explain *why*, not *what*
- Zeroization: `#[derive(Zeroize, ZeroizeOnDrop)]`
- No floating-point (unless specified)

**Commits:**
```
[SECTION] Verb description (imperative)

Longer explanation of why this is needed.
Reference WOS section or HW invariant if applicable.

Example:
[organs/mce] Implement BLAKE3 entropy digestion

MCE now processes entropy_pool through BLAKE3::hash()
per WOS Section 6, Phase 2. Tests: blake3_digest_valid, blake3_edge_cases
```

---

## Testing Requirements

Every PR must include:

- ✅ Unit tests for new functions
- ✅ Integration tests (if multi-module)
- ✅ Compliance test (WOS v0.1 conditions)
- ✅ WASM isolation test (if applicable)
- ✅ Determinism check (nix build twice → identical)

---

## Invariant Implementation

Choose a TODO hardware invariant and implement per spec:

- HW-04: Anti-VM detection
- HW-05: Anti-clone locking
- HW-06: BIOS attestation
- HW-08: TPM integration
- HW-10: Extinction immunity
- HW-11: Chassis intrusion

See **[Hardware Invariants](Hardware-Invariants)** for specs.

---

## Running Tests Locally

```bash
# All tests
cargo test --all

# Specific test
cargo test organs::mce::

# With output
cargo test -- --nocapture

# Coverage (optional)
cargo tarpaulin --out Html
```

---

## Determinism Check

```bash
# Build twice
nix build .#whisper
nix build .#whisper

# Compare outputs (should be identical)
diff result result
```

If non-deterministic, identify source and fix before PR.

---

## Communication

- **Questions?** Open an issue
- **Discuss design?** Create RFC (Request for Comments) PR
- **Found a bug?** Report with minimal reproduction case
- **Security issue?** Email maintainer (no public disclosure)

---

## Code of Conduct

- Respectful, professional tone
- Assume good intent
- Discuss disagreements on specification level
- Help others understand WOS v0.1

---

## Questions?

See **CONTRIBUTING.md** in the main repository for more details.

**Thank you for contributing to Whisper Core.**
