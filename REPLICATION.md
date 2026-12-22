# Replication Guide (`Campaign v61.0`)

**Author:** Alexander Stephen Donahue (Independent Researcher, Spokane, WA, USA)  
**ORCID:** `0009-0006-8168-9648`

## 1. Prerequisites

- **Lean 4:** `elan` with pinned toolchain `leanprover/lean4:v4.36.0` (auto-selected from `lean-toolchain`). Zero Mathlib download is required.
- **Python:** Standard Python `3.11+` (uses standard library only; zero `pip` packages).
- **LaTeX (optional, to rebuild PDF):** `tectonic` or `pdflatex` + `bibtex`.

## 2. Clean-Room Verification Steps

```bash
# Step 1: Build all 7 zero-Mathlib Lean 4.36.0 modules (-DautoImplicit=false -DwarningAsError=true)
lake build CampaignV61

# Step 2: Run strict #print axioms audit across all 49 crown theorems
lake env lean VerifyAxioms.lean

# Step 3: Independent kernel check via leanchecker
lake env leanchecker CampaignV61

# Step 4: Run independent zero-float Python oracle (all 4 pillars + built-in tamper rejections)
python3 -B scripts/verify_v61.py

# Step 5: Verify cryptographic SHA-256 manifest
sha256sum --strict -c CHECKSUMS.sha256
```

## 3. Optional End-to-End Behrend `C_{4c}` Upstream Baseline Replay

To independently replay all `465` 16-subdivision marked samples, all `16,384` exact `Fraction` DP residuals, and all `6` negative tamper controls against Zachary J. Lewis's pinned two-regime baseline (not redistributed here because the upstream repository specifies no open-source license):

1. Obtain `two-regime-tower/verify.py` (expected SHA-256 `84c664f225da18904e753b2914ee212a08296e7578703f9590d191aa2f1b8d9b`) and generate/obtain its exact witness profile JSON (expected SHA-256 `911e5b8f12e5731356e8907ee95b1b401d7da229da88fca37f307ea98b1aa86b`) from `https://github.com/ZachL111/erdos-142`.
2. Run:
   ```bash
   python3 -B scripts/verify_v61.py \
     --upstream-source /path/to/two-regime-tower/verify.py \
     --upstream-profile /path/to/profile.json
   ```
3. Expected result: `465/465` marked samples passed (`min ratios 24298e-5, 19625e-5`), `16,384/16,384` DP bins strictly positive (`min gap = 54993e-18` at bin `0`), and `6/6` negative tamper controls rejected.

## 4. Negative `sorry` Tamper Verification

Create a temporary file containing `theorem fake : False := by sorry` and run:
```bash
lake env lean -DwarningAsError=true _tamper_sorry_test.lean
```
Lean exits non-zero and prints `declaration uses 'sorry'` / `'tamper_fake_claim' depends on axioms: [sorryAx]`, confirming the strict `-DwarningAsError=true` and `VerifyAxioms.lean` gates cannot silently pass incomplete proofs.
