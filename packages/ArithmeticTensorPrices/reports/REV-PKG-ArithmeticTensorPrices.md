<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36756#issuecomment-7790884782 -->
Review (claude) of 5745547

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (ATG, ACT, the one fetched file of OAI26lib), one shared run of 11 words (C04), none longer; largest share OAI26lib, 23 of 64 source mentions, all as context and with only one of its files readable; among the sources that locate statements, ACT 18 and ATG 16 of 64; contents compared with ATG (contents page, p. 5): Layers 1–2 touch §16, Layer 3 §2, Layer 4 §5, in a different order and with Layers 5–12 outside it: independent. Layers 8–12 all draw on the single section A1 of ACT: independent.

**Research link:** The definitions of Layers 8–12 and the two-error rank bound are those of the 2026 preprints "Arithmetic tensor geometry" and "Adelic comparison for tensors and Hodge filtrations" (OpenAI), which the README names as unrefereed and does not rest on; Layer 1 extends Banaszczyk's transference (1993) to non-discrete subgroups. Rests on the README's sources and on ATG and ACT as read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false, vacuous or unowned statement, every supplier citation and every cited library declaration resolves, and `Suggested.lean` elaborates with `sorry` as its only warning and states all seven headline statements. I recomputed the routes and Checks of all twelve layers by hand and read ATG and ACT at every locator of the sample. There are five small corrections (one library theorem described in a form it does not have, a prose claim in 11.2 stronger than the predicate it is filed under, and three slips in two locator sentences) and two format notes, none blocking.

No findings.

## C01 — The density criterion cited in 1.1 is stated in the library for linear functionals, not for the inner dual group

In 1.1 (line 40) the text says that "Γ is dense exactly when Γ* = 0" *is* Tau Ceti `AddSubgroup.dense_iff_forall_dual_eq_zero`, and 1.2 (line 59) calls its own limit case the "if" half of that theorem. An implementer who opens the declaration finds something else: in `TauCeti/Algebra/Module/ZLattice/DenseSubgroup.lean` it reads `Dense (H : Set E) ↔ ∀ f : Dual ℝ E, (∀ h ∈ H, ∃ k : ℤ, f h = k) → f = 0`, for an `AddSubgroup` of a finite-dimensional normed space, with no inner product and no `ZLattice.dual`. The two agree through the Riesz identification of `E` with its dual and the passage from an additive subgroup to a ℤ-submodule, which is a short step but a step.

The smallest change is to say so: "which, through the identification of E with its dual, is Tau Ceti `AddSubgroup.dense_iff_forall_dual_eq_zero`, stated there for linear functionals". No statement changes.

## C02 — 11.2 says decompositions exist for only finitely many n, but the predicate of 11.1 and the Lean statement record only that some power has none

The archimedean obstruction of 11.1 (line 746) is the negation of "for every n ≥ 0 a decomposition exists", so it holds as soon as one power fails; `HasArchObstruction` is written the same way (`¬ ∀ k, …`). The route of 11.2(b), step 3, proves more: both inequalities "fail for large n", and the sentence after the statement (line 765) records it, "decompositions as in 11.1 exist for only finitely many n". That stronger clause is the natural partner of the height inequality, whose hypothesis is "for infinitely many n", but it is a sentence of prose attached to no target, and `IsLocalPrice.hasArchObstruction_ofMatrix` does not state it. A consumer who needs "no decomposition for all large n" (the Downstream paragraph says Part II uses these predicates "at their natural rates") cannot cite it.

I checked that the weak form is not trivially true at n = 1: for M = ((5, 2), (2, 1)) the smallest singular value is 3 − 2√2 ≈ 0.172, so over ℚ with g = 1, α = 2 and γ small a rational rank-one Z with ‖M − Z‖ ≤ 2^(−2) and H(Z) = 0 ≤ 1 − γ exists (0.172 < 0.25 leaves room to make Z rational); the predicate holds there only because larger powers fail. So the two readings differ on instances, though every stated result is true under both. Would the author either state in 11.1 that the predicate is the "some power" form and make "for all large n" a named clause of 11.2, or define the predicate with "for all large n" (which the route proves as it stands)? Either is a one-sentence change.

