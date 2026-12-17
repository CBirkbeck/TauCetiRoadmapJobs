<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37233#issuecomment-7806071037 -->
Review (claude) of da60278

Verdict: accepted

**Source independence:** 15 sections and 10 Lean declarations compared with 23 files of 1 source (AAC26, Lean code without prose); no sentence can be shared, and no declaration name is; the structure axioms agree in content and order (see the human reviewers); largest share AAC26, 42 of 42 locator lines (five further sections say "No source"); contents compared with AAC26's folders: independent (CAT0Geometry serves Layers 1, 2 and 12, LatticeSystemsAndDegrees Layers 3 and 4, StepRankIntegrals Layers 4, 5, 8, 9, 11, 12 and 13, FiniteMassSystems Layer 9, BaseGeometryExistence Layer 7, TaggedFunctionalRealization Layer 10, FiltrationHeights Layers 11 and 13; no one-to-one run).

**Research link:** the framework layer of the machine-written Lean development of Alpöge, Anonymous and Claude (2026, readable edition by Sutherland), projects on abc, Roth, the subspace theorem and class groups, and on zeros of L-functions; the README names no refereed result that states or uses these theorems. Rests on the README's References and the manifest.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis and no unowned prerequisite, and `Suggested.lean` elaborates with `sorry` as its only warning. Every Check I recomputed holds, the fifteen sampled sections agree with the source files they cite (one has no source and says so), and all supplier sections and library names resolve. There are three small corrections (locator lines that do not say where a statement goes beyond the source, one inaccurate sentence about the source at 10.1, and two existence theorems the consumers would import that the Lean file does not state) and three format notes, none blocking. Four questions are left for the human reviewers, the main one being the two statements this roadmap shares with ContinuousRankLatticesAndFiltrationsPartII.

No finding.

## C01 — Four locator lines do not say that the statement goes beyond what the cited file proves

A reader who opens the source at the locator finds a weaker statement and cannot tell whether the roadmap's form is intended. The README is careful about this elsewhere (11.3, 11.4, 12.3 and 13.3 each say what the source assumes), so these four stand out.

- 5.2(b)–(d), line 518 and the locator at line 540. The README says none of them needs S ⊆ o^ι, and the Lean statements are for every closed S. The cited file proves all three under S ⊆ o^ι: AAC26 (SRI/MatrixZMod.lean) lines 124, 151 and 166 each carry that hypothesis. I checked the README's route without it: the truncation identity `rel(trunc_φ S, trunc_φ scale_t S) = t·card ι − rel(scale_(φ−t) o^ι, trunc_φ S)` uses only (C3), (C4) and 3.2, and additivity in t uses only 4.4(c), so the general form is sound. In the finite-length system with E = K and S = shift_1(o), which is not inside o, both sides of (b) are t.
- 1.3, line 91: "exactly one" measure. AAC26 (CG/MeasureMassUnivIntegrableData.lean) line 25 gives existence only; uniqueness is the roadmap's, by the last sentence of its route.
- 1.4(e), line 115: the source has `d(F, G) ≤ δ·rank^(1/2)` (AAC26, CG/Isometry.lean, line 64); the support statement and `d² ≤ δ·rd` are the roadmap's.
- 13.3(c), line 1162: the source has h(tS, n) = h(S, n) (AAC26, FH/BoundedDegree.lean, line 160); purity of tS and lr(tS) = lr(S) are the roadmap's.

The smallest change is one clause on each locator line, in the form already used at 11.3: "the source assumes S ⊆ o^ι; the route above does not use it".

## C02 — The sentence at 10.1 that the source's tower lemmas are over any commutative ring is not true of one of the files it lists

10.1 is stated over any commutative ring, its route is only outlined, and the locator line (line 872) justifies the passage from ℤ to R by saying the tower lemmas are over any commutative ring. Of the six files listed, five are (TFR/ComapSubmodule2.lean, TFR/AntitoneLim.lean, TFR/Shift2.lean and LSD/ComapSubmodule.lean declare a general ring; TFR/ShiftPreorder.lean mixes both). But AAC26 (TFR/AntitoneConstImC.lean) line 16 fixes a lattice system over ℤ, and this is the file with the stability of limits of decreasing towers under images (line 120), one of the two steps the README says carry the difficulty.

