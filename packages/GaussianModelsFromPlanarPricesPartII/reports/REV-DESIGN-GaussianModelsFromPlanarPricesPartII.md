<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38178#issuecomment-7833503403 -->
Review (claude) of 5a50d99

Verdict: needs_changes

**Source independence:** 24 passages compared with 1 source (AAC26, a Lean development; the roadmap's text is prose), none shared; largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders: independent (layers 1–11 draw on TF, GM, UL, PT+FE, GM, GM+PT+TF, GM+FE, FE, PV, CH+PV, UL+PV+GM+GGE, not a run of folders in order). One file, PT/CardElim.lean, could not be read.

**Research link:** Layers 4–8 and 9–11 are the realisation of a flat and the prime functionals by which the Alpöge–Anonymous–Claude development (Alpöge, with Sutherland's readable edition, 2026) obtains a binary Gaussian model, the first hypothesis of the chain to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository (verified at its commit 91ea0fd), which carries all five headlines over ℚ. Field: mathematics. No source author matches the roadmap's author. Lowest rung: Mathlib ultrafilters, Gaussian laws, Hahn–Banach.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 4.1 says that the column and row laws hold exactly at every stage "since they are local restrictions at the index legs"; for a matrix that sends one old column to two new ones no local restriction exists, and the source has these laws only up to an error factor.

   An implementer who follows step 1 of the route of 4.1 (line 249) will try to prove an exact finite-stage inequality by base 8.1 and cannot. Take one old column a, two new columns a′₁ = a′₂ = a and q = (1 1), which is label-increasing. The old contraction carries, at a leg of the family at a position p ≠ 0, the letter z of the one copy; the new one must carry (z, blank) when the index leg at the origin shows 1 and (blank, z) when it shows 2. A local restriction (base 8.1) is a product of maps, one per place. Splitting the image of the letter z at p into its parts α_z on (·, blank) and β_z on (blank, ·), the vectors at the origin place would have to span both the n vectors that go with index 1 and the n that go with index 2, where n is the number of letters at p; they are at most n. So the new tensor is not a local restriction of the old one, in one step or in several. The source agrees: its finite-stage column and row laws carry the factor exp(π·R·log card(ι × ι′)/G), with R the largest leg norm (AAC26, PT/ExpIdentity.lean, lines 164–167 and 174–177 of its extraction; PT/RecLoc.lean, lines 133–136 and 144–147), which comes from copying the index letter to the positions of the family legs.

   The smallest change: in step 1 write that (col) and (row) hold up to an error factor of the same kind, exp(π·ρ·log card(ι × ι′)/G), obtained by copying the index letter to the legs of the families (base 8.5(b)) and then restricting locally (base 8.1); and add them to the "Route detail" sentence as the source's. On the instance above the factor is exp(π·ρ·log 2/G) → 1, so step 2 and the statement of 4.1 are unchanged. The trivial families of the first Check, whose only leg is at the origin, are the case where the law is exact.

2. **F02** (P2) The route of 7.1 says that the column rank f "vanishes for large β"; for a label of positive norm it is positive at every level, and tending to zero would not give the integrability claimed.

   The sentence is the whole argument for the integrability of β ↦ e^(aβ)·f(β), which is part of the statement of 7.1 (line 498). For s = Id(x, (0)) with ‖x‖ = 1, f(β) = rank (Θx)_β = tail(1, β) = P(Z ≥ β) by 5.1(b): 0.1587 at β = 1 and 0.00135 at β = 3, never 0. The sentence itself distinguishes "tends to 0" from "vanish", and a function that merely tends to 0 need not be integrable against e^(aβ).

   The smallest change: "f ≤ card ρ, which gives integrability on (−∞, 0]; for β > 0, f(β) ≤ Σ_i tail(‖x_i‖, β − β_i) over the columns with v_i ≠ 0, since the rank of a column span is at most the sum of the ranks of its steps (5.1(b)), and e^(aβ)·tail(σ, β − β_i) is integrable on (0, ∞) because tail(σ, t) ≤ exp(−t²/(2σ²)) for t ≥ 0 and σ > 0, and tail(0, t) = 0 for t > 0." On the instance: ∫₀^∞ e^(aβ − β²/2) dβ < ∞. The source's own statement of the identity has the integrability as a conclusion (AAC26, GM/TendstoGtCard.lean, lines 21–25 of its extraction), so the statement of 7.1 stands.

3. **F03** (P2) The model clauses (5.2) and binary models (11.2) are defined here and in EntropyProfilesAndGaussianModelsPartII 3.1, so one definition has two owners.

   EntropyProfilesAndGaussianModelsPartII, an open roadmap earlier in the merge order, defines seed models on every countable alphabet with the clauses (move), (normal), (add), (prod) and (prime defect), and binary models as those on the binary alphabet (its 3.1), and says under Downstream consumers that this roadmap "is planned to use the definition of a binary model (3.1), and to construct one". This design states the same clauses again in 5.2 and the same definition in 11.2, and its Scope says so ("Placed here, with a second statement elsewhere", line 831). I compared the two clause by clause, and both with the source structure (AAC26, GM/BinaryGaussianModel.lean, lines 54–67 of its extraction): the data and the five clauses are the same, so no stated result is affected; what is wrong is the ownership. Two statements of one definition drift apart, and a consumer of both roadmaps has to prove an identification that a citation would make unnecessary.

   The smallest change: in 5.2 define the model clauses as the clauses (move), (normal), (add), (prod) of EntropyProfilesAndGaussianModelsPartII 3.1 on the binary alphabet, in 11.2 define a binary model as a binary model in the sense of that 3.1, add that section to the two `*Needs:*` lines and to the supplier contracts, and replace the paragraph "Placed here, with a second statement elsewhere" by the citation. The dependency then runs one way: no `*Needs:*` line of that roadmap cites this one; its three mentions of this roadmap are in its Downstream consumers and its Scope.

   One obstacle is not the author's. With that citation added to the `*Needs:*` line of 11.2 on a copy of the README, the direction check prints

       CYCLE: GaussianModelsFromPlanarPricesPartII consumes EntropyProfilesAndGaussianModelsPartII (#503) and is consumed by EntropyProfilesAndGaussianModelsPartII (#503), which comes first: a supplier after a consumer, a cycle through GaussianModelsFromPlanarPricesPartII

   I read this as a false positive: the edge back comes from the Scope sentence of that roadmap, "the existence of a binary model, which neither this roadmap nor its suppliers construct, and which is planned for GaussianModelsFromPlanarPricesPartII", which says that it does not consume this roadmap. If the check cannot be satisfied with the citation in place, that is for the maintainers to settle (see the last section); the duplication should not be accepted as the permanent state on that ground alone.

**Summary.** The design needs changes: three findings, all P2 and all repaired by a sentence or a citation. Two are false sentences in proof routes (the route of 4.1 says the column and row laws hold exactly at each stage, and the route of 7.1 says the column rank vanishes at large levels); the third is that the model clauses and binary models are owned both here and by EntropyProfilesAndGaussianModelsPartII 3.1. Every stated result I checked agrees with the source: the 15 sampled targets and all five headline theorems. There are six small corrections and one format note, none blocking.

Source independence: 24 passages compared with 1 source (AAC26, a Lean development; the roadmap's text is prose), none shared; largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders: independent (layers 1–11 draw on TF, GM, UL, PT+FE, GM, GM+PT+TF, GM+FE, FE, PV, CH+PV, UL+PV+GM+GGE, not a run of folders in order). One file, PT/CardElim.lean, could not be read.

Research link: Layers 4–8 and 9–11 are the realisation of a flat and the prime functionals by which the Alpöge–Anonymous–Claude development (Alpöge, with Sutherland's readable edition, 2026) obtains a binary Gaussian model, the first hypothesis of the chain to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository (verified at its commit 91ea0fd), which carries all five headlines over ℚ. Field: mathematics. No source author matches the roadmap's author. Lowest rung: Mathlib ultrafilters, Gaussian laws, Hahn–Banach.

## C01 — The locator of 4.1 attaches "the limit and its laws" to two files that do not contain them.

PT/UltrafilterRec.lean holds only definitions (the family of a path, the product family, the tilted family and the condition defining a limit functional), and PT/RecLoc.lean holds finite-stage inequalities. The existence of the ultralimit with the shift law, under exactly the hypotheses (i) and (ii) of 4.1, is in PT/ComapSubmodule.lean (line 194 of its extraction) with PT/ScalarColumnImage2.lean (line 139). A reader who opens the two files named first finds no limit. Exchange the labels: "PT/ComapSubmodule.lean and PT/ScalarColumnImage2.lean (the limit and its laws), PT/RecLoc.lean and PT/ExpIdentity.lean (the finite-stage inequalities)".

## C02 — The Conventions say that none of the source's identifiers is a name of this roadmap, but ten clause labels are the source's field names.

(move), (normal), (add), (prod) and (link) are the fields of the source's structures for binary models and realisations (GM/BinaryGaussianModel.lean, FE/Local.lean), and (chain), (agree), (source), (target) and (mul) those of its structures for (D) and the enlargements (GM/AevalIff.lean). They are ordinary words and EntropyProfilesAndGaussianModelsPartII uses the first four as well, so nothing needs renaming; the sentence (line 30) and the matching remark in the manifest's version note should say "apart from the one-word clause labels, which are the source's".

## C03 — Step 3 of the route of 3.2 uses a quantity D_ℓ(a, b) that is defined nowhere.

"Domination gives Δ_ℓ(a) − Δ_ℓ(b) ≤ D_ℓ(a, b) ≤ c" (line 212). In the source the majorant is the infimum of the constants c with a ≤_(q̃_ℓ, c) b, taken on the Grothendieck group (UL/GrothendieckAddGroupAddSubmonoid.lean). Define D_ℓ in step 2 in those words, or write the bound without it.

## C04 — Two headline statements of the Summary leave out hypotheses that their layers carry.

The product-formula headline (line 9) uses A, t and smoothed_ℓ without saying that t is a leg, A a set of its letters containing those on the support of T, that j ≥ 0, and that the smoothed values are taken at a parameter G ≥ W(y) (10.3 has all four; the source has `0 ≤ j` and `W(y) ≤ G` as hypotheses). The realisation headline (line 8) says "every positively homogeneous flat" where 8.2 says "over ℚ". Add the clauses, so that the Summary states what the layers prove.

## C05 — The first Check of 11.1 applies (prime) to a system on which the axiom asks nothing.

It takes "a system with one column". By EntropyProfilesAndGaussianModels 8.4 the system modified in (prime) must be admissible as well; with one column and a row, v = (1) becomes (ℓ), which has no unit column. And only with one column does multiplying a column by ℓ multiply the whole encoded tensor. The bookkeeping the Check records (smoothed values drop by 1, the weight rises by 1) is right; say that it is the bookkeeping of the part of the tensor that belongs to one column, or use the admissible pair ((1 1), (ℓ 1)) of the second Check of 11.2.

## C06 — The last clause of the first Check of 5.2 describes a case that does not occur.

"with 1/4 exactly for orthogonal profiles": for nonnegative filtrations on a common chain with positive norms, the Gram formula (EntropyProfilesAndGaussianModels 5.6) gives ⟨x, x′⟩_I ≥ ξ_(r−1)·ξ′_(r−1)·e_(r−1) > 0, since the times are nonnegative and increasing and the last ones are positive. So the rank is always above 1/4. The value 1/4 occurs for disjoint coordinates, as the Check of 6.4 says; drop the clause or point there.

## N01 — The first Check of 6.1 uses EntropyProfilesAndGaussianModels 4.3 (the only filtration on ∅ is zero), which the `*Needs:*` line of 6.1 does not list; say in the Dependencies of Layer 6, as Layer 7 does, that it is used by a Check only.

## Questions for the author

- 4.4, route detail: the "reverse passage" of the hull comparison is said to be a local restriction at each leg. For two legs of the family at different times e < e′ that read the same component, is the map from the product-family letters to the path-family letters local at each position? I did not check this step.

## Verified sound

**Direction check.** Output: `candidate: GaussianModelsFromPlanarPricesPartII is not in the merge order yet; checked as if placed after GaussianModelsFromPlanarPrices (the intake inserts it when its design is accepted)`; `depcheck: 42 roadmaps, 141 edges, 0 problem(s)`. No UPWARD or CYCLE line. The plan declares no gap and adds nothing to a supplier.

**Sources (the 15 sampled targets; no locator was flagged as unverified).** Read through the sources service at the commit the manifest records; 54 of the 55 files the README names.

- 2.1: GM/TendstoGtLog.lean, the last theorem: same hypotheses and limit (the source also allows m = 0). V(a) > 0 is the roadmap's and holds by the route.
- 3.1: UL/GrothendieckAddGroupAddSubmonoid.lean: the relation, reflexivity, sums and translation. 3.2: UL/AddSubmonoid.lean, the last theorem: (H1), (H2), w_ℓ > 0, additive Δ_ℓ, both conclusions, as stated; the regularisation set X and the bound r of step 1 are the source's.
- 4.1: PT/ComapSubmodule.lean (C01 for the labels): ultrafilter, s > 0, leg norms → 0, pair contractions bounded on a member; conclusion as stated. 4.2: FE/TendstoBound.lean: the functional is the limit of contractions of the families P_j(ξ) for all ξ, with the three conditions.
- 4.4: FE/TagMove.lean (move, for nonnegative labels and renamings), FE/HyperfilterLeAtTopFinSumFinEquiv.lean (chain, with the profile pairings; add, with the 3 × 3 matrix of the README, for Q_I, Q_I′ and I, I′ disjoint). No homogeneity is used, as the README says.
- 5.2: GM/BinaryGaussianModel.lean and GM/GramRead.lean: the four clauses with the README's quantifiers. 6.3: PT/HFExistsFlat.lean: positively homogeneous F, a limit functional with (D), disjoint I, I′. The copy count of the Check is the source's formula.
- 7.1: GM/Step.lean and GM/TendstoGtCard.lean. 7.2: GM/TendstoGtCard.lean (no nonemptiness needed there; the README's restriction is harmless). 7.3: FE/Local.lean (placement, tensor, weights), FE/TagMove.lean (the limit, for L > 0 real, ρ nonempty, F positively homogeneous).
- 10.1: CH/EquivPermRangeChainData.lean: the copy, the spreading condition and Spr. 10.3: PV/VleftIdentityLeRfl.lean: T integral and nonzero, A, ε₀ > 0, j ≥ 0, W(y) ≤ G, G > 0, Spr at the rate log card A − j, the ℓ¹ bound, S a finite set of primes; conclusion as stated.
- 11.1 and 11.2: UL/ExistsPrimeFunctionalsOfFlatRealization.lean. 11.3: GGE/Diophantine/BinaryGaussianModel.lean, through the source's own certificate, as the README says.
- Also read: 1.3 and 1.4 (TF/GaussianRealReal.lean, TF/BelowKillAckMembershipKillData.lean), 6.1, 6.2 and 6.4 (GM/AevalIff.lean, GM/InfiniteExistsNotMemFinset.lean), 8.1 and 8.2 (FE/Local.lean, FE/MoveHcolsMatrix.lean), 9.1 (PV/SInfIntegral.lean), 10.2 (PV/VleftIdentityLeRfl.lean): all as stated.

**Adversarial table.**

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2(a) | (ζ, d) = (0, 1), (ξ, c) = (0, 0); reversed | e^(−1) ≈ 0.368; e ≈ 2.718; shift law multiplies by e^(c − d) | holds | none |
| 1.3(a), (b) | ξ = 0; ‖ξ‖ = 1, b = 1; orthonormal; η = −ξ; η = ξ | tail(0, b) = 1 or 0; 0.1587 ≤ e^(−1/2) = 0.6065 (bound of 1.1(c)); 1/4; 0; 1/2 | holds | none |
| 1.3(c) | ξ = 0; ‖ξ‖ = 1, β = β′ = 0 | exp(max(β, β′)); 1/2 + e^(1/2)·Φ(1) = 0.5 + 1.6487·0.8413 = 1.887 | holds | none |
| 1.4(b), (c) | Γ_jj = 0; a chart whose values agree with N′ on the rays only | e^c for b ≤ 0, 0 for b > 0, as the Check of 1.1; ranks of words in U, K are fixed by values of N (RealisationOfMatrixRankFunctionals 8.3), so they agree with those for N′ | holds | none |
| 2.1 | f = m·[β < c]; f = (m/2)·[β < 0] | V = m·e^(ac), expression = m·c = integral; −m·L·log 2 → −∞ with the hypothesis failing | holds; hypothesis needed | none |
| 3.1 | q = max on ℕ²; q = min(n, 1) on ℕ | 2 > 1, (1, 1) ≤_(q, 1) 0 with least c = 1; q(2) = 1 ≠ 2 | holds | none |
| 3.2 | ℕ linear; ℕ² with max and B = {(a, (a₁ + a₂)/2)}; ℕ with B generated by (1, 2); L empty | Δ = q forced; Δ = (a₁ + a₂)/2 forced and satisfies both conclusions; (H1) fails and 2 ≤ 1 would be needed; statement reads t ≤ 0, true by (H1) | holds | C03 |
| 4.1, route step 1 | q = (1 1), one old column, a leg at p ≠ 0 with n letters | 2n independent vectors needed in a span of dimension ≤ n; source factor exp(π·R·log card/G) | the reason given is false | R01 |
| 4.2 | q = 1, ξ − ζ = 1; ζ = ξ | e^(1/2) ≈ 1.6487 (base 9.5); 1 | holds | none |
| 4.4 Checks | x₀ = x₁ = x; x = F(π_({0})) | constants −2·(w_j/2)·Σ ξ_r·log n_r cancel Σ (W − 1)·log n_r with W − 1 = ξ_r·w_j: value 0; exp(log 2/2) = 1.414 | holds | none |
| 5.1 | F(π_({0})), levels 0 and (log 2)^(1/2) = 0.8326 | 1/2; P(Z ≥ 1) = 0.1587 | holds | none |
| 5.2 (add) | pairings 0, α, β, α + β | ‖Θx ∗ Θx′‖² = α + β = ‖Θ(x + x′)‖²; ⟨w, Θx⟩ + ⟨w, Θx′⟩ = α + β: criterion 4.2(f) of ContinuousRankLatticesAndFiltrationsPartII met | holds | none |
| 5.2 Checks | Θ = const_0 at F(π_({0})); orthogonal nonnegative pairs | rank 1 against 1/2; pairing > 0, so none exist | third Check holds; a clause of the first is empty | C06 |
| 6.3 Check | ‖x‖ = 1, b = 0, Ξ = 4 | ⌊e^8/4⌋ = ⌊745.24⌋ = 745 | holds | none |
| 7.1 | Id(zero, (β)); Id(x, (0)), ‖x‖ = 1 | ∫_(−∞)^β a·e^(aβ′) dβ′ = e^(aβ) = r(s; a); f = P(Z ≥ β) > 0 at every β | identity holds; the integrability sentence is false | R02 |
| 7.2 | Id(zero, (β)); T(x, x, 0) | β for every L; ∫ (tail − [β < 0]) = E(‖x‖Z) = 0 | holds | none |
| 7.3, 8.1 | I = ∅, Id(zero, (β)); (link) against 7.2 | Ψ = β, L·log e^(β/L) = β; card ρ·(Ψ − L·log card ρ − L·log count) → card ρ·L·(log r − log card ρ) | consistent | none |
| 9.1, 9.2 | T = (2), ℓ = 2; T = (12), (24); T = (1/ℓ) | soft = −1 < G·log 2; −2, −3; smoothed = 1 > 0 = val | holds | none |
| 10.1 | one leg, q letters, all 1 | copy = equality tensor, value W(k)·log q; rate log q exactly | holds | none |
| 10.3 | T = (n), S ⊇ primes of n, j = 0; S empty | Σ v_ℓ(n)·log ℓ = log abs(n) = h: equality; 0 ≤ h + j | holds | C04 |
| 11.1 Check | v = (1) with a row, column multiplied by ℓ | (ℓ) has no unit column: (prime) does not apply | Check misplaced | C05 |
| 11.2 Check | ((1 1), zero, zero, (0, 0)) and ((ℓ 1), …, (1, 0)) | icr = 0 and 1; both admissible | holds | none |
| 11.2 against its second owner | five clauses and the data | identical to EntropyProfilesAndGaussianModelsPartII 3.1 | two owners | R03 |

**Library declarations opened at the pin (Mathlib).** `Ultrafilter` (Order/Filter/Ultrafilter/Defs.lean); `Filter.hyperfilter`, `Nat.hyperfilter_le_atTop` (Order/Filter/Ultrafilter/Basic.lean); `Filter.curry` (Order/Filter/Defs.lean); `Filter.eventually_curry_iff`, `Filter.curry_le_prod` (Order/Filter/Curry.lean); `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.mgf_gaussianReal` (Probability/Distributions/Gaussian/Real.lean); `ProbabilityTheory.multivariateGaussian` (Probability/Distributions/Gaussian/Multivariate.lean); `MeasureTheory.Measure.ext_of_complexMGF_eq` (finite measures), `ProbabilityTheory.eqOn_complexMGF_of_mgf` (a probability measure; the mass 1 comes from step 3 of 1.3 at y = 0) (Probability/Moments/ComplexMGF.lean); `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`; `Algebra.GrothendieckAddGroup` (the additive form of `Algebra.GrothendieckGroup`, GroupTheory/MonoidLocalization/GrothendieckGroup.lean); `exists_extension_of_le_sublinear` (Analysis/Convex/Cone/Extension.lean); `padicNorm`, `padicValRat`, `padicValRat.mul`; `Nat.Prime`; `Subadditive.lim`; `Matrix.kroneckerMap`; `EuclideanSpace`. All 22 exist where the contracts say. Tau Ceti: `TauCeti.CoordTensor` exists (LinearAlgebra/CoordTensor/Basic.lean).

**Duplication audit.** Searched the open roadmaps and main by object for: sandwich theorem, subadditive doubling, Gaussian functional, Gaussian chart, limit functional, smoothed and regularised values, step-label enlargements, product-formula inequality, the Hahn–Banach lemma, binary model. The only shared object is the binary model (R03). The other "sandwich theorems" on main (LovaszThetaFunction, TopologicalCombinatorics) are different statements. RealisationOfMatrixRankFunctionals and the design of its Part II both leave "Euclidean tag functionals, Gaussian charts and the reading off of filtrations" to this roadmap. Neither pinned library has a sandwich theorem of this kind. No open pull request changes this roadmap or drops an id it cites.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, ArithmeticTensorPrices, CharacterizationsOfTheNormalLaw; shared: the model clauses and binary models, owner EntropyProfilesAndGaussianModelsPartII 3.1 (R03); nothing else shared (ArithmeticTensorPrices owns soft maxima and the product formula over number fields, which this roadmap uses in words only and does not restate).

**Supplier citations.** "base" is GaussianModelsFromPlanarPrices, read as its accepted design on the board; the others at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RealisationOfMatrixRankFunctionals 8.3 | yes | yes | complete strict system, monotone U, K, the formula |
| 1.1 | ContinuousRankLatticesAndFiltrations 1.3, 10.1, 10.3, 12.3 | yes | yes | (iv); intervals of sub-quotients complete |
| 1.2 | RealisationOfMatrixRankFunctionals 7.1, 7.2, 7.6, 8.3 | yes | yes | pull-backs, N′, shift law of N′ |
| 1.3 | RealisationOfMatrixRankFunctionals 8.2, 8.3 | yes | yes | first Check of 8.2 is the one-coordinate form |
| 1.3 | ContinuousRankLatticesAndFiltrations 1.3, 4.1, 4.2, 10.3, 12.3 | yes | yes | |
| 1.3 | EntropyProfilesAndGaussianModels 10.1 | yes | yes | γ_(p,q,r) |
| 1.4 | RealisationOfMatrixRankFunctionals 8.3 | yes | yes | |
| 4.1 | base 7.4, 8.1–8.6 | yes | yes | see R01 for what 8.1 does not give |
| 4.1 | RealisationOfMatrixRankFunctionals 7.1, 7.2, 7.4, 7.6 | yes | yes | entry bound, ultralimits |
| 4.2 | base 8.2, 8.3, 8.6(a), 9.5 | yes | yes | positions and constant of P_j(ξ) affine in ξ |
| 4.3 | base 7.4(a), 8.1, 8.5(b), 9.1–9.4 | yes | yes | |
| 4.3 | RealisationOfMatrixRankFunctionals 7.4; EntropyProfilesAndGaussianModels 4.3 | yes | yes | |
| 4.4 | base 7.4(a), 8.1, 8.2, 8.5(b), 9.1–9.5 | yes | yes | |
| 4.4 | EntropyProfilesAndGaussianModels 1.3, 2.1, 4.4, 5.3–5.6 | yes | yes | 𝒢 is defined in 2.1; Gram formula 5.6 |
| 5.1 | RealisationOfMatrixRankFunctionals 4.1, 4.2 | yes | yes | read preserves rel, sums, meets on the interval |
| 5.1 | ContinuousRankLatticesAndFiltrations 1.3, 3.1, 10.3, 12.3 | yes | yes | conditions (1)–(6) of 3.1 |
| 5.1 | EntropyProfilesAndGaussianModels 4.3, 5.4, 5.5 | yes | yes | ‖x‖ = 0 iff x = zero |
| 5.2 | RealisationOfMatrixRankFunctionals 1.3, 2.3, 3.1, 4.2, 8.3 | yes | yes | |
| 5.2 | ContinuousRankLatticesAndFiltrations 4.2, 10.1, 13.3 | yes | yes | |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII 4.2(f), 7.2 | yes | yes | the criterion; box sum = convolution |
| 5.2 | EntropyProfilesAndGaussianModels 10.1, 10.2 | yes | yes | |
| 6.1 | RealisationOfMatrixRankFunctionals 7.1, 7.6; EntropyProfilesAndGaussianModels 4.1, 5.4 | yes | yes | N01 for the Check |
| 6.3 | base 3.3, 8.1–8.6, 9.2–9.5 | yes | yes | mirror flat; 8.6(b) |
| 6.4 | RealisationOfMatrixRankFunctionals 4.2, 8.3; ContinuousRankLatticesAndFiltrations 9.2, 9.4, 13.3 | yes | yes | normal form 9.4(a); 13.3(a), (b) |
| 7.1 | RealisationOfMatrixRankFunctionals 4.2, 8.3; EntropyProfilesAndGaussianModels 8.1, 9.1, 9.2 | yes | yes | |
| 7.2 | EntropyProfilesAndGaussianModels 9.1, 9.2; ContinuousRankLatticesAndFiltrations 3.1, 10.2 | yes | yes | 9.2 needs the unit-column condition, which admissibility gives |
| 7.3 | base 7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1, 9.2 | yes | yes | |
| 8.1 | base 7.1, 7.2, 9.1, 9.2; EntropyProfilesAndGaussianModels 8.1, 9.1 | yes | yes | |
| 8.2 | RealisationOfMatrixRankFunctionals 8.3 | yes | yes | over R = ℚ |
| 9.1 | base 1.1, 2.1 | yes | yes | val ≥ 0 and val(c·T) = val(T) are in the API of 2.1 |
| 9.2 | base 1.1, 2.1 | yes | yes | |
| 9.3 | base 2.3, 7.1 | yes | yes | the six laws of a leg valuation |
| 10.1 | base 1.1, 2.1, 3.1, 4.2, 4.3 | yes | yes | |
| 10.2, 10.3 | base 3.1, 3.2, 4.3, 6.1–6.3, 8.4(b) | yes | yes | clause (v), near-minimality 6.3(b) |
| 11.1 | base 4.3, 6.2, 7.1, 7.2 | yes | yes | |
| 11.1 | EntropyProfilesAndGaussianModels 8.2–8.4, 9.6, 10.3 | yes | yes | see C05 for (prime) |
| 11.2 | base 6.2; EntropyProfilesAndGaussianModels 8.1, 8.4, 9.1 | yes | yes | R03 for the missing citation of Part II 3.1 |
| 11.3 | base 6.5 | yes | yes | existence of a certificate, by the base's own route |

**Completeness and organisation.** 31 targets, each with a locator, hypotheses and a `*Needs:*` line; every layer has its dependencies. Layers 1–3 are free of flats and come first by choice; 4 → 5 → 6 → 7 → 8 and 9 → 10 → 11 are forced by the `*Needs:*` lines (8.2 needs 4.3–7.3; 11.1 needs 3.2, 8.1, 9.2–10.3). No layer is named after a source folder and the README does not say it follows the source. No machine path, pull-request number or process word in the README.

**Lean form.** A design has no `Suggested.lean`; this lane does not elaborate, and nothing was elaborated.

Downstream use: "a binary model exists" (11.3; README Downstream consumers and the plan's consumers), 9 clauses: mass-one system over ℚ → ContinuousRankLatticesAndFiltrations 10.1, 10.2; paths on the binary alphabet → EntropyProfilesAndGaussianModels 1.1, 4.1; L² filtrations → ContinuousRankLatticesAndFiltrations 3.1; column functionals → EntropyProfilesAndGaussianModels 8.1; (move) → 5.2 with RealisationOfMatrixRankFunctionals 1.3 and EntropyProfilesAndGaussianModels 2.1; (normal) → EntropyProfilesAndGaussianModels 10.1; (add) → ContinuousRankLatticesAndFiltrations 7.1; (prod) → ContinuousRankLatticesAndFiltrations 13.3; (prime defect) → EntropyProfilesAndGaussianModels 8.4 with icr of its 9.1. The consumer's hypothesis, a binary seed model in the sense of EntropyProfilesAndGaussianModelsPartII 3.1, has the same nine clauses (R03).

Downstream use: "every positively homogeneous flat over ℚ has a realisation" (8.2), 4 clauses: flat and positive homogeneity → base 3.1; model clauses → 5.2; (link): T_(s,j), wt_(s,j), y_(j,L) → 7.3, Ψ → base 7.2, icr → EntropyProfilesAndGaussianModels 9.1, the curried filter → Mathlib `Filter.curry`; existence → 4.3, 4.4, 5.1, 5.2, 6.3, 6.4, 7.2, 7.3.

Downstream use: the product-formula inequality (10.3), 6 clauses: certificate → base 6.2; integral tensors → base 1.1; Spr → 10.1; W → base 3.4; smoothed_ℓ at the parameter G → 9.1, finite by 10.2 and 9.2; primes → Mathlib `Nat.Prime`.

## Not verifiable

- AAC26, PT/CardElim.lean (cited in the locator of 6.3 for the counting of tilted families): the sources service returned no text for its raw address; the manifest says the author read it as a web page. The statement of 6.3 itself was checked in PT/HFExistsFlat.lean.
- The steps the routes mark as outlined and as the source's (in 1.3, 1.4, 3.2, 4.3, 4.4, 5.2, 6.3, 6.4, 7.1, 7.3, 9.3, 10.2, 10.3, 11.1): I checked that each named file exists and contains statements of the kind described, not each proof step. The source's files are full Lean proofs with machine-made names, so a statement can be matched by its type only.
- The statements over every commutative ring (Layers 1 and 5, 6.1, 6.2, 6.4, 7.1, 7.2) and over every field (Layer 4): the source has them over ℚ. I checked that the supplier sections they rest on are stated at that generality (RealisationOfMatrixRankFunctionals 4.1, 4.2, 7.1–7.6, 8.3; base Layers 7–9), not the source's proofs at it.
- Ownership against open pull requests was checked for the 44 whose files were available.

## Source issues

- none

## For the human reviewers

- Licence: AAC26 is an unpublished GitHub repository; the manifest records Apache-2.0 from its NOTICE, which I did not open. Ten one-word clause labels coincide with field names of its structures (C02); no statement text is reused.
- Direction check: citing EntropyProfilesAndGaussianModelsPartII 3.1 from 11.2 yields the CYCLE line quoted in R03, drawn from a Scope sentence of that roadmap; whether the check or that sentence changes decides how R03 can be repaired.
- Not tested: PT/CardElim.lean of AAC26 could not be read (one of 55 files); the wording and arrangement checks cover the other 54.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5a50d99cff90d8d780383c9385d4425fdcc9426a", "job": "REV-DESIGN-GaussianModelsFromPlanarPricesPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