## C03 — The page range in the locator of 1.5 stops before the pages where the trace is taken

The locator of mesh separation (1.5, line 114) reads "the trace argument of ATG Section 16 (pp. 75–79)". Section 16 of ATG runs from p. 75 to p. 85 (its contents page), and the trace itself is taken in the proof of Theorem 16.4 on pp. 80–81 (ATG lines 4044–4067: the multiplier is chosen, the entrywise trace lands in 2^q·ℤ, and the archimedean estimate follows). Pages 75–79 hold the announcement of the method (p. 75), the certificates of 16.1 and the covering lemma of 16.2. A reader sent to pp. 75–79 finds the plan, not the argument. Cite "ATG Section 16.3, proof of Theorem 16.4 (pp. 80–81), announced on p. 75".

## C04 — The same locator sentence shares a run of eleven words with ATG

In 1.5 (line 114) the clause "a field trace of a scalar multiple of a tensor power is taken" has eleven consecutive words in common with ATG p. 75 (ATG line 3749). It is one clause and below a dozen words, so I do not raise it as copied text, but it is the only place among the fourteen passages I compared where the roadmap's wording is the source's. Say it in the roadmap's own terms, for instance "where a tensor power is multiplied by an element of the field and traced down to ℚ".

## C05 — ATG Section 16.2 does not state the independence of the field that 2.2 attributes to it

The locator of 2.2 (line 159) says that ATG Section 16.2 (p. 78) "uses this independence when the field varies". At that place (ATG lines 3924–3940) the source says that its number field may vary with a parameter and fixes the weights d_v; it neither states nor proves that the weighted sums are unchanged under a field extension. The statement of 2.2 does not depend on ATG (its route is SubspaceTheorem 0.2 and `RingHom.absoluteHeight2_comp`, both of which I opened), so nothing is unsupported; the attribution is what is off. Write "ATG Section 16.2 (p. 78) lets the field vary and fixes the weights d_v accordingly".

## N01 — The docstring of `sum_div_add_arch_ge_of_isSample` does not mention the real witnesses `p` and `h`

The statement carries reals `p v` and `h` with `P v … = p v` and `H … = h`, which is how the values in `WithBot ℝ` are read as real numbers. One sentence in the docstring saying so would let a reader match the signature to 12.2.

## N02 — The definitions of 3.1 stand under the Layer 4 section comment of `Suggested.lean`