I read that file for uses of ℤ: it occurs only in the type of the system and of the matrices, and the proofs call the ring-generic interface of the other files. So the README's second claim, that no step uses a property of ℤ, is consistent with what I read, and I do not think 10.1 is wrong. The sentence should say what is the case: "its tower lemmas are over any commutative ring, except those of TFR/AntitoneConstImC.lean, which are stated for ℤ with proofs that use no property of ℤ".

## C03 — The two existence theorems the named consumers would import, 9.1 and 10.1, are statable at the pins but neither stated in the Lean file nor named as headlines

The Downstream consumers section says both planned consumers would use the closed system around a lattice system (10.1) and one of them the reduction to mass 1 (9.1–9.3). The Summary's four headline groups do not include either, and the module docstring says every headline is stated, which is true of the Summary as written. An implementer therefore has no formal target for the one theorem (10.1) whose route the README itself calls hard.

10.1 is statable on the file's own definitions. I appended this to a copy of the file and it elaborates with no further hypothesis; the only thing the prose hides is that the new module and its instances are existentially quantified:

```lean
theorem probe_closedSystem_around (h : IsLatticeSystem D rel o L shift)
    (chain : ∀ (ι : Type) [Finite ι], ∀ A ∈ L ι, ∀ s : ℝ, 0 ≤ s → A ≤ shift ι s A)
    (tails : ∀ (ι : Type) [Finite ι], ∀ A ∈ L ι, Tendsto (fun φ : ℝ =>
      rel ι A (shift ι φ (coordPower o ι)) + rel ι (shift ι (-φ) (coordPower o ι)) A) atTop (𝓝 0)) :
    ∃ (W' : Type v) (_ : AddCommGroup W') (_ : Module R W') D' rel' o' L' shift' C scale
      (e : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')),
      IsClosedSystem D' rel' o' L' shift' C scale ∧ ∀ (ι : Type) [Finite ι],
        Set.BijOn (e ι) (L ι) (L' ι) ∧ e ι (coordPower o ι) = coordPower o' ι ∧
        ∀ A ∈ L ι, ∀ B ∈ L ι, (e ι A ≤ e ι B ↔ A ≤ B) ∧ rel' ι (e ι A) (e ι B) = rel ι A B ∧
          ∀ s : ℝ, e ι (shift ι s A) = shift' ι s (e ι A) := by sorry
```

(the binders of `D' … scale` written out in full). The author would either add 10.1 to the Summary's headlines and state it, or leave both as they are; the first seems better to me since the consumers' use is the reason 10.1 exists.

## N01 — 6.2's route mentions 13.4(a) as a second proof of (a), and 13.4 is not on its needs line

Line 649. It creates no cycle (13.4 needs 1.2–1.4, 3.4, 4.4). Mark it "not needed", or drop the clause.

## N02 — The table "Numbering used by the planned consumers" and two parenthetical remarks cite a numbering of texts that exist nowhere

Lines 1244–1289, and the locator lines of 7.1 (line 686) and 12.4 (line 1080). The consumers are planned roadmaps; a reader cannot open "§9(a)". The author may want to keep the table for the day they are written; the two parentheticals could go.

## N03 — 6.2 cites ContinuousRankLatticesAndFiltrations 1.4(a) for the rank len/len E of total rank 1

Line 641. That section gives val = length, of total rank len V, for a module of finite length, and the normalisation only over a division ring. "Rescaled by 1/len E" would make the sentence exact.

## Verified sound

**Elaboration.** `lake env lean` on `packages/LatticeSystemsWithRealScalingAndPlaces/Suggested.lean` from the content repository: 15 warnings, all "declaration uses `sorry`", no error. 54 declarations: 15 sorried theorems, 39 definitions and structures with real bodies; no `variable`, `include`, `set_option`, `lemma`, `example`, `axiom`, `#eval` or sorried data; no line over 100 characters. The file has no section variables, so no binder can be lost; every hypothesis is in the declaration's own signature, and I compared each signature with its README statement while reading.

**Padding probe.** On a copy, each of the 15 `sorry` was replaced by `first | rfl | (simp; done) | infer_instance | trivial`: none closes. No declaration restates a definition, mirrors a Check or computes a value.

