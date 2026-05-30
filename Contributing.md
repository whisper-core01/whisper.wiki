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