`IsPClose`, `IsDyadic` and `IsDyadicOfHeight` are README 3.1 but follow `/-! ## Layer 4 … -/`. Their docstrings say "README 3.1", so nothing is lost; moving the section comment below them would put them in README order.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ArithmeticTensorPrices/Suggested.lean`, run from the content repository: eleven warnings, all "declaration uses `sorry`" (lines 71, 87, 104, 153, 249, 272, 325, 336, 364, 372, 384), no error. No `set_option`, no sorried data, no `lemma`, no machine path; imports are individual Mathlib and Tau Ceti modules.

**One-tactic probe, all eleven sorried theorems.** On a copy with each `sorry` replaced by `first | rfl | (simp; done) | infer_instance | trivial | (intros; simp_all; done) | omega`, all eleven fail. None is padding. The 21 definitions have real bodies; `flatRank`, `pad` and `IsNonzero` agree term for term with those of AsymptoticSpectra and SpectralPointsOfPlacedTensors in their own namespaces, and none is in Tau Ceti at the pin (I searched `TauCeti/LinearAlgebra/CoordTensor/` and the whole library for flattening ranks, soft maxima on `WithBot`, block families of tensors and P-closeness: nothing).

**Signatures.** I compared the elaborated type of each of the 32 declarations with its README statement. The five declarations that lose a section binder (`pad`, `ofMatrix`: `[Field K]`; `cutWidth`: `[DecidableEq X]`; `archNorm`, `HasArchObstruction`: `[NumberField K]`) do not use it: none is a hypothesis of a statement. Generality agrees everywhere; the one translation, `normAbs = |·|_v^(n_v)`, I checked at `TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean` (`normAbs v x = normalizedAbsValue v x ^ (1/[K:ℚ])`), and the norm of `v.adicCompletion K` at Mathlib's `NumberField.FinitePlace.norm_def` (N𝔭^(−ord), so `|·|_v^(n_v·[K:ℚ])` as the docstring says).

**Headline theorems (7 of 7 stated).** Transference → `exists_mem_norm_sub_le_of_forall_dual`; ranks under two errors → `le_rank_of_add_add_eq_one`; adelic covering → `exists_mem_closedBalls`; modularity → `flatRank_le_of_dyadicLE`; forced values → `IsLocalPrice.apply_ofMatrix`; product-formula bounds → `sum_div_add_arch_ge_of_isSample`, `IsLocalPrice.hasArchObstruction_ofMatrix`, `IsLocalPrice.heightInequality_ofMatrix`; cut prices → `isLocalPrice_cutPrice`, `exists_isSample_cutPrice`, `exists_isSample_cutPrice_self`. Every backticked name the README gives as its own is declared (the three names in the `IsLocalPrice` namespace included).

**Library declarations opened at the pins (file and declaration; all exist).** Tau Ceti: `ZLattice.dual`, `ZLattice.mem_dual_of_mem_orthogonal_span`, `ZLattice.dual_map_orthogonalProjectionOnto`, `ZLattice.dual_comap_subtype_of_le` (`Algebra/Module/ZLattice/Dual.lean`); `ZLattice.covolume_dual` (`…/Covolume.lean`, for a discrete full lattice); `AddSubgroup.dense_iff_forall_dual_eq_zero` (`…/DenseSubgroup.lean`, see C01); `Place`, `normalizedAbsValue`, `normAbs`, `finprod_normAbs_eq_one` (`NumberTheory/NumberField/Global/Places/Basic.lean`); `finprod_normalizedAbsValue_inl_algebraMap`, `…_inr_algebraMap` (`…/Places/Extension.lean`); `absoluteHeight2`, `absoluteHeight2_eq`, `one_le_absoluteHeight2_of_ne_zero`, `RingHom.absoluteHeight2_comp` (`NumberTheory/Height/Arakelov/Absolute.lean`; `height2` in `…/Arakelov/Basic.lean` has the Euclidean factor to the power `mult w/(2[K:ℚ])` and the max factor to `1/[K:ℚ]`, which is h₂ of 2.1); `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`; `Matrix.exists_smith_normal_form_of_preValuationRing` (`∃ L Q s, IsUnit L.det ∧ IsUnit Q.det ∧ (i ≤ j → s i ∣ s j) ∧ L * A * Q = diagonal s`, as 10.1 says); `Matrix.prod_dvd_det_submatrix_of_mul_mul_eq_diagonal`, `Matrix.dvd_prod_of_mul_mul_eq_diagonal` and the two additive-valuation forms (`LinearAlgebra/Matrix/InvariantFactor.lean`); `ValuationSubring.exists_eq_mul_diagonal_mul` (no ordering of `d`, as 10.1 says); `TauCeti.PreValuationRing.exists_forall_dvd`; `AbsoluteValue.valuationSubring` (carrier `{x | w x ≤ 1}`), `…_eq_top_iff`, `mem_maximalIdeal_valuationSubring_iff`; `Matrix.norm_det_eq_prod_singularValues`, `Matrix.isLeast_rankApproximation_l2`, `Matrix.norm_det_le_prod_norm_toLp`, `Matrix.abs_det_le_prod_sum_abs`, `Matrix.abv_det_le_prod_of_le`; `TauCeti.softMaximum` (`log (expPartition β x) / β`), `sup'_le_softMaximum` (β > 0), `softMaximum_le_sup'_add_log_card_div` (β ≠ 0), `Finset.log_sum_exp_eq_add_log_sum_exp_sub`; `CoordTensor`, `restrictLE`, `tensorRank`, `Matrix.kroneckerPi`. Mathlib: `exists_ne_zero_mem_ideal_lt` (strict box, as 2.3 uses it), `minkowskiBound`, `convexBodyLT_volume` (= `convexBodyLTFactor · ∏ f w ^ mult w`), `volume_fundamentalDomain_latticeBasis`, the Blichfeldt and Minkowski theorems of `MeasureTheory/Group/GeometryOfNumbers.lean`, `OrthonormalBasis.measurePreserving_repr`, `NumberField.integralBasis`, `Module.Basis.traceDual`, `Module.Basis.traceDual_repr_apply`, `Submodule.traceDual`, `FractionalIdeal.dual`, `FractionalIdeal.dual_eq_mul_inv`, `differentIdeal`, `coeIdeal_differentIdeal`, `Algebra.norm_eq_prod_embeddings`, `Ideal.absNorm_mem`, `Matrix.det_kronecker`, `Matrix.detRowAlternating`, `AlternatingMap.map_add_univ`, `LinearMap.singularValues`, `npowRec`, `AbsoluteValue.trivial`, `IsNonarchimedean`, `GaussianInt`.

**Cross-roadmap citations (resolved at main, and at the open head for SpectralPointsOfPlacedTensors).**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | SpectralPointsOfPlacedTensors Conventions "Units", 1.1–1.4, 4.1, 5.1, 6.1, 8.1 | yes | yes | base 2; `pad`; the number-valued "width" of 6.1 is as described |
| Conventions, 2.1 | DiophantineApproximationAndTranscendence 2.5 | yes | yes | the `normAbs` adapter and `absoluteHeight2` are in its API |
| 1.2, Scope | GeometryOfNumbersAndQuadraticArithmetic 4.4 | yes | yes | background only |
| 2.1 | GlobalNumberFields Layer 0 | yes (Completed) | yes | normalised absolute values, product formula |
| 2.2 | SubspaceTheorem 0.1, 0.2 | yes | yes | `LiesOver`; the local extension formula is in 0.2 |
| 2.3 | GlobalFields 3.3 | yes | yes | comparison only: constant C_K unspecified there |
| 2.5 | GlobalNumberFields Layer 6 | yes | yes | `denseRange_algebraMap` |
| 2.5 | GeometryOfNumbersAndQuadraticArithmetic 4.4.2, 4.4.14 | yes | yes | `1/2 ≤ μ(L)·λ₁(L*) ≤ n`, full lattice, n ≥ 1 |
| 3.4 | SpectralPointsOfPlacedTensors 1.2; AsymptoticSpectra 3.2 | yes | yes | flattening ranks of labels and of products of wires |
| 4.1 | SpectralPointsOfPlacedTensors 1.4; AsymptoticSpectra 3.1 | yes | yes | 1.4(c), nonempty party type |
| 4.2 | SpectralPointsOfPlacedTensors 4.1; AsymptoticSpectra 3.1, 3.2 | yes | yes | the Check of 4.1 (sum constant 1); Lemma G of 3.1 |
| 5.1 | SpectralPointsOfPlacedTensors 9.1 | yes | yes | X_w for w ≥ 1, square terms, 2^w terms with entries 0, ±1 |
| 6.1 | SpectralPointsOfPlacedTensors 6.1, 6.2 (R3) | yes | yes | |
| 7.1 | SpectralPointsOfPlacedTensors 6.1, 6.2 (R1, R3; R4 in the Check) | yes | yes | |
| 7.2 | SpectralPointsOfPlacedTensors 6.4 (R10) | yes | yes | UP = d(a, b)·log₂ rank |
| 8.2, 8.3 | SpectralPointsOfPlacedTensors 1.3 | yes | yes | |
| 8.4 | AsymptoticSpectra 3.2 | yes | yes | |
| 8.5 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | written W there, V₁ here; segment = length, triangle = half perimeter |
| 9.2 | SpectralPointsOfPlacedTensors 1.2, 1.4(b) | yes | yes | |
| 9.3 | SpectralPointsOfPlacedTensors 4.1, 4.2, 5.1, 8.1, 9.2; AsymptoticSpectra 3.1 | yes | yes | price system conditions (i), (ii) and the value 0 at zero tensors |
| 12.1 | SpectralPointsOfPlacedTensors 1.1 | yes | yes | |

Dependency check: `depcheck: 38 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line. SpectralPointsOfPlacedTensors is an open pull request adding a new folder and stands directly before this roadmap in the merge order; the six other suppliers are on main. No gap, no "must provide", no supplier addition (`additions.json` is empty, and none is needed).

