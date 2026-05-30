# Hardware Invariants (HW-01 to HW-11)

Whisper mandates **11 hardware invariants** across 4 layers.

## Summary

| ID | Category | Invariant | Status |
|---|---|---|---|
| HW-01 | SUBSTRATE | NixOS mandatory — reproducible build | ✅ SPEC |
| HW-02 | ENCRYPTION | LUKS2 — AES-XTS-plain64, 512-bit, Argon2id | ✅ ACTIVE |
| HW-03 | SANDBOX | Wasmtime isolated sandbox per organ | ✅ ACTIVE |
| HW-04 | ANTI-VM | Refuse execution in any VM | 📋 TODO |
| HW-05 | ANTI-CLONE | Hardware profile locked at install | 📋 TODO |
| HW-06 | BIOS ATTEST | SMBIOS/DMI attestation at launch | 📋 TODO |
| HW-07 | ACPI/IOMMU | Real IOMMU active, not emulated | ✅ ACTIVE |
| HW-08 | TPM OPT | TPM optional — enrichment only | 📋 OPT |
| HW-09 | ANTI-DUMP | Zeroize all secrets on drop | ✅ ACTIVE |
| HW-10 | EXTINCTION | Immune extinction on key removal | 📋 TODO |
| HW-11 | CHASSIS | Physical intrusion detection | 📋 TODO |

## Doctrine

**If a realistic defense exists, WHISPER implements it.**  
**If no realistic defense exists, WHISPER names the limit cleanly.**

---

See **[Attestation](Attestation)** for integration into verification chain.
