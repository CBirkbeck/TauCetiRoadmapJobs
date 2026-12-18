<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38178#issuecomment-7834947637 -->
Review (claude) of f6e6c33

Verdict: accepted

**Source independence:** 26 passages compared with 1 source (AAC26, a Lean development; the roadmap's text is prose), none shared; largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders: independent (Layers 1–11 draw on TF, GM, UL, PT+FE, GM, GM+PT+TF, GM+FE, FE, PV, CH+PV, UL+PV+GM+GGE, not a run of folders in order). One file, PT/CardElim.lean, could not be read.

**Research link:** Layers 4–8 and 9–11 are the realisation of a flat and the prime functionals by which the Alpöge–Anonymous–Claude development (Alpöge, with Sutherland's readable edition, 2026) obtains a binary Gaussian model, the first hypothesis of the chain to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository (verified at its commit 91ea0fd), which carries all five headlines over ℚ. Field: mathematics. No source author matches the roadmap's author. Lowest rung: Mathlib ultrafilters, Gaussian laws, Hahn–Banach.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. The two false sentences in proof routes that round 1 raised (4.1 and 7.1) are repaired, and so are its six small corrections and its format note; each repair was checked against the source and the suppliers. The third finding of round 1, that the model clauses and binary models are stated both here and in EntropyProfilesAndGaussianModelsPartII 3.1, was answered as not actionable in this package; I tested the reason given and it holds, so the point is settled here and goes to the human reviewers. There is one small correction and no format note.

Source independence: 26 passages compared with 1 source (AAC26, a Lean development; the roadmap's text is prose), none shared; largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders: independent (Layers 1–11 draw on TF, GM, UL, PT+FE, GM, GM+PT+TF, GM+FE, FE, PV, CH+PV, UL+PV+GM+GGE, not a run of folders in order). One file, PT/CardElim.lean, could not be read.

Research link: Layers 4–8 and 9–11 are the realisation of a flat and the prime functionals by which the Alpöge–Anonymous–Claude development (Alpöge, with Sutherland's readable edition, 2026) obtains a binary Gaussian model, the first hypothesis of the chain to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository (verified at its commit 91ea0fd), which carries all five headlines over ℚ. Field: mathematics. No source author matches the roadmap's author. Lowest rung: Mathlib ultrafilters, Gaussian laws, Hahn–Banach.

## The findings of round 1, one by one

- **First finding (4.1, the column and row laws): repaired.** Step 1 of the route now reads "(col) and (row), for label-increasing matrices q of shape ι × ι′ and p of shape κ′ × κ, up to the factors exp(π·ρ·log card(ι × ι′)/s) and exp(π·ρ·log card(κ × κ′)/s): index the assembly by the pairs (i, i′) with q_(ii′) ≠ 0 …; copy the pair from the index leg to the positions of the legs of the families (base 8.5(b)), which lie within ρ of the index leg, so that W rises by at most π·ρ (the integral of base 3.4); then restrict locally at each place". The factors are the source's, with G = s: AAC26, PT/ExpIdentity.lean (lines 164–167 and 174–177 of its extraction) for columns and rows, PT/RecLoc.lean (lines 77–80, 133–136, 144–147) for the copying step. The `*Needs:*` line, the Dependencies and the contract line now carry base 3.4.
- **Second finding (7.1, integrability): repaired.** The route now reads "f is decreasing … hence measurable. f ≤ card ρ … which gives integrability on (−∞, 0]. And f(β) ≤ Σ_i tail(‖x_i‖, β − β_i), since rank is modular, hence subadditive on sums, a column image v_i·U has rank at most that of U by rank–nullity … Each e^(aβ)·tail(σ, β − β_i) is integrable on (0, ∞), because tail(σ, t) ≤ exp(−t²/(2σ²))". Each input is where it is cited (table below), and the two Mathlib names exist at the pin.
- **Third finding (two statements of the model clauses and of binary models): settled, not repaired.** The repair report answers that the citation of EntropyProfilesAndGaussianModelsPartII 3.1 makes the direction check report a cycle. I added that citation to the `*Needs:*` line of 11.2 on a copy of the README and ran the check: it reports one CYCLE between the two roadmaps, where the README as it stands gives none. The edge back is read from a Scope sentence of the other roadmap ("the existence of a binary model, which neither this roadmap nor its suppliers construct, and which is planned for GaussianModelsFromPlanarPricesPartII"), a sentence that says the opposite of consuming; no `*Needs:*` line of that roadmap cites this one. So the reason holds and the repair cannot be made from this folder. I compared the two statements again, clause by clause (data: mass-one system over ℚ, map from paths, column functionals indexed by ℕ; clauses (move), (normal), (add), (prod), (prime defect), each for nonnegative filtrations): they agree, and both agree with the source structure (GM/BinaryGaussianModel.lean, lines 54–67 of its extraction). The paragraph "Placed here, with a second statement elsewhere" records the duplication truthfully. See the last section.
- **Small corrections 1–6 and the format note: repaired.** The locator of 4.1 now attaches "the limit and its laws" to PT/ComapSubmodule.lean and PT/ScalarColumnImage2.lean, where they are (lines 194–197 and 139–142 of the extractions). The Conventions say "Apart from the one-word clause labels, such as (move), (chain) and (agree), which are the source's, none of the source's identifiers is a name of this roadmap". Step 2 of the route of 3.2 defines the majorant D_ℓ(ξ) as an infimum over the pairs with ξ = [a] − [b], as the source does (UL/GrothendieckAddGroupAddSubmonoid.lean, line 66). The Summary's realisation headline says "over ℚ" and its product-formula headline carries the hypotheses of 10.3. The first Check of 11.1 uses the admissible pair ((1 1), …), ((ℓ 1), …). The first Check of 5.2 says the rank is above 1/4 for positive norms and that 1/4 occurs on disjoint coordinates. The Dependencies of Layers 5 and 6 say which sections only Checks use.

The repaired patterns were looked for in the rest of the text: no other route claims an exact law "by local restriction" for a matrix that splits a column (the dominations of 6.3 and the hull comparison of 4.4 map letters place by place), and no other route says that Gaussian steps vanish.

## C01 — The Conventions list the routes that are complete, and say that every other route outlines a step; the routes of 1.1 and 1.2 are complete and are not in the list.

In the Conventions, under "Routes" (line 29): "The routes of 2.1, 3.1, 4.2, 5.1, 7.2, 8.2, 9.1, 9.2, 10.1, 11.2 and 11.3 are complete given the sections they cite; the other routes outline at least one step." A reader who plans the work from this sentence expects an outlined step of the source in 1.1 and 1.2 and finds none: the route of 1.1 (existence of the greatest lower bound and (a)–(c)) and the routes of 1.2 (a)–(c) are complete from the cited sections, and neither names a step as the source's. Add 1.1 and 1.2 to the list.

## Verified sound

**Direction check.** Output on the README as it stands:

    candidate: GaussianModelsFromPlanarPricesPartII is not in the merge order yet; checked as if placed after GaussianModelsFromPlanarPrices (the intake inserts it when its design is accepted)
    depcheck: 42 roadmaps, 141 edges, 0 problem(s)

No UPWARD or CYCLE line. The plan declares no gap and adds nothing to a supplier; the README has no "must provide" line.

**Sources: the 15 sampled targets and the two changed routes.** Read through the sources service at the commit the manifest records, 28 files. No locator was flagged as unverified by the author.

- 1.3: TF/GaussianRealReal.lean, lines 29–49: the three identities, with r₀ = 0, the base K(0, 0), the conditions p² = ‖ξ‖², pq = ⟨ξ, η⟩, q² + r² = ‖η‖², and the two-column value with matrix of ones. TF/TagMatrixIccData.lean, lines 19–29: the two log-convexity conditions and the pair value at height 0; line 55: 1.2(a).
- 1.4: TF/BelowKillAckMembershipKillData.lean, lines 20–25 (the chart: q, ξ_j in `EuclideanSpace ℝ (Fin q)`, Gram matrix, agreement for y ≥ 0), 51–65 ((a), (b) with the factor e^c, (c) at height 0).
- 2.1: GM/TendstoGtLog.lean, lines 105–109: measurable f, 0 ≤ f ≤ m, the transform, integrability of m − f on (−∞, 0), the limit along ℕ. V(a) > 0 is the roadmap's and follows as its route says.
- 3.1: UL/GrothendieckAddGroupAddSubmonoid.lean, lines 18–31 (the relation, reflexivity, sums, translation). 3.2: UL/AddSubmonoid.lean, lines 99–103: w_ℓ > 0, subadditivity, q(a + a) = 2q(a), (H2) and (H1) as stated, additive Δ_ℓ with both conclusions. The set X of step 1 is the source's (lines 70–75) after the change of variable t = (Σ_ℓ w_ℓ)·r.
- 4.2: FE/TendstoBound.lean, lines 18–26: integers n with log n_r(j)/2^j → e_r > 0, a functional on `EuclideanSpace ℝ (Fin q)` with the three conditions; the pair value for all ξ, ζ (line 33); `Nat.hyperfilter_le_atTop` (line 27).
- 5.2: GM/BinaryGaussianModel.lean, lines 42–65 ((move) with an integer matrix and nonnegative labels, (normal), (add) for disjoint I, I′, (prod) as multiplicativity of ranks of rectangle products of generated families); GM/GramRead.lean, lines 57–78 (the three clauses for the step map).
- 6.1, 6.2: GM/AevalIff.lean, lines 36–61 and 63–80: (agree), (source), (target) for Q_I(x) with positive norm, the two layer cakes for c ≥ 0 with the matrices [v | 1] and v over 1, (mul) with the Kronecker product, (agree) with x + x′, the four dominations. The three clauses of (source) and of (target) are the fields of TF/BelowKillAckMembershipKillData.lean, lines 27–35.
- 6.3: PT/HFExistsFlat.lean, lines 18–19: F positively homogeneous, r a limit functional of F with (D), I and I′ disjoint (either may be empty). 6.4: GM/InfiniteExistsNotMemFinset.lean, lines 33–34.
- 7.3: FE/Local.lean (AAC26 lines 24–46: placement, tensor, weights); FE/TagMove.lean, lines 75–78: F positively homogeneous, ρ nonempty, s admissible for "nonnegative filtration on I jumping only at E", L > 0 real, the limit L·log r(s; 1/L) along the hyperfilter; positivity at lines 57–58.
- 9.1: PV/SInfIntegral.lean, lines 16–36: the four definitions and the hypothesis on equality products. 9.3: PV/VleftIdentityLeRfl2.lean, lines 171–250: monotonicity, products, powers, the sum law with G·log card ι, degenerations, the equality-tensor law with δ(y|_U)·log card M, and the leg valuation with w = G and w_S = δ(y|_S).
- 10.2: PV/VleftIdentityLeRfl.lean, lines 38–39: V nonempty, ℓ prime, W(y) ≤ G, G > 0; its proof is the one-letter case of the argument of 10.3 (lines 41–43), as the route says.

**Adversarial table** (the sampled targets, the headlines, the changed passages).

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1, Check | C, D points; b > 0; b ≤ 0 | relative sizes e^(c − y·b): infimum 0, so the step is K(r₀, 0) by strictness; members increase in y, step Y_0 of size e^c | holds | none |
| 1.3(a), (b) | ξ = 0; ‖ξ‖ = 1, b = 1; orthonormal; η = −ξ; η = ξ | 1 or 0; 0.1587 ≤ e^(−1/2) = 0.6065; 1/4; 0; 1/2 | holds | none |
| 1.3(c) | ξ = 0; ‖ξ‖ = 1, β = β′ = 0 | exp(max(β, β′)); P(Z < 0) + e^(1/2)·Φ(1) = 0.5 + 1.6487·0.8413 = 1.887 | holds | none |
| 1.4(a), (b) | y = 0; Γ_jj = 0 | e^(c − d); e^c·tail(0, b) = e^c for b ≤ 0 and 0 for b > 0, the Check of 1.1 | holds | none |
| 2.1 | f = m·[β < c]; f = (m/2)·[β < 0] | V = m·e^(ac), value m·c on both sides; −m·L·log 2 → −∞ with the hypothesis failing | holds | none |
| 3.1 | max on ℕ²; min(n, 1) on ℕ; n = 0 in (a) | 2 > 1 and least c = 1 for (1, 1) ≤ 0; q(2) = 1 ≠ 2; q(0) = 0 | holds | none |
| 3.2 | ℕ linear; ℕ² with max and the averaging submonoid; ℕ with B generated by (1, 2); L empty | Δ = q forced; Δ(1, 0) = Δ(0, 1) = 1/2 forced, Δ(1, 1) = 1 ≤ 1; 2 ≤ 1 impossible with (H1) failing; reads t ≤ 0, which (H1) gives | holds | none |
| 3.2, step 1 | (x, t) ∈ X, d and r of (H2) | q(a + x) − t/Σw ≥ q(d + x) − t/Σw = r | bound below by r holds | none |
| 4.1, step 1 (changed) | one old column, q = (1 1); ρ = 0.1, s = 1; ρ = 0 | factor exp(π·0.1·log 2) = 1.243; 1 at ρ = 0; W of a set in a disc of radius ρ is at most π·ρ (segment of length 2ρ: 0.2 ≤ 0.314) | factor → 1 as ρ → 0; statement unchanged | none |
| 4.2 | q = 1, ξ − ζ = 1; ζ = ξ; a ξ with a negative coordinate | e^(1/2) = 1.6487; 1; base 9.5 and the source's pair value hold for all ξ, ζ ∈ ℝ^q | holds | none |
| 5.2, Checks (changed) | nonnegative x, x′ on a common chain with positive norms; Θ = const_0 | pairing ≥ ξ_(r−1)·ξ′_(r−1)·e_(r−1) > 0, rank 1/4 + arcsin(c)/(2π) > 1/4 (1/3 at c = 1/2); rank 1 against 1/2 | hold | none |
| 6.1 | I = ∅, ι empty; (source) at b ≤ 0, y = 0 | (e^c − 1)·0 + card ρ = card ρ; value in [1/2, 1] | consistent | none |
| 6.2 | (mul) at 1 × 1 and zero labels; I′ = ∅ | 1·1 = 1; (agree) at x + zero = x | holds | none |
| 6.3, Check | ‖x‖ = 1, b = 0, Ξ = 4 | ⌊e^8/4⌋ = ⌊745.24⌋ = 745 | holds | none |
| 6.4, Check (changed) | x on I, x′ on I′ disjoint, a = b = 0, positive norms | (1/2)·(1/2) = 1/4, the orthonormal value of 1.3(b) | holds | none |
| 7.1 (changed) | Id(x, (0)) with ‖x‖ = 1; Chernoff at t = 1, 3; σ = 0 | f = P(Z ≥ β) > 0 everywhere; 0.1587 ≤ 0.6065, 0.00135 ≤ 0.0111; tail(0, t) = 0 for t > 0; ∫ e^β·P(Z ≥ β) dβ = e^(1/2) = r(s; 1) | bound and identity agree | none |
| 7.3 | I = ∅, Id(zero, (β)); I = {0}, j = 1 | one sample, Ψ = β, L·log e^(β/L) = β; 2 samples, correction L·log 2 | holds | none |
| 8.1, 8.2 (link) | (link) against 7.2 and 7.3; ρ empty | card ρ·(Ψ − L·log card ρ − L·log count) → card ρ·L·(log r(s; 1/L) − log card ρ) → icr; both sides 0 | consistent | none |
| 9.1, 9.2 | T = (2), ℓ = 2; (12), (24); (1/ℓ) | −1 < G·log 2; −2, −3; 1 > 0 = val | holds | none |
| 9.3 | all labels equal; two points at distance 1 | δ = 0 and the equality-tensor law adds 0; δ = W = 1, so G ≥ 1 is needed | holds | none |
| 10.2 | y constant; Δ_V(2) at distance 1 | 0 ≤ reg since ν = 0; F = log 2 and the one-term decomposition gives log 2 | holds | none |
| 10.3 and its headline | T = (n), S ⊇ primes of n, j = 0; n = 12, S = {2, 3}; S empty | Σ v_ℓ(n)·log ℓ = log abs(n) = h; 2·log 2 + log 3 = log 12; 0 ≤ h + j | holds, with equality | none |
| 11.1, Check (changed) | ((1 1), zero, zero, (0, 0)) → ((ℓ 1), …, (1, 0)) | both admissible; −1 by 9.2(c), +1 by base 7.2(c) on the modified column's part | holds | none |
| 11.2 | the same pair with Δ_ℓ = icr | icr = 0 and 1, so (prime) fails for icr | holds | none |
| Conventions, Routes | 1.1, 1.2 | complete routes, no step named as the source's | sentence inexact | C01 |

**Library declarations opened at the pin (Mathlib).** `ProbabilityTheory.measure_ge_le_exp_mul_mgf` (Probability/Moments/Basic.lean; finite measure, t ≥ 0, integrability of exp(t·X)); `ProbabilityTheory.mgf_gaussianReal` (Probability/Distributions/Gaussian/Real.lean); `exists_extension_of_le_sublinear` (Analysis/Convex/Cone/Extension.lean; positive homogeneity and subadditivity of the majorant); `Algebra.GrothendieckAddGroup` (the additive form generated from `Algebra.GrothendieckGroup`, GroupTheory/MonoidLocalization/GrothendieckGroup.lean); `Filter.hyperfilter`, `Nat.hyperfilter_le_atTop` (Order/Filter/Ultrafilter/Basic.lean); `Filter.curry` (Order/Filter/Defs.lean); `Filter.eventually_curry_iff`, `Filter.curry_le_prod` (Order/Filter/Curry.lean); `MeasureTheory.Measure.ext_of_complexMGF_eq`, `ProbabilityTheory.eqOn_complexMGF_of_mgf` (Probability/Moments/ComplexMGF.lean; the second asks a probability measure); `ProbabilityTheory.multivariateGaussian`; `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`; `Subadditive.lim`; `padicValRat`, `padicValRat.mul`. The other names of the contracts (`Ultrafilter`, `padicNorm`, `Nat.Prime`, `Matrix.kroneckerMap`, `EuclideanSpace`) have their files at the pin, as round 1 recorded.

**Supplier citations of the changed sections.** "base" is GaussianModelsFromPlanarPrices, read as its accepted design on the board; the others at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | base 3.4 | yes | yes | W(y) = (1/2)·∫ max_v ⟨y_v, e(θ)⟩ dθ; half the perimeter |
| 4.1 | base 8.5(b) | yes | yes | copying costs exp((W(y|_S ∪ q) − W(y|_S))·log card C/G) |
| 4.1 | base 8.1 | yes | yes | local restriction |
| 4.1 | base 7.4, 8.2–8.6; RealisationOfMatrixRankFunctionals 7.1, 7.2, 7.4, 7.6 | yes | yes | unchanged |
| 7.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | "v[U] is monotone in U" |
| 7.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | modular rank, rank–nullity, rank(W^ι) = card(ι)·mass |
| 7.1 | RealisationOfMatrixRankFunctionals 4.2, 8.3; EntropyProfilesAndGaussianModels 8.1, 9.1, 9.2 | yes | yes | unchanged |
| 5.2 (Checks) | EntropyProfilesAndGaussianModels 5.6 | yes | yes | ξ_0 ≤ ⋯ ≤ ξ_(r−1), e_i > 0, nonnegative iff ξ_0 ≥ 0 |
| 5.2 (Checks) | ContinuousRankLatticesAndFiltrations 7.2(a) | yes | yes | x ∗ const_c = shift_c(x) |
| 6.1 (Check) | EntropyProfilesAndGaussianModels 4.3 | yes | yes | the only filtration on ∅ is zero |
| 6.4 (Check) | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes | (a) mass 0 or 1; (b) rank(S ∩ T) = rank(S)·rank(T) |
| 11.1 (Check) | EntropyProfilesAndGaussianModels 8.4 | yes | yes | in (prime) the modified system is admissible too |
| 11.1 (Check) | base 7.2(c) | yes | yes | adding c to every weight of one leg adds c to Ψ |
| 11.2 (not changed) | EntropyProfilesAndGaussianModelsPartII 3.1, named in Scope and Downstream consumers only | yes | yes | same data and clauses; no `*Needs:*` edge (see the third finding above) |

The citations of the unchanged sections were resolved in round 1; the sections they name (base 6.5, 9.1, 9.5; RealisationOfMatrixRankFunctionals 8.3; EntropyProfilesAndGaussianModels 10.1) were reopened where this round's sample used them and stand as cited.

**Duplication audit.** Searched the open roadmaps and main by object for: subadditive doubling functionals, Gaussian charts, Euclidean Gaussian functionals, limit functionals, step-label enlargements, smoothed values, binary models. The first, third, fourth and fifth occur nowhere else. "Gaussian chart" occurs in RealisationOfMatrixRankFunctionals only where it leaves "Euclidean tag functionals, Gaussian charts and the reading off of filtrations" to this roadmap. The only shared object is the binary model with its clauses (the third finding above). The pinned Tau Ceti has no sandwich theorem of this kind. No open pull request changes this roadmap, drops an id it cites, or defines one it cites in a revision only.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, ArithmeticTensorPrices, CharacterizationsOfTheNormalLaw; shared: the model clauses and binary models, owner EntropyProfilesAndGaussianModelsPartII 3.1, stated here a second time and recorded as such in Scope (settled in the repair, for the human reviewers); nothing else shared.

**Completeness and organisation.** 31 targets, each with a locator, its hypotheses and a `*Needs:*` line; every layer has its dependencies. Layers 1–3 involve no flat and come first by choice; 4 → 5 → 6 → 7 → 8 and 9 → 10 → 11 are forced by the `*Needs:*` lines (8.2 needs 4.3–7.3; 11.1 needs 3.2, 8.1, 9.2–10.3). No layer is named after a folder of the source and the README does not say it follows the source. No machine path, pull-request number or process word in the README.

**Lean form.** A design has no `Suggested.lean`; this lane does not elaborate, and nothing was elaborated.

Downstream use: "a binary model exists" (11.3; README Downstream consumers and the plan's consumers), 9 clauses: mass-one system over ℚ → ContinuousRankLatticesAndFiltrations 10.1, 10.2; paths on the binary alphabet → EntropyProfilesAndGaussianModels 1.1, 4.1; L² filtrations → ContinuousRankLatticesAndFiltrations 3.1; column functionals → EntropyProfilesAndGaussianModels 8.1; (move) → 5.2 with RealisationOfMatrixRankFunctionals 1.3 and EntropyProfilesAndGaussianModels 2.1; (normal) → EntropyProfilesAndGaussianModels 10.1; (add) → ContinuousRankLatticesAndFiltrations 7.1 (the convolution); (prod) → ContinuousRankLatticesAndFiltrations 13.3; (prime defect) → EntropyProfilesAndGaussianModels 8.4 with icr of its 9.1. The consumer's hypothesis, a binary model in the sense of EntropyProfilesAndGaussianModelsPartII 3.1, has the same nine clauses.

Downstream use: "every positively homogeneous flat over ℚ has a realisation" (8.2), 4 clauses: flat and positive homogeneity → base 3.1; model clauses → 5.2; (link): T_(s,j), wt_(s,j), y_(j,L) → 7.3, Ψ → base 7.2, icr → EntropyProfilesAndGaussianModels 9.1, the curried filter → Mathlib `Filter.curry`; existence → 4.3, 4.4, 5.1, 5.2, 6.3, 6.4, 7.2, 7.3.

Downstream use: the product-formula inequality (10.3), 6 clauses: certificate → base 6.2; integral tensors → base 1.1; Spr → 10.1; W → base 3.4; smoothed_ℓ at the parameter G → 9.1, finite by 10.2 and 9.2; primes → Mathlib `Nat.Prime`.

## Not verifiable

- AAC26, PT/CardElim.lean (one of the files the locator of 6.3 names for the counting of tilted families): the sources service returned no text for it, as in round 1. The statement of 6.3 was checked in PT/HFExistsFlat.lean.
- The steps the routes mark as outlined and as the source's: I checked that the files named hold statements of the kind described, not each proof step. The source's names are machine-made, so a statement is matched by its type.
- The statements over every commutative ring (Layers 1 and 5, 6.1, 6.2, 6.4, 7.1, 7.2) and over every field (Layer 4): the source has them over ℚ. The supplier sections they rest on are stated at that generality; the source's proofs were not checked at it.
- Ownership against open pull requests was checked for the 44 whose files were available.

## Source issues

- none

## For the human reviewers

- Ownership: 5.2 and 11.2 restate the seed-model clauses and binary models of EntropyProfilesAndGaussianModelsPartII 3.1. Citing that section makes the direction check report a cycle, read from that roadmap's Scope sentence on "its suppliers"; rewording it there would allow the citation.
- Licence: AAC26 is an unpublished GitHub repository; the manifest records Apache-2.0 from its NOTICE, which I did not open. Ten one-word clause labels are field names of its structures; no statement text is reused.
- Not tested: PT/CardElim.lean of AAC26 could not be read; the wording and arrangement checks cover the other files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f6e6c332c5ec493ae0dfa175718783805388eb97", "job": "REV-DESIGN-GaussianModelsFromPlanarPricesPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
