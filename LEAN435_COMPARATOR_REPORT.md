# Experimental Lean 4.35.0 Migration & Integrated `lake comparator` Verification Report — $C(26, 9, 3) = 39$

**Date:** 2026-12-20 (UTC)  
**Toolchain:** Lean `4.35.0` (`leanprover/lean4:v4.35.0`, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, Release), Lake `5.0.0-src+eb6cafb`, pure core `Init` (`packages: []`)  
**Sandbox:** Official `bubblewrap 0.9.0` (`0.9.0-1ubuntu0.3`, unprivileged user namespaces + read-only `/` + empty network namespace during build/export)  
**Frozen Published Baseline:** `C26_Lean_Review_RC1.zip` (Lean `4.19.0`, SHA-256 `7246e78a84ee7f319b7c37a0c10801f061a928e604a0f74f500e1dc9b5db6d89`, untouched)  
**Comparator Specification Source:** `https://github.com/jamessmath/c26-covering-comparator` commit `bc444072290ccd91acf856b47b3d8712ec2eb877` (`Challenge.lean` and `Solution.lean` preserved byte-for-byte)  
**Resource Limits Observed:** Local CPU only, `LEAN_NUM_THREADS ≤ 4`, strictly sequential `LEAN_NUM_THREADS=1` for `CertC3` and all 12 `C2` shards (`C2_00`..`C2_11`), no cloud compute, no sensor queries, nothing published.

---

## Executive Verdict

| Check | Verdict | Verified Evidence |
|---|---|---|
| 1. Minimal positive & negative `lake comparator` / `lake check` controls (`bubblewrap 0.9.0`) | **PASS** | `pos_ctrl` (`lake comparator` exit `0`, `lake check` exit `0`); `neg_sorry` (`Illegal axiom detected: 'sorryAx'`, exit `1`); `neg_mismatch` (`Const does not match between challenge and target 'Ctrl.P'`, exit `1`); `neg_axiom` (`Illegal axiom detected: 'Ctrl.cheat'`, exit `1`) |
| 2. Minimal migration of a copy of `C26_Lean` to Lean `4.35.0` | **PASS** | `26/34` `.lean` files byte-for-byte unchanged (including `Defs.lean`, `Theorem2.lean`, `AxiomAudit.lean`, `CertC3`, `CertC2`, all 12 `C2_*` shards); only `8/34` files required small tactic compatibility edits (`+176 / -187` lines across 16,586 lines; **0** definition, statement, or certificate edits) |
| 3. Full clean sequential build on Lean `4.35.0` | **PASS** | Exit code `0`, **`429 s` (`7m 09s`)** total, peak RSS **`6,309,272 KB` (`6.02 GiB`)** — **3.0x faster** and **2.4x less RAM** than Lean `4.19.0` (`1,261 s`, `14.48 GiB`) |
| 4. Complete 59-target `AxiomAudit.lean` check | **PASS** | All **59/59** targets verified with **0** non-standard axioms (all subsets of `[propext, Classical.choice, Quot.sound]`); `0` forbidden constructs (`sorry`, `admit`, `sorryAx`, `native_decide`, custom `axiom`, `unsafe`, `partial`, `Lean.ofReduceBool`) across `Solution.lean` and all 34 proof files |
| 5. Official integrated **`lake comparator --config comparator.json`** (`bubblewrap 0.9.0`) | **PASS (`exit 0`)** | Elapsed `4m 20.22s`: built/replayed & exported `Challenge` and `Solution` inside `bwrap`, matched every transitive declaration and permitted axiom for `Review26.exactCover`, replayed full export into Lean 4.35.0 kernel: **`Lean default kernel accepts the solution`** / **`Your solution is okay!`** |
| 6. Official integrated **`lake check`** (`bubblewrap 0.9.0`, default targets `C26Lean`, `Solution`) | **PASS (`exit 0`)** | Elapsed `5m 49.75s`: **`Lean default kernel accepts the solution`**, **`Uses axioms: Classical.choice, propext, Quot.sound`** |
| 7. Published Lean 4.19.0 proof preservation | **PASS** | `C26_Lean_Review_RC1.zip` SHA-256 unchanged, `C26_Lean/SHA256_FINAL.txt` `OK`, `lean_handoff/SHA256_MANIFEST.txt` `OK` |
| 8. Independent human review | **PENDING (Required)** | Automated kernel & comparator passes do not replace independent human review of statement and proof fidelity before publication or attestation |

---

## 1. Minimal Control Validation (Pre-Migration)

Before touching `C26_Lean`, official Lean `4.35.0` integrated `lake comparator` and `lake check` were validated under real `bubblewrap 0.9.0` (`COMPARATOR_BWRAP`):

