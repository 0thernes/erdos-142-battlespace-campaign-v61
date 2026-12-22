# Verification Claims & Epistemic Boundaries (`Campaign v61.0`)

**Author:** Alexander Stephen Donahue (Independent Researcher, Spokane, WA, USA)  
**ORCID:** `0009-0006-8168-9648`

This document classifies every mathematical claim in `erdos-142-battlespace-campaign-v61` strictly into its exact verification layer. No claim is overstated beyond what is actually checked.

---

## Layer A: Unconditional Zero-Mathlib Lean 4.36.0 Kernel-Checked Theorems

Every theorem audited in `VerifyAxioms.lean` (49 crown theorems across 7 modules) compiles cleanly under Lean `4.36.0` with `-DautoImplicit=false -DwarningAsError=true`, depends strictly on `[propext, Classical.choice, Quot.sound]` (zero `sorryAx`, zero `Lean.ofReduceBool`, zero `Lean.trustCompiler`, zero custom axioms), and replays cleanly under `lake env leanchecker CampaignV61`:

| ID | Lean Declaration | Exact Scope Verified by Lean Kernel |
| :--- | :--- | :--- |
| **C1** | `CampaignV61.Behrend4c.behrend_4c_v61_world_record_conversion` | Exact `atanh` rational envelope proving `(2.505331884312)² < 8 · log₂(1/μ) < (2.505331884313)²` for `μ = 290259264053/500000000000`, strictly below both `2.505331884336507` (`ZachL111`) and `2.505331884734` (`[Don2026-4c4]`). |
| **C2** | `CampaignV61.RankinSweep.stage5_phi2_delta17_separating_halfspace` | Exact `D = 16` operator `Φ₂(E) Δ¹⁷` annihilates all `n^d` (`0 ≤ d ≤ 16`) and `(-1)^n`, evaluating to `[2, 1, 1] × 6561` on the 3 surviving period-3 masks. |
| **C3** | `CampaignV61.RankinSweep.k32_stage2_4_7_m4_certified` | All `32` shift/sign period-8 families × `64` mod-4 words (`2,048` words) certified by `112` exact 4-point `Δ³`-annihilating duals, proving `ρ₂(32) = 299/560 > 1/2`. |
| **C4** | `CampaignV61.RankinSweep.rankin_tier4_tier5_nine_new_records`, `rankin_tier6_k44_to_54_new_records`, `rankin_tier6_k55_to_64_new_records` | Exact `atanh` upper ceilings for all 30 Rankin lengths `k ∈ {14..21, 32, 44..64}` (including `C_32 < 8.919107`), each strictly below Zachary J. Lewis's published ceiling. |
| **C5** | `CampaignV61.ShannonOddCycles.cyclic_quotient_packing_d8`, `c29_shannon_d8_world_record`, `c33_shannon_d8_record`, `c37_shannon_d8_world_record` | Universal `D = 8` cyclic quotient independent-set theorem + exact `Wide(n, M)` certificates proving `α(C_29^{⊠8}) ≥ 1,794,371,897` (`Θ ≥ 14.346271`), `α(C_33^{⊠8}) ≥ 5,165,871,876` (`Θ ≥ 16.373553`), `α(C_37^{⊠8}) ≥ 12,948,578,349` (`Θ ≥ 18.366557`). |
| **C6** | `CampaignV61.ExtremalsAndTorsion.*` | 2-torsion product lift & coset upper bound (`r_3((ℤ/2ℤ)^m × G) = 2^m r_3(G)` for odd `|G|`), all-`n` dihedral `D_{2n}` 3-AP characterization, exact `r_3(𝔽_3²) = 4`, exact `r_3(A_4) = 8`, universal elliptic paraboloid 3-AP-free theorem (`AG(3,7)` 49-cap, `AG(3,11)` 121-cap), exact 2D corners `c_2(ℤ/3ℤ)=6, c_2(ℤ/4ℤ)=8, c_2(ℤ/5ℤ)=12`, and Erdős #160 `h(12) ≤ 3`, `h(13) > 3`, `h(13) ≤ 4`, `h(22) ≤ 4`. |
| **C7** | `CampaignV61.AdditiveGowers.*` | Universal list Cauchy–Schwarz, Jensen `L²`, `2^m`-moment amplification, `𝔽_2` quadratic `U³` derivative identities, all-degree `Δ_h^d (x^d) = d! h^d`, `k`-AP-free saturation bound, Cameron–Erdős upper-half sum-free theorem, `ℤ/5ℤ` Sherali–Adams integrality gap, primorial block-lift preservation, and Rankin tier schedule `k = 3..64`. |
| **C8** | `CampaignV61.Singularities.*` | `S1` `□²` rectangular box-norm non-negativity, `S2` integer-scaled entropic Ruzsa triangle inequality & doubling reduction, `S3` all-degree PET degree drop & Paley quadratic witnesses (`p = 5, 13, 17`), `S4` all-`s` Gowers cube-flip identity, and `OP-16` five formal disproofs of naive shortcut claims. |

