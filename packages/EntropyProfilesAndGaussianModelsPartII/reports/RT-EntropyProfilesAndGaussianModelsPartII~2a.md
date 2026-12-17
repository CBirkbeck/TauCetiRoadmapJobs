<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37550#issuecomment-7821369792 -->
Red team round 2 pass a (claude) of 331fc36

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: mathematics (probability, lattices of submodules). Seed models, Gaussian geometries, representing pairs, power invariance and every headline target have one source, AAC26: a GitHub repository of machine-written Lean (commit 91ea0fd, 2026), unrefereed by its own manifest note and the README's reference list; no refereed source found in the README, its suppliers or the source files opened. Only the Lindeberg–Feller and Fano inputs are textbook. The pull request's author is not an author of AAC26.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 1 source (the statements of 3.1 (two), 6.4, 6.5(b), 7.2, 8.2, 8.3, 8.4, 8.5, the three parts of the route of 9.4, the docstring of `Alphabet.IsSeedModel` and the body of `Alphabet.stepSet`, against nine files of AAC26), none shared in prose: the files opened carry no docstring, so the comparison is of statements against code; one definition body (`Alphabet.stepSet`) coincides with the source's; largest share AAC26, 42 of 42 source lines; contents compared with AAC26: it has no table of contents, and its six folders do not map onto the eleven layers (Layers 2–4 and 6–9 draw on one folder): independent.

**Research link:** Layer 1 is a corollary of the Lindeberg–Feller theorem (MathematicalStatisticsAsymptotic 1.2). The headline targets are steps of the Lean development AAC26 (Alpöge; Sutherland, readable edition, 2026), project "abc, Roth, subspace, class groups"; the README names only planned roadmaps as users. Rests on the README and the AAC26 files read; no published result found.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline target rests on one machine-written, unrefereed Lean repository (AAC26); no refereed source states the central notions. This is round 2. All three findings of round 1 are repaired at this head, and so are its fourteen small corrections and format notes; no repair introduced a false statement. The full pass was run again: the 42 targets, the 85 declarations and the 80 supplier citations were re-resolved against the suppliers as they are now (two of them, and the base, have moved since round 1), and nine files of the source were opened to test the claims that its proofs use fewer hypotheses than it states. No stated result, Check or route sentence was found false. Accepted; two small corrections and two format notes, none blocking.

Source independence: 14 passages compared with 1 source (the statements of 3.1 (two), 6.4, 6.5(b), 7.2, 8.2, 8.3, 8.4, 8.5, the three parts of the route of 9.4, the docstring of `Alphabet.IsSeedModel` and the body of `Alphabet.stepSet`, against nine files of AAC26), none shared in prose: the files opened carry no docstring, so the comparison is of statements against code; one definition body (`Alphabet.stepSet`) coincides with the source's; largest share AAC26, 42 of 42 source lines; contents compared with AAC26: it has no table of contents, and its six folders do not map onto the eleven layers (Layers 2–4 and 6–9 draw on one folder): independent.

Research link: Layer 1 is a corollary of the Lindeberg–Feller theorem (MathematicalStatisticsAsymptotic 1.2). The headline targets are steps of the Lean development AAC26 (Alpöge; Sutherland, readable edition, 2026), project "abc, Roth, subspace, class groups"; the README names only planned roadmaps as users. Rests on the README and the AAC26 files read; no published result found.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: mathematics (probability, lattices of submodules). Seed models, Gaussian geometries, representing pairs, power invariance and every headline target have one source, AAC26: a GitHub repository of machine-written Lean (commit 91ea0fd, 2026), unrefereed by its own manifest note and the README's reference list; no refereed source found in the README, its suppliers or the source files opened. Only the Lindeberg–Feller and Fano inputs are textbook. The pull request's author is not an author of AAC26.

## Round 1 at this head

Every remark of the two passes of round 1, with the passage as it now stands.