**Headlines.** The Summary's four groups: (1) Hadamard space of L² points and the geodesic as a least upper bound: `IsShiftLattice.exists_metricSpace`, `IsShiftLattice.completeSpace_and_isCATZeroSpace`, `IsShiftLattice.isLUB_range_inf_shift_of_isGeodesicSegment`; (2) lattice and closed systems: `IsLatticeSystem.isShiftLattice`, `IsClosedSystem.rel_scale_eq_mul_scalingRate`, `IsClosedSystem.scalingRate_sup_add_scalingRate_inf`, `IsClosedSystem.scalingRate_eq_add_scalingRate_inf_ker`, `IsClosedSystem.exists_saturation`, `IsClosedSystem.rel_coordPower_map_eq`; (3) filtrations into X and the pairing: `IsClosedSystem.exists_isFiltrationLattice`, `IsClosedSystem.latticeDist_le_filtrationDist`, `exists_tendsto_sqBusemann`, `IsClosedSystem.integral_centred_mul_le_sqBusemann`; (4) finite length: `isClosedSystem_finiteLength`, `isRealisation_unitStep_and_unitBracket`. All stated, none through a stand-in.

**Names.** All 54 Lean names occur in the README in code font, and every backticked name of the README is either declared in the Lean file or found at the pins. Tau Ceti, opened at the pin: `TauCeti.IsCATZeroSpace` and `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (`TauCeti/Topology/MetricSpace/CATZero.lean`); `TauCeti.IsGeodesicSegment` (`TauCeti/Topology/MetricSpace/Length.lean`; the distance identity is required on [0, 1] only, which is what 2.2(b)'s "extended constantly" needs); `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`); `TauCeti.convexAlongGeodesics_dist_sq` (`TauCeti/Analysis/GradientFlow/GeodesicConvex.lean`); `TauCeti.busemann`, `TauCeti.busemannApprox`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann` (`TauCeti/Topology/MetricSpace/Busemann.lean`; `busemann γ x = ⨆ t, (t − dist (γ t) x)`, so positive along the ray as the Conventions say). Mathlib: every cited name found, among them `Submodule.exists_smith_normal_form_of_rank_eq` (`Mathlib/LinearAlgebra/FreeModule/PID.lean`), `padicValInt.mul` (`Mathlib/NumberTheory/Padics/PadicVal/Basic.lean`), `ConvexOn.monotoneOn_rightDeriv` (`Mathlib/Analysis/Convex/Deriv.lean`), `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul` (`Mathlib/MeasureTheory/Integral/Layercake.lean`).

**Restated supplier definitions.** The ten definitions restated from ContinuousRankLatticesAndFiltrations were compared with that roadmap's Lean file at its open head: `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` have identical bodies; `IsStrictCompleteSystem` is its `IsFiniteMassSystem` without the mass field. They live in this roadmap's namespace, so no fully qualified name is declared twice.