**Sources, the seeded sample (15 targets).** Read at the locator: 2.1 (ATG §16.2, p. 78, display (16.4), weights d_v: as described); 2.2 (same place: see C05); 3.4 (ATG Theorem 2.1, p. 6: base 2, the same hypotheses and bound; the roadmap's p ≥ 2 form is its own); 4.2 (ATG Lemma 5.2, p. 12, last clause, proof pp. 12–13; Definition 5.1 on p. 12 has the heights O(n) and the 2^(εn) direct copies as 4.1 says); 8.5, 9.2, 10.2 (ACT Theorem A.1 (1)–(2), p. 6; paragraph before it, p. 6; paragraph after it, p. 7, with diag(1, p^m) and log(1 + p^(−mλ))); 11.1 (ACT Lemma A.6, p. 12); 12.1, 12.2 (ACT Theorem A.1 (3), p. 6). Also read outside the sample: ATG p. 19 (the example after Theorem 6.1) for 3.5, ATG Lemma 16.3 with its proof (pp. 78–79) for 2.5, ACT §A1 (pp. 5–6) for 8.1–8.4, and the one fetched file of OAI26lib, which has the four structures the manifest names. 1.1, 3.1, 5.2, 5.3, 7.3 cite no published source and give their routes in full; I checked those routes (table below). No locator was flagged as unverified by the author.

**Adversarial pass.** Values computed on each side.

| statement | instances tried | values | result |
|---|---|---|---|
| 1.1 dual groups | ℤ+√2ℤ; ℤ×{0}; ℤ(1,1)+ℤ(1,−1) | Γ* = 0; ℤ×ℝ; (1/2)Γ with ⟨(1/2,1/2),(1,1)⟩ = 1 | Checks true; primitive-vector clause: d ≥ 2 gives w/d ∈ Γ* |
| 1.2 transference (headline) | n = 1: Γ = ℤ, x = 1/2, H < 1; Γ = ℤ, x = 1/8, H ∈ [1, 2); Γ = 0, |x| ≤ 1/(8H); Γ dense | 1/2 ≤ 1/H; 1/8 ≤ 1/H; 1/(8H) ≤ 1/H; closure | holds. Route: n³ + 1/(64(n+1)), n³ + (n+1)², n³ + 1/(16(n+1)) all ≤ (n+1)³; cube volume (2h/√(n+1))^(n+1) = 2^(n+1)·(h/√(n+1))^(n+1) against 2^(n+1)·covol(Γ*) ≤ (h/√(n+1))^(n+1): Minkowski's closed form; threshold 1/2 fails at Γ = ℤ, x = 1/2, H = 4 |
| 1.5 mesh separation | I = {1,2}, S = ℂ×0, T = ℂ², Y = (0,1), Q = 3, H = 8, B = 1, D = 17 | mesh (ℤ/17)×3ℤ at sup-distance 1 > 1/2; dual 17ℤ×(1/3)ℤ; y·Y = 1/3; g = f = (0,1); |σ(f·x)| ≤ 2·24·1 = 48 < 51 = QD | holds |
| 2.1 weights, arch, h₂ | 1+i in ℚ(i); (1,1), (2,2), (1/2) over ℚ | −1/2 + 1/2 = 0; h₂ = 1/2, 3/2 − 1 = 1/2; arch = −1 | holds; integrality needed for arch ≥ 0 |
| 2.2 independence | x = 5 and x = 2, ℚ ⊂ ℚ(i) | 2·(1/2)·(−log₂ 5) = −log₂ 5; 1·(−1) = −1 | holds |
| 2.3 small scalars | ℚ: (R₂, R_∞) = (−3, 3) and (−5/2, 5/2) | a = ±8 on the boundary; no multiple of 8 in [−5.66, 5.66] | closed box and value group both needed; volume count gives (2/π)^(r₂)·|d|^(1/2) < 2^([K:ℚ]Σ n_v R_v) |
| 2.5 adelic covering (headline) | ℚ; ℚ(i) with ρ_v = 0 at finite v | threshold 0, interval of half-length m; λ₁(L*) ≥ √2·2^(1/2)·2^ρ·4^(−1/2) = 2^ρ, exact; threshold log₂(2·2) = 2 gives μ ≤ 2/4 | holds; Lean radii: log₂(∏R_v·∏R_w^(m_w)) = r·Σ n_v ρ_v |
| 3.1 P-closeness | 1.5·2^(−P), P ≥ 1; P = 0; 2^P + 2^(−P) | 2^P − 1.5·2^(−P) > 2^(−P) iff 4^P > 2.5; 1.5 = 1 + 0.5 is 0-close; g = 1, e = 2^(−P) | Checks true; sum law: |e + e′| ≤ 2^(−(P−1)) |
| 3.3(a) ranks (headline) | p = 2, N = 2, q = b = 1, E = ((0,1/2),(0,0)); E = 0, b = 0; N = 0 | (2 − 0.7213)/2 = 0.639 ≤ 1 = rank Z; N ≤ N; 0 ≤ 0 | holds; composite p allowed (only p^k·ℤ is used) |
| 3.4 flattenings of labels | E₁₂(2)⊗E₂₃(2); single wire | ranks 2, 4, 2; reduces to 3.3(b) | holds; one of the aa′ blocks carries ≤ ε²N of ‖E‖_F² ≤ ε²aa′N |
| 3.5 sharpness | p = 2, m = 2, N = 8, q = 40 | ‖E‖_F² = 4·2^(−80), bound = 4.0000 = rank | holds |
| 4.2 modularity (headline) | I_N against ⟨1⟩; X = (2), (1/2), (3) against Y = 0 | rank-one approximants need height cn(N^n − 1); 2^n, 2^(−n), 3^n are not (cn)-close to 0 for c = 2, 2, 1 | holds; route: c > max(e, log₂ r), (c − log₂ r)(N/k′ − 1) ≤ C″ against N/k → ∞ |
| 5.2 doubled load | (w, A) = (1, 1); w = 1, 2 in (b) | tables ≤ 2³, e = −3, height 3; widths (2,1) load 3 with 2 pinned bits; widths (2,2), cut 12\|34 rank ≤ 2^(2·2) = 16 | holds |
| 5.3 resolutions, slack | all c_l = 1; s = 1; exponent count | e_l = 0, M = Aw, q′ = 1; 4 sub-terms; ⌊w/2D⌋ + 2⌊w/4D⌋ ≤ ⌊w/D⌋ | holds; table bound 2^(C₀w)·2^(C₀w)·2^((A+C₀)w) |
| 6.2, 7.3 trimming and table criterion | three rows of 2^(−P−1); trivial table | total 1.5·2^(−P) not P-close to 0 at b = 0; criterion iff δ ≤ 0 | holds; kept words cost ≤ kc + α(p+η)k\|H\| + βpk\|H\| |
| 7.2 no discount | one binary wire, p = 2, δ = 1/2, η = 1/4; p = 0; N_𝒱 = 1 | rank ≤ N·2^(−k\|H\|/4), ‖E‖ ≤ 2^(−k\|H\|); empty sum is a discount; r′ = 0 gives 1 ≤ ‖E‖ < 1 | holds |
| 8.1 soft maximum | (0,0) at w = 1; (2,0) at w = 2; (c, −∞) | 1; 2·log₂ 3 = 3.170 (variant 2·log₂ 5 = 4.644); c | agrees with `softMaximum` at β = ln 2/w |
| 8.4 cut prices (headline) | S meets both sides; S on one side; g = 0; m = 0; zero members | Σ ranks, so g·log₂ Σ r_i; ranks ≤ 1 and max; all values 0; ⊥ = ⊥; contribute 0 | each field of `IsLocalPrice` holds for `cutPrice` |
| 8.5 geometric prices | wire under dilation; entry size | a·‖a − b‖·log₂ q; local only at width 0 | consistent; none constructed, as the scope says |
| 9.2 labels, wires, legs | S = {a}; cut price on {a,b,c} | 0 = W({a})·log₂ q; d_W = (g, g, 0) | holds; sum bound by tagging with ⊗e_i |
| 10.1, 10.2 forced values (headline) | diag(1,3) at \|·\|₃^0.7, W = 1; r = 0; ((0,1),(1,0)); perturbation at ε = 1/2 and 1/3 | log₂(1 + 3^(−0.7)) = 0.549; ⊥ = ⊥; d = (1,1); one divisor > ε, rank Z = 1 | holds; strict inequality needed |
| 11.1 predicates | s = ∅; a_v ≥ 0; n = 0 | arch(T) ≥ 0; Z_v = 0 works; E = 1, Z = 0 allowed | consistent with 2.1; see C02 |
| 11.2(b) (headline) | I_r, s = ∅; ((5,2),(2,1)); g = 0 | arch = (1/2)·log₂ r, equality; σ = 3 ± 2√2, saving log₂(2^n/(2^n − 1)) → 0; Z = 0 forced | holds; log₂\|m\|_v ≤ r·a_v·(1 − k_n/N) |
| 12.1 samples | raw cost on diag(1, π); cut sample on diag(1,3); entries instead of divisors | g against g·log₂(1 + \|π\|^(t/g)) < g; log₂(4/3) = 0.415 ≤ 1; soft₁(0,0,0,0) = 2 > 0 | raw cost is not a sample; cut sample is |
| 12.2 lower bound (headline) | diag(1,3), s = {3}, t = 1; diag(1,15), s = {3,5}, t = (1,2); I_r; s = ∅ | −0.585 + 1.661 = 1.076 ≥ 0.5; −0.585 − 0.943/2 + 3.910 = 2.853 ≥ 0.5; equality; arch(M) ≥ (1/2)·log₂ r | holds; n_v(P − H)/t_v = (P − H)/e_v in Lean |
| 12.3 places without a close sample | T = 30 over ℚ, t = ε = 1 | places 3, 5 (−1.585, −2.322); 2 < log₂ 30 = 4.907 | holds |

**Duplication and ownership.** By object, in the pinned libraries and in the roadmaps on main and at the open heads: no other roadmap states transference for non-discrete subgroups, the explicit adelic Minkowski and covering bounds, P-closeness, ⪯₂, block discounts, flexible or local prices, or elementary divisors of rectangular matrices over a valuation ring in absolute values. The neighbouring owners are named and bounded in the scope section as I found them: Banaszczyk's bounds for lattices (GeometryOfNumbersAndQuadraticArithmetic 4.4), qualitative Kronecker (DiophantineApproximationAndTranscendence 0.4), the adelic Minkowski lemma with an unspecified constant (GlobalFields 3.3, `exists_ne_zero_forall_normAbs_le`), the real soft maximum (Tau Ceti). ArithmeticTensorPricesPartII, to which the scope hands the continuation, is a triaged target on the board whose text lists those items.

Overlap check: read SpectralPointsOfPlacedTensors, BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation, GlobalFields; nothing shared (SpectralPointsOfPlacedTensors owns placed tensors, prices, price systems, the upper price, V₁ and the crossing tensor, all cited here and none restated; its Downstream consumers section names this roadmap as the consumer for prices over valued and number fields).

Downstream use: forced values with the product-formula bound on matrices (Summary; 10.2(a), 12.2), 7 clauses: number field and finite places → Mathlib `HeightOneSpectrum (𝓞 K)`, Tau Ceti `normAbs`; tensor at two sites → `ofMatrix`; local price at width W → 8.3, 8.4 (`IsLocalPrice`); sample → 12.1 (`IsSample`); elementary divisors → 10.1 with the Tau Ceti Smith form; arch → Conventions (`arch`); product formula → GlobalNumberFields Layer 0. Stated and elaborated; needs `[DecidableEq A]` for `AbsoluteValue.trivial` and real witnesses for the two values (N01).

Downstream use: transference for subgroups (Summary; 1.2), 4 clauses: inner product space of dimension n ≥ 1 → Mathlib; subgroup as ℤ-submodule → Mathlib; dual group → Tau Ceti `ZLattice.dual`; test "within 1/8 of ℤ" → the statement itself. Stated and elaborated; no hidden hypothesis.

Downstream use: modularity of flattening ranks (Summary; 4.2), 5 clauses: tensors on J over ℚ → `CoordTensor ℚ J`; dyadic entries and heights → 3.1 (`IsDyadic`, `IsDyadicOfHeight`); (cn)-closeness → 3.1 (`IsPClose`); restrictions with one matrix per party → `Matrix.kroneckerPi`; flattening rank → AsymptoticSpectra 3.2 (`flatRank`, restated). Stated and elaborated.

Source independence: 14 passages compared with 3 sources (ATG, ACT, the one fetched file of OAI26lib), one shared run of 11 words (C04), none longer; largest share OAI26lib, 23 of 64 source mentions, all as context and with only one of its files readable; among the sources that locate statements, ACT 18 and ATG 16 of 64; contents compared with ATG (contents page, p. 5): Layers 1–2 touch §16, Layer 3 §2, Layer 4 §5, in a different order and with Layers 5–12 outside it: independent. Layers 8–12 all draw on the single section A1 of ACT: independent.

Research link: The definitions of Layers 8–12 and the two-error rank bound are those of the 2026 preprints "Arithmetic tensor geometry" and "Adelic comparison for tensors and Hodge filtrations" (OpenAI), which the README names as unrefereed and does not rest on; Layer 1 extends Banaszczyk's transference (1993) to non-discrete subgroups. Rests on the README's sources and on ATG and ACT as read.

## Not verifiable

- The README says at sixteen sections that a folder of OAI26lib (`lean/OAI/NumberTheory/Transcendence/Arith`, `…/Tensor/Robust`, `…/Tensor/Dual`, `lean/OAI/NumberTheory/ABC/Cost`) "treats the topic, as context only". The manifest records that only `…/ExtendedRiemannHypothesis/Price/Defs.lean` was fetched and that the other folders were listed, not read; I read that one file and could not check the others. No statement depends on them.
- Ban93 (2.2), p. 632; Weil1974 Chapter IV §2; Cassels1967 §§13–15: recorded as uncertified, cited as background by locator only, not read. The one use of Banaszczyk's bound, in 2.5, goes through GeometryOfNumbersAndQuadraticArithmetic 4.4.14, which I opened.
- The licence of the openai/math repository (the manifest's note says Apache-2.0) was not read.

Automatic checks set aside as false positives: three names reported as found nowhere (`IsLocalPrice.apply_ofMatrix`, `IsLocalPrice.hasArchObstruction_ofMatrix`, `IsLocalPrice.heightInequality_ofMatrix`) are declared in `Suggested.lean` at lines 272, 325 and 336; five reported lost binders are not used by the declarations that lose them.

## Source issues

- none

## For the human reviewers

- **Scope.** The sources that locate statements are two unrefereed preprints dated December 2026 (ATG, ACT; `sources.toml`) and a machine-written Lean library (OAI26lib). Twenty-one sections cite no published source (README Conventions, "Sources"). The README cites no refereed text for the headline results of Layers 3–12.
- **Scope.** The README states that no geometric price is constructed and that statements about geometric prices "may be vacuous" (Scope and ownership); the cut prices are the only instances given for Layers 8–12.
- **Licence.** `IsFlexiblePrice` and `IsLocalPrice` in `Suggested.lean` have the same axioms as `FlexPrice` and `Price` of openai/math `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Defs.lean`, on different carriers; the field names `width_nonneg` and `width_singleton` coincide.
- **Licence.** `sources.toml` classes the GitHub repository openai/math as `author-page` with the corporate author "OpenAI"; I did not read its licence file.
- **Not tested.** OAI26lib has the largest share of source mentions (23 of 64); only one of its files is in the cache, so wording and arrangement were compared with that file alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5745547f685b82244cdc896df91d3001bf48d0f4", "job": "REV-PKG-ArithmeticTensorPrices", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
