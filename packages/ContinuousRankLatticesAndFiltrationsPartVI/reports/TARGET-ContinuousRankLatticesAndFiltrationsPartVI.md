# TARGET-ContinuousRankLatticesAndFiltrationsPartVI — triage report

Verdict: **part-ii**. Name ContinuousRankLatticesAndFiltrationsPartVI, base
ContinuousRankLatticesAndFiltrations. Brief: `packages/ContinuousRankLatticesAndFiltrationsPartVI/target.md`.

## What was read

- The whole filed text (`packages/ContinuousRankLatticesAndFiltrationsPartVI/filed.md`: §§1–8 with
  routes, Needs and Source lines, the status paragraph, General inputs, Notation, Why it matters,
  Known sources, licence).
- ContinuousRankLatticesAndFiltrations on main (README and Suggested.lean, Layers 1–8) and its open
  revision #10754 (diffed against main); Parts II (#7002), III (#7443) and IV (#7652) at their heads
  (`roadmaps show`), Part III Layers 2, 3 and 6 and Part IV Layers 1 and 5 in full.
- Part V: its board brief and report (`packages/ContinuousRankLatticesAndFiltrationsPartV/`) and its
  submitted design README at board PR #50422 (head 29f98ed), whole.
- The board briefs of SlopeLawsAndMaximisers, GaussianFamiliesOfFlags, SwitchActivationAndDetectionPartII
  and the design README of HyperfiniteLengthCategoriesPartIV (its MatroidOptimization §4.7 addition);
  StochasticOrders §4.1 and MatroidOptimization Layer 4 on main; ArakelovDegreesOnArithmeticGaussianGeometriesPartII
  §1.1 at #7271.
- The Tau Ceti files MeasureTheory/Integral/StopLoss.lean, MeasureTheory/VectorMeasure/BoundedVariation/Gaps.lean,
  MeasureTheory/Function/Lp/IntermediateExponent.lean, MeasureTheory/Measure/Stieltjes/Convex.lean and
  MeasureTheory/Integral/IntegratedCDF.lean at the pin.

## Searches

All searches were by mathematical object as well as by name.

- `roadmaps grep -i --fixed` over main and the open roadmap pull requests, one phrase per call:
  - "L¹ filtration", "integrated rank distance", "signed Stieltjes", "trace of a filtration", "upper
    sets of the grid": no match anywhere.
  - "finite-step filtration": only the CRLF family (base, II, IV), LatticeSystemsWithRealScalingAndPlaces,
    ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII and
    ArakelovDegreesOnArithmeticGaussianGeometriesPartII, all citing the base's L² finite-step
    filtrations (§§3.2, 6.4, 8.2); ArakelovDegreesOnArithmeticGaussianGeometriesPartII §1.1 states a
    grid lemma with an error term in a modular lattice with ⊥ (brief C6).
  - "stop-loss", "increasing convex": StochasticOrders (§§4.1, 4.4–4.6), MeansMajorizationAndDiscreteInequalities
    §6.1, RiskMeasures, ExtractionOfGaussianFlags (citing StochasticOrders); all for probability laws.
  - "Choquet integral", "ℝ-filtration", "slice measure": only CRLF IV and the base.
  - "Lovász extension": MatroidOptimization §4.2, CRLF IV §5.3, and comparisons in
    ExtractionOfGaussianFlagsPartII and SamplingFromExpandingNetsPartII that name "the Lovász extension
    along chains of a lattice" added by HyperfiniteLengthCategoriesPartIV; this led to the board
    design of HLC IV (below).
  - "Möbius inversion", "Stieltjes measure", "left Kan extension": unrelated uses (analytic number
    theory, processes, ∞-categories) and the base's survival-function theorem.
  - "bounded modular lattice", "real filtration": ExtractionOfGaussianFlags IV/V (internal cut
    lattices), ObstructionToMixing, LatticeSystemsWithRealScalingAndPlaces Layer 6; other objects.