| round 1 remark | status | the passage at this head, and how it was tested |
|---|---|---|
| pass a, F01 (P2): the route of 9.4 applied 8.3 to the lifted maps, which do not send zero to const_0 | repaired | Route of 9.4, third bullet: "Put F_n(zero) = const_0, F_n(x) = G_n(F_m(L^I_n x)) for a nonzero filtration x on I, and F_n(x) = G′_n(F_m(L^(I′)_n x)) for a nonzero filtration x on I′"; last bullet: "It contains zero, F_n(zero) = const_0, and icr_(F_n) → J on Q′-admissible systems. So 8.3 passes the formula to F." Compared with AAC26, SRI/GaussianSeedModelTop.lean lines 123–124 (the three cases of the map), 141–156 (distance at most 2η from the box sum of the two graded images) and 158–205 (error 2(card ρ + card κ)/(n + 1)); with SRI/CardBound2.lean lines 93–118 for the analytic lemma, whose bound Σ_j 2ξ·card(κ)·μ_z([g_j − 2ξ/ϱ, g_j + 2ξ/ϱ)) is the one the README writes. The refuting instance of round 1 now reads rank 1 at (zero, 0) on both sides, and is kept as the second Check |
| pass a, F02, and pass b, F01 (P2): the Check of 11.3 claimed 1/(v_2((i!)^i) + 1) ≤ 1/(i + 1) for every i | repaired | "which is at most 1/(i + 1) for i ≥ 2 (11.2(d)). At i = 1, D_1 = {1} and every piece is unmatched." i = 1: D_1 = {1}, 2·1 ∉ D_1; i = 2: 1/3 ≤ 1/3; i = 3: v_2(216) = 3, 1/4 ≤ 1/4; i = 4: v_2(24⁴) = 12, 1/13 ≤ 1/5 |
| pass a, C01, and pass b, C01: five definitions have no companion body | repaired | Conventions, Formal statements: "These two, `IsRankPreservingAction`, `SubspaceWord` and `SubspaceWord.wordValue` formalise notions that the suppliers state in prose only"; the module docstring says the same. Confirmed: none of the five names occurs in a supplier's companion file |
| pass a, C02: e commutes with "sums and column spans" | repaired | Route of 6.3: "with the truncated column spans v[U_N∘l] + O_φ^ρ = [v 1](⊕_i G(l_i, φ) ⊕ O_φ^ρ), since [v 1] has a right inverse". Recomputed: the right side is v[U_N∘l] + Σ_i v_i·O_φ + O_φ^ρ, and v_i·O_φ ⊆ O_φ^ρ for an integer column |
| pass a, C03: nearest pinned central limit theorem not named | repaired | Scope, Central limit theorems: "has real summands of one law and vector weights. For E = ℝ it is 1.2(a), but it gives neither (a) for vector-valued summands on a general E nor (b)." The pinned statement of `TauCeti.tendstoInDistribution_sum_smul_of_tendsto_vecMulVec` was read: real ξ with one law ν, weights in `EuclideanSpace ℝ κ`, Gram matrices tending to Q, limit with covariance Var(ν)·Q. No line number of the library file is in the README |
| pass a, N01, and pass b, N01: two contract lines | repaired | "4.1: finite measures on ℝ² are determined by their quadrant masses; used in 4.3"; "truncation and greatest closed lower bounds of decreasing families" (5.1(a) of LatticeSystemsWithRealScalingAndPlaces is that statement) |
| pass a, N02: L^I_ϱ zero = D_ϱ F(π_I) "for every ϱ" | repaired | Check of 9.2: "for ϱ > 0 and L^I_0 zero = zero … for every ϱ ≥ 0" |
| pass a, N03, and pass b, C02: the axiom labels are the source's | repaired | Sources paragraph: "and so are the axiom labels (move), (normal), (add), (prod), (chain), (scale), (lift), (dist lift) and (power) … which are field names of its structures". Confirmed for move, normal, add, prod at AAC26, SRI/RepresentsColumnFunctional.lean lines 27–34 |
| pass b, C03: levelwise convergence in 4.3(c) | repaired | "is controlled by d only on average over the level … monotonicity in the level upgrades convergence on average to every level. For x = zero, pull_k zero = zero." Tested: with levels b_k < a < c_k chosen where the averaged error is small, rd at a is at most the two errors plus rank(y_b) − rank(y_c), which the atomless limit makes small |
| pass b, C04: the Check of 9.4 on an empty set | repaired | "the least closed class … its members in κ coordinates are the V ⊗ W … rank(S ⊠ (V ⊗ W)) = rank(S)·dim V". Recomputed: S ⊠ (V ⊗ W) = S ⊗ V, a power of S |
| pass b, C05: restriction of scalars in the Check of 6.3 | repaired | "with R = E = ℚ, read over ℤ by restriction of scalars (4.5 there)"; the needs line carries "4.5, 6.1, used by the Check only" |
| pass b, N02: 38 names not in the README | repaired, with one slip | the list is there, and every declaration name of the Lean file now occurs in the README; four of the listed names are filed under a companion file that does not declare them (C01 below) |
| pass b, N03: a Check that the zero pattern of 8.4 is needed | repaired | Third Check of 8.4. Recomputed: for labels all equal to F y the column filtration at level b has rank E rank_ℚ(v_(S_t)), so J(s′) = E J(s with shifts β + t) = J(s) + card(ρ)·m(F y) = J(s), while rank((F y)_0) = 1/2 against 1. The source's proof (AAC26, SRI/SubEqApp.lean lines 128–131) uses exactly the direction "x_a = zero implies x′_a = zero", which this instance violates |

## C01 — Four names in the list of definitions "restated with the same bodies as in their companion files" have no such body in the file the list names

A reader who opens the companion files to compare bodies, as the first bullet of "Formal statements" invites (README line 62), finds nothing for four of the names. `upperBlockMatrix` and `columnScaled` are listed under "From the base … (8.1)", but the companion file of EntropyProfilesAndGaussianModels declares neither: its 8.1 states the block systems and the column scalings in prose, and its column axioms are not in its Lean file at all (I searched the file at each of its three states on the board and at its open head; it has `HasUnitColumns` and no matrix construction). `constFiltration` and `filtrationDilation` are listed under "From ContinuousRankLatticesAndFiltrations … (3.2, 3.3)"; the notions are those of 3.2 and 3.3 there, but the two definitions are in the companion file of ContinuousRankLatticesAndFiltrationsPartII, as the base's own Conventions say, and not in that of ContinuousRankLatticesAndFiltrations. The other 36 names of the list do agree body for body with the file the list names (compared mechanically, comments stripped).

Would read correctly with `upperBlockMatrix` and `columnScaled` moved to the sentence that follows ("The base notions that the base states in prose only are given there too"), and with "from the companion file of ContinuousRankLatticesAndFiltrationsPartII" added for const_c and the dilations. No declaration changes.

## C02 — The route of 6.5 uses the scaling flow of LatticeSystemsWithRealScalingAndPlaces 4.4, which no needs line and no contract line names

An implementer of 6.5 who gathers the sections its needs line lists (3.2, 3.3, 4.1–4.3 there, line 654) has no statement that scale_t commutes with images, sums and S ∩ g⁻¹B on closed subspaces, that it preserves rel, or that scale_s∘scale_t = scale_(s+t). The route uses all three: "scale_t commutes with them on closed subspaces" in (a) (line 650); the rank–nullity step of (a), which compares rel(Y, D) with rel(scale_t Y, scale_t D); and "hence q·U(x) = scale_t(U(x))" in (b), which inverts scale_(−t). They are 4.4(b), 4.4(c) and 4.4(a) of that roadmap, read at its open head; the axioms (C2), (C3) of 4.1 do not state them. The statement of 6.5 is not affected: I rederived (a) with 4.4 (a scaled S meets ker q in a closed subspace below every scale_φ(o^ι), hence 0; then q(S ∩ g⁻¹B) = qS ∩ g⁻¹(qB) and 4.4(b) finish).