**Adversarial table** (sampled sections, headlines, and the sections the corrections touch).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 shift lattice | ℝⁿ; one-direction flow on ℝ²; rank 0 | val(shift_s F) − val F = ns; = s; = 0; base ≤ shift_s base in each | holds | none |
| 1.2 L² points | one-direction flow, point (a, b) | integrands max(a−r,0)+max(b,0) and max(−a−r,0)+max(−b,0): integrable iff b = 0 | Check true | none |
| 1.2 rank 0 | any shift lattice of rank 0 | o ≤ shift_r o with equal val gives shift_r o = o; integrands constant, so 0 | only L² point is o | none |
| 1.3 measure | F = G; G, shift_s F | ρ_FF(r) = rank·max(−r, 0), μ = rank·δ_0; μ = rank·δ_s, first moment s·rank | formulas agree | C01 (uniqueness) |
| 1.4 distance | rank 1, F = shift_(−φ) o, G = shift_φ o | μ = δ_(−2φ); d² = 4φ²; rd = 2φ; δ·rd = 4φ² | (c), (d), (e) hold, (e) sharp | C01 |
| 1.5(a) | ℝⁿ per coordinate | (max(f,g)−h)² + (min(f,g)−h)² = (f−h)² + (g−h)² | equality | none |
| 1.5(b) | swap on ℝ²; (a,b) ↦ (a+1, b−1) | (1,0) ↦ (0,1), not L²; (0,0) ↦ (1,−1), not L² | both hypotheses needed | none |
| 2.1, 2.2 geodesic lub | ℝⁿ; two lines of K² | sup_s min(F+τs, G−(1−τ)s) = (1−τ)F+τG; join of shifted meets is ⊤ on (−∞, 1/2], so const_(1/2) | agrees | none |
| 2.1(b) not flat | three lines of K², τ = 1/2 | left 1/4, right 1/2 + 1/2 − 1/4 = 3/4 | strict, consistent | none |
| 3.1–3.2 log index | K-filtrations, ι = 2, A, B with lines ℓ ≠ ℓ′ on (0,1] | ind A = ind B = 1, ind(A∩B) = 0, ind(A+B) = 2 | modular; rank card ι = 2 | none |
| 3.1 (L6) | W = 0, ι one point; ι empty | 0 = 1 excluded; card 0 gives 0 = 0 | consistent | none |
| 3.4 space X | shift_s(o) | ind = s, d(shift_s o, o) = abs(s); ind 1-Lipschitz since rank = 1 | holds | none |
| 4.1 (C5) | lines ℓ ≠ ℓ′ on (−∞, 0] | rel(trunc_φ S, trunc_φ S′) = φ ↑ ∞ = rel(S, S′) | holds | none |
| 4.2 scalar condition | "multiplicity of 4" | v(2) = 0, v(4) = 1: scale_1 o = 4o = 2(2o) = o against ind = −1 | excluded by additivity | none |
| 4.3 truncation | A = shift_1(o) | o-part K on (−∞, max(1, −φ)]: equals A iff φ ≥ −1 | Check true | none |
| 5.1 monotone families | scale_t(o); o² ∩ scale_(−t)(ℓ on (−∞,−1]) | bound 0; ℓ on (−∞, min(t−1, 0)], bound ℓ on (−∞, 0] | holds | none |
| 5.2 rate | S = K² on (−∞,−1], ℓ on (−1,0]; S = shift_1(o) ⊄ o | N_S(φ) = φ, then 2φ−1; rate 2; rel(S, scale_(1/2) S) = 1; rank–nullity 2 = 1 + 1; outside o: rate 1 = card ι | holds, also outside o^ι | C01 |
| 5.3 purity | same S | N_S(2) = 3 ≠ 2·N_S(1) = 2 | not pure, as stated | none |
| 5.4 saturation | same S; ℓ on (−∞,−1] | sat = o², lr 2 = rate; sat = ℓ on (−∞,0], lr 1 = rate | holds | none |
| 6.1(b) scalar conditions | E = K^N; E = ℤ/4; v(q) > 0 | qE = E iff char 0; 2 not bijective; q·o = scale_v o forces E = 0 | iff holds both ways | none |
| 6.1 Lean model | axioms of `IsClosedSystem` on the stated data | levels of [V] recover V; shift is a preimage under translation; s⁻¹(0) = 0 since ts = 1 makes s injective; (C6) by V_ω = Vⁿ_ω for n > −ω | each axiom holds | none |
| 6.2 space X | E = K² , 1_(ℓ₁), 1_(ℓ₂) | ρ(r) = (1−r)/2 on [0,1]; d² = 2·(1/4 + 1/4) = 1; ind = 1/2 | holds | N03 |
| 7.2 determinant | diag(2,3) at 2; [[1,1],[1,−1]]; v = 0 on E = ℚ; empty ι | 1 + 0 = v₂(6); v₂(−2) = 1, v₃ = 0; 0; det = 1, v(1) = 0 | holds, not vacuous (trivial v) | none |
| 8.1 actions | automorphism of E; shift_1 | fixes o^ι, preserves length; moves o | holds; shifts excluded | none |
| 9.2 reduction map | E = K²: ℓ on (−∞,0]; ℓ on (−∞,−1/2] | lr = 1/2; lr = 1/4; trunc_1(gS) = g·trunc_1 S + scale_1 o^κ | holds | none |
| 9.3 coefficients | E = ℚ over ℤ; E = ℤ/4 | 2 bijective on o/scale_1 o; neither killed by a prime nor 2 bijective | holds | none |
| 10.1 | lattice system of 6.1 | e = identity; chain and tails transported by e | necessary conditions hold | C02, C03 |
| 11.2, 11.4 | const_c; 1_ℓ; non-exact realisation through ℓ₀ | n = shift_c(o), ind c; n = K², ℓ on (0,1], ind 1/2; d(n, n′) = 0 < 1 | holds; inequality can be strict | none |
| 12.1 squared limit | ℝ, γ(t) = ct; c = 0; tripod | f_t(n) = cn − n²/(2t) → cn; −d²/(2t) → 0; ±distance to O | (a)–(d) hold; (c) an equality on ℝ | none |
| 12.3(c) Reshetnyak | x₁ = n′, x₂ = n, x₃ = γt, x₄ = γ′t | library inequality gives exactly the bound 2·d(n,n′)·d(γt, γ′t) | route sound | none |
| 12.3(d) pairing | E = K², y = 1_ℓ, z = 1_(ℓ′) | M(y°, z°) = (1/4 + 1/4 − 1)/2 = −1/4 for ℓ′ ≠ ℓ, 1/4 for ℓ′ = ℓ | holds with equality | none |
| 12.4 equivariance | σ = g = shift_c | ind ev(shift_c y) = 0 ≠ c = ind shift_c(ev y) | centring hypothesis needed | none |
| 13.1 bracket | S = r(ℓ), n = ev(1_(ℓ′)), φ = 1/2 | 1/4 − 0 = 1/4 if ℓ′ = ℓ; 1/4 − 1/2 = −1/4 if not | holds | none |
| 13.3 | three lines; S = o², t a projection; diagonal | left 0 or −1/2 ≤ right 0; 2·ind n ≤ ind n + ind n; h(t·o, shift_c o) = c, not 2c | hold | C01 |
| 13.4(d) | x = scale_φ o, x′ = scale_(−φ) o | d² = 4φ², rel + rel = 2φ | 2φ sharp; source's 4φ weaker | none |
| 13.5 | y = 1_ℓ, n = ev(1_(ℓ′)) | b_y(n) = ±1/4 = h(r(ℓ), n) | both sides agree | none |