- **`pos_ctrl` (`lake comparator --config comparator.json`):** `Lean default kernel accepts the solution` / `Your solution is okay!` (`exit 0`)
- **`neg_sorry` (`Solution` uses `sorry`):** `error: Illegal axiom detected: 'sorryAx'` (`exit 1`)
- **`neg_mismatch` (`Solution` alters `Ctrl.P` to `True`):** `error: Const does not match between challenge and target 'Ctrl.P'` (`exit 1`)
- **`neg_axiom` (`Solution` introduces `axiom cheat`):** `error: Illegal axiom detected: 'Ctrl.cheat'` (`exit 1`)
- **`pos_ctrl` (`lake check`):** `Lean default kernel accepts the solution`, `Uses axioms: Classical.choice, propext, Quot.sound` (`exit 0`)
- **Sandbox layout check (`rel_test`):** Confirmed that `lake comparator`'s `bwrap` sandbox strictly mounts only the current project directory (hiding sibling paths like `../Lib`). Accordingly, `C26_Lean_435` packages `C26Lean`, `Challenge`, and `Solution` inside one self-contained Lake project (`defaultTargets = ["C26Lean", "Solution"]`, `packages: []`), with `Challenge.lean` importing only `Init` and `Solution.lean` importing only `C26Lean.Theorem2`.

---

## 2. Exact Source Modifications (`Lean 4.19.0 → Lean 4.35.0`)

Full unified diff preserved in `SOURCE_DIFF_419_TO_435.patch` (`+176 / -187` lines across 8 files).

- **26 of 34 `.lean` files are 100% byte-for-byte unchanged**, including:
  - `C26Lean/Defs.lean` (exact covering definition `Covering26_9_3`)
  - `C26Lean/UpperBound.lean`, `ClosingArithmetic.lean`, `Counting.lean`, `Link13.lean`, `PG23Rigidity.lean`, `DirtyBlockStar.lean`
  - `C26Lean/Lemma2_3_CertC3.lean`, `C26Lean/Lemma2_3_CertC2.lean`, `C26Lean/Lemma2_3_NL2.lean`, `C26Lean/Lemma2_4_CaseL.lean`
  - All 12 sharded certificate files `C26Lean/NL2Certs/C2_00.lean` .. `C2_11.lean`
  - `C26Lean/Theorem2.lean` (exact unconditional `C26.C26_9_3_eq_39`), `C26Lean/AxiomAudit.lean`, `C26Lean.lean`
- **`Challenge.lean` and `Solution.lean`** are **100% byte-for-byte identical** to `c26-covering-comparator` commit `bc444072290ccd91acf856b47b3d8712ec2eb877`.
- **8 modified proof files (tactic-only compatibility adjustments; zero statement/definition changes):**
  1. `C26Lean/FinSum.lean` (1 line): Removed 1 redundant tactic branch after `congr 1` in `sumFin_sub_point` (closed automatically in Lean 4.35).
  2. `C26Lean/Link13Relabel.lean` (3 spots): Replaced `dsimp only; rw [h]` inside `if` expressions with `simp only [h]` (Lean 4.35 dependent `Decidable` motive strictness).
  3. `C26Lean/Lemma2_1_Tau4.lean` (2 spots): Replaced `rw [hy]` inside `if` with `simp [hy]` and `cases h : isBucket ...` with `rcases Bool.eq_false_or_eq_true ...`.
  4. `C26Lean/Lemma2_2_NL3.lean` (30 spots): Replaced `cases` on `Bool` expressions inside `if` with `rcases Or.symm (Bool.eq_false_or_eq_true ...)` / `rcases Bool.eq_false_or_eq_true ...` and `rw` inside `if` with `simp`.
  5. `C26Lean/Lemma2_3_Checker.lean` (6 spots): Replaced `unfold ... pow2; dsimp only` with `simp only [..., pow2]` and removed 2 redundant `simp only [List.get_eq_getElem]`.
  6. `C26Lean/Lemma2_3_Bridge.lean` (13 spots): Replaced 4 `cases` on `Bool` inside `if` with `rcases Bool.eq_false_or_eq_true`, 4 `dsimp only [initCap, Vec11.get]` with `simp only [initCap, Vec11.get]`, and 5 `rw` inside `if` with `simp only`.
  7. `C26Lean/Lemma2_4a_PG23Sub.lean` (10 spots): Removed redundant `dsimp only` and replaced `cases` on `Bool` inside `if` with `rcases Bool.eq_false_or_eq_true`.
  8. `C26Lean/Lemma2_4b_Claim1b.lean` (28 spots): Same mechanical `cases` → `rcases Bool.eq_false_or_eq_true`, `rw` → `simp only`, and redundant `dsimp only` cleanup.
- **Project configuration updates:** `lean-toolchain` set to `leanprover/lean4:v4.35.0`; `lakefile.toml` declares `C26Lean`, `Challenge`, and `Solution` with `defaultTargets = ["C26Lean", "Solution"]`; added `comparator.json` and `scripts/build_435.sh`.

---

## 3. Clean Sequential Build Timing & Peak RSS (`Lean 4.35.0` vs `Lean 4.19.0`)

Executed cleanly from scratch (`CLEAN_FIRST=1 bash scripts/build_435.sh`) with `LEAN_NUM_THREADS ≤ 4` and strictly sequential `LEAN_NUM_THREADS=1` on `CertC3` and all 12 `C2` shards:

