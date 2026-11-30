# Review of CompressedSensingRecovery (pull request #3315 at 096fd4a)

**Verdict:** needs changes

**Summary.** Needs changes: every stated theorem survived the degenerate-case pass and `Suggested.lean` elaborates with `sorry` as its only warning, but four sentences beside the results are false (two Checks in Layer 1, a Check and a remark in Layer 4), and three objects have a second owner that the README does not name (the Welch bound is the relative bound of EquiangularLinesAndTwoGraphs on main; Stechkin's bound and the compressive width are each stated more generally by an open roadmap). There are two small corrections and one format note. Foucart–Rauhut, which carries all 33 locator brackets of the layers, could not be read legally, so its locators and the wording against it are left to the human reviewers.

## R01 (P2) — The Check "τ = 0 is the stable null space property of 1.2" is false: at τ = 0 the robust property fails for every matrix once S is nonempty

A reader takes from it that the per-set robust property specialises to the stable one, and an implementer may try to derive 1.2 from 1.5 at τ = 0. The robust property of 1.5 quantifies over every v, not over the kernel: at τ = 0 it reads ‖v_S‖₁ ≤ ρ‖v_(Sᶜ)‖₁ for all v, and v = e_j with j ∈ S gives 1 ≤ 0. For A = (1 2), S = {1}, ρ = 1/2 the stable property holds (the Check of 1.2), while the robust one with τ = 0 fails at v = (0, 1); the negative control two lines above (τ = 0.4 fails) already shows it. In the third Check of 1.5 (line 181), write instead that on ker A the robust property is the stable one for every τ, so robust implies stable, and that τ = 0 is a negative control.

## R02 (P2) — The first Check of 1.1 names the wrong set: for A = (1 2) the null space property holds at S = {1} and fails at S = {0}

The Check contradicts the Checks of 1.2 and 1.4 on the same matrix, so a reader cannot tell which index convention is in force. The kernel is spanned by v = (2, −1). At S = {1} (zero-indexed) ‖v_(Sᶜ)‖₁ = 2 > 1 = ‖v_S‖₁, so no nonzero kernel vector satisfies the hypothesis of `HasRestrictedNullspace` and the property holds, in agreement with 1.2 ("holds exactly for ρ ≥ 1/2") and 1.4 (μ = 1/3). At S = {0}, ‖v_(Sᶜ)‖₁ = 1 ≤ 2 = ‖v_S‖₁ with v ≠ 0, so it fails there. In lines 104–105 replace "whose entry on S = {1} is smaller than the rest, so the property fails at S = {1}" by "whose entry on S = {0} is larger than the rest, so the property fails at S = {0}".

## R03 (P2) — The Check of 4.3 that the hypothesis on m is unsatisfiable at m = 0 is false for large ε

The theorem allows every ε > 0, and the Check is given without a bound on ε. At N = s = 1, η = 1, ε = 2e the hypothesis reads 2(1 · log e + log(1/e)) = 0 ≤ m and holds at m = 0; in general it holds at m = 0 as soon as ε ≥ 2(eN/s)^s. The theorem is still true there (the claim is a probability ≤ ε with ε ≥ 1). In line 399 add "for ε < 2", where log(2/ε) > 0 and the argument given is correct.

## R04 (P2) — In 4.2, "for m ≤ s the second event is empty" is false at m = 0 and at m = s, t = 0

The sentence justifies dropping the source's hypothesis m > s, and the Check of the same section contradicts it: at m = 0 the normalised matrix is 0, σ_min = 0, and the second event is the whole space for t ≤ 1 (the Check correctly bounds its probability by 1 = exp(0)). At m = s ≥ 1 and t = 0 the event is σ_min ≤ 0, the set of singular matrices, which is null but not empty. Only for 1 ≤ m < s, or m = s with t > 0, is the threshold negative and the event empty. The route does not need the sentence: the supplier's bound √m − √s ≤ E σ_min holds for every m and concentration applies as stated. In lines 362–363 either drop the clause or write "for 1 ≤ m < s the event is empty, and for m = 0 or m = s with t = 0 the bound is 1".

## R05 (P2) — The Welch bound of 5.3 is the relative bound that EquiangularLinesAndTwoGraphs 4.3 states on main, and the README does not cite it

The inequality has two owners. EquiangularLinesAndTwoGraphs 4.3 (`card_le_relativeBound`, its README line 391) proves, for n unit vectors in dimension d with |⟨x_i, x_j⟩| ≤ α for i ≠ j, not assumed equiangular, and dα² < 1, that n ≤ d(1 − α²)/(1 − dα²). With α = μ, d = m, n = N this is N(1 − mμ²) ≤ m(1 − μ²), that is μ²m(N − 1) ≥ N − m, the Welch bound; when mμ² ≥ 1 the Welch bound holds because (N − m)/(m(N − 1)) ≤ 1/m ≤ μ². The proof there (trace of the square of ∑X_i − (n/d)I) is also the proof of Foucart–Rauhut's theorem.

The smallest change: in 5.3 give the inequality as the coherence form of EquiangularLinesAndTwoGraphs 4.3 with that two-line derivation as its route, add the section to the *Needs:* line, the supplier contracts and "Not owned", and keep `welch_bound` only as that corollary. The equality case (`welch_bound_eq_iff`, equiangular and tight for families of real unit columns) is not stated there in this form (its 5.1 concerns the Seidel matrix of an equiangular family) and stays owned here.

## R06 (P2) — Stechkin's bound of 2.2 is the case p = 1 of the inequality that ParametricApproximationAndModelReduction 2.3 states, and neither roadmap names the other

Two open roadmaps would each build the same inequality. ParametricApproximationAndModelReduction (pull request #3325, README line 223, `tsum_rpow_compl_le`) states: for 0 < p < q and a nonnegative family in ℓᵖ, the ℓ^q norm off a set of n largest terms is at most ‖c‖_p (n + 1)^(−(1/p − 1/q)). At p = 1, q > 1, n = s, on a finite family, this gives ‖x_(Sᶜ)‖_q ≤ (s + 1)^(1/q − 1)‖x‖₁ ≤ s^(1/q − 1)‖x‖₁, which is 2.2 (q = 1 is trivial). The scope section of this README separates 2.2 only from ApproximationSpaces AS-A13.

Settle one owner: either cite that section in 2.2 and keep the finite form as its corollary, or state under "Scope and ownership" that 2.2 is the finite p = 1 case, say which of the two roadmaps owns the inequality, and have the other cite it.

## R07 (P2) — The compressive width of 6.1 is the minimal error with linear information of QuasiMonteCarloSparseGridsAndTractability 4.1 for the identity map, and neither roadmap names the other

`compressiveWidth K m` is the infimum, over m linear functionals and an arbitrary reconstruction map, of the worst-case error on K. QuasiMonteCarloSparseGridsAndTractability (pull request #3238, 4.1, README line 476, `minimalError`) defines exactly this for a map S : E → G, a set F ⊆ E and a class Λ of continuous linear functionals: the least worst-case error sup over F of ‖Sf − φ(Nf)‖ over N of n functionals and arbitrary φ. At S = id, F = K, Λ all functionals it is E^m(K), up to the continuity of the functionals (irrelevant in finite dimension) and the choice of ℝ≥0∞ values. The argument for d^m ≤ E^m in 6.2 is the radius-of-information argument that 4.1 there uses. Both cite Novak–Woźniakowski.

Under "Scope and ownership" name that section as the owner of the general notion and say that 6.1 is its case S = id (or define E^m from it), keeping 6.2 here; a Check that the two agree on the ℓ¹ ball would pin the comparison.

## C01 — 6.1 defines Gelfand widths without relating them to the Gelfand numbers of SNumbers SN-A08

SNumbers on main (SN-A08, its README line 200) defines the Gelfand numbers c_n(T) of an operator as the infimum of the norms of its restrictions to closed subspaces of codimension at most n. For the ℓ¹ ball the two notions coincide: d^m(B₁ᴺ, ℓᵖ) = c_m(id : ℓ¹_N → ℓᵖ_N), so 6.5 and 6.6 are two-sided bounds for Gelfand numbers that SNumbers does not state (its SN-E01–SN-E06 treat approximation numbers and diagonal operators, SN-E10 the infinite inclusion ℓ¹ → ℓ^∞). A reader of either roadmap should learn of the other: add the identity as a Check in 6.1 or 6.3 and one line under "Scope and ownership". The definition here also admits non-closed subspaces and discontinuous measurement maps when E is infinite-dimensional, where SNumbers and the literature take closed ones; both theorems of 6.2 remain true as stated, and a clause in the conventions would say so.

## C02 — The σ_max half of 4.2 follows from LowRankRandomizedAndTensorApproximation 3.4, which the README does not mention

That roadmap's upper Gordon tail (3.4), with K the unit sphere of ℝ^s, reads P(σ_max ≥ 1 + a(s)/√m + t) ≤ exp(−mt²/2) for m ≥ 1 and t > 0, and a(s) ≤ √s, so the first conclusion of 4.2 is its corollary. The σ_min half is not: 3.4 there has the weaker threshold 1 − (a(s) + 1)/√m − t. Either cite 3.4 for the first half, or add a clause in 4.2 saying that the route through GaussianComparisonInequalities 5.1 is kept so that both halves have the centring √(s/m).

## N01 — Three asides of form

"(recomputed in Python)" in "How to read the build" is a remark about how the text was produced. The Mathlib contract lists `ProbabilityTheory.measure_ge_le_exp_mul_mgf` and `LipschitzWith`, which no route of this README uses (the Chernoff step belongs to the supplier's 3.2), and the Lean file pins `Submodule.Quotient.mk`, which the README does not list.

## Questions for the author

- 2.2 states the tail bound with constant 1 and cites Foucart–Rauhut, Theorem 2.5 with p = 1, p. 43. Is the constant-1 form not the proposition that precedes it (Theorem 2.5 being the form with the sharper constant c_{p,q})? The book could not be read here, so this is a question only.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `two_mul_le_of_hasRestrictedNullspace` | A = (1 2); N = m = s = 1; the 3 × 5 matrix | kernel (2, −1): holds at {1}, fails at {0}; 3 × 5: ‖v_S‖₁ = 2 = ‖v_(Sᶜ)‖₁ | theorem true; first Check false | R02 |
| 1.2 `hasStableNullspace_iff` | ρ = 0; ρ = 1; x = (0,1), z = (2,0) | converse via x = −v_S, z = v_(Sᶜ): 2‖v_S‖ ≤ 2ρ‖v_(Sᶜ)‖; both sides 3; at ρ = 1 factor 0, 2 ≰ 0 | true | none |
| 1.5 `hasRobustNullspaceAt_iff` | τ < 0; τ = 0; A = (1 2), τ = 0.4 | forward: coefficient of τw is (1+ρ)/(1−ρ) + 1 = 2/(1−ρ); right side 1 − 0.1e < 1 | iff true without sign of τ; third Check false | R01 |
| 1.6 `restrictedL1Norm_sub_le_of_hasRobustNullspaceAt` | N = 0, τ = −1, η = 1; η = 0 | right side −4 < 0 without τ ≥ 0; Lean has τ ≥ 0 and feasibility | true | none |
| 2.1 `restrictedLpNorm`, `lpNorm` | (3,4); p = 1/2 at (1,1) | 5 and 7; (1+1)² = 4 > 2 | body is the intended object | none |
| 2.2 `restrictedLpNorm_compl_le` | (3,2,1), s = 1; ones in ℝ¹⁰, q = 1/2; s = 0 | √5 ≤ 6; 81 > 10; 0^(negative) = 0 | true; duplicated in #3325 2.3 | R06 |
| 2.3 `lpNorm_sub_le_of_hasRobustNullspace` | A = I₂, x = (1, 1/2), z = 0; τ < 0 | left 1.5 and 1.118, right −0.5 + 3 · 1.118 = 2.854; D = τ(2(1+ρ) + 1 − ρ)/(1−ρ) | true without τ ≥ 0 | none |
| 2.4 `lpNorm_sub_le_of_isMinOn` | N = 0, τ = −1; p = 1, 2 against MSHD 2.3 | right side negative without τ ≥ 0; constants 2C, 2D agree | true | none |
| 3.1 `restrictedIsometryConstant`, iff | A = (2); two columns at 45°; s = 0, δ = −1 | 3; δ₂ = 0.7071, ‖A(1,−1)‖² = 2 − √2; δ₀ = 0 > −1 | true with δ ≥ 0 | none |
| 3.3 `sqrt_sum_sq_le_of_antitone` | (1,1); (1,0); (3,2,1); (0,−1) | √2 = √2; 1 ≤ 1.0607; 3.742 ≤ 4.330; 1 > −0.3536 | true with a_n ≥ 0 | none |
| 3.4 `hasRobustNullspace_of_restrictedIsometryConstant_lt` | δ = 0; δ = 4/√41; δ = 1/2; s = 0 | ρ = 0, τ = 1; ρ = 1; ρ = 0.67474, τ = 1.65277; s = 0 reads 0 ≤ τ‖Av‖ with τ = 1 | true | none |
| 4.2 `singularValues_toMatrix_tail` | s = 1, m = 20, t = 0.2; m = 0; m = s, t = 0; s = 0 | 0.004275 and 0.002302 ≤ 0.6703; second event whole space at m = 0 | theorem true; remark false | R04 |
| 4.3 `gaussian_restrictedIsometryConstant_tail` | N = s = 1; N = 12, s = 2; N = 1, s = 20; m = 0, ε = 2e | 0.7994, 1.85 · 10⁻⁷; 348.5, 0.6503; 0.8972 > 1/2; hypothesis 0 ≤ 0 | theorem true; third Check false | R03 |
| 4.4, 4.5, 4.6 | C, C̃; ρ = 2/(e^3.5 − 1); B = (√101), δ = 50; N = 12, s = 2 | 6.32843, 80.0980; 1.3048, 4.567; 0.0314 ≤ 1 and δ₁ = 100; m ≥ 529.03 and 1321.3 | true | none |
| 5.1 `coherence`, `coherenceFunction` | Mercedes frame; (2,0),(1,1); N = 1 | 1/2, 1/2, 1, 1; 2 against 0.7071; 0 | bodies are the intended objects | none |
| 5.3 `welch_bound`, `welch_bound_eq_iff` | N = 1; m > N; m = N; 4-vector tight frame | 0 ≤ μ²; both sides false; μ = 0 ⇔ AAᵀ = I; 1/2 > 1/3 | true; inequality owned on main | R05 |
| 5.4 `restrictedIsometryConstant_le_coherenceFunction` | s = 0, 1; N = 1; three columns 0.6, 0.8 | 0 ≤ 0; δ₂ = 0 = μ; off-diagonal eigenvalues −1, 0, 1, δ₃ = 1 ≤ 1.4 | true | none |
| 5.5, 5.6 OMP | residual 0 before step |S|; s > N; 17-column example | then x^k = x by injectivity; S = univ, δ_N ≤ μ₁(s − 1) < 1; correlations 5/4, 5/4, 1/4 | true | none |
| 6.1, 6.2 widths | K = ∅; K = {x₀}; a = 0; ℓ¹ ball of ℝ² | 0 and 0; d⁰ = ‖x₀‖, E⁰ = 0; K ⊆ {0}; 2^(−1/2), 1/2 | true; E^m owned more generally in #3238 4.1 | R07, C01 |
| 6.3 `l1Ball` | N = 0; p = ∞ | {0}; sup norm 1 at unit vectors | intended object | none |
| 6.4 `le_of_forall_isBasisPursuitSolution` | s = 1, N = 100; s = 5, N = 10⁶; 5s ≥ N; s = 0 | 1.3634 (4s form 1.4650); 24.114 (24.621); right side ≤ 0; 0 | true | none |
| 6.5 `le_gelfandWidth_l1Ball` | p = 1; p = ∞, N = 2, m = 1; constants of the adaptation | d^m = 1; d¹ = 1/2; c₁ log(5/4) · s ≤ 0.0254m; c′ log(5e/4) = 0.250 < 2 | consistent; proof constants not checked against the book | none |
| 6.6 `gelfandWidth_l1Ball_le` | m ≥ N; p = 1; η = 1/7, 1/6 | 0; d ≤ 1; 0.5472 < 0.6247 < 0.6500; 1152√2(1 + 1/e) = 2228.51 | consistent | none |

- Source locators checked against the text: 3 (Martinsson–Tropp Theorem 8.4 in the arXiv version, DeVore (2.18)–(2.19) p. 59, Nesterov–Nemirovski §1.2 pp. 512–513); every Foucart–Rauhut page lies in the page range of its chapter in the publisher's chapter list.
- Library declarations opened at the pin: `LinearMap.singularValues` (Mathlib, Analysis/InnerProductSpace/SingularValues.lean:95), `LinearMap.abs_singularValues_sub_singularValues_le` (Tau Ceti, Analysis/OperatorIdeal/ApproximationNumber/EckartYoung.lean:106), `TauCeti.card_le_of_isSeparated_of_subset_closedBall` and `TauCeti.exists_finset_isCover_sphere` (Tau Ceti, Analysis/Normed/Module/CoveringNumber.lean:85, 168); no declaration of the pins states a null space property, restricted isometry constant, coherence, Welch bound or Gelfand width.
- Cross-roadmap citations resolved: 12 (MathematicalStatisticsHighDimensional 1.5, 2.1, 2.3, 2.4; MathematicalStatisticsFoundations 9.3; GaussianComparisonInequalities 5.1, 5.3; RandomProjectionsAndSketching Conventions, 1.2, 2.1, 2.2; RandomMatrices 2.2, 2.4; ApproximationSpaces AS-A13; LowRankRandomizedAndTensorApproximation 3.2 at its open head); the eleven local copies agree with the owners' Lean text.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 30 `sorry` warnings and no error; `#check @name` signatures compared with the README, the only dropped binder is an unused `[Fintype ι]` on three definitions whose bodies are sums over a given `Finset`; nothing changed.
- One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded) on a probe copy of the file: none of the 30 theorems closes.
- Overlap check: read MathematicalStatisticsHighDimensional, RandomProjectionsAndSketching, GaussianComparisonInequalities, LowRankRandomizedAndTensorApproximation, ParametricApproximationAndModelReduction, QuasiMonteCarloSparseGridsAndTractability, and by object EquiangularLinesAndTwoGraphs and SNumbers; shared: the relative (Welch) bound, owner EquiangularLinesAndTwoGraphs 4.3; Stechkin's inequality, owner to be settled with ParametricApproximationAndModelReduction 2.3; minimal error with linear information, owner QuasiMonteCarloSparseGridsAndTractability 4.1; the existential 4/√41 theorem and stable recovery, owner MathematicalStatisticsHighDimensional 2.3 (cited).
- Source independence: 3 passages compared with 3 sources (Martinsson–Tropp, DeVore, Nesterov–Nemirovski), none shared; largest share FR, 33 of 33 locator brackets of the layers (5 of them also cite another source); contents compared with FR's public chapter list: Layers 1–6 correspond to Chapters 4, 4 with 2, 6, 9 with 8, 5 with 3, 10, not one to one and not in the book's order (5.4 needs 3.1, which forces coherence after the restricted isometry constants); the text of FR could not be read, so wording against it was not compared.
- Research link: The targets are the recovery theory of Foucart–Rauhut (2013): stable recovery under the restricted isometry property as in Candès–Romberg–Tao (2006), quoted in Nesterov–Nemirovski (2013) §1.2, and the widths of the ℓ¹ ball used in information-based complexity (Novak–Woźniakowski 2008); rests on the README's references and the Nesterov–Nemirovski text read here.

## Not verifiable

- Foucart–Rauhut, *A Mathematical Introduction to Compressive Sensing* (Birkhäuser 2013): the publisher's page is paywalled and no legal copy was found; this covers the Foucart–Rauhut locator of every sampled target that has one (1.1, 1.6, 2.2, 2.3, 2.4, 3.1, 3.3, 3.4, 5.1, 5.4, 5.6, 6.2, 6.5; the definitions 2.1 and 6.3 cite no source), the constant 1152√2(1 + e⁻¹) of 6.6, and the two imprecisions the description reports in (9.7)/(9.8), Theorem 9.11 and Proposition 10.7.
- Novak–Woźniakowski, Lemma 4.3, p. 109, and Theorem 4.4, p. 111 (cited in 6.2): the publisher's volume is not open.
- Martinsson–Tropp, the printed page 449 of Theorem 8.4: only the arXiv version was read, whose pagination differs.

Automatic checks set aside as false positives: the Lean section heading "Library declarations cited in the README" was flagged as having no declaration under it; it heads the block of `#check` pins of library declarations, which the form rules allow.

## Source issues

- none

## For the human reviewers

- Not tested: Foucart–Rauhut carries all 33 locator brackets of the layers and could not be read; wording was not compared with it, and its arrangement only with the public chapter list.
- Licence: the README names the author's own public formalisation lean-NASC (Apache-2.0, `NASC/SparseRecovery.lean` at 609a366); its declaration names, carriers (`ι → 𝕜` over `RCLike`) and statements differ from `Suggested.lean`.