**Supplier citations.** ContinuousRankLatticesAndFiltrations is an open pull request that adds a new roadmap and is earlier in the merge order; it was read at its head. CATZeroSpaces was read on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ContinuousRankLatticesAndFiltrations 1.1 | yes | yes | real-valued lattice (i)–(iv), no bounds assumed |
| 1.2 | ContinuousRankLatticesAndFiltrations 1.1 | yes | yes | rel ≥ 0, rel = 0 iff ≤ |
| 1.2 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | (a) triangle, monotonicity of rel |
| 1.4 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | (b) val 1-Lipschitz for rd |
| 1.4 | ContinuousRankLatticesAndFiltrations 5.3 | yes | yes | metric of filtrations; cited for its route |
| 2.1 | ContinuousRankLatticesAndFiltrations 1.1 | yes | yes | |
| 2.1 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | |
| 2.1 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (b) directed sets with bounded val |
| 2.2 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | (c) joint continuity |
| 2.2 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (c) rd complete |
| 2.2 | CATZeroSpaces 1.1 | yes | yes | (ii) ⇒ (i) on a complete space |
| 2.3 | CATZeroSpaces 3.1 | yes | yes | geodesically convex sets |
| 2.4 | ContinuousRankLatticesAndFiltrations 1.1 | yes | yes | |
| 2.4 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | |
| 2.4 | ContinuousRankLatticesAndFiltrations 3.1 | yes | yes | conditions (1)–(6), same numbering |
| 2.4 | ContinuousRankLatticesAndFiltrations 4.2 | yes | yes | rank measure |
| 2.4 | ContinuousRankLatticesAndFiltrations 4.3 | yes | yes | first moment m |
| 2.4 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | I(x, y, r) and d |
| 3.1 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | submodule systems |
| 3.1 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | A ⊕ B, U^ι |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | complete and strict defined apart from finite mass |
| 3.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axioms (i)–(iv), triangle |
| 3.3 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | products and powers |
| 3.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | contractions |
| 4.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 4.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel(A + C, B + C) = rel(A, B + C) |
| 4.5 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | |
| 5.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | strictness, triangle |
| 5.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel(A + E, E) = rel(A, E) |
| 5.4 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | (c) |
| 5.4 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (b), and the route of (d) |
| 6.1 | ContinuousRankLatticesAndFiltrations 1.4(a) | yes | yes | finite length |
| 6.1 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | |
| 6.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 6.2 | ContinuousRankLatticesAndFiltrations 1.4 | yes | yes | up to the factor 1/len E (N03) |
| 6.2 | ContinuousRankLatticesAndFiltrations 3.1 | yes | yes | |
| 6.2 | ContinuousRankLatticesAndFiltrations 4.3 | yes | yes | |
| 6.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | |
| 7.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel(tA, tB) ≤ rel(A, B) |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | finite-mass system |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank(W^ι) = card ι · mass |
| 9.1 | ContinuousRankLatticesAndFiltrations 12.3 | yes | yes | sub-quotient of a strict complete system, finite mass not assumed; image and preimage formulas as used |
| 9.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes | actions |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes | rank-preserving actions |
| 10.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 10.1 | ContinuousRankLatticesAndFiltrations 11.6 | yes | yes | completion to a strict complete system |
| 11.2 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (b), (d) |
| 11.2 | ContinuousRankLatticesAndFiltrations 3.1 | yes | yes | |
| 11.2 | ContinuousRankLatticesAndFiltrations 4.3 | yes | yes | m(y) |
| 11.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | (c) second moment finite |
| 11.2 | ContinuousRankLatticesAndFiltrations 10.3 | yes | yes | Sub(ι) of a finite-mass system is a continuous rank lattice |
| 11.2 | ContinuousRankLatticesAndFiltrations 12.3 | yes | yes | one-coordinate lattice is the interval [B, A] |
| 11.4 | ContinuousRankLatticesAndFiltrations 3.2 | yes | yes | const_c, finite-step |
| 11.4 | ContinuousRankLatticesAndFiltrations 4.3 | yes | yes | |
| 11.4 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | |
| 11.4 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | (a) density |
| 12.2 | CATZeroSpaces 3.1 | yes | yes | |
| 12.2 | ContinuousRankLatticesAndFiltrations 3.3 | yes | yes | dilation t·x, 0·x = const_0 |
| 12.2 | ContinuousRankLatticesAndFiltrations 4.4 | yes | yes | ν of (a·x, b·x) |
| 12.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | (b) |
| 12.2 | ContinuousRankLatticesAndFiltrations 7.2 | yes | yes | (d) centring at total rank 1 |
| 12.3 | ContinuousRankLatticesAndFiltrations 4.3 | yes | yes | (b) |
| 12.3 | ContinuousRankLatticesAndFiltrations 4.4 | yes | yes | |
| 12.3 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | (c) d² = M + M − 2M |
| 12.4 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | |

