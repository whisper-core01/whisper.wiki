# Cryptographic Pipeline

Whisper defines a **5-phase deterministic encryption pipeline**.

## Phase 1: Entropy Harvesting

**Multi-Source Entropy Collection**

| Source | Type | Collection Method |
|--------|------|-------------------|
| H_audio | Audio samples | ALSA PCM 1024 frames, 48kHz |
| H_sys | System metrics | /proc/stat, /sys/class/thermal/ |
| H_ctx | Context data | Geolocation, weather, timezone |
| H_glob | Global signals | ADS-B, GLONASS, orbital data |

**Output:** Entropy pool 4096+ bytes (concatenated)

---

## Phase 2: BLAKE3 Digestion

**Cryptographic Hash**

```
Input:  entropy_pool (concatenated sources)
Hash:   BLAKE3::hash()
Output: master_seed (256 bits, uniform random)
```

**Properties:**
- Deterministic (same input → same output)
- Collision-resistant
- Non-invertible

---

## Phase 3: CSPRNG Expansion

**Cryptographically Secure Pseudo-Random Number Generation**

```
Input:  master_seed (256 bits)
RNG:    ChaCha20Poly1305
Output: 
  - key_mce (32 bytes)
  - key_vault (32 bytes)
  - key_bios_attest (32 bytes)
  - nonces (96 bytes each)
```

**Properties:**
- Forward-secure (later outputs don't reveal earlier ones)
- Deterministic
- Cryptographically secure

---

## Phase 4: Sealed Storage

**Disk Encryption**

| Component | Specification |
|-----------|---|
| Cipher | AES-XTS-plain64 |
| Key Size | 512-bit |
| KDF | Argon2id (memory-hard) |
| Hash | SHA512 |
| Location | /mnt/whisper_vault/ (chmod 700) |

**Invariants:**
- Master seed never written to disk
- Keys stored encrypted only
- Argon2id prevents brute-force

---

## Phase 5: Runtime Operational State

**Session-Scoped Keys**

| Key | Location | Scope | Lifetime |
|-----|----------|-------|----------|
| key_mce | MCE organ | Session | Launch → SHUTDOWN |
| key_vault | VAULT organ | Session | Launch → SHUTDOWN |
| key_bios_attest | Attestation | Session | Launch → SHUTDOWN |

**Zeroization:** All secrets wiped automatically on drop via `#[derive(Zeroize, ZeroizeOnDrop)]`

---

## Cryptographic Invariants

✅ Local entropy only (no external RNG)  
✅ No persistent keys (session-scoped)  
✅ Automatic zeroization (Rust drop)  
✅ Mandatory sealed storage (LUKS2 + chmod 700)  
✅ Argon2id KDF derivation  
✅ AES-XTS 512-bit encryption  
✅ Deterministic key schedule  

---

## Algorithms

**Approved Algorithms (WOS v0.1):**

- BLAKE3 (hashing)
- ChaCha20Poly1305 (AEAD, CSPRNG)
- Argon2id (KDF)
- SHA512 (LUKS2 hash)
- AES-XTS-plain64 (disk encryption)

**Never:**
- Weak RNGs (rand::thread_rng banned)
- Timing-dependent operations
- Hardcoded values
- Trust system time

---

## Zeroization Model

**All cryptographic buffers use:**
```rust
#[derive(Zeroize, ZeroizeOnDrop)]
struct Key {
    material: Vec<u8>,
}
// Automatically wiped when dropped
```

**Guarantees:**
- Memory overwritten multiple times
- No residue on heap
- Automatic (no manual management)

---

See **[WASM Organs](WASM-Organs)** for MCE (entropy engine) implementation details.
