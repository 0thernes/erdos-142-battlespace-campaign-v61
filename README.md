# Erdős Problem #142 — Battlespace Campaign v61.0

**Author:** Alexander Stephen Donahue (Independent Researcher, Spokane, WA, USA)  
**ORCID:** [0009-0006-8168-9648](https://orcid.org/0009-0006-8168-9648)  
**Contact:** `0_0@0thernes.art` · [https://0thernes.art](https://0thernes.art) · [https://github.com/0thernes](https://github.com/0thernes)  
**Toolchain:** Pure Zero-Mathlib Lean `4.36.0` (`-DautoImplicit=false -DwarningAsError=true`), Zero-Float Python `3.11+` (`fractions.Fraction`), AMS-LaTeX Monograph  
**License:** Apache-2.0

---

## Executive Summary

Campaign v61.0 is a self-contained, zero-Mathlib Lean 4.36.0 formalization and exact rational certificate suite advancing multiple quantitative frontiers surrounding Erdős Problem #142 (`r_k(N)` lower/upper bounds, Behrend-type `3`-AP-free constructions, higher-`k` Rankin density lifts, odd-cycle Shannon capacity, finite-group extremal 3-AP/corner thresholds, Erdős #160, and additive-combinatorial algebraic identities).

### Headline Verified Breakthroughs

1. **Behrend / Tao Problem 4c New World Record (`M11`, `M12`, `F02`):**
   - Exact 16-subdivision (`255/256` trapezoidal factor, `465` marked simplex samples) and `RATE = 6144` (`16,384` integer height bins, `SCALE = 10^24`, all residuals strictly positive with minimum margin `> 5.499 × 10^-14`) certifies tower-interpolation rate
     $$\mu = \frac{290259264053}{500000000000} = 0.580518528106 > 0.580518528100.$$
   - Pure-kernel `atanh` rational arithmetic (`CampaignV61.Behrend4c.behrend_4c_v61_world_record_conversion`) proves:
     $$C_{4c} = \sqrt{8 \log_2(1/\mu)} \in (2.505331884312699,\, 2.505331884312700) < 2.505331884313,$$
     strictly beating both `[Don2026-4c4]` (`2.505331884734*`, live Tao 4c `#1*`) and `ZachL111/tower-interpolation` (`2.505331884336507`, Dec 17 2026) on the pinned two-regime baseline.

2. **Thirty (30) New/Improved Rankin Constants (`M14`, `M39`, `F05`) — 32/32 Tier-6 Clean Sweep & `C_32 < 8.919107`:**
   - **`k = 32` Breakthrough (`C_32 < 8.919107`, breaking `< 9.00`):** Using `K_disj(2, {2,3,4,5}) = 32` and the `4/7` Stage-2 binary-ternary tree (`L_win = 24`, `k_min = 26 ≤ 32`), pure-kernel verification (`CampaignV61.RankinSweep.k32_stage2_4_7_m4_certified`) across all `32` shift/sign period-8 families and all `32 × 64 = 2,048` mod-4 words via `112` exact 4-point `Δ³`-annihilating duals certifies $\rho_2(32) = 299/560 > 1/2$ (`+6.79%`), slashing $C_{32}$ from `9.098392` (Zachary J. Lewis) and `9.079612` (Campaign v59) to **`8.919107`** (`-0.179285`).
   - **8 Tier-4/5 New Records (`k = 14..21`):** Exact sharpened `D4_M3` lifts strictly beating Zachary J. Lewis (`higher-k-lifts`) on all 8 lengths `k = 14..21`.
   - **21 Tier-6 New Records (`k = 44..64`) + Exact `D = 16` `Φ₂(E) Δ¹⁷` Separating Half-Space Theorem:** Together with Campaign v59 (`k = 33..43`), this completes a **32/32 clean sweep of all Tier-6 lengths `k = 33..64`** (`M39` Outright) and brings 0thernes to **52/60 Rankin lengths `k = 5..64`**.

3. **Two New Odd-Cycle Shannon Capacity World Records (`M31`, `F12`):**
   - Pure-kernel `D = 8` cyclic quotient packing theorem (`CampaignV61.ShannonOddCycles.cyclic_quotient_packing_d8`) + exhaustive `Wide(n, M)` certificates prove:
     - **`Θ(C_29) ≥ 14.346271891395`** (`M = 2537`, `cs = [1, 7, 50, 354]`, size `1,794,371,897`) — **NEW WORLD RECORD** (beating `mustafa-sec` `14.325670` and MathWorld `14.319950`).
     - **`Θ(C_37) ≥ 18.366557429266`** (`M = 6909`, `cs = [1, 9, 83, 747]`, size `12,948,578,349`) — **NEW WORLD RECORD** (beating `mustafa-sec` `18.363232`).
     - **`Θ(C_33) ≥ 16.373553901123`** (`M = 4356`, `cs = [1, 8, 66, 528]`, size `5,165,871,876`) — strictly beating `mustafa-sec` `16.315516`.

4. **Unconditional Finite-Group Extremals, Torsion Laws, Additive/Gowers Engine, Singularities `S1–S4`, and `OP-16` Disproofs:**
   - **Exact 2-Torsion Product Law** (`r_3((ℤ/2ℤ)^m × G) = 2^m r_3(G)` for odd-order abelian `G`), **All-`n` Dihedral Reduction** (`dihedral_proper_3ap_iff`), **`r_3(𝔽_3²) = 4`**, **`r_3(A_4) = 8`**, **Elliptic Paraboloid Affine Cap Theorem** (`AG(3,7)` 49-cap, `AG(3,11)` 121-cap), exact 2D corners **`c_2(ℤ/3ℤ) = 6`, `c_2(ℤ/4ℤ) = 8`, `c_2(ℤ/5ℤ) = 12`**, and exact **Erdős #160** thresholds **`h(12) = 3, h(13) = 4, h(22) = 4`** in Lean + **`h(23) = 5`** (`37,775`-node exhaustive refutation) in the zero-float oracle.
   - **Exact Algebraic & Combinatorial Infrastructure:** Integer Cauchy–Schwarz, Jensen `L²`, `2^m`-moment amplification, `𝔽_2` quadratic `U³` derivative identities, all-degree `fwdDiff_monomial_exact_factorial`, general `k`-AP-free saturation bound, Cameron–Erdős upper-half sum-free theorem, Sherali–Adams integrality gap on `ℤ/5ℤ`, primorial block-lift preservation, `S1` `□²` rectangular box-norm non-negativity, `S2` entropic Ruzsa triangle inequality, `S3` all-degree PET degree drop & Paley quadratic witnesses, `S4` all-`s` Gowers cube-flip identity, and `OP-16` five formal disproofs of naive shortcut claims.

---

## Repository Structure

| Path | Description |
| :--- | :--- |
| `CampaignV61/RatLog.lean` | Zero-Mathlib `QRat`, exact `atanh` `posLnLo`/`posLnHi`/`log2Lo`/`log2Hi`, `geom_tail_nat_bound` |
| `CampaignV61/Behrend4cWorldRecordV61.lean` | Behrend `C_{4c} < 2.505331884313` conversion, parameter bounds, monotone squaring |
| `CampaignV61/RankinSweepV61.lean` | `D=16` `Φ₂Δ¹⁷` separating half-space, `k=32` 2,048-word lift, all 30 Rankin ceilings |
| `CampaignV61/ShannonOddCyclesV61.lean` | Universal `D=8` cyclic quotient packing theorem + `C_29`, `C_33`, `C_37` certificates |
| `CampaignV61/ExtremalsAndTorsionV61.lean` | 2-torsion product law, dihedral reduction, `r_3(𝔽_3²)=4`, `r_3(A_4)=8`, `AG(3,7/11)`, 2D corners, Erdős #160 |
| `CampaignV61/AdditiveGowersAndOP10to15.lean` | Cauchy–Schwarz, Jensen, `2^m` moments, `𝔽_2` quadratic `U³`, `fwdDiff`, saturation, Cameron–Erdős, SA gap, primorial lifts |
| `CampaignV61/SingularitiesS1toS5AndOP21.lean` | `S1` box-norm, `S2` entropic Ruzsa, `S3` PET + Paley, `S4` cube-flip, `OP-16` five formal disproofs |
| `VerifyAxioms.lean` | Strict `#print axioms` audit for all 49 crown theorems |
| `scripts/verify_v61.py` | Independent zero-float Python verification oracle + negative tamper controls |
| `data/behrend_4c_v61_cert.json` | Certified `RATE = 6144` (`16,384`-bin) integer height vector & exact parameters |
| `data/rankin_v61_summary.json` | Complete exact rational data for all 30 Rankin records & `k = 32` 112-dual witness table |
| `paper/main.tex`, `paper/refs.bib` | Publication-grade AMS-LaTeX monograph source |
| `audit_artifacts/` | Verbatim Lean axiom audit, `leanchecker` output, oracle output, and live `sorry` tamper rejection |

---

## Quick Verification

```bash
# 1. Build entire zero-Mathlib Lean 4.36.0 suite (0 warnings, autoImplicit=false)
lake build CampaignV61

# 2. Verify all 49 crown theorems use strictly standard axioms [propext, Classical.choice, Quot.sound]
lake env lean VerifyAxioms.lean

# 3. Independent kernel replay via leanchecker
lake env leanchecker CampaignV61

# 4. Run independent zero-float Python oracle (zero external packages)
python3 -B scripts/verify_v61.py
```

See [REPLICATION.md](REPLICATION.md), [CLAIMS.md](CLAIMS.md), [LIMITATIONS.md](LIMITATIONS.md), and [STATEMENT_FIDELITY.md](STATEMENT_FIDELITY.md) for full verification boundaries, honest open-problem scoping, and optional upstream Behrend baseline replay instructions.
