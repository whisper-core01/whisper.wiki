# Attestation Chain

Whisper implements a **4-stage cryptographic attestation chain** from firmware to runtime.

## Stage 1: Pre-Boot Attestation (PB-ATST/01)

**Timing:** BIOS/UEFI → before kernel load

**Verified Invariants:**
- HW-06: SMBIOS/DMI attestation (vendor, version, date, rom_size, board_serial)
- HW-07: Real ACPI/IOMMU (not emulated, Translated domain active)
- HW-04: Anti-VM (CPUID leaf 0x1 ECX bit 31, DMI product name)
- HW-05: Anti-clone (hardware profile locked, serial match)
- HW-08: TPM optional (if present: PCR 0/2/4 boot measurements)
- HW-11: Rollback protection (TPM counter or NixOS store hash)

**Success:** Continue to Boot  
**Divergence:** IMMEDIATE SHUTDOWN

---

## Stage 2: Boot Attestation (BT-ATST/02)

**Timing:** Kernel load → systemd init

**Verified Invariants:**
- HW-01: NixOS OS identity (kernel signature, NixOS store hash)
- HW-02: LUKS2 integrity (cryptsetup luksDump, verify cipher/KDF)

**Success:** Continue to Exec Env  
**Divergence:** IMMEDIATE SHUTDOWN

---

## Stage 3: Exec Env Attestation (EE-ATST/03)

**Timing:** systemd → Wasmtime launch

**Verified Invariants:**
- HW-03: Wasmtime sandbox operational (WASI imports audit)
- HW-04: Anti-VM re-check (CPUID hypervisor bit, timer delta)
- HW-05: Anti-clone re-check (device profile snapshot)

**Success:** Continue to Runtime  
**Divergence:** IMMEDIATE SHUTDOWN

---

## Stage 4: Runtime Attestation (RT-ATST/04)

**Timing:** Wasmtime organs operational

**Verified Invariants:**
- HW-09: Anti-dump (all buffers zeroized, no core dumps)
- HW-10: Extinction immunity (udev rule on /dev/sdb removal)
- HW-11: Intrusion detection (ACPI chassis open, SMBIOS Type 24)

**Success:** WHISPER OPERATIONAL (🟢 green)  
**Divergence:** Escalation → IMMEDIATE SHUTDOWN (🔴 red)

---

## Final States

| State | Condition | Action |
|-------|-----------|--------|
| **OPERATIONAL** | All attestations passed, organs running | Continue normal operation |
| **SHUTDOWN** | Any divergence detected | Kill WASM + zeroize + LUKS2 close (microseconds) |

---

## Timing Analysis

**WHISPER dies in microseconds** — faster than physical extraction timeline.

**Extraction resistance:**
- WASM processes killed immediately
- All secrets zeroized (RAM)
- LUKS2 volume closed (disk)
- Attacker cannot recover state or keys

---

## Attestation Chain Diagram

```
┌─────────────────────────────────┐
│   PRE-BOOT ATTESTATION (PB-01)  │
│  HW-04,05,06,07,08,11 checks    │
└──────────┬──────────────────────┘
           ↓
┌─────────────────────────────────┐
│    BOOT ATTESTATION (BT-02)     │
│      HW-01,02 checks            │
└──────────┬──────────────────────┘
           ↓
┌─────────────────────────────────┐
│  EXEC ENV ATTESTATION (EE-03)   │
│      HW-03,04,05 checks         │
└──────────┬──────────────────────┘
           ↓
┌─────────────────────────────────┐
│ RUNTIME ATTESTATION (RT-04)     │
│      HW-09,10,11 checks         │
└──────────┬──────────────────────┘
           ↓
    ┌──────┴──────┐
    ↓             ↓
OPERATIONAL   SHUTDOWN
 (🟢 green)   (🔴 red)
```

---

## Invariant:** Attestation is **atomic**

- All 4 stages must complete successfully
- Any failure → immediate, complete shutdown
- No partial operational state
- No recovery attempts

See **[Hardware Invariants](Hardware-Invariants)** for detailed HW checks.