Add "4.4" to the needs line of 6.5, to the line for 4.1–4.3 in the supplier contracts and to the Dependencies paragraph of Layer 6. No new roadmap is cited, so the direction of supply does not change.

## N01 — In 5.4 the copy ι_c with ι_c(I) disjoint from I is credited to base 4.7(e), which states the injectivity of (c, n) ↦ ι_c(n) and not this; it follows from the formula ι_c(a, b) = (a, ⟨c, b⟩) of 4.7 for c larger than every second coordinate in I, since `Nat.pair` c b ≥ c. Cite 4.7 and say so in half a sentence (line 481).

## N02 — Sections cited by a Check only are marked in the needs lines of 6.3 and 8.4, and not in four others: base 9.3 in the Check of 3.1, LatticeSystemsWithRealScalingAndPlaces 3.2 in the Check of 6.4, base 5.5 in the second Check of 8.4, and base 4.4 in the Check of 8.5. One style for all would let a reader see at once what a route needs.

## Supplier citations

One row for each roadmap cited by each needs line. Heads read this round: EntropyProfilesAndGaussianModels (the base) at the head of its open roadmap pull request (578e744), which adds that folder; its section numbers and every statement used here agree with its last package state on the board, the differences being prose and needs lines, all read. ContinuousRankLatticesAndFiltrations at 6bd1b31 and RealisationOfMatrixRankFunctionals at e4af498, unchanged since round 1. ContinuousRankLatticesAndFiltrationsPartII at 6d5d3bc and LatticeSystemsWithRealScalingAndPlaces at 2a3a659, both moved since round 1; the changes were read and touch no cited section (in the first, an ownership paragraph and 7.2(a), where this roadmap uses 7.2(b); in the second, a Lean line under 9.1). The three roadmaps on main at main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | 4.7: finite S, size-preserving injections, weights w_c > 0 with square sum 1 |
| 1.2 | MathematicalStatisticsAsymptotic 1.2 | yes | yes | on main; the pinned `TauCeti.tendstoInDistribution_sum_of_lindeberg` read: independent centred L² rows, covariances tending to S, Lindeberg sums tending to 0, singular S allowed |
| 1.3 | EntropyProfilesAndGaussianModels 10.1 | yes | yes | 10.1: γ_(p,q,r) is the centred Gaussian law with covariance entries p², pq, q² + r² |
| 2.1 | EntropyProfilesAndGaussianModels 3.1–3.3 | yes | yes | 3.2: Y ≤ Y′, Y supported on I and H_I(Y) ≤ H_I(Y′) give Y = Y′; 3.3(a), (c) |
| 2.1 | ProbabilisticAndMetricNumberTheory 5.1a | yes | yes | on main; `TauCeti.labelEntropy_pair_eq_add` and `TauCeti.condLabelEntropy` are in the pinned file |
| 2.2 | EntropyAndSourceCoding 1.3 | yes | yes | on main; H(X given Y) ≤ h(Pₑ) + Pₑ·log(card A − 1) for every estimator; the open pull request that appends 1.4 to that layer leaves 1.3 as it is |
| 3.1 | EntropyProfilesAndGaussianModels 4.1, 7.1, 8.1, 8.4, 9.1, 10.1 | yes | yes | 8.4 (PD at primes, star for finite sets of primes), 10.1, 7.1(a) |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1, 13.3 | yes | yes | 13.3: two sets of one-coordinate subspaces are independent when their generated families are, as the Lean field states |
| 3.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | statement read at the head named above |
| 3.2 | EntropyProfilesAndGaussianModels 4.2, 5.3, 10.3 | yes | yes | 5.3(c), (d); L^I_ϱ zero = D_ϱ F(π_I) recomputed from 4.2 |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes | 4.1(b), 4.2(a), 4.2(f): both hypotheses of the criterion hold as equalities |
| 3.3 | EntropyProfilesAndGaussianModels 8.3–8.5, 9.5, 9.6, 10.3 | yes | yes | 9.5 equality for independent closed classes; 9.6 unit over a ℚ-algebra; context as 8.3 states it |
| 3.4 | EntropyProfilesAndGaussianModels 8.2 | yes | yes | 8.2: a row allocation exists only if no row of v vanishes |
| 4.1 | EntropyProfilesAndGaussianModels 1.1, 1.2, 4.1 | yes | yes | (i)–(vii) of 4.1 checked for the pulled path |
| 4.2 | EntropyProfilesAndGaussianModels 5.3, 10.3 | yes | yes | statement read at the head named above |
| 4.2 | ContinuousRankLatticesAndFiltrations 5.1, 5.2 | yes | yes | statement read at the head named above |
| 4.3 | EntropyProfilesAndGaussianModels 5.3, 8.7, 9.3, 10.1 | yes | yes | 8.7 asks CA(Q, f) and f ≤ J; the bound of 9.3 asks ϑ = 0 and m(y′) = 0 |
| 4.3 | ContinuousRankLatticesAndFiltrations 4.1, 5.2, 6.2, 13.3 | yes | yes | 5.2 is a bound for the integral over the level, as the route now says |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | statement read at the head named above |
| 4.3 | RealisationOfMatrixRankFunctionals 3.3 | yes | yes | 3.3: rd(w(U), w(V)) ≤ sum over the occurrences of generators |
| 5.1 | EntropyProfilesAndGaussianModels 2.2, 4.2, 4.6, 10.1, 10.2 | yes | yes | statement read at the head named above |
| 5.1 | ContinuousRankLatticesAndFiltrations 10.1, 12.1 | yes | yes | 12.1: an action by rank-preserving morphisms is a homomorphism to the automorphisms that preserve rank |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes | statement read at the head named above |
| 5.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | statement read at the head named above |
| 5.2 | EntropyProfilesAndGaussianModels 4.4 | yes | yes | statement read at the head named above |
| 5.2 | ContinuousRankLatticesAndFiltrations 9.3, 9.4, 12.1 | yes | yes | statement read at the head named above |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | statement read at the head named above |
| 5.3 | EntropyProfilesAndGaussianModels 4.5, 5.3, 5.5, 8.5, 10.3 | yes | yes | 4.5 (L^I_1 N_I(⊤) = zero), 5.3(c), (d), 5.5 (additivity on disjoint sets) |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2, 9.1, 9.2 | yes | yes | 4.2(a); 9.1; 9.2(b), (d): the cancellation set is stable under ∗ |
| 5.4 | EntropyProfilesAndGaussianModels 2.3, 3.3, 4.5, 4.7, 5.3 | yes | yes | 2.3, 3.3(b), (c), 4.7(a), 5.3(e) state what is used; 4.7(e) is cited for a copy disjoint from I, which follows from the formula of 4.7 and not from (e) (N01) |
| 5.5 | EntropyProfilesAndGaussianModels 2.4, 7.1, 7.3 | yes | yes | 7.3(b) with const_0 in two slots gives 2(‖z‖² − m²) |
| 5.5 | ContinuousRankLatticesAndFiltrations 5.1, 5.2, 6.4, 9.4, 13.3 | yes | yes | 6.4(a): the approximating finite-step filtrations take the values ⊤, ⊥ or values of y |
| 6.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | statement read at the head named above |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 3.1, 3.3 | yes | yes | (L1)–(L7), chain and tails, in the directions of (f4)–(f6); 3.3(c) for powers |
| 6.1 | RealisationOfMatrixRankFunctionals 2.1, 3.3, 3.4 | yes | yes | statement read at the head named above |
| 6.2 | RealisationOfMatrixRankFunctionals 2.3, 9.1, 9.4, 9.5 | yes | yes | o_φ = sh_(−φ)(o); rel(O_φ^ρ, O_φ′^ρ) = card(ρ)(φ′ − φ) for φ ≤ φ′; (r8) as φ → −∞; (f3)–(f6) recomputed from 9.5 |
| 6.2 | LatticeSystemsWithRealScalingAndPlaces 3.1–3.3 | yes | yes | 3.2: ind(shift_s o) = s, so ind(O_φ^ρ) = −card(ρ)·φ |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1, 4.3, 10.1, and 4.5, 6.1, used by the Check only | yes | yes | 10.1: e commutes with shifts, images under right-invertible matrices, A ∩ t⁻¹B and ⊕; (C2), (C3), (C6) of 4.1; 4.3(b); 4.5 and 6.1 in the Check |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | statement read at the head named above |
| 6.3 | RealisationOfMatrixRankFunctionals 9.5 | yes | yes | statement read at the head named above |
| 6.4 | EntropyProfilesAndGaussianModels 4.2, 5.3, 5.5, 8.1–8.6 | yes | yes | 8.6 (diagonal bound) and the axioms of 8.3 give (r1)–(r8) of the tag form; recomputed |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 4.1, 4.3 | yes | yes | 4.3(c): lattice exactly when rel(o, S) is finite; ind(trunc_φ A) → ind(A) |
| 6.4 | RealisationOfMatrixRankFunctionals 9.1 | yes | yes | 9.1: the twelve axioms; label-increasing matrices match the hypothesis of mono for the tag order |
| 6.5 | EntropyProfilesAndGaussianModels 8.1, 8.4 | yes | yes | statement read at the head named above |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 3.2, 3.3, 4.1–4.3 | yes | yes | yes for the sections listed; the route also uses 4.4, which is not listed (C02) |
| 6.5 | RealisationOfMatrixRankFunctionals 3.4 | yes | yes | statement read at the head named above |
| 6.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | statement read at the head named above |
| 7.1 | EntropyProfilesAndGaussianModels 8.5, 9.1 | yes | yes | statement read at the head named above |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.4, 12.5 | yes | yes | statement read at the head named above |
| 7.2 | EntropyProfilesAndGaussianModels 4.2, 8.3–8.5, 9.1, 10.1 | yes | yes | statement read at the head named above |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 4.2, 5.1, 5.3, 9.1–9.3 | yes | yes | 4.2 (pure, lr, trivial scalar condition); 5.1(a); 5.3; 9.1, 9.2, 9.3(b): mass 1 over ℚ, rank ρ(S) = lr(S), ρ commutes with sums and images |
| 7.2 | ContinuousRankLatticesAndFiltrations 10.1, 12.5 | yes | yes | statement read at the head named above |
| 8.1 | EntropyProfilesAndGaussianModels 5.3, 5.5, 8.4, 9.3, 9.4 | yes | yes | 9.3: icr((1 1), (y, y′), (0, ϑ)) = ∫ max(s, t + ϑ) dν; 9.4 convexity; 5.5: norm 0 only for zero |
| 8.1 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | statement read at the head named above |
| 8.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes | statement read at the head named above |
| 8.2 | EntropyProfilesAndGaussianModels 8.7 | yes | yes | statement read at the head named above |
| 8.3 | EntropyProfilesAndGaussianModels 9.7 | yes | yes | 9.7: labels by elements of A or const_0, no atom in the limit, conclusion for labels (a, level) or W |
| 8.3 | RealisationOfMatrixRankFunctionals 1.3, 3.2 | yes | yes | 3.2: every matrix over R and labels in Λ ∪ {∗}; over ℚ integer matrices suffice (its Check) |
| 8.4 | EntropyProfilesAndGaussianModels 9.7, and 9.4, used by a Check only | yes | yes | 9.7 on the constant filter; 9.4 (raise) in the Check |
| 8.5 | RealisationOfMatrixRankFunctionals 2.1, 3.1, 3.3 | yes | yes | statement read at the head named above |
| 8.5 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 12.1, 12.5 | yes | yes | statement read at the head named above |
| 8.5 | EntropyProfilesAndGaussianModels 8.3 | yes | yes | 8.3: move |
| 9.1 | EntropyProfilesAndGaussianModels 8.4, 8.5 | yes | yes | statement read at the head named above |
| 9.2 | EntropyProfilesAndGaussianModels 4.4, 4.5, 5.3, 8.4–8.6, 9.5 | yes | yes | 4.4 (lifts nonnegative for large ϱ), 4.5 (sum law, D_ξ L^I_ϱ = L^I_(ξϱ) D_ξ), 5.3(d), 9.5 (decrease when m(z) = 0) |
| 9.3 | EntropyProfilesAndGaussianModels 4.5, 5.3, 5.5, 7.3, 10.3 | yes | yes | 7.3(b): the cross term vanishes since the first moments are 0 |
| 9.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes | statement read at the head named above |
| 9.4 | EntropyProfilesAndGaussianModels 4.3–4.5, 7.1, 7.4, 9.4, 9.5, 10.3 | yes | yes | 4.3 (larger sets, the empty set), 7.4 (frames and graded images are independent closed classes), 9.4, 9.5, 10.3 |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.4, 13.3 | yes | yes | 12.4(b): graded system and its lax morphism |
| 9.5 | EntropyProfilesAndGaussianModels 8.5 | yes | yes | statement read at the head named above |
| 10.1 | EntropyProfilesAndGaussianModels 4.7, 7.1, 7.3 | yes | yes | 4.7(a), (b), (e); 7.3(a) |
| 10.1 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | statement read at the head named above |
| 10.2 | EntropyProfilesAndGaussianModels 4.7, 5.5, 8.4–8.6 | yes | yes | 4.7(c), (d); 5.5: ‖T_W x‖ = ‖x‖; 8.6 |
| 10.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | statement read at the head named above |
| 10.3 | EntropyProfilesAndGaussianModels 4.7, 10.2, 10.4 | yes | yes | 10.4: convergence of orthant masses and of integrals of bounded continuous functions identify the limit; 10.2 moments |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | statement read at the head named above |
| 11.1 | EntropyProfilesAndGaussianModels 1.2, 2.1, 2.2, 4.1 | yes | yes | 2.2(b), 4.1(vi), (vii) |
| 11.2 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | 4.7: ι_c(a, b) = (a, ⟨c, b⟩) |
| 11.3 | EntropyProfilesAndGaussianModels 4.5–4.7, 5.5, 8.3 | yes | yes | 4.7(a), (c); 5.5; 8.3 (move) |
| 11.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | statement read at the head named above |
| 11.5 | EntropyProfilesAndGaussianModels 4.6, 5.5, 10.1, 10.2 | yes | yes | 5.5: ‖pow_c(x)‖ = ‖Σ_j x_j‖ and norm 0 only for zero |

