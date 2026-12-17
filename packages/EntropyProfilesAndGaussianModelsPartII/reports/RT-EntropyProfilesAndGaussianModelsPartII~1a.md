<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37550#issuecomment-7819047787 -->
Red team round 1 pass a (claude) of c154077

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: mathematics (probability, lattices of submodules). Seed models, Gaussian geometries, representing pairs, power invariance and all four headline targets have one source, AAC26, a GitHub repository of machine-written Lean, unrefereed (its own manifest note and the README's References say so); no refereed source found in the README, its suppliers or the source's files. Only the Lindeberg–Feller and Fano inputs are textbook. The pull request's author is not an author of AAC26.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 34 passages compared with 1 source (the 28 files above and 6 further passages: the definitions of 3.1, 5.1, 9.1 and 11.4, the route of 9.4, the docstring of `Alphabet.IsGaussianGeometry`), none shared; the source's files carry 4 docstrings in all, so the comparison is of statements against code; one definition body line of the Lean file (the sum of two paths) coincides with the source, and no declaration name; largest share AAC26, 42 of 42 source lines; contents compared with AAC26: it has no table of contents, its six folders do not map onto the eleven layers (Layers 2–4 and 6–9 all draw on one folder, Layer 6 on two): independent.

**Research link:** Layer 1 is a corollary of the Lindeberg–Feller theorem (van der Vaart 1998, as MathematicalStatisticsAsymptotic 1.2 cites it). The headline targets are steps of the Lean development AAC26 (Alpöge, Sutherland ed., 2026), project "abc, Roth, subspace, class groups"; the README names only planned roadmaps as users. Rests on the README and AAC26; no published result found.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The first step of the route of 9.4 applies 8.3 to the lifted maps F_ϱ(x) = F_m(L^K_ϱ x), which violate its hypothesis F_i(zero) = const_0, and the convergence it claims for them is false

   An implementer who follows the outline starts from a limit that does not exist, and the step that 9.4 names as the hard one is then set up on the wrong objects. In the route of 9.4 (line 935) the ranks of words at the steps of F are said to be, "by 8.3 with F_ϱ(x) = F_m(L^K_ϱ x)", limits of the ranks at the lifted filtrations. But L^K_ϱ zero = D_ϱ F(π_K) (the Check of 3.2), so F_ϱ(zero) = ϱ·F_m(F(π_K)), whose rank measure is the law of ϱ·H(K)^(1/2)·Z (base 10.3): it is not const_0 for nonempty K, and 8.3 does not apply. Its conclusion fails as well:

   - the word (zero, 0) has rank 1 at F(zero) = const_0 and rank P(ϱ·H(K)^(1/2)·Z ≥ 0) = 1/2 at every F_ϱ;
   - for a nonnegative x ≠ zero on K and a > 0, the word (x, a) has rank P(‖L^K_ϱ x‖Z ≥ a) at F_ϱ, with ‖L^K_ϱ x‖² = ϱ²H(K) + 2ϱ⟨F(π_K), x⟩_K + ‖x‖² → ∞ (base 5.3(c)), so it tends to 1/2, while its rank at F is P(‖x‖Z ≥ a) < 1/2 (8.1(b)).

   The roadmap's own negative control in 8.3 (line 796, "F_i(zero) = const_0 is needed") is this situation. The statement of 9.4 is not affected: the source proves it, by another first step. In AAC26, SRI/InfiniteExistsNotMemFinset.lean lines 27–40, the rigidity theorem (SRI/SubEqApp.lean line 113, with the hypothesis that every F′_i sends zero to const_0) is applied with Q′ = "filtration on I or on I′" to maps into auxiliary mass-one systems N_n (SRI/GaussianSeedModelTop.lean lines 123–126): zero goes to const_0, x on I to G_n(F_m(L^I_n x)) and x on I′ to G′_n(F_m(L^(I′)_n x)). Here G_n, G′_n (SRI/StepsClosed.lean lines 120–147) are the graded images along chains of steps of F_m(F(π_I)) and then of F_m(F(π_(I′))); they have steps in two independent closed classes of N_n, send n·F_m(F(π_I)) and n·F_m(F(π_(I′))) to within 1/(n + 1) of const_0, and change integrated column ranks by at most 2·card(ρ)/(n + 1). The convergence of the integrated column ranks of these maps to J (GaussianSeedModelTop.lean line 158) is where the analytic lemma enters. So the lifts are over I and over I′ separately, and the chains are those of F_m(F(π_I)) and F_m(F(π_(I′))), not one chain of F_m(F(π_K)) as the second and third bullets say.

   Smallest repair: rewrite the first bullet, and adjust the two after it, along these lines. "The ranks of rectangle products are ranks of subspace words in the steps. Apply 8.3 with Q′ the filtrations on I or on I′ and maps F_n into auxiliary mass-one systems N_n: F_n(zero) = const_0, and F_n(x) is the graded image of F_m(L^I_n x) for x on I, of F_m(L^(I′)_n x) for x on I′, along chains of steps of F_m(F(π_I)) and of F_m(F(π_(I′))) (ContinuousRankLatticesAndFiltrations 12.4(b), base 7.4). The graded images have steps in two independent closed classes of N_n, so the product formula holds at every n, and 8.3 passes it to F once icr_(F_n)(s) → J(s). The lifted maps x ↦ F_m(L^K_ϱ x) cannot be used in 8.3 directly: they send zero to ϱ·F_m(F(π_K))." Tested on the refuting instances: F_n(zero) = const_0 gives rank 1 for (zero, 0), as at F.

2. **F02** (P2) The second Check of 11.3 asserts 1/(v_2((i!)^i) + 1) ≤ 1/(i + 1) for the divisor sets D_i, which fails at i = 1

   A reader who evaluates the Check at the first nontrivial index finds it false. In the Check of 11.3 with one block and q_0 = 2 (line 1119): for i = 1, (1!)^1 = 1, D_1 = {1}, v_2(1) = 0, every piece is unmatched, the proportion is 1/(0 + 1) = 1, and 1/(i + 1) = 1/2. The bound is that of 11.2(d), which states it for primes p ≤ i; for p = 2 that is i ≥ 2. Smallest repair: add "for i ≥ 2" to the Check (at i = 2: 1/(2 + 1) = 1/3 ≤ 1/3; at i = 3: v_2(216) = 3, 1/4 ≤ 1/4).

**Summary.** Possibly out of scope: every headline target rests on one machine-written, unrefereed Lean repository (AAC26); no refereed source states the notions. Two findings, both P2 and both one sentence wide: the first bullet of the route of 9.4 applies 8.3 to maps that do not send zero to const_0, and its conclusion is false for them; a Check of 11.3 asserts an inequality that fails at i = 1. The 42 statements, the 9 Lean theorems and the 80 supplier citations were otherwise recomputed and hold. Three small corrections and three format notes, none blocking.

## C01 — The module docstring and the "Formal statements" paragraph say that the supplier definitions the statements use are restated with the same bodies; five of them are stated here for the first time

A reader who looks for `generatedFamily`, `IsRankDense`, `IsRankPreservingAction`, `SubspaceWord` and `SubspaceWord.wordValue` in the companion files of ContinuousRankLatticesAndFiltrations and RealisationOfMatrixRankFunctionals finds none of them: those roadmaps state 9.4, 12.5, 12.1 and 2.1 in prose only. I compared every declaration body with the four suppliers' companion files at their open heads and with the base's: 39 definitions coincide (`relRank` through `Alphabet.IsGaussianOnChains`, `IsSystemHom` with ContinuousRankLatticesAndFiltrations), these five have no counterpart. They are faithful to the prose (the least submodule system containing 𝒰; every distinguished subspace within ε of a member; a map multiplicative on the renamings), so only the description needs the change: in the docstring (lines 33–38) and in the README (line 62), say that these five, like the base notions listed there, are given here because the suppliers state them in prose.

## C02 — In the route of 6.3 the isomorphisms e are said to commute "with sums and column spans"; they are defined on lattices only, and a column span of lattices need not be a lattice

LatticeSystemsWithRealScalingAndPlaces 10.1 gives e on the lattices of N, commuting with A ↦ tA for right-invertible t, with (A, B) ↦ A ∩ t⁻¹B and with ⊕. A sum A + B = [1 1](A ⊕ B) is covered. A column span v[U] is not: for v = (2) or v a column of height two, v[U] is not an image under a right-invertible matrix and need not lie in L(ρ). What the route uses in (5) is the truncated span, v[U∘l] + O_φ^ρ = [v 1](∏_i U(l_i) ⊕ O_φ^ρ), and [v 1] is right-invertible. Would read correctly as "hence with sums and with the truncated column spans v[U] + O_φ^ρ" (line 599).

## C03 — The boundary paragraph on central limit theorems does not name the nearest pinned statement

`TauCeti.tendstoInDistribution_sum_smul_of_tendsto_vecMulVec` (`TauCeti/Probability/CentralLimitTheorem/Multivariate.lean`) is a central limit theorem for weighted sums with vanishing largest weight: real shocks with one law and vector weights. For E = ℝ it is 1.2(a). It does not give 1.2 on a general E (vector-valued copies with scalar weights) nor (b), so 1.2 stays; the paragraph "Central limit theorems" (line 1213) would be complete with a sentence saying so.

## N01 — Two lines of the Exact supplier contracts do not match the uses

ContinuousRankLatticesAndFiltrations 4.1 is cited by the needs line of 4.3 and is not in the list; the line for LatticeSystemsWithRealScalingAndPlaces 5.1 says "least closed upper bounds" where 7.2 uses the greatest closed lower bound of 5.1(a).

## N02 — The second Check of 9.2 writes L^I_ϱ zero = D_ϱ F(π_I) "for every ϱ"

D_ϱ is defined for ϱ > 0 (base 4.2); the Check of 3.2 has the restriction. The value max(ϑ, 0) holds at ϱ = 0 as well, where L^I_0 zero = zero.

## N03 — The axiom labels are the source's field names

(move), (normal), (add), (prod), (chain), (scale), (lift), (dist lift) and (power) are field names of the source's structures (AAC26, SRI/RepresentsColumnFunctional.lean line 23 onwards and GM/GaussianGeometry.lean line 27 onwards). The Sources paragraph says that none of its machine-made identifiers is used; the base says of its own labels that they are the source's field names, and the same sentence would fit here. No declaration or field name of the Lean file is one of the source's except `strict`, which comes with the definition restated from ContinuousRankLatticesAndFiltrations.

## Supplier citations

One row for each roadmap cited by each needs line, with the sections cited. The base is read at its latest text on the board (`packages/EntropyProfilesAndGaussianModels/README.md`, the repair of its red-team round); ContinuousRankLatticesAndFiltrations, its Part II, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces at their open heads; the others on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | 4.7: weighted copy data W, weights w_c > 0 with square sum 1 |
| 1.2 | MathematicalStatisticsAsymptotic 1.2 | yes | yes | on main; 1.2 is the multivariate Lindeberg–Feller theorem; pinned form `TauCeti.tendstoInDistribution_sum_of_lindeberg` read (singular S allowed) |
| 1.3 | EntropyProfilesAndGaussianModels 10.1 | yes | yes | 10.1: γ_(p,q,r) depends only on p², pq, q² + r² |
| 2.1 | EntropyProfilesAndGaussianModels 3.1–3.3 | yes | yes |  |
| 2.1 | ProbabilisticAndMetricNumberTheory 5.1a | yes | yes | on main; 5.1a defines labelEntropy, condLabelEntropy and the chain rule |
| 2.2 | EntropyAndSourceCoding 1.3 | yes | yes | on main; 1.3 is Fano with h(P_e) + P_e·log(card A − 1) |
| 3.1 | EntropyProfilesAndGaussianModels 4.1, 7.1, 8.1, 8.4, 9.1, 10.1 | yes | yes |  |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1, 13.3 | yes | yes |  |
| 3.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes |  |
| 3.2 | EntropyProfilesAndGaussianModels 4.2, 5.3, 10.3 | yes | yes |  |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes | 4.1(b), 4.2(a), 4.2(f) read; (f) needs ‖w‖ ≤ ‖y ⊞ z‖ and ‖y ⊞ z‖² ≤ ⟨w,y⟩ + ⟨w,z⟩, both computed as equalities |
| 3.3 | EntropyProfilesAndGaussianModels 8.3–8.5, 9.5, 9.6, 10.3 | yes | yes | 9.5 equality case, 9.6 (unit over a ℚ-algebra), 10.3 read |
| 3.4 | EntropyProfilesAndGaussianModels 8.2 | yes | yes |  |
| 4.1 | EntropyProfilesAndGaussianModels 1.1, 1.2, 4.1 | yes | yes |  |
| 4.2 | EntropyProfilesAndGaussianModels 5.3, 10.3 | yes | yes |  |
| 4.2 | ContinuousRankLatticesAndFiltrations 5.1, 5.2 | yes | yes |  |
| 4.3 | EntropyProfilesAndGaussianModels 5.3, 8.7, 9.3, 10.1 | yes | yes |  |
| 4.3 | ContinuousRankLatticesAndFiltrations 4.1, 5.2, 6.2, 13.3 | yes | yes | 4.1 is not in the Exact supplier contracts list (N01) |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 4.3 | RealisationOfMatrixRankFunctionals 3.3 | yes | yes |  |
| 5.1 | EntropyProfilesAndGaussianModels 2.2, 4.2, 4.6, 10.1, 10.2 | yes | yes |  |
| 5.1 | ContinuousRankLatticesAndFiltrations 10.1, 12.1 | yes | yes |  |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes |  |
| 5.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes |  |
| 5.2 | EntropyProfilesAndGaussianModels 4.4 | yes | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrations 9.3, 9.4, 12.1 | yes | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | 8.2(c), (d): isometry, ∗, dilations, joint rank measures |
| 5.3 | EntropyProfilesAndGaussianModels 4.5, 5.3, 5.5, 8.5, 10.3 | yes | yes |  |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2, 9.1, 9.2 | yes | yes | 9.2(b), (d) read: E is the set of z with ⟨z,x⟩ + ⟨z,x′⟩ = 0, stable under ∗ |
| 5.4 | EntropyProfilesAndGaussianModels 2.3, 3.3, 4.5, 4.7, 5.3 | yes | yes |  |
| 5.5 | EntropyProfilesAndGaussianModels 2.4, 7.1, 7.3 | yes | yes | 7.3(b) with const_0 in two slots gives 2(‖z‖² − m²) |
| 5.5 | ContinuousRankLatticesAndFiltrations 5.1, 5.2, 6.4, 9.4, 13.3 | yes | yes |  |
| 6.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 3.1, 3.3 | yes | yes | (L1)–(L7), chain, tails as in 3.1 |
| 6.1 | RealisationOfMatrixRankFunctionals 2.1, 3.3, 3.4 | yes | yes |  |
| 6.2 | RealisationOfMatrixRankFunctionals 2.3, 9.1, 9.4, 9.5 | yes | yes | 9.4 gives a complete strict measured system, never of finite mass, as 6.1 assumes |
| 6.2 | LatticeSystemsWithRealScalingAndPlaces 3.1–3.3 | yes | yes |  |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1, 4.3, 10.1 | yes | yes | 10.1: e commutes with images under right-invertible matrices only (C02); (C3), (C6), 4.3(b) read |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 6.3 | RealisationOfMatrixRankFunctionals 9.5 | yes | yes |  |
| 6.4 | EntropyProfilesAndGaussianModels 4.2, 5.3, 5.5, 8.1–8.6 | yes | yes |  |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 4.1, 4.3 | yes | yes | 4.3(a), (c): lattice iff rel(o, S) finite; ind(trunc_φ A) → ind(A) |
| 6.4 | RealisationOfMatrixRankFunctionals 9.1 | yes | yes | 9.1 axioms (s1)–(s4), (r1)–(r8) recomputed for the tag form; (r6) for a non-invertible p rederived from triangular and mono |
| 6.5 | EntropyProfilesAndGaussianModels 8.1, 8.4 | yes | yes |  |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 3.2, 3.3, 4.1–4.3 | yes | yes | 3.3(a) rank–nullity; 4.2 trivial scalar condition is q·S = scale_0(S) |
| 6.5 | RealisationOfMatrixRankFunctionals 3.4 | yes | yes |  |
| 6.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 7.1 | EntropyProfilesAndGaussianModels 8.5, 9.1 | yes | yes |  |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.4, 12.5 | yes | yes |  |
| 7.2 | EntropyProfilesAndGaussianModels 4.2, 8.3–8.5, 9.1, 10.1 | yes | yes |  |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 4.2, 5.1, 5.3, 9.1–9.3 | yes | yes | 5.1(a) greatest closed lower bound; 9.1, 9.2, 9.3(b) reduction over ℚ under the trivial scalar condition |
| 7.2 | ContinuousRankLatticesAndFiltrations 10.1, 12.5 | yes | yes |  |
| 8.1 | EntropyProfilesAndGaussianModels 5.3, 5.5, 8.4, 9.3, 9.4 | yes | yes |  |
| 8.1 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes |  |
| 8.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes |  |
| 8.2 | EntropyProfilesAndGaussianModels 8.7 | yes | yes |  |
| 8.3 | EntropyProfilesAndGaussianModels 9.7 | yes | yes | 9.7 needs labels const_0 in every M_i; this is why F_i(zero) = const_0 is assumed (see R01) |
| 8.3 | RealisationOfMatrixRankFunctionals 1.3, 3.2 | yes | yes | 3.2 needs labels in Λ ∪ {∗}; ∗ is the step of F(zero) at level 0 |
| 8.4 | EntropyProfilesAndGaussianModels 9.7 | yes | yes | 9.7 at the constant filter; the index a₀ supplies the const_0 labels |
| 8.5 | RealisationOfMatrixRankFunctionals 2.1, 3.1, 3.3 | yes | yes |  |
| 8.5 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 12.1, 12.5 | yes | yes |  |
| 8.5 | EntropyProfilesAndGaussianModels 8.3 | yes | yes |  |
| 9.1 | EntropyProfilesAndGaussianModels 8.4, 8.5 | yes | yes |  |
| 9.2 | EntropyProfilesAndGaussianModels 4.4, 4.5, 5.3, 8.4–8.6, 9.5 | yes | yes | 9.5 decrease clause needs m(T) = 0; 8.6 lower bound; 4.5 sum law of lifts |
| 9.3 | EntropyProfilesAndGaussianModels 4.5, 5.3, 5.5, 7.3, 10.3 | yes | yes | 7.3(b): d(A ∗ B₀, A₀ ∗ B)² = ‖x‖² + ‖x′‖² recomputed |
| 9.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes |  |
| 9.4 | EntropyProfilesAndGaussianModels 7.1, 7.4, 10.3 | yes | yes | 7.4, 10.3 exist and state what the outline names; the route misapplies this roadmap’s 8.3 (R01) |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.4, 13.3 | yes | yes |  |
| 9.5 | EntropyProfilesAndGaussianModels 8.5 | yes | yes |  |
| 10.1 | EntropyProfilesAndGaussianModels 4.7, 7.1, 7.3 | yes | yes | 4.7(a): the same r_c for x and x′ on one I; 7.3(a) |
| 10.1 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes |  |
| 10.2 | EntropyProfilesAndGaussianModels 4.7, 5.5, 8.4–8.6 | yes | yes |  |
| 10.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes |  |
| 10.3 | EntropyProfilesAndGaussianModels 4.7, 10.2, 10.4 | yes | yes | 10.4 identification by quadrants; 10.2 moments |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 11.1 | EntropyProfilesAndGaussianModels 1.2, 2.1, 2.2, 4.1 | yes | yes |  |
| 11.2 | EntropyProfilesAndGaussianModels 4.7 | yes | yes |  |
| 11.3 | EntropyProfilesAndGaussianModels 4.5–4.7, 5.5, 8.3 | yes | yes | 5.5: ‖pow_c(x)‖ = ‖Σ_j x_j‖, ‖T_W x‖ = ‖x‖; 4.7(a) transports |
| 11.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 11.5 | EntropyProfilesAndGaussianModels 4.6, 5.5, 10.1, 10.2 | yes | yes | 10.2: p, q, r of (normal) carry the three pairings |

## Dependency check

The direction check on the README against the merge order reports `depcheck: 39 roadmaps, 133 edges, 0 problem(s)`: no UPWARD and no CYCLE line. Every roadmap cited as a supplier is on main or earlier in the merge order (ContinuousRankLatticesAndFiltrations, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrationsPartII, EntropyProfilesAndGaussianModels). The roadmaps named as planned (RealisationOfMatrixRankFunctionalsPartII, ArithmeticGaussianGeometries, GaussianModelsFromPlanarPricesPartII and the others of "Downstream consumers") are named as planned and cited by no needs line.

The record of the planned supplier statement (closed-system realisation) names Layer 6 of this roadmap, section 6.4; the layer says where it belongs. Its supplier is still a pull request, so stating it here is the rule. 6.4 with 6.5(c) gives what the plan asked for: a closed system over ℤ, U(zero) = o, log index f(s) on Q-admissible systems, dense generation, and the trivial scalar condition under unit.

## The Lean file: declarations

The file has no `variable` and no `include` line: every binder is in the signature of its declaration. I compared each of the 85 elaborated types (structure projections included) with the README statement; none lost a hypothesis. 9 theorems, each with `sorry`; no `sorry` in a definition, no `set_option`, no `lemma`.

| declaration | section | context (all binders explicit) | instances computed | result |
|---|---|---|---|---|
| `relRank`, `IsSquareIntegrableFiltration`, `filtrationDist`, `supConv`, `constFiltration`, `filtrationDilation`, `matrixAct`, `IsSubmoduleSystem`, `IsSystemHom`, `IsMeasuredSystem`, `IsFiniteMassSystem`, `colSpan` | suppliers | lattice or module binders | body compared with the suppliers' companion files: equal. d(const_0, const_c): I(x,y,r) = 0, I(y,x,r) = max(c − r, 0), 2∫_0^c (c − r) dr = c². const_0 ∗ y = y by left continuity | sound |
| `Alphabet` … `Alphabet.IsStablePathPredicate`, `DistOneCoord`, `oneCoordRank`, `rectangleProduct`, `AreIndependentClasses`, `HasUnitColumns`, `colRankIntegral`, `gaussianExcess`, `Alphabet.IsGaussianOnChains` (27 declarations) | base | `A : Alphabet.{u}` | body compared with the base's companion file: equal. Chain law at p = 0: q² + r² = ‖x′‖², the law (0, ‖x′‖Z) does not depend on the choice | sound |
| `Alphabet.binary`, `Alphabet.mixed` | base 1.1 | universe 0 | sizes 2 and a + 2 ≥ 2 | sound |
| `Alphabet.pathTransport`, `IsFiniteRenaming`, `IsFinitelySupported`, `IsNonnegFiltration`, `oneStepPath`, `pathLift`, `pathFamilySum` | base 2.1, 4.1, 4.2 | `A` | (gh)·x = g·(h·x) from comap; pathLift I 0 x = x on a filtration on I by (vi), (vii); empty family sum = zero (⨆ ∅ = ⊥, ⨅ ∅ = ⊤); pathLift I ϱ zero = D_ϱ F(π_I) for ϱ > 0 | sound |
| `Alphabet.BlockCopyDatum`, `.blockPower` | base 4.6 | `A` | trivial datum: blockPower x = Σ_j x_j; zero family ↦ zero; numBlocks = 0 ↦ zero | sound |
| `Alphabet.ColumnMap`, `IsAdmissibleSystem`, `upperBlockMatrix`, `columnScaled`, `SatisfiesColumnAxioms`, `SatisfiesPair`, `SatisfiesScale`, `SatisfiesUnit`, `IsRowAllocationOf`, `allocationEntropy`, `SatisfiesPrimeDefect`, `SatisfiesGaussianAxioms` | base 8.1–8.4 | `A`, `Q`, shapes `Fin m × Fin n` | each field against base 8.3, 8.4. For icr_F with F ≡ const_0: diag gives Σβ_j; raise adds m·c; pair at x = x′ gives ϑ + max(−ϑ, 0) = max(ϑ, 0). v = (0) has no row allocation and is not admissible | sound |
| `Alphabet.colRankMap`, `Alphabet.stepSet` | base 9.1, Conventions | `e : L ≃o DistOneCoord D` | icr of const_0 labels: rank of v_S(W^S) = rank_ℚ(v_S) in every mass-one ℚ-system | sound |
| `generatedFamily`, `IsRankDense`, `IsRankPreservingAction`, `HasGaussianQuadrants`, `SubspaceWord`, `SubspaceWord.wordValue` | suppliers, in prose there (C01) | `R`, `W` | generatedFamily ∅ over a field: {0, K} in one coordinate; for infinite ι it is empty, and `IsRankDense` asks finite ι only; the word `preimageBy 0 (zeroWord Unit)` has value W; inverses of renamings on I are renamings on I, so the action is by automorphisms | sound |
| `weightedLaw`, `tendsto_integral_weightedLaw` | 1.1, 1.2 | E finite-dimensional inner product space, μ probability, `MemLp id 2 μ`, mean 0; γ Gaussian, mean 0, same covariance form | Rademacher, w = (1/√2, 1/√2): masses 1/4, 1/2, 1/4 at −√2, 0, √2, variance 1. μ = δ_0: γ = δ_0, both sides f(0). Empty S_i excluded by Σw² = 1. Density ∝ (1 + abs z)^(−4): third moment infinite, so quadratic growth cannot be raised | sound |
| `Alphabet.IsRepresentation` | 3.1 | ℚ-module W | Q = {zero}, field system ℚ, F ≡ const_0: holds | sound |
| `Alphabet.IsSeedModel`, `.exists_of_countable` | 3.1, 4.3 | binary seed; `A` with `Countable A.Coord` | empty coordinate type: Ω is a point, every pull is zero, F′ ≡ const_0, axioms hold (p = q = r = 0; const_0 ∗ const_0 = const_0; steps W, 0). Finite and countably infinite coordinate types give an injection N × ℕ → ℕ | sound |
| `Alphabet.IsGaussianGeometry` | 5.1 | commutative ring R | each field against 5.1 and against the source's structure; (power) for matrices over R, no unit columns | sound |
| `Alphabet.exists_isRepresentation` | 7.2 | W, L in the universe of the alphabet | Q = {zero}, J = icr of const_0: the field system ℚ represents it and is generated by W, 0 | sound |
| `Alphabet.IsRepresentation.tendsto_rel_wordValue` | 8.3 | any filter; `F' i zeroPath = constFiltration 0` present | trivial filter: vacuous; Q′ = {zero}: both ranks are ranks of rational matrices. Without the zero hypothesis: F_i(zero) = const_(−1/i), word (zero, 0), ranks 0 against 1. Without pair: F ≡ const_0, ranks 0 against 1 | sound |
| `Alphabet.IsRepresentation.rel_colSpan_eq` | 8.4 | families over any type, `∃ a₀` | x = x′: tautology; n = 0: both spans are 0; α empty excluded by a₀ | sound |
| `Alphabet.IsRepresentation.exists_action` | 8.5 | `IsRankDense` hypothesis | Q = {zero}: φ = id; g on I and x on a disjoint set: g·x = x, steps fixed | sound |
| `Alphabet.IsRepresentedModel`, `Alphabet.IsSeedModel.exists_isRepresentedModel` | 9.1, 9.5 | mixed alphabet; W′, L′ in universe 0, as 7.2 gives for it | lift field at ϱ = 0 reads F x = const_0 ∗ F x; at x = N_I(⊤), ϱ = 1: opposite pair | sound |
| `Alphabet.IsPowerInvariant`, `IsPowerInvariantModel`, `IsRepresentedModel.exists_isPowerInvariantModel`, `IsPowerInvariantModel.exists_isGaussianGeometry` | 11.3–11.5 | mixed alphabet | trivial datum: tautology; every field of `IsGaussianGeometry` traced to a field of the model, to 8.1(e), 8.4 or 8.5 | sound |

Headline theorems of the README: the weighted central limit theorem (1.2), representation (7.2), rigidity (8.3, 8.4, 8.5), the existence chain (4.3, 9.5, 11.4, 11.5). All nine are stated; none is forced through a stand-in. One-tactic probe, by reading: no theorem follows from a definition or from one library lemma; every definition is used by a headline. No padding.

## The README: targets

| target | instances tried and values | result |
|---|---|---|
| 1.1 | Check recomputed (variance (2 + 2)/4 = 1); one weight gives μ | sound |
| 1.2 | Lindeberg sum ≤ ∫ over ‖ξ‖ > ε/max w of ‖ξ‖²; tails of f± from those of ‖z‖² (f ≤ 2C·g where g ≥ 1); both pinned lemmas read; heavy-tail Check: ∫ abs(z)³(1 + abs z)^(−4) diverges like ∫ dz/z | sound |
| 1.3 | Σ₁₁ = 0: (p, q, r) = (0, Σ₂₂^(1/2), 0); Σ all ones: (1, 1, 0) | sound |
| 2.1 | binary J = {0, 1}: e = 2(log 2)^(1/2); comparable: (2 log 2)^(1/2); zero case from strictness of base 3.2 | sound |
| 2.2 | Check: H(L′) = 0.5623, H(L, L′) = 1.0397, H(L given L′) = 0.4774, H(L′ given L) = 0.3466, Fano bound h(1/4) = 0.5623 | sound |
| 3.1 | (move) at v = (0): 0 = 0; identity systems give Σ(m(F x_j) + β_j) | sound |
| 3.2 | ⟨w, y⟩ + ⟨w, z⟩ = ϱ²H(I) + 2ϱ⟨F(π_I), x⟩ + ‖x‖² = ‖y ∗ z‖²; ϱ = 0; x = zero | sound |
| 3.3 | pair at x = x′: max(ϑ, 0) | sound |
| 3.4 | v = (1 1): compact interval, E(λ) = negMulLog λ + negMulLog(1 − λ), 0 at λ = 0; a zero row of v makes the hypothesis false, so a nontrivial filter is needed and assumed | sound |
| 4.1 | size 3: letters 0,0,1,2 at k = 2 and 0,0,0,1,1,1,2,2 at k = 3; only d₃ = 3 differs from its parent; k = 0 gives the constant letter 0; count of (c): at most s − 1 bad values of d_k | sound |
| 4.2 | one step, comparable Y ≤ Y′: d = T·(H(Y) − H(Y′))^(1/2) = T·e_I, equality in the input lemma; T = 0: both pulled paths are zero | sound (input lemma: see Not verifiable) |
| 4.3 | Check with bin(n, 0) = n on I; move: unmatched fraction 1 − ∏(s_n⌊2^k/s_n⌋/2^k) ≤ Σ s_n/2^k; s = 3, k = 2, swap of letters 0, 1: 1/4 ≤ 3/4 | sound |
| 5.1 | trivial datum; mass² = mass | sound |
| 5.2 | const_c fixed | sound |
| 5.3 | one coordinate of size 2: log 2 + log 2 − 2 log 2 = 0; N_I(⊤) recomputed from L^I_1 N_I(⊤) = zero | sound |
| 5.4 | two binary coordinates: d² = 2 log 2 ≤ e² = 4 log 2; comparable case H(Y) − H(Y′) | sound |
| 5.5 | d(z°, g·z°)² = 2(‖z°‖² − m²); final constant 1 + √2 + 1 | sound |
| 6.1 | one-point index set violates (f5); the group law of the shifts from (f1) in both orders | sound |
| 6.2 | (f5): G(σ_s(a₀)) = O_(−s), rel(O_(−s), O_0) = s; κ empty: −card(ρ)·φ | sound |
| 6.3 | T = ℝ, v = (1), φ = 0: ∫ over −x ≤ t ≤ 0 = max(0, x); truncated spans are images under [v 1] (C02) | sound |
| 6.4 | (r1): −ρφ + ρφ = 0; (r2) by mono both ways; (r3) by raise; (r6) for p = 0 from the diagonal bound and for general p by triangular with a row operation; (r8): G(d, ϑ) → 0; identity system: ind = β | sound |
| 6.5 | q = 1, t = 0; q = 0 impossible; unit gives (1 1) → (1 q) admissible | sound |
| 7.1 | Q = {zero}: least system {0, W} | sound |
| 7.2 | Q = {zero}; local rank 1/2 at β = 0 for x ≠ zero, 1 for zero; x = zero: S_β = o for β ≤ 0 and 0 for β > 0 | sound (steps 3, 5: see Not verifiable) |
| 8.1 | (c): ∫ max(u, 0)² + max(−u, 0)² = ∫ u²; (d): 4∫G = 2E max(dZ, 0)² = d²; G(1, 0) = 0.3989 | sound |
| 8.2 | s = s′; identity systems | sound |
| 8.3 | both negative controls recomputed (ranks 0 against 1) | sound |
| 8.4 | x′ = g·x: norms agree | sound |
| 8.5 | g = 1; disjoint support | sound |
| 9.1 | lift at N_I(⊤), ϱ = 1 | sound |
| 9.2 | decrease from 3.2 with m(T) = 0; identity systems constant in ϱ | sound (N02) |
| 9.3 | ⟨F(x + x′), F x⟩ ≥ ‖x‖² from d ≤ ‖x′‖; d(A ∗ B₀, A₀ ∗ B)² = ‖x‖² + ‖x′‖² | sound |
| 9.4 | statement proved in the source; first bullet of the route refuted: ranks 1/2 against 1 | R01 |
| 9.5 | chain of 9.2, 7.2, 9.3, 9.4 | sound |
| 10.1 | one copy; x = x′ | sound |
| 10.2 | bound Σ‖x_i‖; F_P(T_W zero) = const_0, so 8.3 applies in 10.3 | sound |
| 10.3 | (p − q)² + r² = ‖x‖² − 2⟨F_P x, F_P x′⟩ + ‖x′‖²; x′ = zero | sound |
| 11.1 | one block; equal targets impossible | sound |
| 11.2 | D_2 = {1, 2, 4}: 1/3; 2·D_2 ∆ D_2 = {1, 8}; weights 1/3 + 2/6 + 4/12 = 1; (b): count of q·D ∆ D is twice the count of d with dq ∉ D; {1}: ratio 2 | sound |
| 11.3 | matched weights (#D·d·q)^(−1/2) on both sides; k′q + k < dq; i = 1 in the Check: 1 against 1/2 | R02 |
| 11.4 | hyperfilter ≤ cofinite = atTop on ℕ | sound |
| 11.5 | zero labels: pow_c of zeros is zero | sound |

The Summary was tested clause by clause against 3.1, 7.2, 8.3–8.5, 1.2 and the existence chain: each clause carries the hypotheses of its section (the predicate Q in the rigidity bullet, F_i(zero) = const_0, the index with zero labels, generation up to closure).

## Verified sound

- Declarations read: 80 top-level declarations (85 with projections), all of them; 39 definition bodies compared mechanically with the suppliers' and the base's companion files.
- Targets read: 42 of 42; Checks tested: 69 of 69, recomputed or evaluated on their instances; one is false (R02), and one route step is refuted (R01).
- Sibling citations checked: 80 rows above, 211 section references; every cited section exists and states what is used. Lettered items opened: base 2.2(b), (d), 2.3, 2.4, 3.2, 3.3, 4.4–4.7, 5.3(c)–(e), 5.5, 7.1, 7.3, 7.4, 8.1–8.7, 9.3–9.7, 10.1–10.4; ContinuousRankLatticesAndFiltrations 5.1, 5.2, 6.4, 9.3, 9.4, 10.1, 12.1, 12.4, 12.5, 13.3; its Part II 4.1, 4.2, 7.2, 8.2, 9.1, 9.2; RealisationOfMatrixRankFunctionals 1.3, 2.1, 2.3, 3.1–3.4, 9.1, 9.4, 9.5; LatticeSystemsWithRealScalingAndPlaces 3.1–3.3, 4.1–4.3, 5.1, 5.3, 9.1–9.3, 10.1.
- Pinned declarations: the 7 Tau Ceti names and the Mathlib names of the README exist at the pins under the names and files given; the statements of `TauCeti.tendstoInDistribution_sum_of_lindeberg`, of the two uniform-integrability lemmas and of `IsFoelner` were read.
- Locators verified: all 61 cited files of AAC26 are in the cache at the cited commit; 28 were opened and compared with what the README attributes to them (1.1–1.3, 2.1, 2.2, 3.1–3.4, 4.3, 5.1, 7.2, 8.3, 9.1, 9.4, 9.5, 10.3, 11.1, 11.3, 11.4, 11.5). CLM/MemInjInjectiveUnpairData.lean (11.2, 11.3) is cached as a repository page and was not compared. The attributions hold, the limits the README states included (ℝ × ℝ and linear growth in Layer 1, the mixed alphabet in 4.3, a field in Layer 5, the divisor sets in 11.3).
- Ownership: the open roadmaps and those on main were searched for seed models, Gaussian geometries, representing pairs, power invariance and the entropy distance; no other owner. Layer 6 is stated here because its natural owner is still a pull request. No declaration shares a fully qualified name with another roadmap's file.

## Not verifiable

- The input lemma of 4.2, steps 3 and 5 of 7.2 and the separation step of 9.4 are outlines by the README's own account; I checked their statements on the instances above and that the source has theorems of these shapes (SRI/IoiIicInterIoi.lean line 155, SRI/IdealBound.lean line 88, SRI/StepsClosed.lean line 143), not their proofs. In particular "the subspaces o ∩ scale_(ξβ)(U(D_ξ x)) decrease in ξ" (7.2, step 3) was checked only at x = zero.
- The routes of base 7.3(a), 7.4, 9.7 and of LatticeSystemsWithRealScalingAndPlaces 10.1 are outlined in their roadmaps; they are used here as stated.
- No Lean was run in this pass; the elaborated types are those recorded for this head.

## Source issues

- none

Source independence: 34 passages compared with 1 source (the 28 files above and 6 further passages: the definitions of 3.1, 5.1, 9.1 and 11.4, the route of 9.4, the docstring of `Alphabet.IsGaussianGeometry`), none shared; the source's files carry 4 docstrings in all, so the comparison is of statements against code; one definition body line of the Lean file (the sum of two paths) coincides with the source, and no declaration name; largest share AAC26, 42 of 42 source lines; contents compared with AAC26: it has no table of contents, its six folders do not map onto the eleven layers (Layers 2–4 and 6–9 all draw on one folder, Layer 6 on two): independent.

Research link: Layer 1 is a corollary of the Lindeberg–Feller theorem (van der Vaart 1998, as MathematicalStatisticsAsymptotic 1.2 cites it). The headline targets are steps of the Lean development AAC26 (Alpöge, Sutherland ed., 2026), project "abc, Roth, subspace, class groups"; the README names only planned roadmaps as users. Rests on the README and AAC26; no published result found.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: mathematics (probability, lattices of submodules). Seed models, Gaussian geometries, representing pairs, power invariance and all four headline targets have one source, AAC26, a GitHub repository of machine-written Lean, unrefereed (its own manifest note and the README's References say so); no refereed source found in the README, its suppliers or the source's files. Only the Lindeberg–Feller and Fano inputs are textbook. The pull request's author is not an author of AAC26.

## For the human reviewers

- Scope: all 42 source lines cite AAC26 (machine-written Lean, unrefereed, GitHub, commit 91ea0fd); no refereed text states seed models, Gaussian geometries or the four headline theorems.
- Licence: AAC26 is Apache-2.0 by its NOTICE as `sources.toml` records; the Lean file shares one definition body line and the field name `strict` with it, both through definitions restated from supplier roadmaps.
- Layer 6 is placed here although it belongs with a planned second part of RealisationOfMatrixRankFunctionals, which is neither on main nor an open pull request; whoever writes that roadmap will have to cite or move 6.1–6.5.
- The base, EntropyProfilesAndGaussianModels, is still a package on the board; its text was read at its latest repair, and may move before it is ported.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c15407798e49e0b8f59af3992e43622c44581ced", "job": "RT-EntropyProfilesAndGaussianModelsPartII~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