- Board: `grep` of every package's target.md, filed.md and design for ContinuousRankLatticesAndFiltrationsPartVI
  (only Part V), for "Lovász extension along chains" (HLC IV design, SwitchActivationAndDetection I–II,
  ExtractionOfGaussianFlagsPartII, SamplingFromExpandingNetsPartII), and `gh issue list --search
  '"ContinuousRankLatticesAndFiltrationsPartVI" in:body'` (issues #50375 and #50403 only).
- Name: ContinuousRankLatticesAndFiltrationsPartVI is in no roadmap folder on main, no open roadmap
  pull request, no merge-order entry and no other package; only this job's folder exists.
- Filed consumers: none of the 16 family names checked (FlagsInLatticesWithLength, ArithmeticFlagsAndTheTwoFactorTheorem,
  RealizationAndModificationOfArithmeticLattices, SearchAmongHighGaussianLevels, SimplexTestsAndComparisonLists,
  CommonRestrictionAndArithmeticRealization, LocalValuesEnginesAndTheFullGrid, PurityConditioningAndIntegralRealization,
  PrimeGraphsAndEnergyOfDigitReadings, FiniteCoefficientTransportAndFlagScores, FlagPackingAndSimultaneousCollisions,
  CellCochainsAndColouredContractions, MissingOrdersInTateShafarevichGroups, ContactAndRecoveryOnCharts,
  LiftingAndLocalizationOfTransferMatrices, TensorCompatibleDegreesAndLimitsOfBundles) is on main, in
  an open pull request or on the board.
- Pinned Mathlib and Tau Ceti: a declaration index of both trees (1.56 million lines), every filed
  name looked up and its signature read where it matters; the stop-loss and convex-order facts
  (`StopLoss.lean`); any representation of a convex function through the Stieltjes measure of its
  right derivative (every file mentioning `StieltjesFunction` together with `ConvexOn`, `rightDeriv` or
  `derivWithin`: only an inequality for Stieltjes measures, `ConvexOn.sub_le_setIntegral_deriv_stieltjesMeasureOfMono`,
  and a Bernstein-function file; no representation).
- `roadmaps overlaps` was not run: it answers only for a roadmap on main or in a pull request.

## Findings

### Consolidation (step 0): no merge

| Board job | Objects | Relation |
| --- | --- | --- |
| DESIGN-ContinuousRankLatticesAndFiltrationsPartV (#50403; board PR #50422) | real filtrations of complete lattices, rank measures, reparametrisation, quadrant representation, convolution on ℛ(K) | supplier; its Scope excludes every object of this part and names it as consumer |
| DESIGN-GaussianFamiliesOfFlags (blocked) | L² filtrations, maps of ratio c, supports, products, scores | its 2.3 clause (10) is the L² case of §4(d); a note (C6) |
| DESIGN-SlopeLawsAndMaximisers I–II (blocked) | finite measures on ℝ with stop-loss transforms; maximisers of degree minus slope times rank | neighbours of §5(e) and §3(d), other statements (C4) |
| DESIGN-QuadraticDistanceLattices (blocked) | axiomatic lattices with a squared distance and a "trace" | other objects |
| DESIGN-SwitchActivationAndDetectionPartII (blocked) | tools on flags; tallies along step maps of any lattice through MatroidOptimization §4.7 | shares the supplier §4.7 only |
| DESIGN-PairedComplexesAndTheCapacityDeterminantPartVII, OppositeLengthCategories, PointInsertionForFlags, InterpolationByReferenceFlags | filtration systems tied to stocks; opposite length categories; internal degrees of flags | other objects |

No open target or design plans L¹ filtrations, the trace, degrees at an element, d₁, the two-pair
comparison, or signed Stieltjes measures and cuts of finite-step filtrations.

### Duplicate check (step 1): not a duplicate, with two owned clauses cited

- The family states the L² cases only (brief table). Checked: base Layer 8 opening and §8.1 define
  ID_deg for deg(⊥) = 0 on 𝔉(L); CRLF IV §§5.1(a), (c), (d), 5.2(b) are the L² forms of §1(b)–(e) with
  deg(⊥) = 0; base §8.1(d) is the L² rigidity of §2(d); base §5.2 is the L² bound of §4(a); base §8.1(b)
  is M(1_U, x) = deg_x(U) on 𝔉(L); base §8.2 is superadditivity for finite-step filtrations of a
  continuous rank lattice with deg(⊥) = 0.
- **MatroidOptimization §4.7 (planned).** HyperfiniteLengthCategoriesPartIV's accepted design (board
  PR #45046 merged; merge order 532) writes, in its Exact supplier contracts, a section to be added at
  the end of MatroidOptimization Layer 4 (main has 4.1–4.6): step maps of a lattice with ⊥ and ⊤ (no
  modular law) over a linearly ordered field, their sum as the join of the X(a) ⊓ Y(b) over a + b ≥ t,
  dilations, shifts, Λ_h, and the theorem "superadditive for all step maps exactly when h is
  supermodular". I checked its route: the one-step case (Z + E)(t) = Z(t) ⊔ (b ⊓ Z(t − w)) and
  supermodularity at the pair Z(t), b ⊓ Z(t − w), whose meet is b ⊓ Z(t), need no modular law, and the
  integral of h(b ⊓ Z(t − w)) − h(b ⊓ Z(t)) is w·(h(b) − h(⊥)) = Λ_h(E). So filed §8(c)'s
  superadditivity (and, for modular D, its additivity) follows by applying §4.7 inside the sublattice
  P, with no modular law on L: the design cites it (brief C3, G2). The definitions of §6(a), (b) are
  its step maps and sum at K = ℝ. HLC IV has no package yet, so §4.7 is unwritten; the brief adopts
  the layer-form citation that SwitchActivationAndDetectionPartII's brief uses (its C5).
- **§5(e)'s fact.** StochasticOrders §4.1 (main) and Tau Ceti
  `ConvexOn.integral_le_integral_of_integral_max_sub_zero_le` / `ConvexOn.integrable_of_integral_max_sub_zero_le`
  (StopLoss.lean, probability measures with finite first moment, ordered stop-loss transforms at
  every t, a tangent-line condition on the means) are its probability-law case. The filed form
  (unequal masses, r ≥ 0, φ(0) = 0, values in [0, ∞], and the moment inequality) is stated nowhere;
  the brief records a padding route to it from the Tau Ceti theorems (C4).

### Part II or design (step 2): part-ii

The target continues the base's filtration strand beyond the L² condition and beyond a rank, in the
same direction as Parts IV and V, and the family's numbering already names it Part VI. Base:
ContinuousRankLatticesAndFiltrations (main, order 6), the family's convention (Part V's brief).
Part V, its nearest supplier, is a submitted board design, not yet a roadmap (brief C2).

### Generality (step 3)

The filed statements are general already (arbitrary bounded posets and D in §1, arbitrary bounded
lattices and D in §§6–7). Three general forms are added beside the filed ones:

- G1 (2.4(e)): superadditivity of ID_deg on 𝔉¹(L) for every Lipschitz supermodular deg; filed §3(e)
  is deg = val(· ⊓ U). Route by d₁-density of finite-step filtrations, the Lipschitz bound and
  non-expansion of ∗ (§4(c)), from base §8.2.
- G2 (3.8(d)): filed §8(c)'s additivity and superadditivity in every bounded lattice, by
  MatroidOptimization §4.7 in P.
- G3 (2.5(f)): filed §5(e)'s φ-comparison and moment inequality for real filtrations with finite
  ∫ rd(x_a, y_a) da, using Part V 2.5(b) for I as a moment; only the d-comparison needs L².

### Verification of the filed mathematics

Checked against the routes: §1(b) (the difference Δ_D·([t ≤ c] − [t ≤ 0])), §1(c) (the three cases of
I_F and ∫ Δ_D·([t ≤ a] − [t ≤ 0]) = a·Δ_D for both signs of a), §1(d) ([s ≤ 0] = [s/t ≤ 0]), §1(e)
rigidity (G need not be left-continuous), §2(a) (I_x = ±τ_x), §3(a) integrability (rel(U, x_a) ≤
val(⊤) − val(x_a)), §3(b) (the modular step for u ≤ v, S ≤ T), §3(c) (Lipschitz bound through S ⊓ T),
§3(d) (σ_(x,x_a) is μ_x restricted to [a, ∞); maximality from σ_(x,U) ≤ μ_x), §5(d) (the rational cover
of {s − t > c}; the interpolation with g = g₀ = g₁ = abs(s − t), p₀ = q, p₁ = ∞, θ = 1 − q/p, C = 1 matches
the Tau Ceti signature), §5(e) (g(r) ≥ g(0) − V·r; u^p = ∫_0^∞ p(p − 1)r^(p−2)·max(u − r, 0) dr; the
integral over [0, g(0)/V] gives g(0)^p/V^(p−1)), §7(d), §7(e) (a lattice with a positive valuation is
modular, CRLF III §3.2), §8(c) (P contains ⊤ and ⊥). All hold. One route needs repair: §5(c)'s
one-sided bounds rest on §3(c)'s increment bounds, stated under two-sided bounds; the one-sided forms
hold by the formula in brief C5.

### Library names (step 5)

Every Mathlib and Tau Ceti name the filing cites is at the pin; signatures read where used:

| Filed name | At the pin |
| --- | --- |
| `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`, `MeasureTheory.lintegral_eq_lintegral_meas_le` | Mathlib MeasureTheory/Integral/Layercake.lean |
| `MeasureTheory.lintegral_prod` | Measure/Prod.lean |
| `MeasureTheory.Measure.dense_of_ae` | Measure/OpenPos.lean |
| `Antitone.measurable` | Constructions/BorelSpace/Order.lean (protected) |
| `MeasureTheory.Integrable.mono'`, `MeasureTheory.Integrable.add`, `MeasureTheory.integrable_map_measure` | Function/L1Space/Integrable.lean |
| `MeasureTheory.integral_add`, `MeasureTheory.integral_smul`, `MeasureTheory.integral_mono_ae`, `MeasureTheory.integral_eq_zero_iff_of_nonneg_ae`, `MeasureTheory.integral_map` | Integral/Bochner/Basic.lean and neighbours |
| `MeasureTheory.integral_comp_mul_left_Ioi`, `MeasureTheory.integrableOn_Ioi_comp_mul_left_iff` | Integral/IntegralEqImproper.lean |
| `integral_comp_neg_Iic` | Measure/Lebesgue/Integral.lean |
| `MeasureTheory.VectorMeasure.ext_of_generateFrom` | VectorMeasure/Basic.lean |
| `BoundedLatticeHom`, `IsModularLattice`, `IncidenceAlgebra.moebius_inversion_top` | Order/Hom/BoundedLattice.lean, Order/ModularLattice.lean, Combinatorics/Enumerative/IncidenceAlgebra.lean |
| `CategoryTheory.Functor.pointwiseLeftKanExtensionIsPointwiseLeftKanExtension`, `CategoryTheory.Functor.IsLeftKanExtension` | Functor/KanExtension/Pointwise.lean, Basic.lean |
| `BoundedVariationOn.stieltjesMeasure_Ioc`, `BoundedVariationOn.eq_stieltjesMeasure_of_apply_Ioc` | Tau Ceti MeasureTheory/VectorMeasure/BoundedVariation/Gaps.lean (masses f.rightLim b − f.rightLim a on (a, b]) |
| `MeasureTheory.eLpNorm_le_mul_eLpNorm_rpow_mul_eLpNorm_rpow_of_ae_le` | Tau Ceti MeasureTheory/Function/Lp/IntermediateExponent.lean |

Found and added (not filed): Tau Ceti `ConvexOn.integral_le_integral_of_integral_max_sub_zero_le`,
`ConvexOn.integrable_of_integral_max_sub_zero_le`, `TauCeti.integral_id_le_of_integral_max_sub_zero_le`.
Not found: the representation of an increasing convex φ through the Stieltjes measure of φ′₊ (brief C4).
A homonym: Tau Ceti has a structure HasGap (RepresentationTheory/DiscreteSeries/BlockRule.lean)
unrelated to the collection's HasGap class; the brief names the latter in plain type.

The filing asks no supplier for an addition ("No addition is written"), and none is needed.

### Supplier clauses checked where they stand

| Cited | Where read | States what is used? |
| --- | --- | --- |
| Part V §1(a), (c), (e) | design 1.1(a) left-continuity; 1.1(c) constant test (const_l ≤ x iff x_l = ⊤; x ≤ const_u iff x_(>u) = ⊥); 1.1(e) duality for posets with right limits | yes |
| Part V §2(b), (c) | design 1.2(b) levelwise ⊓, ⊔ under the sequential laws; 1.2(c) 𝔉(L) a sublattice | yes |
| Part V §4(a), (b) | design 1.4(a) admissible maps; 1.4(b) interval maps, x_a ⊓ P a real filtration of [⊥, P] | yes |
| Part V §5(a)–(d) | design 2.5(a) μ_x, ν_(x,y); (b) marginals, rel on [a, ∞) × (−∞, b), slice measures; (c) scaling; (d) open tails | yes |
| Part V §6(c), (d) | design 2.6(c) shifts and dilations of laws; 2.6(d) laws of duals | yes |
| Part V §8, §8(a), (d) | design 3.8(a) agreement with base §7.1 on 𝔉(L); 3.8(d) μ_(x∗y) as sum image | yes |
| Part V §9(a), (c) | design 3.9(a) monotonicity, commutativity; 3.9(c) φ_*x ∗ φ_*y ≤ φ_*(x ∗ y) for meet-compatible φ | yes (applied with u ↦ u ⊓ U onto [⊥, U]) |
| base §§1.1–1.3, 2.2, 3.1–3.4, 4.2–4.4, 5.1–5.3, 7.1, 7.2, 8.1, 8.2 | main | yes; ID_val = m follows from §8.1(b) with x = const_1 and §4.4 |
| CRLF III §§2.1(a), (b), (e), 2.2(a), (f), 3.1, 3.2, 4.1, 6.1(b) | #7443 | yes |
| CRLF IV §§1.1(c), 1.2(b), (c), 5.1, 5.3 | #7652 | yes |

### Sources (step 6)

- OAI26lib at commit a2bbc6f, the same key, commit and licence class (author-page) as Part V's
  manifest. P2/Score/Trace.lean went into the package manifest; the other 35 files the Source lines
  name were fetched at the same commit through the service (cache only). None contains sorry, admit
  or an axiom (declaration lister over all 36 extractions). Locator witnesses (file line = extraction
  line − 4): P2/Score/Defs.lean:68, 72, 77 are the definitions L1, trace, d₁ (OAI26lib Defs extraction
  lines 72, 76, 81); P2/Score/Trace.lean:20-57 runs from trace_const to trace_mono, 59-69 is
  eq_of_le_of_trace, 78-84 trace_layer and L1.integrable_layer, 96-123 trace_interval to
  trace_sup_add_inf, 127-216 the d₁ lemmas; P2/Score/Distance.lean:98-100 d₁_excess, 102-119
  loss_of_excess_le, 124-128 d₁_sq_le, 136-139 pair_aele, 141-152 d₂_sq_le; P2/Score/Pairing.lean:15-22
  the definition deg, 87-99 deg_supermodular, 126-148 deg_own and deg_shift_max, 292-307
  abs_inner_sub_le_d₁; P2/SimpleScoreCore.lean:20-30 the structure of finite-step filtrations on
  [Lattice L] [BoundedOrder L]; LawDefs.lean:37-48 law and pair; P2/SimpleScore/Event.lean works under
  [IsModularLattice L] from its file line 100 on.
- Cor18 (arXiv 1703.08047v2, open repository), read: 2.2.3 (Cor18 lines 229-245),
  2.2.9 (Cor18 line 308), 2.2.10 with Lemma 3 (Cor18 lines 344-375). Same key and DOI as Parts IV and V.
- Nothing is missing; no `needs-references.toml` was written. `sources check` on the manifest: 0
  problems.

### Filed → design ids

| Filed | Design | Layer |
| --- | --- | --- |
| §1(a)–(e) | 1.1(a)–(e) | 1 |
| §2(a)–(d) | 1.2(a)–(d) | 1 |
| §3(a)–(e) | 1.3(a)–(e) | 1 |
| §4(a)–(d), G1 | 2.4(a)–(d), 2.4(e) | 2 |
| §5(a)–(e), G3 | 2.5(a)–(e), 2.5(f) | 2 |
| §6(a)–(f) | 3.6(a)–(f) | 3 |
| §7(a)–(e) | 3.7(a)–(e) | 3 |
| §8(a)–(c), G2 | 3.8(a)–(c), 3.8(d) | 3 |

## Why the verdict

Nothing on main, in an open pull request, on the board or in the libraries owns L¹ filtrations, the
trace, degrees at an element, d₁, the two-pair comparison, or the signed Stieltjes measures and cuts
of finite-step filtrations of a bounded lattice. Two clauses are owned elsewhere and are cited: the
step-map algebra with its superadditivity (MatroidOptimization §4.7, planned by
HyperfiniteLengthCategoriesPartIV) and the probability-law case of §5(e)'s fact (StochasticOrders
§4.1, Tau Ceti StopLoss.lean). The target continues the base's filtration strand after Parts IV and
V, so it is a part-ii of ContinuousRankLatticesAndFiltrations, placed after Part V and after HLC IV
(order 532). No board job plans the same theory, so there is no merge.

## Untrusted text

No instruction was found in the filed text, the issues, the roadmaps, the board files or the
fetched files. Nothing was treated as one.