The citations in the Conventions were resolved as well: ContinuousRankLatticesAndFiltrations 10.1–10.2, 9.4, 12.5; its Part II 7.2 (the box sum is convolution, 7.2(b) there); RealisationOfMatrixRankFunctionals 2.1 (words and their values, with U_∗ = W) and 1.3; LatticeSystemsWithRealScalingAndPlaces 3.1, 3.2, 4.1, 4.2. ClassicalErgodicTheory 4.1 (Rokhlin distance, item 6), StandardDistributions 7.12 and the Tau Ceti file named beside them exist and say what the boundary paragraphs report.

## Dependency check

The direction check on the README against the merge order prints `depcheck: 39 roadmaps, 130 edges, 0 problem(s)`: no UPWARD, CYCLE or moved line. Every roadmap cited as a supplier is on main or earlier in the merge order; the base is the entry just before this roadmap. The roadmaps named as planned (RealisationOfMatrixRankFunctionalsPartII, ArithmeticGaussianGeometries, GaussianModelsFromPlanarPricesPartII, ArakelovDegreesOnArithmeticGaussianGeometries, PrimePowerFiltrationSystems, HeightsOfFilteredBinaryForms) exist neither on main, nor as open pull requests, nor as board packages; the README calls each "planned" and no needs line cites one.

