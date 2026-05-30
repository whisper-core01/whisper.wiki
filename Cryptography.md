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