No section relies on something named only in prose. No gap, no "must provide" line, and `additions.json` is empty, which is right: nothing is asked of a supplier.

**Supplier order.** The dependency check printed `depcheck: 39 roadmaps, 144 edges, 0 problem(s)`: no UPWARD and no CYCLE line. The roadmap stands right after ContinuousRankLatticesAndFiltrations in the merge order; CATZeroSpaces is on main. ContinuousRankLatticesAndFiltrationsPartII, ClassicalArithmeticCompletion (3.3 and 3.40 exist on main, both Smith decompositions) and the roadmaps under "Boundaries with neighbours" are named as non-suppliers only.

**Duplication audit.** Searched by object in the pinned Mathlib and Tau Ceti (shift lattice, lattice system, closed system, real-valued lattice, submodule system, squared Busemann limit): nothing. Tau Ceti has the Busemann function of an isometric ray only, as the README says. In the roadmaps on main and at the open heads, the only hit for these objects is ContinuousRankLatticesAndFiltrations' Scope, which assigns "shift lattices, lattice systems with a real shift, closed systems over ℤ and places" to this roadmap by name. The overlap with ContinuousRankLatticesAndFiltrationsPartII (a package on the board, neither on main nor an open pull request, later in the merge order) is described accurately in "Boundaries with neighbours": I read that roadmap's 3.1 and 7.2(a) in its design text and they are the statements of 12.1 and of 2.2 with 2.4 here. It is put to the human reviewers below.

Overlap check: read ContinuousRankLatticesAndFiltrations, CATZeroSpaces, ContinuousRankLatticesAndFiltrationsPartII (design text); nothing shared with the first two (the first hands this roadmap its objects, the second leaves the boundary at infinity out of scope); with the third, squared Busemann limits and the Hadamard property of L² filtrations are stated in both, owner undecided, this roadmap being the earlier in the merge order.

**Sources: the seeded sample.** AAC26 is a Lean development without prose; each sampled section was set beside the declarations of the files it cites.