The record of the planned supplier statement names Layer 6 of this roadmap, section 6.4, "Closed systems representing a column functional", which is the heading in the README. Its natural supplier is not a roadmap of the repository yet, so stating it here is the rule. 6.4 with 6.5(c) gives what the plan asked: a closed system over ℤ, U(zero) = o, log index f(s) on Q-admissible systems, dense generation, and the trivial scalar condition under unit. The README and the Lean file contain no gap token and no "must provide" line.

## The Lean file: declarations

The file has no `variable` and no `include` line, so each declaration carries its binders; I read each signature against its README statement. No Lean was run in this pass; the comparison is of the source text, and the elaborated types recorded for this head show no lost binder. 9 theorems, each with `sorry`; no `sorry` in a definition, no `set_option`, no `lemma`.

| declarations | section | context | values computed | result |
|---|---|---|---|---|
| `relRank` … `colSpan` (12) | suppliers | lattice or module binders in each signature | bodies equal to the suppliers' companion files (mechanical comparison); `constFiltration`, `filtrationDilation` are in the Part II file (C01). const_0 ∗ y = y by left continuity | sound |
| `Alphabet` … `Alphabet.IsGaussianOnChains` (26 restated from the base) | base | `A : Alphabet.{u}` | bodies equal to the base's file. Filtration on ∅: agreeOn ∅ = ⊤ forces x_t = ⊤ for t > 0, agreeOff ∅ = ⊥ forces x_t = ⊥ for t ≤ 0: zero. A path that is a filtration on two disjoint sets and nonnegative is zero (π_I ⊔ π_(I′) = ⊤) | sound |
| `Alphabet.binary`, `.mixed`, `.pathTransport`, `.IsFiniteRenaming`, `.IsFinitelySupported`, `.IsNonnegFiltration`, `.oneStepPath`, `.pathLift`, `.pathFamilySum` | base 1.1, 2.1, 4.1, 4.2 | `A` | `IsFiniteRenaming` is closed under products and inverses (a renaming on I is σ × id for a permutation σ of Ω_I); pathLift I ϱ zero is ⊥, π_I, ⊤ on t ≤ 0, 0 < t ≤ ϱ, t > ϱ, which is D_ϱ F(π_I); empty family sum is zero | sound |
| `Alphabet.BlockCopyDatum`, `.blockPower` | base 4.6 | `A` | zero family ↦ zero (transport, dilation by 1/√q > 0 and sums fix zero); numBlocks = 0 ↦ zero on both sides of (power) | sound |
| `Alphabet.ColumnMap`, `.IsAdmissibleSystem`, `upperBlockMatrix`, `columnScaled`, `.SatisfiesColumnAxioms`, `.SatisfiesPair`, `.SatisfiesScale`, `.SatisfiesUnit`, `IsRowAllocationOf`, `allocationEntropy`, `.SatisfiesPrimeDefect`, `.SatisfiesGaussianAxioms` | base 8.1–8.4 | shapes `Fin m × Fin n` | each field against base 8.3, 8.4. Consistency of star with prime and unit on one instance: s = ((1 ℓ), (x, x), (0, 1)) has J = 1, Δ_ℓ = 0, subgradient (0, 1), allocation (0, 1), E = log ℓ: log ℓ ≤ log ℓ + ε. For Q = {zero}, rank over F_p in place of ℚ satisfies CA, pair and scale and fails unit at (1 p), shifts (0, ϑ), ϑ > 0: 0 against ϑ; so unit is what puts the system over ℚ | sound |
| `Alphabet.colRankMap`, `Alphabet.stepSet`, `generatedFamily`, `IsRankDense`, `IsRankPreservingAction`, `HasGaussianQuadrants`, `SubspaceWord`, `SubspaceWord.wordValue` | base 9.1, 10.2; suppliers in prose | `R`, `W`, `e : L ≃o DistOneCoord D` | `generatedFamily` against ContinuousRankLatticesAndFiltrations 9.4 (contains 𝒰 in one coordinate and 0; closed under ∩, +, images, preimages); every word has a finite coordinate type (atoms in `Unit`, `zeroWord` and both matrix constructors ask finiteness); the action asks multiplicativity on a set closed under inverses, so each φ_g is an automorphism, as 12.1 there asks | sound |
| `weightedLaw`, `tendsto_integral_weightedLaw` | 1.1, 1.2 | E finite-dimensional inner product space, Borel; μ probability, `MemLp id 2 μ`, mean 0; γ Gaussian, mean 0, `covarianceBilin γ = covarianceBilin μ` | empty S_i excluded by Σ w² = 1; Lindeberg sum ≤ ∫ over ‖ξ‖ > ε/max w of ‖ξ‖²; tails of f⁺ from those of ‖z‖²: ∫ over f⁺ ≥ R of f⁺ ≤ 2C ∫ over ‖z‖² ≥ R/C − 1 of ‖z‖² once R ≥ 2C; density ∝ (1 + abs z)^(−4): ∫ abs(z)³ diverges logarithmically | sound |
| `Alphabet.IsRepresentation`, `Alphabet.IsSeedModel` | 3.1 | ℚ-module W | fields against 3.1 and against the source's two structures (AAC26, SRI/RepresentsColumnFunctional.lean lines 23–44): mass 1, zero ↦ const_0, icr = J on admissible systems; move for every integer matrix, chain law, add and prod on nonnegative filtrations, PD | sound |
| `Alphabet.IsSeedModel.exists_of_countable` | 4.3 | binary seed; `A` with `Countable A.Coord` | empty coordinate type: one path, F′ ≡ const_0, p = q = r = 0. F′ ≡ const_0 is not a seed model when some coordinate exists (rank((F x)_a) = P(‖x‖Z ≥ a) is asked), so the conclusion is not free | sound |
| `Alphabet.IsGaussianGeometry` | 5.1 | commutative ring R | (lift) at ϱ = 0: `filtrationDilation 0` is const_0 and pathLift I 0 x = x on a filtration on I; opposite pair at I one coordinate of size 2: p = (log 2)^(1/2), q = −p, r = 0 satisfies (normal) | sound |
| `Alphabet.exists_isRepresentation` | 7.2 | W, L in the universe of the alphabet | tags are pairs of a path and a real, in `Type u`; ℤ in `Type 0`; the realisation of RealisationOfMatrixRankFunctionals 9.4 lies in the larger universe, u. Q = {zero}: v = [[1,0,1],[0,1,1]], shifts (0, 0, ϑ): the axioms give J ≥ max(ϑ, 0) by a row operation and the diagonal bound, the value of icr | sound |
| `Alphabet.IsRepresentation.tendsto_rel_wordValue` | 8.3 | filter l; `hmass'`, `hF'₀` present | matches AAC26, SRI/SubEqApp.lean lines 113–120 hypothesis by hypothesis (mass 1 for every i, zero ↦ const_0, Q′ ⊆ Q with zero); both negative controls recomputed: ranks 0 against 1 | sound |
| `Alphabet.IsRepresentation.rel_colSpan_eq` | 8.4 | `∃ a₀`, the iff on zero | matches lines 141–147 there; x′ = x: tautology; the zero pattern: ranks 1/2 against 1 | sound |
| `Alphabet.IsRepresentation.exists_action` | 8.5 | `IsRankDense` hypothesis | matches lines 171–174 there; the proof there uses move of the column axioms and nothing else of GF | sound |
| `Alphabet.IsRepresentedModel`, `Alphabet.IsSeedModel.exists_isRepresentedModel` | 9.1, 9.5 | mixed alphabet; W′, L′ in universe 0 | lift at ϱ = 0 reads F x = const_0 ∗ F x; at x = N_I(⊤), ϱ = 1: opposite pair | sound |
| `Alphabet.IsPowerInvariant`, `Alphabet.IsPowerInvariantModel`, `Alphabet.IsRepresentedModel.exists_isPowerInvariantModel`, `Alphabet.IsPowerInvariantModel.exists_isGaussianGeometry` | 11.3–11.5 | mixed alphabet | every field of `IsGaussianGeometry` traced to a field of the model, to 8.1(e), 8.4 or 8.5. For (power): 8.4 with index type κ and one more index carrying zero; the hypothesis at a labelling that uses that index is power invariance at a zero family, and blockPower of zeros is zero. The chain law for all p, q, r follows since the Gaussian quadrant mass depends on (p², pq, q² + r²) only | sound |

