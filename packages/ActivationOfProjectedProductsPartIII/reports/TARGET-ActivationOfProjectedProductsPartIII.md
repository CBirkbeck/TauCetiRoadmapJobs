# Report: TARGET-ActivationOfProjectedProductsPartIII

**Verdict: `part-ii`.** Name ActivationOfProjectedProductsPartIII; Base ActivationOfProjectedProducts; Owner none. No merge, no duplicate, and no references request.

## What I read

- The whole filed text (packages/ActivationOfProjectedProductsPartIII/filed.md, board issue #41537).
- The full issue texts of the sibling targets #41530 (Part I), #41536 (Part II), #41538 (Part IV) and #41539 (Part V), read from the board repository. I needed:
  - Part II's §14(d) and §5 (its "pivot");
  - every citation of "Part III" in Parts I, II, IV and V.
- The triage files of the suppliers on the board:
  - packages/PressureLawsAndTaggedPacketsPartII/target.md, G1 (ids) and G5 (assets; §10(a) at every `v : K → ℂ_p`, written because of this part);
  - packages/PressureLawsAndTaggedPacketsPartIII/target.md (G1, windows of its §2(a));
  - packages/ArithmeticTensorProductFormulaPartX/target.md (the family's format).
- ArithmeticTensorProductFormulaPartII's README, on the board and at the head b5ce270 of #7877 (Layers 3, 5 and 6; ids identical in both).
- PressureLawsAndTaggedPackets' README at #7656 (1.1, 1.2, 2.1).
- On main: PadicFunctionalAnalysis 1.3, CompactOperators 1.1 and 4.4, SubspaceTheorem 9.2, QueueingNetworksAndReversibility Layer 3 and its Scope, StochasticOrders 2.1–2.3, GroebnerGeometry 1.8–1.9.
- ArithmeticTensorProductFormulaPartIII's additions (additions.json; descent-of-max-norm-distances.md), and PadicFunctionalAnalysis at the head 28e3d98 of #7833, where 1.5 is that addition.

## Consolidation and duplication searches

- **Board.** I searched every filed.md, target.md and README.md under packages/ for "route determinant", "hydro engine", "Hydro", "last passage", "Burke", "stationary sweep", "weighted max-norm", "multinomial loss", "Legendre", "folding tilt", "register", "leading term", "tail domination" and "Wishart".
  - The specific objects occur only in this filing.
  - "Hydro" also occurs in fluid-mechanics dictionaries, and "register" and "leading term" in unrelated senses: Boolean registers, Gröbner leading terms, PressureLawsAndTaggedPacketsPartXI's registers.
  - Part II's §5 pivot is a pivot on stations and booths, not §3's pivot steps.
- **Main and open heads.** `roadmaps grep` for "last.passage", "Burke", "corner growth", "geometric last", "weak composition", "stars and bars", "leading (term|monomial)…weight", "weighted homogeneous", "Legendre's formula", "multinomial", "Wishart", "hydro", "route determinant", "Lindström" and "Gessel" gave:
  - last passage only in KPZUniversalityClassDictionary 3.2 (Brownian, definitions);
  - Burke only as Burke's theorem in QueueingModels and QueueingNetworksAndReversibility, and Burke–Rosenblatt in LumpabilityAndKemenyConstant;
  - weight-initial forms in GroebnerGeometry 1.9 (C7);
  - no route determinant, no geometric corner growth, no hydro engine;
  - "Wishart" only in passing in unrelated roadmaps.
- **Libraries.** Pinned Mathlib has `MonomialOrder.degree_mul` (RingTheory/MvPolynomial/MonomialOrder.lean:529, as filed), `Finsupp.weight`, `Sym.card_sym_eq_choose`, `Finset.sum_pow_eq_sum_piAntidiag`, `Nat.Prime.sub_one_mul_multiplicity_factorial`, `ProbabilityTheory.geometricMeasure`, `hasSum_coe_mul_geometric_of_norm_lt_one`, `hasSum_choose_mul_geometric_of_norm_lt_one`, `IsCompact.exists_isMinOn` and `tendsto_integral_of_dominated_convergence`, all checked by grep. Pinned Tau Ceti has no last passage, no weighted determinant bound and no weight-initial forms beyond Mathlib's.
- **Overlaps** (`roadmaps overlaps`).
  - No open pull request changes QueueingNetworksAndReversibility or CompactOperators.
  - Only #7833 changes PadicFunctionalAnalysis, adding 1.5.
  - So the next free ids are PadicFunctionalAnalysis 1.6, CompactOperators 1.8 (Layer 1 is 1.1–1.7 on main) and QueueingNetworksAndReversibility 3.5 (Layer 3 is 3.1–3.4).

Why no merge: the only board items that touch these objects are suppliers (PressureLawsAndTaggedPackets II and III, ArithmeticTensorProductFormulaPartII) or the consumer, Part IV. Why `part-ii`: the target is a filed part of the family and continues it.

## Library check (OAI26lib, commit 25d68c0, the repository head on 2026-12-22)

I fetched 32 modules through the sources service: the key Burn/Hot.lean in the package manifest, and 31 others into scratch manifests. The extraction line is the file line + 4.

**Locators.** Every filed `File.lean:L` in these files names the declaration filed:
- Lead: Weight 13, Lead 18, lower 26, coeff_match 29, mon 36, mul 39, prod 58.
- Register: Parts 18, card 38, Reg 55, pure 62, copy 65, mult 71, expo 76.
- Twist: grade 23, range_expo 38, mon 46, Tilt 87, act 104, act_act 121, coeff_guard 141, entry 184, act_mon 186, square 199, ones 217, expands 246.
- Pivot: Bound 22, optimum 58, Spin 100, Leads 112, Step 124, exists_step 130, Step.det 147, Step.reverse 157, det_bound 204, Step.total 228, Step.min 247, Step.truncate 254, Stable 300, fixed 308, two 348.
- Rotate: sep 21, rotor 73, rotor_lead 86, rotate 111.
- Loss: eventually_loss 91.
- VAL/Valuation: av_natCast_of_not_dvd 28, av_natCast 48, defect 62, defect_nonneg 64, defect_div 73, defect_le 85.
- Burke/Route: Route 18, marks 29, Packs 33, bonus 40, win 57, bonus_mono 61, bonus_unit 76.
- Burke/Flag: priority 20, weight 25, quad 36, path 67, mat 72, lead 144.
- Burke/Coupon: Fuel 12, linear 57, coupon 149.
- Burke/Turn: Stable 19, turn 36, stable_turn 45.
- Burke/Strip: Strip 16, stable 45, level 106, rain 125, drain 139, last_top 153, last_base 157.
- Burke/Paint: Colors 17, route 90, win_count 102, tally 138, earned 158.
- Burke/Sky: Wet 17, Sky 29, rates 43, funding 74, deficit 93, mean_fee 107, storm 148.
- Burke/Storm: Patch 15, win 27, first 36, last 48, colors 75, gather 99.
- Burke/Income: Fleet.patch 16, win_mean 27, win_est 38, income 105, Wet.survey 114.
- Burke/Survey: add_count 19, pow_card 50, geom_le 64, survey 88.
- Burke/Draw: kernel 16, dominate 66.
- Gas/Vapor: Gas 18, out 37, scene 48, steam 54, lead 104.
- Gas/Yield: baseline 26, Round 36, round 48, slope 65, boost 78, gross 115, gross_lower 120, yield_est 148.
- Gas/Flash: reg 72, flash 78.
- Gas/Winder: splice 85.
- Burn/Cage: Cage 20, nonempty 27, book 64, cut 78, zero 88, bill 115.
- Burn/Hydro: emit 18, ignite 33, flash 40, Hydro 47.
- Burn/Hot: gross_lower 27, hydro 78.
- Burn/Vent: vent 25.
- Burn/Board: board_est 88.
- RC/Aero/Chipped: engine 24.
- RC/Aero/Asset: Asset 71, coin 221.
- RC/Virtual/Names: Row 28.
- AX/Shape (Part II): Wet 38.

The filed "BK/Badge.lean … (priority :126)" names a file I did not fetch. Flag.lean's `priority` at line 20 is defined from Badge's cx and cy.

**No sorry or axiom.** None of the 32 files contains `sorry` or an `axiom` declaration.

**Direction.** The imports of these files reach only:
- Mathlib;
- this part's own folders (Apex root files, Burke, Gas, Burn);
- AX/Shape.lean (Part II §14(d));
- RankCircuits: Cash, Bose, QPrice, Aero, Chip, Config, Virtual. These are the territory of PressureLawsAndTaggedPackets II/III and ArithmeticTensorProductFormulaPartII.

No module imports Part IV's folders (Weave, Bank, Chorus, Prism, Radar) or Part V's (Relay). So the supply runs Part II → Part III → Part IV, with no cycle.

**G2.** Aero/Inner.lean defines an inner datum as a ring map, an absolute value, a charge and a mode (OAI26lib line 27 of that extraction: `mode : Mode σ v true k`). The two constructors are cold (over ℂ, charge 0) and fin (over `Cp p`, the norm, positive charge). Hot.lean's theorem `hydro` (extraction line 82) assumes `[CharZero L]` and `d.Nominal`. So "every nominal datum" and "every fin(v)" are the same statement, for every field K. Neither needs a number field.

**C3, C5, C6** come from the Locators of ArithmeticTensorProductFormulaPartII 5.2 (Slice.lean, sector_le_of_hist) and from PressureLawsAndTaggedPacketsPartII's G5.

## Routes checked by hand

I checked these filed routes:
- **§3.**
  - Existence of steps: A1 with weights e^(−p_j). The leading set is affine and contains column i of B.
  - det A·det C = 1: AC is unitriangular in the order wt.
  - The reverse bound: induction on the support, at the index of least weight.
  - Σq = Σp, both ways: A2 with a_j = e^(p_j), b_i = e^(−q_i), and det C = det B.
  - The lower bound, from the columns of B.
  - Truncation, through a step from max(p, t).
- **§3(c).** On the compact set U, with E(x) = Σ_j f_x(x_j) and f_x(t) = Σ_i max(x_i, t):
  - f_m ≤ (f_r + f_q)/2 ≤ f_r, strictly at t = m_k;
  - E(m) < Σ_j f_r(m_j) = Σ_i f_m(r_i) ≤ E(r).
- **§3(d).** The unit vectors lead at o for s, so r_o ≥ r_i. Column o of the fixed step is column o of B_t, so r_j ≥ r_o − e.
- **§5(a).** In the induction step, ε⌊j/p⌋ + 2/ε + 1 ≤ εj + 2/ε when j > 2/ε.
- **§5(b).** The defect identity v_p(D!/Π m_i!) = Σ defect(m_i) − defect(D) and the choice of δ and t.
- **§8(a).** Mean a; E(n+1)(n+2) = 2(a+1)², so E(n − a)² = a(a+1).
- **A3(i).** x + z and y + z are preserved, the new minimum is z, so the map is an involution.
- **§10(a).** ρ(C)ρ(b) = Cb/((C+1)(b+1)) = ρ(D), and ρ(C)ρ(U) = C/(1 + C + q) = a/(a+1).
- **§10(b).**
  - 1 + C + b ≤ (1 + 2q)(a + b) from qa ≥ 1.
  - (1+q)c₀ − (1−q)d₀ ≤ lC·2q(2+q)/(1+2q) = 2qla·(1+q)(2+q)/(1+2q) ≤ 8qla, since (1+q)(2+q) ≤ 2(1+2q) for 0 < q < 1, so the factor is at most 2 ≤ 4.
  - C + 1 ≤ 2a from (1 − q)a ≥ 9.
  - The bracket is at most 14qla, hence the bound 20q·l·n·a.
- **§11(a).** E N² = V + M² ≤ M(2M + 1).
- **§11(b).** The scalar case: (8qA(y) + 1)/(A(y) + 1) ≤ 9q. The matrix case: the storm condition at (ta, tb, q).
- **§12(b).** (d+1)/(d+1+#I) ≤ (d − j)/(#I + d − j − 1) for j < k.
- **A2.** Leibniz plus the ultrametric inequality. ‖±1‖ = 1 handles signs, and ‖1‖ = 1 the empty matrix.
- **A1.** The elimination map x ↦ x − (x_k/d_k)d keeps the affine subspace and lowers its dimension, and the norm does not rise. On F-points the same map ends at a K-point.
- **§15(b).** Λ{‖k‖ > ε} = √(2π)·E‖g‖/ε from Λ's definition in PressureLawsAndTaggedPackets 1.2.

I did not re-derive §§6, 7(a) (the β = 2(l² + 1) comparison) or 9 line by line. Their routes are written in full in the filing, and the design re-checks them.

## Manuscript (OAI26TSF)

Fetched at commit 25d68c0: the same file (sha256) and key as in TorsorPointsAndPairingIncrementsForTateShafarevichClasses. Printed pages equal page positions (the running head of OAI26TSF line 10133 reads 204). Locators:

| Statement | Page | OAI26TSF line |
| --- | --- | --- |
| Proposition 8.43 | 203 | 10117 |
| Definition 8.44 | 204 | 10134 |
| Theorem 8.45, with its rules | 204 | 10139 |
| The Wishart estimate | 204 | 10160 |
| Proof of 8.43 and 8.45 begins | 205 | 10190 |
| 8.6.2 | 207 | 10306 |
| Definition 8.46 | 207 | 10312 |
| Definition 8.47 | 208 | 10338 |
| Definitions 8.48, 8.49 | 209 | 10385, 10415 |
| Definition 8.50 | 210 | 10431 |
| 8.6.3, Definitions 8.51 and 8.52 | 213 | 10610, 10622, 10631 |
| Definition 8.53 | 215 | 10695 |

The titles match the filing. The theorem's cost and the Wishart lower bound h(lJA − E tr((XX* − Y*Y)₊)), with the scalar case hM(1 − M/B), agree with differences (1), (6) and (7) of §17.

## Sources and requests

- packages/ActivationOfProjectedProductsPartIII/sources.toml records OAI26TSF and OAI26lib, both `author-page`, certified, Apache-2.0. `sources check` reports 0 problems.
- No needs-references.toml was written. Every text is legally readable and no book or paper is needed.

## Suspicious text

None. The filed text and the issues read contain no instruction addressed to an agent.

## Open points for the design and for maintainers

- **R1.** ActivationOfProjectedProductsPartII, PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII have no README ids and no merge-order position yet. The design waits for them.
- **R2.** A1–A3 may need the own-section fallback at the package stage, as ResolutionInPositiveCharacteristicPartIV's triage (G6) chose.
- **R6.** A3's fit with QueueingNetworksAndReversibility's Scope, which excludes Lindley's recursion.