- 1.3: CG/MeasureMassUnivIntegrableData.lean lines 19–25, 38 (mass rank, integrable, mean val F − val G, both max formulas); CG/AddBound.lean lines 28, 62, 82. Matches, existence only (C01).
- 1.4: CG/L2Point.lean line 27; CG/Isometry.lean lines 34, 50, 52, 64; CG/AddBound.lean line 96 (the 1/s, 1/t form of the triangle inequality); CG/MeasureMassUnivIntegrableData.lean lines 65, 81. Matches.
- 1.5: CG/SubmoduleEqTop.lean lines 45, 52, 62; CG/L2Point.lean line 84 and CG/Isometry.lean line 68 (maps preserving ⊓, val, shifts and base). Matches, same hypotheses.
- 3.4: LSD/LatticeSystem.lean lines 134–147. Matches.
- 4.3: LSD/SIdentity2.lean lines 77, 83, 88, 93; LSD/SMembership.lean lines 114, 117. Matches.
- 5.1: SRI/RangeGtRel.lean lines 172, 178 (decreasing over ℝ; increasing over [0, ∞) with a closed upper bound). Matches.
- 5.2: SRI/MatrixZMod.lean lines 96, 124, 139, 151, 166. Matches under S ⊆ o^ι (C01).
- 5.3: SRI/DirectSumSubmodules.lean lines 39, 43, 46, 49, 52, 60, 76; SRI/MatrixZMod.lean line 179. Matches.
- 6.2: no source, as the README says; checked by computation (table).
- 8.1: SRI/ClosedSubmoduleSystemAction.lean lines 23–36, 45–64. Matches; integer matrices there, as the README says.
- 9.2: SRI/DepSubalgebraEndDegreeDepData.lean lines 84, 87. Matches.
- 9.3: SRI/DepSubalgebraEndDegreeDepData.lean lines 77, 79; FMS/Lift.lean lines 183, 193. Matches.
- 12.1: CG/HstTendstoCoeAtTop.lean lines 18, 80, 103, 128, 135. Matches; the link to the Tau Ceti Busemann function is the roadmap's.
- 12.4: SRI/GeometryPlace.lean lines 160–162. Matches, hypothesis for hypothesis.
- 13.3: FH/BoundedDegree.lean lines 124, 142, 160. Matches (C01 for (c)).

Headline locators outside the sample, also opened: CG/IsLUBLeDist.lean line 81 (least upper bound and comparison inequality for τ ∈ [0, 1]); CG/IntegralIdentityIdentity.lean lines 21, 27, 37, 51; LSD/ClosedSubmoduleSystem.lean lines 19–37 (the axioms (C1)–(C7), over ℤ as the README says); TFR/SubEqApp.lean line 21 (10.1 over ℤ); GBE/RelEqPadicValInt.lean line 69 (7.2 at a prime, by induction); SRI/GeometryPlace.lean lines 112 and 148 (13.5, 12.3(d)). The manifest records the one cited work.

**Downstream use.** The README names no published goal; I took the statements its Downstream consumers section says the planned consumers would import, and the Summary's last headline.

Downstream use: closed system around a lattice system (10.1), 5 clauses: lattice system over R → 3.1, `IsLatticeSystem`; chain → 3.1; tails → 3.1; closed system → 4.1, `IsClosedSystem`; order isomorphisms preserving rel, o^ι, shifts and the operations → 10.1. Statable (C03), not stated.

Downstream use: reduction to mass 1 under the trivial scalar condition (9.1–9.3), 5 clauses: closed system → 4.1; trivial scalar condition → 4.2, `IsScalarCondition` with v = 0; finite-mass system of mass 1 → ContinuousRankLatticesAndFiltrations 10.1, 12.3; embeddings e with the image and the operation formulas → 9.1; coefficients ℚ → 9.3(b), which needs 7.1. All provided.

Downstream use: the pairing dominates the mixed moment (12.3(d)), 6 clauses: closed system → 4.1; continuous rank lattice of total rank 1 → ContinuousRankLatticesAndFiltrations 1.1; realisation → 11.1, `IsRealisation`; L² filtrations and centring → ContinuousRankLatticesAndFiltrations 3.1, 7.2(d); the ray n(ξ·y°) and its squared Busemann limit → 11.2, 12.1, 12.2(d); M(y°, z°) → ContinuousRankLatticesAndFiltrations 4.3. Stated as `IsClosedSystem.integral_centred_mul_le_sqBusemann`; the centred and dilated filtrations are written as `fun a => y (a / t + ∫ p, p.1 ∂ν)`, which is (t·y°)_a.