---

## Layer B: Independent Exact Zero-Float Python Oracle (`scripts/verify_v61.py`)

Verified in pure Python `fractions.Fraction` / `int` arithmetic (zero floats):

1. **Behrend `C_{4c}` Full 16,384-Bin DP & 465-Sample Marked Replay (`--upstream-source` / `--upstream-profile`):** Independently verifies all `465` 16-subdivision marked samples (`min ratios 24290e-5, 19620e-5`), all `16,384` exact `Fraction` DP residuals (`min gap = 54993e-18 > 0`), and `6/6` negative tamper rejections against Zachary J. Lewis's pinned baseline (`SOURCE_ID = 84c664...`, `PROFILE_ID = 911e5b...`).
2. **Exact Finite Exhaustive Checks:** Independently verifies `r_3(𝔽_5²) = 6` (exhaustive branch-and-bound) and Erdős #160 **`h(23) = 5`** (`37,775`-node exhaustive symmetry-broken refutation of 4-colorability of `{0..22}`).
3. **Cross-Verification & Tamper Controls:** Re-verifies `Φ₂ Δ¹⁷`, all `2,048` `k = 32` words & `112` duals, all `30` Rankin ceilings, `C_29/C_33/C_37`, and rejects deliberate perturbations on every pillar.

---

## Layer C: Modular Composition & Honest Attribution

- **Behrend `C_{4c}` (`M11`/`M12`):** Our new `RATE = 6144` / 16-subdivision certificate sharpens the tower-interpolation layer built on Zachary J. Lewis's published two-regime torus tower baseline (`ZachL111/erdos-142/two-regime-tower`). The Lean kernel certifies the exact `μ → C_{4c}` conversion and parameter admissibility; the full 16,384-bin DP inequality is verified by our zero-float Python oracle (exact `Fraction` arithmetic), not yet compiled end-to-end inside Mathlib Lean 4 (unlike `[Don2026-4c-lean]` for `M10`).
- **Rankin Higher-`k` Lifts (`M14`/`M39`):** Our `30` new/improved ceilings compose our newly certified sharpened stage densities (`D4_M3` for `k = 14..21`, `S2 4/7 m = 4` for `k = 32`, and `S2`/`S5` lifts for `k = 44..64`) with Zachary J. Lewis's published admissible companion stages and terminal exponents `γ` via modular Proposition 3.

---

## Layer D: Explicitly Open Problems NOT Claimed Solved

Campaign v61.0 does **NOT** claim solutions to:
- **Erdős Problem #142** ($10,000 prize: asymptotic $r_k(N)$ sharp threshold) or **Erdős–Turán Conjecture** ($5,000 prize);
- **Kelley–Meka / Bloom–Sisask** integer $r_3(N)$ upper-bound exponent (`M01`, external leader: Kelley–Meka 2023 / Bloom–Sisask 2023 `β = 1/9`);
- **Green–Tao** integer $r_4(N)$ (`M03`) or **Leng–Sah–Sawhney** $r_k(N)$ (`M04`) asymptotic upper bounds;
- **Rankin exponent breakthrough** below $1/\lceil \log_2 k \rceil$ (`M06`);
- **Asymptotic Erdős #160** (`M29`, external leader: Danil Pokulevskii `PALOMAR-2026-12-18-000083`);
- **Asymptotic `U^3(ℤ/Nℤ)` / `U^s` inverse theorems**, **3D corners Kelley–Meka**, or **torsion-free PFR** (`S1–S5` open asymptotic frontiers).