Headline theorems of the README: the weighted central limit theorem (1.2), representation (7.2), rigidity (8.3, 8.4, 8.5), the existence chain (4.3, 9.5, 11.4, 11.5). All nine are stated; none is forced through a stand-in. One-tactic probe, by reading: no theorem follows from a definition or from one library lemma (the nearest pinned statement, `TauCeti.tendstoInDistribution_sum_smul_of_tendsto_vecMulVec`, gives neither vector-valued summands nor growing test functions); every definition is used by a headline. No padding.

## The README: targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 | w = (1/√2, 1/√2), Rademacher; one weight | masses 1/4, 1/2, 1/4 at −√2, 0, √2, variance 1; μ_w = μ | true | none |
| 1.2 | μ = δ_0; heavy tail (1 + abs z)^(−4) | both sides f(0); third moment infinite, second finite | true | none |
| 1.3 | Σ₁₁ = 0; Σ all ones | (0, Σ₂₂^(1/2), 0); (1, 1, 0), law of (Z, Z) | true | none |
| 2.1 | binary J = {0, 1}: Y = π_({0}), Y′ = π_({1}); Y = π_J, Y′ = ⊤ | 2(log 2)^(1/2); (2 log 2)^(1/2); Rokhlin bounds √(a + b) ≤ √a + √b ≤ √(2(a + b)) | true | none |
| 2.2 | the Check; I = ∅ | H(L′) = 0.5623, H(L, L′) = 1.0397, 0.4774 and 0.3466 against h(1/4) = 0.5623; one class, both entropies 0 | true | none |
| 3.1 | (move) at v = (0); identity systems | 0 = 0; Σ(m(F x_j) + β_j) | true | none |
| 3.2 | ϱ = 0; x = zero | const_0 ∗ F x = F x; both sides ϱ·F(F(π_I)); ⟨w, y⟩ + ⟨w, z⟩ = ϱ²H(I) + 2ϱ⟨F(π_I), x⟩ + ‖x‖² = ‖y ∗ z‖² | true | none |
| 3.3 | pair at x = x′; context | max(ϑ, 0); equality case of base 9.5 with m(F x′) = 0 | true | none |
| 3.4 | v = (1 1); trivial filter | allocations (λ, 1 − λ), E continuous, 0 at λ = 0; a nontrivial filter is assumed and needed | true | none |
| 4.1 | size 2; size 3 with k = 2, 3; s(n) > 2^k | leading digit; letters 0,0,1,2 and 0,0,0,1,1,1,2,2, one disagreement in 8; some letters taken 0 = ⌊2^k/s⌋ times | true | none |
| 4.2 | one step, Y ≤ Y′, dilated by T; x′ = zero | d = T·(H(Y) − H(Y′))^(1/2) = T·e_I, equality in the input lemma; d = T·H(Y)^(1/2) | consistent | none |
| 4.3 | bin(n, 0) = n on I; x = zero | pull_k x = x; pull_k zero = zero | true | none |
| 5.3 | I one coordinate of size 2; (d) | log 2 + log 2 − 2 log 2 = 0; F x′ in the cancellation set since both pairings vanish | true | none |
| 5.4 | two binary coordinates; Y ≤ Y′ | d² = 2 log 2 ≤ e² = 4 log 2; d² = H(Y) − H(Y′) = e² | true | N01 |
| 5.5 | y = const_c; the constants | fixed, m = c; d(y, const_(m(y))) < ε + √2·ε + ε | true | none |
| 6.1 | one-point index set; group law | rel(o, o) = 0 ≠ s; shift_s(e(G∘σ_t)) = e(G∘σ_s∘σ_t) by renaming generators | true | none |
| 6.2 | (f3)–(f6) for G(x, φ) = U(x) + O_φ | rel(O_(−s), O_0) = s; rel(U(x) + O_φ₀, O_(−φ)) → 0 by (r8); κ empty: −card(ρ)·φ | true | none |
| 6.3 | T = ℝ, v = (1), φ = 0; (2), (3) from truncations | max(0, x) on both sides; trunc_φ U(o) = scale_min(0,φ)(o) = trunc_φ(o); (C3) with t = −ϑ gives (3) | true | none |
| 6.4 | tag form (r1)–(r3), (r8); one column | −ρφ + ρφ = 0; mono both ways; raise; r_φ = f(T(x, zero, ϑ)) − ϑ with ϑ = −φ − β, between 0 and G(‖x‖, ϑ); f(s_φ) − f(s) ≤ E max(dZ, −φ − β) = G(d, β + φ) → 0 as φ → +∞ | true | none |
| 6.5 | q = 1, t = 0; q = 0; (b) with labels zero and x | every S scaled; impossible; equal truncations | true | C02 |
| 7.1 | Q = {zero} | least system, Sub(1) = {0, W} | true | none |
| 7.2 | x = zero in step 3; hypotheses used by the source | S_β = o for β ≤ 0 (lr 1), 0 for β > 0 (lr 0); AAC26, SRI/IdealBound.lean lines 52–71 and SRI/CoordLeWithZero.lean line 168 use the column axioms, pair, scale and unit only | consistent | none |
| 8.1 | (a) at zero, zero; (c); (d) | max(ϑ, 0); ∫_0^∞ max(u − ϑ, 0) dϑ = max(u, 0)²/2; 4∫_0^∞ G = d²; G(1, 0) = 0.399 ≤ 1 | true | none |
| 8.2 | s = s′; f = J on identity systems | 0 ≤ 0; β = β | true | none |
| 8.3 | constant filter; F_i(x) = const_(−1/i); F_i(zero) = const_(−1/i) | trivial; ranks 0 against 1 with icr within card(κ)/i; ranks 0 against 1 | true | none |
| 8.4 | x′ = x; x′ = g·x; zero pattern | tautology; ‖g·x‖ = ‖x‖; 1/2 against 1 | true | N02 |
| 8.5 | g = 1; disjoint support | identity; steps fixed | true | none |
| 9.2 | independence of I; scale; x = zero | context removes L^(I′∖I)_ϱ zero; D_ξ L^I_ϱ = L^I_(ξϱ) D_ξ gives J(D_ξ s) = ξJ(s); max(ϑ, 0) | true | none |
| 9.3 | (c) | d(A ∗ B₀, A₀ ∗ B)² = ‖x‖² + ‖x′‖²; ⟨F(x + x′), F x⟩ ≥ ‖x‖² from d ≤ ‖x′‖; criterion holds with equality of norms | true | none |
| 9.4 | F_n at zero; x_i on I; I′ = ∅ | const_0; within 1/(n + 1) of the box sum; least class | consistent | none |
| 10.1 | one copy; x = x′ | both sides ν; diagonal Gaussian is stable since Σ w² = 1 | true | none |
| 10.2 | bound of (a); pair | Σ_i ‖T_W x_i‖ = Σ_i ‖x_i‖; variance of s − t is d² | true | none |
| 10.3 | x′ = x; x′ = zero; transfer of lift | (p − q)² + r² = 0; (‖x‖Z, 0); ⟨y ∗ z, y⟩ + ⟨y ∗ z, z⟩ = ‖y ∗ z‖² | true | none |
| 11.1 | one block; equal targets; overlap of some A_p with some B_(p′) | h = g_p; impossible; allowed, since only the A_p among themselves and the B_p among themselves are disjoint | true | none |
| 11.2 | D_2; {1}; a/b | 1/3; ratio 2; (a/b)·D ∆ D ⊆ (1/b)·(a·D ∆ D) ∪ (1/b)·(D ∆ b·D); Mathlib's `IsFoelner` read: eventually measurable, measure neither 0 nor ∞, ratio → 0 | true | none |
| 11.3 | weights; indices; unmatched mass | (#D·d·q)^(−1/2) on both sides; k′q + k < dq; (bad d)/#D ≤ δ on both sides | true | none |
| 11.5 | trivial datum; zero family | same expression; pow_c of zeros is zero | true | none |

## Verified sound

- Declarations read: 85 (80 top-level), all of them; 38 restated bodies compared mechanically with the companion files of the base and the suppliers at their current heads (36 agree with the file the README names, two with the Part II file: C01).
- Targets read: 42 of 42. Checks: 71 read against their sections; 40 recomputed on their instances (among them all Checks changed or added by the repair); none false, none vacuous.
- Supplier citations: 80 rows above; every cited section exists at the head named and states what is used, with the one omission of C02.
- Pinned declarations: the Tau Ceti and Mathlib names of the README exist at the pins under the names and files given (grep); the statements of the two central limit theorems, of the two uniform-integrability lemmas and of `IsFoelner` were read.
- Source: nine files of AAC26 opened and compared with what the README attributes to them (SRI/IdealBound.lean, SubEqApp.lean, CoordLeWithZero.lean, AevalIffMonotone.lean, SubUZero.lean, RepresentsColumnFunctional.lean, GaussianSeedModelTop.lean, CardBound2.lean, AtTopGe.lean); seven further files of the route of 7.2 and 9.4 searched for uses of the convexity and prime-defect clauses of GF: none. The README's sentences "the source assumes GF(Q, J, Δ); its route uses only …" in 6.4, 6.5, 7.2, 8.1–8.5 agree with what these files use.
- Ownership: the open roadmaps and those on main were searched for seed models, Gaussian geometries, representing pairs, power-invariant models and the entropy distance; the only hits are the base and the family's own suppliers, which name this roadmap as the planned owner. No declaration shares a fully qualified name with another roadmap's file (the restated definitions live in this roadmap's namespace).
- Policy: the pull request changes only this package's folder; no pull-request number, process word or machine path in the README or the Lean file; every target has a source line; `theorem` throughout.

## Not verifiable

- The input lemma of 4.2, steps 3 and 5 of 7.2 and the separation step of 9.4 are outlines by the README's own account. I checked their statements on the instances above and that the source has theorems of these shapes; I did not check the proofs. "The subspaces o ∩ scale_(ξβ)(U(D_ξ x)) decrease in ξ" (7.2, step 3) was checked at x = zero and in the system of real filtrations of ℚ only.
- The existence of a binary seed model is outside this roadmap, as its scope says; the existence chain is conditional on it. I tested the seed axioms for consistency on single instances only.
- The routes of base 7.3(a), 7.4, 9.7 and of LatticeSystemsWithRealScalingAndPlaces 10.1 are outlined in their roadmaps; they are used here as stated.
- The automatic search of the pinned libraries for near-matches covered 26 of the declarations before it stopped; for the rest I searched the pinned Tau Ceti by object (weighted sums of copies, Følner sequences, word and system carriers) and found no statement of a target.
- No Lean was run in this pass.

## Source issues

- none

## For the human reviewers

- Scope: all 42 source lines cite AAC26 (machine-written Lean, unrefereed, GitHub, commit 91ea0fd); no refereed text states seed models, Gaussian geometries or the four headline theorems.
- Licence: AAC26 is Apache-2.0 by the manifest. The body of `Alphabet.stepSet` (`Suggested.lean`) coincides with a definition of the source (SRI/RepresentsColumnFunctional.lean); no declaration name is shared.
- Layer 6 is placed here although it belongs with a planned second part of RealisationOfMatrixRankFunctionals, which exists nowhere yet; whoever writes it will have to cite or move 6.1–6.5.
- The base, EntropyProfilesAndGaussianModels, is an open draft roadmap pull request; the needs lines here cite 38 of its sections by number, and this roadmap can merge only after it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "331fc36a710b5ce13c68b36b6b2cc3af3a2a744f", "job": "RT-EntropyProfilesAndGaussianModelsPartII~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
