# Attestation Chain

Whisper implements a **4-stage cryptographic attestation chain** from firmware to runtime.

## 4 Stages

| Stage | Timing | Verified | Success | Failure |
|-------|--------|----------|---------|---------|
| **Pre-Boot** | BIOS → kernel load | HW-04,05,06,07,08,11 | Continue | SHUTDOWN |
| **Boot** | Kernel → systemd | HW-01,02 | Continue | SHUTDOWN |
| **Exec Env** | systemd → Wasmtime | HW-03,04,05 | Continue | SHUTDOWN |
| **Runtime** | Organs operational | HW-09,10,11 | OPERATIONAL | SHUTDOWN |

## Final States

| State | Condition | Action |
|-------|-----------|--------|
| **OPERATIONAL** | All attestations passed | Continue normal operation |
| **SHUTDOWN** | Any divergence | Kill WASM + zeroize + LUKS close (microseconds) |

## Invariant: Attestation is Atomic

- All 4 stages must complete successfully
- Any failure → immediate, complete shutdown
- No partial operational state
- No recovery attempts

---

See **[Hardware Invariants](Hardware-Invariants)** for detailed HW checks.