**Completeness and form.** Every layer ends with Examples and Dependencies; every target has hypotheses and either a locator or the words "No source"; mathematics is in Unicode with no TeX delimiters; no machine path, pull-request number or date in the README or the Lean file. The layer order is forced: 3.2 needs 1.1, 3.4 needs 2.2, 4.1 needs 3.1, Layer 5 needs 4.1–4.4, 9.3 needs 7.1, 9.4 needs 8.1, 11.1 needs 5.3, 12.2 needs 11.4, 13.5 needs 12.3; Layers 6, 7, 8 and 10 are leaves placed after what they need.

Source independence: 15 sections and 10 Lean declarations compared with 23 files of 1 source (AAC26, Lean code without prose); no sentence can be shared, and no declaration name is; the structure axioms agree in content and order (see the human reviewers); largest share AAC26, 42 of 42 locator lines (five further sections say "No source"); contents compared with AAC26's folders: independent (CAT0Geometry serves Layers 1, 2 and 12, LatticeSystemsAndDegrees Layers 3 and 4, StepRankIntegrals Layers 4, 5, 8, 9, 11, 12 and 13, FiniteMassSystems Layer 9, BaseGeometryExistence Layer 7, TaggedFunctionalRealization Layer 10, FiltrationHeights Layers 11 and 13; no one-to-one run).

Research link: the framework layer of the machine-written Lean development of Alpöge, Anonymous and Claude (2026, readable edition by Sutherland), projects on abc, Roth, the subspace theorem and class groups, and on zeros of L-functions; the README names no refereed result that states or uses these theorems. Rests on the README's References and the manifest.

## Not verifiable

- ContinuousRankLatticesAndFiltrationsPartII as a package: only its design text is in the checkout I had. Its 3.1 and 7.2(a) were read there.
- The outlined routes of 2.1(b), 10.1, 13.3(a), (b) and 13.5: their statements were matched to the source's theorems (10.1 over ℤ only, see C02), but the grid estimate, the tower construction and the local identity were not recomputed.
- Whether any closed system satisfies the scalar condition at a prime: the roadmap has no model and says so at the head of Layer 7. 7.1, 7.2 and 9.3(b) are not vacuous (the trivial condition holds for E = ℚ); 9.3(a) and 9.4 over F_P are conditional.
- The search for library near-matches by statement could not be completed by the search services; the object search in the pinned sources above replaces it.

Automatic checks set aside as false positives: the twelve theorem names reported as found in neither pinned library (for example `IsClosedSystem.exists_saturation`) are this roadmap's own and are declared in `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- **Ownership.** ContinuousRankLatticesAndFiltrationsPartII (board package, later in the merge order) states squared Busemann limits (its 3.1) and that L² filtrations form a Hadamard space (its 7.2(a)); here 12.1, and 2.2 with 2.4. The README says so (line 1306). One should cite the other.
- **Ownership.** 12.1 is a statement about any CAT(0) metric space, kept here because CATZeroSpaces (on main) leaves the boundary at infinity out of scope (README line 1293). Whether it belongs there as an added section is yours to decide.
- **Scope.** The only source, AAC26, is a machine-written, unrefereed Lean development (`sources.toml`). I found no refereed text stating the headline theorems; the named consumers are planned roadmaps that exist nowhere (README line 1238).
- **Licence.** `sources.toml` records AAC26 as "author-page" for a raw GitHub URL of one file (Apache-2.0 per its note); the other 41 files were read from the same repository and commit.
- **Licence.** `IsLatticeSystem` and `IsClosedSystem` have the axioms of AAC26's `LatticeSystem` (LSD/LatticeSystem.lean, lines 19–44) and `ClosedSubmoduleSystem` (LSD/ClosedSubmoduleSystem.lean, lines 19–37) in the same order, with other carriers and declaration names; several field names are close.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "da602782da00feb3fbb0715400d28afe9a5b6ced", "job": "REV-PKG-LatticeSystemsWithRealScalingAndPlaces", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