| Stage | Workers | Lean 4.35.0 Elapsed | Lean 4.35.0 Peak RSS | Lean 4.19.0 Elapsed | Lean 4.19.0 Peak RSS |
|---|---:|---:|---:|---:|---:|
| `Stage1_Core_and_NonCert` | 4 | 23 s | 1.41 GiB | — | — |
| `Stage2_CertC3` | 1 | 54 s | 6.02 GiB | *(in Stage 1)* | *(14.21 GiB)* |
| `Stage2_C2_00` | 1 | 48 s | 5.74 GiB | 181 s | 14.48 GiB |
| `Stage2_C2_01` | 1 | 31 s | 3.75 GiB | 83 s | 9.83 GiB |
| `Stage2_C2_02` | 1 | 19 s | 2.01 GiB | 46 s | 5.36 GiB |
| `Stage2_C2_03` | 1 | 37 s | 3.88 GiB | 100 s | 10.86 GiB |
| `Stage2_C2_04` | 1 | 26 s | 2.29 GiB | 70 s | 6.80 GiB |
| `Stage2_C2_05` | 1 | 30 s | 3.05 GiB | 78 s | 8.50 GiB |
| `Stage2_C2_06` | 1 | 27 s | 2.55 GiB | 70 s | 7.16 GiB |
| `Stage2_C2_07` | 1 | 22 s | 2.23 GiB | 62 s | 6.35 GiB |
| `Stage2_C2_08` | 1 | 26 s | 2.08 GiB | 71 s | 6.46 GiB |
| `Stage2_C2_09` | 1 | 24 s | 2.12 GiB | 75 s | 6.61 GiB |
| `Stage2_C2_10` | 1 | 25 s | 1.88 GiB | 68 s | 6.06 GiB |
| `Stage2_C2_11` | 1 | 26 s | 2.45 GiB | 75 s | 7.32 GiB |
| `Stage3_Final_Assembly` (`CertC2`, `NL2`, `Theorem2`, `C26Lean`, `AxiomAudit`, `Challenge`, `Solution`) | 4 | 11 s | 0.99 GiB | 28 s | 1.66 GiB |
| **Total Clean Rebuild** | **≤ 4** | **429 s (7m 09s)** | **6.02 GiB** | **1,261 s (21m 01s)** | **14.48 GiB** |

---

## 4. Official Integrated Comparator & `lake check` Transcripts

### `lake comparator --config comparator.json` (`exit 0`, `4m 20.22s`)
Configuration (`comparator.json`):
```json
{
  "challenge_module": "Challenge",
  "solution_module": "Solution",
  "theorem_names": ["Review26.exactCover"],
  "definition_names": [],
  "permitted_axioms": ["propext", "Quot.sound", "Classical.choice"]
}
```
Key output lines (full sanitized transcript in `logs/lake_comparator_stdout_sanitized.log`):
```text
Resolving dependencies
Building Challenge
⚠ [2/3] Replayed Challenge
warning: Challenge.lean:14:8: declaration uses `sorry`
Build completed successfully (3 jobs).
Exporting #[Quot, Quot.mk, Quot.lift, Quot.ind, Review26.exactCover, propext, Quot.sound, Classical.choice, Nat.add, Nat.sub, Nat.mul, Nat.pow, Nat.gcd, Nat.div, Nat.mod, Nat.beq, Nat.ble, Nat.land, Nat.lor, Nat.xor, Nat.shiftLeft, Nat.shiftRight, String.ofList, Char.ofNat, List, eagerReduce, Nat, String, String.mk, Char, optParam, autoParam, semiOutParam, outParam] from Challenge
Building Solution
...
ℹ [33/34] Replayed Solution
info: Solution.lean:21:0: 'Review26.exactCover' depends on axioms: [propext, Classical.choice, Quot.sound]
Build completed successfully (34 jobs).
Exporting #[...] from Solution
Running Lean default kernel on solution
Lean default kernel accepts the solution
Your solution is okay!
```

### `lake check` (`exit 0`, `5m 49.75s`)
Key output lines (full sanitized transcript in `logs/lake_check_stdout_sanitized.log`):
```text
Resolving dependencies
...
ℹ [36/37] Replayed Solution
info: Solution.lean:21:0: 'Review26.exactCover' depends on axioms: [propext, Classical.choice, Quot.sound]
Building and exporting
Running Lean default kernel on solution
Lean default kernel accepts the solution
Uses axioms: Classical.choice, propext, Quot.sound
```

---

## 5. Reproduction Instructions (Linux with Lean 4.35.0 & `bubblewrap`)

```bash
unzip C26_Lean435_Comparator_Experimental.zip
cd C26_Lean435_Comparator_Experimental/C26_Lean_435
CLEAN_FIRST=1 bash scripts/build_435.sh
LEAN_NUM_THREADS=1 lake comparator --config comparator.json
LEAN_NUM_THREADS=1 lake check
```

*(Note: `bubblewrap` / `bwrap` must be available on `PATH` or via `COMPARATOR_BWRAP`. Peak RAM is `~6.02 GiB` with sequential shard compilation; ≥ 8 GiB available RAM is sufficient.)*
