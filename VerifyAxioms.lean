/-
SPDX-License-Identifier: Apache-2.0
Copyright (c) 2026 Alexander Stephen Donahue
Author: Alexander Stephen Donahue (Independent Researcher, Spokane, WA, USA)
ORCID: 0009-0006-8168-9648

Strict `#print axioms` audit for every crown theorem in Campaign v61.0.
Every theorem must stay strictly within `[propext, Classical.choice, Quot.sound]`
(zero `sorryAx`, zero `Lean.ofReduceBool`, zero `Lean.trustCompiler`, zero custom axioms).
-/

import CampaignV61

-- Module 1: RatLog
#print axioms CampaignV61.QRat.mkRed_eqv
#print axioms CampaignV61.QRat.le_trans
#print axioms CampaignV61.QRat.lt_trans
#print axioms CampaignV61.QRat.le_iff_scaleInt
#print axioms CampaignV61.QRat.geom_tail_nat_bound

-- Module 2: Behrend4cWorldRecordV61 (Tao 4c NEW WORLD RECORD: C_4c < 2.505331884313!)
#print axioms CampaignV61.Behrend4c.behrend_4c_v61_world_record_conversion
#print axioms CampaignV61.Behrend4c.behrend_4c_v61_parameter_bounds
#print axioms CampaignV61.Behrend4c.qrat_sq_lt_of_pos_lt

-- Module 3: RankinSweepV61 (30 NEW/IMPROVED RANKIN WORLD RECORDS + k=32 < 8.919107 + 32/32 Tier-6 M39!)
#print axioms CampaignV61.RankinSweep.stage5_phi2_delta17_separating_halfspace
#print axioms CampaignV61.RankinSweep.k32_stage2_4_7_m4_certified
#print axioms CampaignV61.RankinSweep.rankin_tier4_tier5_nine_new_records
#print axioms CampaignV61.RankinSweep.rankin_tier6_k44_to_54_new_records
#print axioms CampaignV61.RankinSweep.rankin_tier6_k55_to_64_new_records

-- Module 4: ShannonOddCyclesV61 (C_29 & C_37 NEW WORLD RECORDS + C_33 beat!)
#print axioms CampaignV61.ShannonOddCycles.cyclic_quotient_packing_d8
#print axioms CampaignV61.ShannonOddCycles.packing_of_checkWideRec
#print axioms CampaignV61.ShannonOddCycles.c29_shannon_d8_world_record
#print axioms CampaignV61.ShannonOddCycles.c33_shannon_d8_record
#print axioms CampaignV61.ShannonOddCycles.c37_shannon_d8_world_record

-- Module 5: ExtremalsAndTorsionV61 (2-Torsion Product Law, All-n Dihedral, A4=8, AG(3,7/11), 2D Corners, Erdos #160)
#print axioms CampaignV61.ExtremalsAndTorsion.two_torsion_product_lower_lift
#print axioms CampaignV61.ExtremalsAndTorsion.coset_slice_proper_3ap_free
#print axioms CampaignV61.ExtremalsAndTorsion.coset_total_count_le_mul
#print axioms CampaignV61.ExtremalsAndTorsion.r3_F3_sq_exact_4
#print axioms CampaignV61.ExtremalsAndTorsion.r3_A4_exact_8
#print axioms CampaignV61.ExtremalsAndTorsion.dihedral_proper_3ap_iff
#print axioms CampaignV61.ExtremalsAndTorsion.elliptic_paraboloid_3ap_free
#print axioms CampaignV61.ExtremalsAndTorsion.ag3_7_and_ag3_11_elliptic_caps_anisotropic
#print axioms CampaignV61.ExtremalsAndTorsion.exact_2d_corners_Z3_Z4_Z5
#print axioms CampaignV61.ExtremalsAndTorsion.erdos_160_exact_thresholds_h12_h13_h22

-- Module 6: AdditiveGowersAndOP10to15 (Exact CS/Jensen/Moments, F2 Quadratic U^3, All-Deg fwdDiff, Saturation, Cameron-Erdos, SA Gap, Primorial Lift)
#print axioms CampaignV61.AdditiveGowers.cauchy_schwarz_int
#print axioms CampaignV61.AdditiveGowers.jensen_l2_int
#print axioms CampaignV61.AdditiveGowers.moment_2pow_amplification
#print axioms CampaignV61.AdditiveGowers.f2_quadratic_monomial_second_deriv_invariant
#print axioms CampaignV61.AdditiveGowers.f2_quadratic_monomial_third_deriv_zero
#print axioms CampaignV61.AdditiveGowers.fwdDiff_monomial_exact_factorial
#print axioms CampaignV61.AdditiveGowers.general_k_ap_free_saturation_bound
#print axioms CampaignV61.AdditiveGowers.cameron_erdos_upper_half_sum_free
#print axioms CampaignV61.AdditiveGowers.m27_exact_sa_integrality_gap_Z5
#print axioms CampaignV61.AdditiveGowers.primorial_block_lift_preserves_k_ap_free
#print axioms CampaignV61.AdditiveGowers.m07_m40_rankin_tier_schedule_3_to_64

-- Module 7: SingularitiesS1toS5AndOP21 (S1 Box-Norm, S2 Entropic Ruzsa, S3 PET+Paley, S4 Cube-Flip, OP-16 5 Disproofs)
#print axioms CampaignV61.Singularities.f2_corner_iff_diag_triple
#print axioms CampaignV61.Singularities.box_norm_sq_nonneg
#print axioms CampaignV61.Singularities.entropic_ruzsa_triangle_ineq
#print axioms CampaignV61.Singularities.entropic_ruzsa_nonneg
#print axioms CampaignV61.Singularities.entropic_pfr_doubling_bound
#print axioms CampaignV61.Singularities.torsion_free_vs_f2_sumset_separation
#print axioms CampaignV61.Singularities.pet_degree_drop_exact
#print axioms CampaignV61.Singularities.s3_quadratic_progression_paley_witnesses
#print axioms CampaignV61.Singularities.gowersCorner_flip_step
#print axioms CampaignV61.Singularities.op16_five_naive_shortcut_disproofs
