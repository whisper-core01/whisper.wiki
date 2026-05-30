# Hardware Invariants (HW-01 to HW-11)

Whisper mandates **11 hardware invariants** across 4 layers.

## Summary Table

| ID | Category | Invariant | Detection | Status |
|---|---|---|---|---|
| HW-01 | SUBSTRATE | NixOS mandatory — reproducible build | OS identity check, kernel signature | ✅ SPEC |
| HW-02 | ENCRYPTION | LUKS2 — AES-XTS-plain64, 512-bit, Argon2id | cryptsetup luksDump, verify cipher/KDF | ✅ ACTIVE |
| HW-03 | SANDBOX | Wasmtime isolated sandbox per organ | cargo test --lib sandbox → 3/3 pass | ✅ ACTIVE |
| HW-04 | ANTI-VM | Refuse execution in any VM | CPUID leaf 0x1 ECX bit 31, DMI name | 📋 TODO |
| HW-05 | ANTI-CLONE | Hardware profile locked at install | /sys/class/dmi/id/product_serial check | 📋 TODO |
| HW-06 | BIOS ATTEST | SMBIOS/DMI attestation at launch | /sys/class/dmi/id/bios_*, compare profile | 📋 TODO |
| HW-07 | ACPI/IOMMU | Real IOMMU active, not emulated | dmesg \| grep iommu, default domain type | ✅ ACTIVE |
| HW-08 | TPM OPT | TPM optional — enrichment only, never blocking | ls /dev/tpm*, if present: tpm2_pcrread | 📋 OPT |
| HW-09 | ANTI-DUMP | Zeroize all secrets on drop — memory barriers | cargo test mce::crypto → 5/5 pass | ✅ ACTIVE |
| HW-10 | EXTINCTION | Immune extinction on key removal / session close | udev rule on /dev/sdb removal | 📋 TODO |
| HW-11 | CHASSIS | Physical intrusion detection — chassis open | acpi_listen, /sys/devices/platform/ | 📋 TODO |

---

## Detailed Specifications

### HW-01: NixOS Reproducible Build

**Requirement:** System must be built deterministically via Nix, with verified hash.

**Check:**
```bash
nix-instantiate --eval -E "(builtins.hashFile \"sha256\" /nix/store/...)"
```

**Status:** ✅ SPEC (specification ready)

---

### HW-02: LUKS2 Encryption

**Requirement:** Disk encrypted with AES-XTS-plain64 512-bit, Argon2id KDF, SHA512 hash.

**Check:**
```bash
cryptsetup luksDump /dev/sdb2
# Verify: cipher=aes-xts-plain64, key_size=512, kdf=argon2id
```

**Status:** ✅ ACTIVE (operational)

---

### HW-03: Wasmtime Sandbox

**Requirement:** Each WASM organ runs in isolated Wasmtime sandbox, no cross-organ access.

**Check:**
```bash
cargo test --lib sandbox
# Result: 3/3 pass (MCE, BAL, VAULT isolation tests)
```

**Status:** ✅ ACTIVE (operational)

---

### HW-04: Anti-VM

**Requirement:** Refuse execution if running in virtual machine.

**Detection Methods:**
- CPUID leaf 0x1 ECX bit 31 (hypervisor present)
- DMI product name (KVM, VMware, VirtualBox strings)
- ACPI DSDT anomalies
- Timer delta anomalies

**Status:** 📋 TODO

---

### HW-05: Anti-Clone

**Requirement:** Hardware profile locked at install time; session refuses to run if profile mismatches.

**Detection:**
```bash
/sys/class/dmi/id/product_serial
# Compare against install-time snapshot
```

**Status:** 📋 TODO

---

### HW-06: BIOS Attestation

**Requirement:** SMBIOS/DMI checked against expected profile at each boot.

**Detection:**
```bash
/sys/class/dmi/id/bios_version
/sys/class/dmi/id/bios_date
/sys/class/dmi/id/board_serial
```

**Status:** 📋 TODO

---

### HW-07: ACPI/IOMMU

**Requirement:** Real IOMMU active (not emulated), ACPI tables valid.

**Detection:**
```bash
dmesg | grep -i iommu
# Should show: "IOMMU enabled" or "DMAR: ... IOMMU"
```

**Status:** ✅ ACTIVE (operational)

---

### HW-08: TPM (Optional)

**Requirement:** If TPM present, use for enrichment; never block on TPM absence.

**Detection:**
```bash
ls /dev/tpm* && tpm2_pcrread sha256 || true
```

**Status:** 📋 OPT (optional, not blocking)

---

### HW-09: Anti-Dump

**Requirement:** All sensitive buffers zeroized on drop, core dumps disabled.

**Detection:**
```bash
cargo test mce::crypto
# Tests: blake3_digest, key_zeroization, buffer_drop
# Result: 5/5 pass
```

**Status:** ✅ ACTIVE (operational)

---

### HW-10: Extinction Immunity

**Requirement:** System immune to normal shutdown; only Membrane can trigger clean exit.

**Detection:**
```bash
udev rule on /dev/sdb removal
systemd service: whisper-close.service Before=logout.target
```

**Status:** 📋 TODO

---

### HW-11: Chassis Intrusion

**Requirement:** Detect physical chassis open, trigger escalation.

**Detection:**
```bash
acpi_listen
/sys/devices/platform/*/intrusion*
SMBIOS Type 24 (Hardware Security)
```

**Status:** 📋 TODO

---

## Doctrine

**If a realistic defense exists, WHISPER implements it.**  
**If no realistic defense exists, WHISPER names the limit cleanly.**

**Out of model (explicitly excluded):**
- Supply chain firmware attacks
- Modified microcode (processor-level)
- Laser/EM attacks
- Hardware implants

---

See **[Attestation](Attestation)** for integration into verification chain.
