<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37550#issuecomment-7819232669 -->
Red team round 1 pass b (claude) of c154077

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails: the field is mathematics (probability and lattices of submodules), but seed models, Gaussian geometries, column-functional axioms and all headline theorems have one source, AAC26, a GitHub repository of machine-written Lean (2026), no refereed source found (the README's reference list has this one entry; no search beyond it was made). Only the Lindeberg–Feller input is standard. No cited author matches the pull request's author. Nearest formalised rung: Tau Ceti's Lindeberg–Feller theorem and label entropy.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 16 passages compared with 1 source (definitions 3.1, 5.1, 9.1, 11.3, 11.4; statements 1.1, 1.2, 2.1, 3.2, 3.4, 4.2, 7.2, 8.3, 8.4, 8.5, 11.5), none shared in prose (the source is Lean code without prose); largest share AAC26, 98 of 98 locators; contents compared with AAC26's folders and files, which have no table of contents: independent (eleven layers against six folders, no one-to-one run; Layer 5 follows the order of one file, forced by 5.1 → 5.2, 5.3 → 5.4, 5.5).

**Research link:** none found. The headline targets are stated only in the Alpöge–Anonymous–Claude Lean project 11-abc-roth-subspace-class-groups (readable edition A. V. Sutherland, 2026), which the README's reference list calls machine-written and unrefereed; the consumers it names are planned roadmaps that exist nowhere. Rests on the README and the source files read.

**For the human reviewers:** this review raises 7 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second Check of 11.3 asserts 1/(v_2((i!)^i) + 1) ≤ 1/(i + 1) for the divisor sets of (i!)^i with no restriction on i, and this fails for i ≤ 1

   A reader who tests the Check at the first term of the sequence finds it false, and it disagrees with 11.2(d), which states the same bound only for primes p ≤ i. At i = 1, (1!)^1 = 1, so D_1 = {1}, v_2(1) = 0 and the unmatched proportion is 1/(0 + 1) = 1, while 1/(i + 1) = 1/2. (At i = 2 the two sides are 1/3 and 1/3, and for i ≥ 2 the bound holds since v_2((i!)^i) = i·v_2(i!) ≥ i.) The place is the Check "One block with q_0 = 2 and D_i the divisors of (i!)^i" under 11.3 (README line 1119). The smallest repair is to add "for i ≥ 2" to that sentence; at i = 1 the corrected Check makes no claim, and at i = 2 it gives 1/3 ≤ 1/3, as 11.2, Checks, computes.

**Summary.** Possibly out of scope: every locator goes to one unrefereed, machine-written Lean repository, and no refereed source states the central notions or the headline theorems. One finding (P2): a Check in 11.3 states an inequality that fails for i ≤ 1. Five small corrections and three format notes, none blocking. All 42 targets and all 85 declarations were read; the 188 cross-roadmap citations of the `*Needs:*` lines resolve and state what is used; the dependency check reports no problem. No mathematical defect was found in a stated result or in a Lean signature.

## C01 — The module docstring and the first "Formal statements" bullet say the supplier definitions are restated "with the same bodies", but five of them have no counterpart to be the same as

A reader who opens the companion files of the suppliers to compare finds nothing for `generatedFamily`, `IsRankDense`, `IsRankPreservingAction`, `SubspaceWord` and `SubspaceWord.wordValue`: none of the companion files of ContinuousRankLatticesAndFiltrations, its Part II, RealisationOfMatrixRankFunctionals or LatticeSystemsWithRealScalingAndPlaces declares a generated family, a rank-density predicate, a rank-preserving action or a word type (I searched each file for the names and for "Word", "generated", "RankPreserving"). The other 37 restated declarations do agree body for body with the base's file, and `IsSystemHom` with that of ContinuousRankLatticesAndFiltrations. The README already lists the base notions that the base states in prose only; the same sentence for the suppliers would do: say in the Conventions (line 62–66) and in the module docstring (`Suggested.lean` lines 33–38) that these five formalise notions the suppliers state in prose (ContinuousRankLatticesAndFiltrations 9.4, 12.5, 12.1; RealisationOfMatrixRankFunctionals 2.1).

## C02 — The axiom labels (move), (normal), (add), (prod), (chain), (scale), (lift), (dist lift), (power) are the source's field names, and the Sources paragraph does not say so

The Sources paragraph (line 67) credits the source with the words seed model, binary model, represented Gaussian model, power-invariant and Gaussian geometry, and then says that none of its identifiers is used. The labels of 3.1, 5.1 and 9.1 are the field names of the source's structures: move, normal, add, prod in AAC26 (GM/BinaryGaussianModel.lean) lines 58–65, and chain, normal, scale, add, lift, dist_lift, power in AAC26 line 34–42 of GM/GaussianGeometry.lean. The base roadmap's Conventions make the corresponding statement for its own labels. Add the labels to the list of words that are the source's.

## C03 — In 4.3(c), the routes for (move) and (prod) pass ranks at fixed levels to the limit by a bound that controls the steps only on average over the level

The route says that "the levelwise rank distance is controlled by d (ContinuousRankLatticesAndFiltrations 5.2)". That section bounds ∫ rd(x_a, y_a) da by d, so d-convergence gives rank-distance convergence of the steps for almost every level, not at each level, while (move) and (prod) are identities at every tuple of levels. The conclusion is still right: for x ≠ zero the limit F∞(x) has the atomless rank measure of ‖x‖Z (the one-filtration case of the limit chain law), so its steps are continuous in the level and monotonicity upgrades almost-everywhere convergence to every level; for x = zero, pull_k zero = zero and nothing is to be proved. The route for (normal) in the same list already argues "at almost every (a, b)". One sentence saying this in the (move) item (line 368) closes the step.

## C04 — The Check of 9.4 gives membership of W and 0 in every closed class as the reason for independence

The Check reads the case in which one of the two sets is empty (the only filtration on ∅ is zero, base 4.3) and says the statement is trivial because the steps W and 0 "lie in every closed class". Lying in the other class is not independence from it. What makes the case trivial is that the family generated by {W, 0} is the least submodule system, whose members over ℚ are of the form V ⊗ W for subspaces V of ℚ^κ, and rank(S ⊠ (V ⊗ W)) = rank(S)·dim V at mass 1. Either give that reason or cite the Check of base 7.3, which treats const_c.

## C05 — The Check of 6.3 uses the finite-length system "viewed over ℤ", which is restriction of scalars, a section the roadmap does not cite

The example takes LatticeSystemsWithRealScalingAndPlaces 6.1 with K = E = ℚ and regards it as a closed system over ℤ. ℚ has finite length over ℚ, not over ℤ, so the system over ℤ exists by restriction of scalars along ℤ → ℚ (4.5 there), which neither the `*Needs:*` line of 6.3 nor the supplier contracts name. The computation itself is right: with U(x) equal to ℚ up to x and 0 after, trunc_0 U(x) = U(max(x, 0)) has log index max(x, 0), and r_0((1), (x)) = ∫_(−∞)^0 1[x ≥ −t] dt = max(x, 0). Name 4.5 and 6.1 there as used by the Check only.

## N01 — The supplier contracts for ContinuousRankLatticesAndFiltrations omit 4.1, which the `*Needs:*` line of 4.3 lists.

## N02 — 38 declarations of `Suggested.lean` (the restated supplier and base definitions, from `relRank` to `columnScaled`) are not named in the README, which introduces them by "such as"; a reader cannot match them to a section without opening the file. Their docstrings do carry the supplier section.

## N03 — A Check that the hypothesis "x_a = zero iff x′_a = zero" of 8.4 is needed would help: for A = {a₀}, x_(a₀) = zero and x′_(a₀) = y ≠ zero, J takes equal values at all systems (a system all of whose labels are y has the value of the same system with labels zero, by the raise law averaged over μ_(F y), which has mean 0), yet rank((F y)_b) = P(‖y‖Z ≥ b) is not the rank 1_(b ≤ 0) of the step of const_0.

## Citations of other roadmaps

EntropyProfilesAndGaussianModels is neither on main nor an open roadmap pull request; it was read at the head of its own board package (commit 0a03263, the repaired red-team round), with its companion Lean file. The four sibling roadmaps were read at their open heads (6bd1b31, 2b663c1, e4af498, f68dd28), the three roadmaps on main at main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | copies C_ι, weighted copy data, T_W, (a)–(e) |
| 1.2 | MathematicalStatisticsAsymptotic 1.2 | yes | yes | multivariate Lindeberg–Feller, `tendstoInDistribution_sum_of_lindeberg` |
| 1.3 | EntropyProfilesAndGaussianModels 10.1 | yes | yes | Gaussian chain law, γ_(p,q,r) |
| 2.1 | EntropyProfilesAndGaussianModels 3.1–3.3 | yes | yes | H_I, monotone and strict, change of support, additivity, invariance |
| 2.1 | ProbabilisticAndMetricNumberTheory 5.1a | yes | yes | finite-label entropy and the chain rule |
| 2.2 | EntropyAndSourceCoding 1.3 | yes | yes | Fano: H(X | Y) ≤ h(Pₑ) + Pₑ log(|A| − 1) |
| 3.1 | EntropyProfilesAndGaussianModels 4.1 | yes | yes | paths, filtrations (i)–(vii), nonnegative, common chains |
| 3.1 | EntropyProfilesAndGaussianModels 7.1 | yes | yes | closed classes, independence, generated classes |
| 3.1 | EntropyProfilesAndGaussianModels 8.1 | yes | yes | column systems, Q-admissibility, T(x, x′, ϑ) |
| 3.1 | EntropyProfilesAndGaussianModels 8.4 | yes | yes | PD, GF, unit, scale, convex, pair, G(d, ϑ) |
| 3.1 | EntropyProfilesAndGaussianModels 9.1 | yes | yes | column filtration, icr, icr_F |
| 3.1 | EntropyProfilesAndGaussianModels 10.1 | yes | yes | Gaussian chain law, γ_(p,q,r) |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | measured and finite-mass systems; δ-completeness; axioms (i)–(iv) |
| 3.1 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes | independent sets of subspaces via generated families; mass 0 or 1 |
| 3.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | column spans v[U] |
| 3.2 | EntropyProfilesAndGaussianModels 4.2 | yes | yes | F(Y), zero, N_I, D_ξ, sums, transport, lifts |
| 3.2 | EntropyProfilesAndGaussianModels 5.3 | yes | yes | profile pairing and distance, (b)–(e) |
| 3.2 | EntropyProfilesAndGaussianModels 10.3 | yes | yes | F(zero) = const_0, m = 0, norms, pairings, dilation, pair for icr_F |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes | cone structures; (b) ⟨a·x, b·y⟩ = ab⟨x, y⟩ |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | box sum: (a) norm, (d) laws, (e) continuity, (f) criterion |
| 3.3 | EntropyProfilesAndGaussianModels 8.3–8.5 | yes | yes | CA, PD, GF with unit, scale, pair; closure conditions |
| 3.3 | EntropyProfilesAndGaussianModels 9.5 | yes | yes | box inequality, equality under independence, decrease in ϱ |
| 3.3 | EntropyProfilesAndGaussianModels 9.6 | yes | yes | icr_F: add, mono, triangular, raise, unit over ℚ, diag criterion, scale |
| 3.3 | EntropyProfilesAndGaussianModels 10.3 | yes | yes | F(zero) = const_0, m = 0, norms, pairings, dilation, pair for icr_F |
| 3.4 | EntropyProfilesAndGaussianModels 8.2 | yes | yes | row allocations, E(v, w), shift subgradients |
| 4.1 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | coordinate alphabets, Ω, Ω_I, binary and mixed alphabets |
| 4.1 | EntropyProfilesAndGaussianModels 1.2 | yes | yes | partitions, π_I, π^I, supports, lattice relations |
| 4.1 | EntropyProfilesAndGaussianModels 4.1 | yes | yes | paths, filtrations (i)–(vii), nonnegative, common chains |
| 4.2 | EntropyProfilesAndGaussianModels 5.3 | yes | yes | profile pairing and distance, (b)–(e) |
| 4.2 | EntropyProfilesAndGaussianModels 10.3 | yes | yes | F(zero) = const_0, m = 0, norms, pairings, dilation, pair for icr_F |
| 4.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | d² = ∫(s−t)² dν; second moment |
| 4.2 | ContinuousRankLatticesAndFiltrations 5.2 | yes | yes | ∫ rd(x_a, y_a) da ≤ val(⊤)^(1/2)·d |
| 4.3 | EntropyProfilesAndGaussianModels 5.3 | yes | yes | profile pairing and distance, (b)–(e) |
| 4.3 | EntropyProfilesAndGaussianModels 8.7 | yes | yes | relabelling bound under CA(Q, f) and f ≤ J |
| 4.3 | EntropyProfilesAndGaussianModels 9.3 | yes | yes | identity and one-row formulas; bound by d at ϑ = 0 |
| 4.3 | EntropyProfilesAndGaussianModels 10.1 | yes | yes | Gaussian chain law, γ_(p,q,r) |
| 4.3 | ContinuousRankLatticesAndFiltrations 4.1 | yes | yes | quadrant masses determine finite measures |
| 4.3 | ContinuousRankLatticesAndFiltrations 5.2 | yes | yes | ∫ rd(x_a, y_a) da ≤ val(⊤)^(1/2)·d |
| 4.3 | ContinuousRankLatticesAndFiltrations 6.2 | yes | yes | completeness of L² filtrations |
| 4.3 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes | independent sets of subspaces via generated families; mass 0 or 1 |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | box sum: (a) norm, (d) laws, (e) continuity, (f) criterion |
| 4.3 | RealisationOfMatrixRankFunctionals 3.3 | yes | yes | Lipschitz bounds for values of words |
| 5.1 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | renamings on I ↔ permutations of Ω_I; (b), (d) |
| 5.1 | EntropyProfilesAndGaussianModels 4.2 | yes | yes | F(Y), zero, N_I, D_ξ, sums, transport, lifts |
| 5.1 | EntropyProfilesAndGaussianModels 4.6 | yes | yes | block-copy data, pow_c, trivial datum |
| 5.1 | EntropyProfilesAndGaussianModels 10.1 | yes | yes | Gaussian chain law, γ_(p,q,r) |
| 5.1 | EntropyProfilesAndGaussianModels 10.2 | yes | yes | Gaussian quadrant ranks ⇒ ν = γ and the moments |
| 5.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | measured and finite-mass systems; δ-completeness; axioms (i)–(iv) |
| 5.1 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes | rank-preserving morphisms and actions |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes | cone structures; (b) ⟨a·x, b·y⟩ = ab⟨x, y⟩ |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | box sum: (a) norm, (d) laws, (e) continuity, (f) criterion |
| 5.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | column spans v[U] |
| 5.2 | EntropyProfilesAndGaussianModels 4.4 | yes | yes | operations preserve filtrations; lifts nonnegative for large ϱ; renamings fix disjoint filtrations |
| 5.2 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes | morphisms and actions of submodule systems |
| 5.2 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | generated families and normal form |
| 5.2 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes | rank-preserving morphisms and actions |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | (c), (d): rank-preserving actions act by isometries preserving ν and ∗ |
| 5.3 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | lift group law, sum law of lifts, L^I_1 N_I(⊤) = zero, D_ξ L = L D_ξ |
| 5.3 | EntropyProfilesAndGaussianModels 5.3 | yes | yes | profile pairing and distance, (b)–(e) |
| 5.3 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | norm: additivity on disjoint sets, zero iff zero, invariance, pow_c and T_W |
| 5.3 | EntropyProfilesAndGaussianModels 8.5 | yes | yes | closure conditions; both filtration predicates satisfy them |
| 5.3 | EntropyProfilesAndGaussianModels 10.3 | yes | yes | F(zero) = const_0, m = 0, norms, pairings, dilation, pair for icr_F |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | box sum: (a) norm, (d) laws, (e) continuity, (f) criterion |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 9.1 | yes | yes | opposite filtrations |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 9.2 | yes | yes | (b) criterion, (d) cancellation set stable under ∗ |
| 5.4 | EntropyProfilesAndGaussianModels 2.3 | yes | yes | renaming conjugating two maps with equal fibre counts |
| 5.4 | EntropyProfilesAndGaussianModels 3.3 | yes | yes | (a) change of support, (b) additivity, (c) invariance |
| 5.4 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | lift group law, sum law of lifts, L^I_1 N_I(⊤) = zero, D_ξ L = L D_ξ |
| 5.4 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | copies C_ι, weighted copy data, T_W, (a)–(e) |
| 5.4 | EntropyProfilesAndGaussianModels 5.3 | yes | yes | profile pairing and distance, (b)–(e) |
| 5.5 | EntropyProfilesAndGaussianModels 2.4 | yes | yes | renamings from size-preserving permutations; extension of injections |
| 5.5 | EntropyProfilesAndGaussianModels 7.1 | yes | yes | closed classes, independence, generated classes |
| 5.5 | EntropyProfilesAndGaussianModels 7.3 | yes | yes | (a) joint law of box sums, (b) distance with cross term |
| 5.5 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | d² = ∫(s−t)² dν; second moment |
| 5.5 | ContinuousRankLatticesAndFiltrations 5.2 | yes | yes | ∫ rd(x_a, y_a) da ≤ val(⊤)^(1/2)·d |
| 5.5 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | (a) density of finite-step filtrations with values of x |
| 5.5 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | generated families and normal form |
| 5.5 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes | independent sets of subspaces via generated families; mass 0 or 1 |
| 6.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | measured and finite-mass systems; δ-completeness; axioms (i)–(iv) |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 3.1 | yes | yes | lattice systems (L1)–(L7), chain, tails |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 3.3 | yes | yes | (a) rank–nullity for nested subspaces; powers |
| 6.1 | RealisationOfMatrixRankFunctionals 2.1 | yes | yes | subspace words, lattice words and their values |
| 6.1 | RealisationOfMatrixRankFunctionals 3.3 | yes | yes | Lipschitz bounds for values of words |
| 6.1 | RealisationOfMatrixRankFunctionals 3.4 | yes | yes | dense generation |
| 6.2 | RealisationOfMatrixRankFunctionals 2.3 | yes | yes | normal forms of words |
| 6.2 | RealisationOfMatrixRankFunctionals 9.1 | yes | yes | shift-preorder functionals, (s1)–(s4), (r1)–(r8) |
| 6.2 | RealisationOfMatrixRankFunctionals 9.4 | yes | yes | realisation at all levels in a complete strict measured system |
| 6.2 | RealisationOfMatrixRankFunctionals 9.5 | yes | yes | O_φ decreasing, rel formulas, equivalent tags |
| 6.2 | LatticeSystemsWithRealScalingAndPlaces 3.1–3.3 | yes | yes | lattice systems, log index, rank–nullity |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 3.2 | yes | yes | log index; ind(scale_t o) = −t |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 4.1 | yes | yes | closed systems (C1)–(C7), scale_t, trunc_φ |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 4.3 | yes | yes | (b) truncations determine closed subspaces; (c) lattices |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 10.1 | yes | yes | closed system around a lattice system with chain and tails |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | measured and finite-mass systems; δ-completeness; axioms (i)–(iv) |
| 6.3 | RealisationOfMatrixRankFunctionals 9.5 | yes | yes | O_φ decreasing, rel formulas, equivalent tags |
| 6.4 | EntropyProfilesAndGaussianModels 4.2 | yes | yes | F(Y), zero, N_I, D_ξ, sums, transport, lifts |
| 6.4 | EntropyProfilesAndGaussianModels 5.3 | yes | yes | profile pairing and distance, (b)–(e) |
| 6.4 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | norm: additivity on disjoint sets, zero iff zero, invariance, pow_c and T_W |
| 6.4 | EntropyProfilesAndGaussianModels 8.1–8.6 | yes | yes | column systems through the diagonal bound |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 4.1 | yes | yes | closed systems (C1)–(C7), scale_t, trunc_φ |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 4.3 | yes | yes | (b) truncations determine closed subspaces; (c) lattices |
| 6.4 | RealisationOfMatrixRankFunctionals 9.1 | yes | yes | shift-preorder functionals, (s1)–(s4), (r1)–(r8) |
| 6.5 | EntropyProfilesAndGaussianModels 8.1 | yes | yes | column systems, Q-admissibility, T(x, x′, ϑ) |
| 6.5 | EntropyProfilesAndGaussianModels 8.4 | yes | yes | PD, GF, unit, scale, convex, pair, G(d, ϑ) |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 3.2 | yes | yes | log index; ind(scale_t o) = −t |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 3.3 | yes | yes | (a) rank–nullity for nested subspaces; powers |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 4.1–4.3 | yes | yes | closed systems, scalar conditions, truncation |
| 6.5 | RealisationOfMatrixRankFunctionals 3.4 | yes | yes | dense generation |
| 6.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | measured and finite-mass systems; δ-completeness; axioms (i)–(iv) |
| 7.1 | EntropyProfilesAndGaussianModels 8.5 | yes | yes | closure conditions; both filtration predicates satisfy them |
| 7.1 | EntropyProfilesAndGaussianModels 9.1 | yes | yes | column filtration, icr, icr_F |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | generated families and normal form |
| 7.1 | ContinuousRankLatticesAndFiltrations 12.5 | yes | yes | rank-distance closure of a generated family is a finite-mass system |
| 7.2 | EntropyProfilesAndGaussianModels 4.2 | yes | yes | F(Y), zero, N_I, D_ξ, sums, transport, lifts |
| 7.2 | EntropyProfilesAndGaussianModels 8.3–8.5 | yes | yes | CA, PD, GF with unit, scale, pair; closure conditions |
| 7.2 | EntropyProfilesAndGaussianModels 9.1 | yes | yes | column filtration, icr, icr_F |
| 7.2 | EntropyProfilesAndGaussianModels 10.1 | yes | yes | Gaussian chain law, γ_(p,q,r) |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 4.2 | yes | yes | pure subspaces, local rank, scalar conditions |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 5.1 | yes | yes | (a) greatest closed lower bound of a decreasing family |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 5.3 | yes | yes | purity criteria and local rank |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 9.1–9.3 | yes | yes | reduction to a mass-one system, reduction map ρ, (b) over ℚ under the trivial scalar condition |
| 7.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | measured and finite-mass systems; δ-completeness; axioms (i)–(iv) |
| 7.2 | ContinuousRankLatticesAndFiltrations 12.5 | yes | yes | rank-distance closure of a generated family is a finite-mass system |
| 8.1 | EntropyProfilesAndGaussianModels 5.3 | yes | yes | profile pairing and distance, (b)–(e) |
| 8.1 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | norm: additivity on disjoint sets, zero iff zero, invariance, pow_c and T_W |
| 8.1 | EntropyProfilesAndGaussianModels 8.4 | yes | yes | PD, GF, unit, scale, convex, pair, G(d, ϑ) |
| 8.1 | EntropyProfilesAndGaussianModels 9.3 | yes | yes | identity and one-row formulas; bound by d at ϑ = 0 |
| 8.1 | EntropyProfilesAndGaussianModels 9.4 | yes | yes | Lipschitz bound, homogeneity, raise, convexity |
| 8.1 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | d² = ∫(s−t)² dν; second moment |
| 8.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes | cone structures; (b) ⟨a·x, b·y⟩ = ab⟨x, y⟩ |
| 8.2 | EntropyProfilesAndGaussianModels 8.7 | yes | yes | relabelling bound under CA(Q, f) and f ≤ J |
| 8.3 | EntropyProfilesAndGaussianModels 9.7 | yes | yes | icr convergence ⇒ convergence of ranks of column spans, atomless limit |
| 8.3 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | column spans v[U] |
| 8.3 | RealisationOfMatrixRankFunctionals 3.2 | yes | yes | ranks of column spans ⇒ ranks of words; integer matrices suffice over ℚ |
| 8.4 | EntropyProfilesAndGaussianModels 9.7 | yes | yes | icr convergence ⇒ convergence of ranks of column spans, atomless limit |
| 8.5 | RealisationOfMatrixRankFunctionals 2.1 | yes | yes | subspace words, lattice words and their values |
| 8.5 | RealisationOfMatrixRankFunctionals 3.1 | yes | yes | rank formula for words |
| 8.5 | RealisationOfMatrixRankFunctionals 3.3 | yes | yes | Lipschitz bounds for values of words |
| 8.5 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes | morphisms and actions of submodule systems |
| 8.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | measured and finite-mass systems; δ-completeness; axioms (i)–(iv) |
| 8.5 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes | rank-preserving morphisms and actions |
| 8.5 | ContinuousRankLatticesAndFiltrations 12.5 | yes | yes | rank-distance closure of a generated family is a finite-mass system |
| 8.5 | EntropyProfilesAndGaussianModels 8.3 | yes | yes | the column axioms CA, with move for 𝒢 |
| 9.1 | EntropyProfilesAndGaussianModels 8.4 | yes | yes | PD, GF, unit, scale, convex, pair, G(d, ϑ) |
| 9.1 | EntropyProfilesAndGaussianModels 8.5 | yes | yes | closure conditions; both filtration predicates satisfy them |
| 9.2 | EntropyProfilesAndGaussianModels 4.4 | yes | yes | operations preserve filtrations; lifts nonnegative for large ϱ; renamings fix disjoint filtrations |
| 9.2 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | lift group law, sum law of lifts, L^I_1 N_I(⊤) = zero, D_ξ L = L D_ξ |
| 9.2 | EntropyProfilesAndGaussianModels 5.3 | yes | yes | profile pairing and distance, (b)–(e) |
| 9.2 | EntropyProfilesAndGaussianModels 8.4–8.6 | yes | yes | axiom packages, closure conditions, diagonal bound |
| 9.2 | EntropyProfilesAndGaussianModels 9.5 | yes | yes | box inequality, equality under independence, decrease in ϱ |
| 9.3 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | lift group law, sum law of lifts, L^I_1 N_I(⊤) = zero, D_ξ L = L D_ξ |
| 9.3 | EntropyProfilesAndGaussianModels 5.3 | yes | yes | profile pairing and distance, (b)–(e) |
| 9.3 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | norm: additivity on disjoint sets, zero iff zero, invariance, pow_c and T_W |
| 9.3 | EntropyProfilesAndGaussianModels 7.3 | yes | yes | (a) joint law of box sums, (b) distance with cross term |
| 9.3 | EntropyProfilesAndGaussianModels 10.3 | yes | yes | F(zero) = const_0, m = 0, norms, pairings, dilation, pair for icr_F |
| 9.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes | cone structures; (b) ⟨a·x, b·y⟩ = ab⟨x, y⟩ |
| 9.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | box sum: (a) norm, (d) laws, (e) continuity, (f) criterion |
| 9.4 | EntropyProfilesAndGaussianModels 7.1 | yes | yes | closed classes, independence, generated classes |
| 9.4 | EntropyProfilesAndGaussianModels 7.4 | yes | yes | graded systems along a chain in a closed class |
| 9.4 | EntropyProfilesAndGaussianModels 10.3 | yes | yes | F(zero) = const_0, m = 0, norms, pairings, dilation, pair for icr_F |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.4 | yes | yes | lax morphisms and graded systems |
| 9.4 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes | independent sets of subspaces via generated families; mass 0 or 1 |
| 9.5 | EntropyProfilesAndGaussianModels 8.5 | yes | yes | closure conditions; both filtration predicates satisfy them |
| 10.1 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | copies C_ι, weighted copy data, T_W, (a)–(e) |
| 10.1 | EntropyProfilesAndGaussianModels 7.1 | yes | yes | closed classes, independence, generated classes |
| 10.1 | EntropyProfilesAndGaussianModels 7.3 | yes | yes | (a) joint law of box sums, (b) distance with cross term |
| 10.1 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | (c), (d): rank-preserving actions act by isometries preserving ν and ∗ |
| 10.2 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | copies C_ι, weighted copy data, T_W, (a)–(e) |
| 10.2 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | norm: additivity on disjoint sets, zero iff zero, invariance, pow_c and T_W |
| 10.2 | EntropyProfilesAndGaussianModels 8.4–8.6 | yes | yes | axiom packages, closure conditions, diagonal bound |
| 10.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | d² = ∫(s−t)² dν; second moment |
| 10.3 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | copies C_ι, weighted copy data, T_W, (a)–(e) |
| 10.3 | EntropyProfilesAndGaussianModels 10.2 | yes | yes | Gaussian quadrant ranks ⇒ ν = γ and the moments |
| 10.3 | EntropyProfilesAndGaussianModels 10.4 | yes | yes | identification of a limit by orthant masses |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | box sum: (a) norm, (d) laws, (e) continuity, (f) criterion |
| 11.1 | EntropyProfilesAndGaussianModels 1.2 | yes | yes | partitions, π_I, π^I, supports, lattice relations |
| 11.1 | EntropyProfilesAndGaussianModels 2.1 | yes | yes | renamings, 𝒢, transport as an order automorphism |
| 11.1 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | renamings on I ↔ permutations of Ω_I; (b), (d) |
| 11.1 | EntropyProfilesAndGaussianModels 4.1 | yes | yes | paths, filtrations (i)–(vii), nonnegative, common chains |
| 11.2 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | copies C_ι, weighted copy data, T_W, (a)–(e) |
| 11.3 | EntropyProfilesAndGaussianModels 4.5–4.7 | yes | yes | laws of operations, block copies, copies and T_W |
| 11.3 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | norm: additivity on disjoint sets, zero iff zero, invariance, pow_c and T_W |
| 11.3 | EntropyProfilesAndGaussianModels 8.3 | yes | yes | the column axioms CA, with move for 𝒢 |
| 11.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | box sum: (a) norm, (d) laws, (e) continuity, (f) criterion |
| 11.5 | EntropyProfilesAndGaussianModels 4.6 | yes | yes | block-copy data, pow_c, trivial datum |
| 11.5 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | norm: additivity on disjoint sets, zero iff zero, invariance, pow_c and T_W |
| 11.5 | EntropyProfilesAndGaussianModels 10.1 | yes | yes | Gaussian chain law, γ_(p,q,r) |
| 11.5 | EntropyProfilesAndGaussianModels 10.2 | yes | yes | Gaussian quadrant ranks ⇒ ν = γ and the moments |

## The adversarial pass

One row per statement. "L:" rows are declarations of `Suggested.lean`, compared with the README binder by binder; the file has no `variable` or `include` line, so every binder is in the declaration's own signature, and none was found missing.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 weighted law | w = (1/√2, 1/√2), μ Rademacher; one weight | law (δ_(−√2) + 2δ_0 + δ_(√2))/4, variance (2 + 2)/4 = 1 = Var μ; w = (1) gives μ | true | none |
| 1.2 weighted CLT | Σ = 0 (μ = δ_0); f = ‖z‖²; density ∝ (1 + abs z)^(−4) with f = abs(z)³ | δ_0 on both sides; tr Σ = tr Σ for every i; second moment finite (integrand ~ z^(−2)), third infinite (~ z^(−1)), so cubic growth fails | true; quadratic growth sharp | none |
| 1.2 Lindeberg step | max weight m_i → 0 | Σ_c w_c² ∫_(‖ξ‖>ε/w_c) ‖ξ‖² ≤ (Σ_c w_c²)·∫_(‖ξ‖>ε/m_i) ‖ξ‖² → 0 | true | none |
| 1.3 planar case | Σ₁₁ = 0; Σ = [[1,1],[1,1]] | p = 0 forces pq = 0 = Σ₁₂ (Cauchy–Schwarz), q = Σ₂₂^(1/2), r = 0; p = q = 1, r = 0, law of (Z, Z) | true | none |
| 2.1 entropy distance | binary, J = {0,1}: (π_({0}), π_({1})); (π_J, ⊤); Y = Y′ | 2·(2 log 2 − log 2)^(1/2) = 2(log 2)^(1/2); (2 log 2)^(1/2) + 0; 0, and e = 0 forces Y ⊓ Y′ = Y = Y′ by strictness | true | none |
| 2.2 inner estimate | Check: A′ flips ω = (1,1); I = ∅ | H(L′) = h(1/4) = 0.5623, H(L, L′) = 1.5 log 2 = 1.0397, H(L given L′) = 0.4774, H(L′ given L) = 0.3466, both ≤ h(1/4) (Fano with two labels); log #Ω_∅ = 0 | true | none |
| 3.1 seed model, representing pair | x = x′ = zero in the chain law; v = (0) in (move) | p = q = r = 0, quadrant mass 1_(a ≤ 0, b ≤ 0), so F(zero) = const_0; rank 0 = rank 0 | definition determines F(zero); wrong model F ≡ const_0 excluded by (normal) at x ≠ zero | none |
| 3.2 lift identity | ϱ = 0; x = zero | const_0 ∗ F x = F x; L^I_ϱ zero is ⊥, π_I on (0, ϱ], ⊤ after, equal to D_ϱ F(π_I); norms: ϱ²H(I) + 2ϱ⟨F(π_I), x⟩ + ‖x‖² on both sides of the criterion | true | none |
| 3.3 icr of a seed model | pair at x = x′ | ϑ + G(0, ϑ) = ϑ + max(−ϑ, 0) = max(ϑ, 0) | true | none |
| 3.4 star passes to limits | v = (1 1); a zero row | allocations (λ, 1 − λ), E continuous, 0 at λ = 0; no allocation exists, hypothesis fails along a nontrivial filter | true | none |
| 4.1 dyadic approximation | s = 2; s = 3 with k = 2, k′ = 3; 2^k < s | ⌊2d_k/2^k⌋ = leading digit; letters 0,0,1,2 and 0,0,0,1,1,1,2,2, only d_3 = 3 disagrees, 1/8 ≤ 3/4; fibre counts 0 or 1 = ⌊2^k/s⌋, ⌈2^k/s⌉ | true | none |
| 4.2 seed values under approximation | A = A′; one-step x = F(Y), T = 1 | distance 0; input lemma gives d ≤ e_I(Y, Y′), which is 5.4(a) | consistent | none |
| 4.3 limit seed model | bin(n, 0) = n on I; N with no coordinate | approx_k = identity on I, F∞ = F there; one path, F′ = const_0, axioms hold | true; route remark C03 | C03 |
| L: `exists_of_countable` | empty coordinate type; countable includes finite | conclusion satisfied by const_0; hypothesis binary seed model unchanged | true as typed | none |
| 5.1 Gaussian geometry | trivial block-copy datum; no block; ϱ = 0 in (lift) | pow_c(x) = Σ_j x_j; both labels zero; const_0 ∗ F x = F x and L^I_0 x = x | consistent | none |
| 5.2 action on filtrations | const_c | steps W and 0 fixed | true | none |
| 5.3 norms, opposite pair | I = {(0,0)}, size 2 | quantiles 1 and −1 on (0, log 2]: norms log 2, pairing −log 2, ‖sum‖² = 0 | true | none |
| 5.4 entropy formulas | two size-2 coordinates, Y = π_({(0,0)}), Y′ = π_({(0,1)}); Y ≤ Y′ | d² = 4 log 2 − 2 log 2 = 2 log 2 ≤ e_I² = 4 log 2; d² = H(Y) − H(Y′) = 2H(Y) − H(Y) − H(Y′) | true | none |
| 5.5 fixed filtrations | y = const_c; the three-term estimate | m = c; ε + √2·ε + ε = (2 + √2)ε; d(z°, g·z°)² = 2(‖z°‖² − m²) from base 7.3(b) with const_0 in two slots | true | none |
| 6.1 flowing families | A = {a₀}, σ = id | (f5) asks rel(o, o) = s, false for s > 0 | hypothesis needed | none |
| 6.2 lattice system of a functional | κ empty; a₀ = (o, 0) | log index −card(ρ)·φ by (r1); G(σ_s a₀) = O_(−s), rel(O_(−s), O_0) = s | true | none |
| 6.3 closed-system realisation | T = ℝ, r_φ = ∫_(−∞)^φ rank; v = (1), general φ | ind trunc_φ U(x) = max(x, −φ) = max(φ + x, 0) − φ = r_φ − φ; U(sh_ϑ x) = scale_(−ϑ) U(x) | true; sign of scale pinned | C05 |
| 6.4 closed realisation | tag form: (r1), (r2), (r3), (r6), (r8) | Σ(−φ) + card(ρ)φ = 0; duplicate unit columns with shifts −φ ≥ −φ′ absorbed by mono; raise by ϑ cancels; triangular on [[1, v, 0], [0, pv, 1]]; G(‖x‖, ϑ) → 0 | the tag form is a shift-preorder functional | none |
| 6.5 scalar laws | q = 1, t = 0; q = 0 | every S scaled; scale_t(o) ⊇ scale_φ(o) of log index −φ, so ≠ 0 | true | none |
| 7.1 step-generated closure | Q = {zero} | Sub(1) = {0, W}, J = icr at const_0 | true | none |
| 7.2 representation theorem | Q = {zero}; local rank at β = 0 | field system ℚ with F ≡ const_0; P(‖x‖Z ≥ 0) = 1/2, or 1 at x = zero | consistent; hypotheses weaker than the source's, see Not verifiable | none |
| L: `exists_isRepresentation` | alphabet with no coordinate; universes | one path, pair reads max(ϑ, 0), represented by const_0; W and L in the universe of the alphabet | true as typed | none |
| 8.1 laws and distances | x = x′ = zero; d = 1 | max(ϑ, 0) both sides; 4∫_0^∞ G(d, ϑ) dϑ = 2E max(dZ, 0)² = d²; G(1, 0) = 0.399 ≤ 1 | true | none |
| 8.2 relabelling bound | s = s′; identity systems | 0 = 0; β = β | true | none |
| 8.3 rigidity of words | without pair; without F_i(zero) = const_0 | F_i = const_(−1/i): icr within card(κ)/i, yet rank 0 against rank 1 for the word (x, 0); same for (zero, 0) | both hypotheses needed, as the Checks say | none |
| L: `tendsto_rel_wordValue` | l = ⊥; Q′ = Q | trivial; README's summary case | true as typed | none |
| 8.4 equal functionals | x′ = x; A = {a₀}, x′_(a₀) ≠ zero | tautology; J agrees everywhere and ranks differ | "iff" hypothesis needed | N03 |
| L: `rel_colSpan_eq` | α a point | reduces to 8.4 | agrees with README | none |
| 8.5 action of 𝒢 | g = 1; g on I, x off I | identity; g·x = x | true | none |
| L: `exists_action` | product and inverse of finite renamings | renaming on I ∪ I′; σ bijective on finite Ω_I | the set is a group, statement meaningful | none |
| 9.1 represented model | lift at N_I(⊤), ϱ = 1 | const_0 = F(F(π_I)) ∗ F(N_I(⊤)) | consistent with 5.3(c) | none |
| 9.2 lift limit | identity systems; x = zero; scale | Σβ_j for every ϱ; max(ϑ, 0); D_ξ L_ϱ = L_(ξϱ) D_ξ reparametrises ϱ, harmless for J (full limit), not asked of Δ | true | none |
| 9.3 distances, add, lifts | x′ = zero; σ = 0 | F x ∗ const_0; const_0 ∗ F x; pairing bound ⟨F(x+x′), F x⟩ ≥ ‖x‖² from d ≤ ‖x′‖ | true | none |
| 9.4 independence | I′ = ∅ | least system, rank multiplicative | true; reason in the Check incomplete | C04 |
| 9.5, L: `exists_isRepresentedModel` | conclusion does not mention the seed | existence statement; README says J, Δ of 9.2 are not in the formal statement | honest | none |
| 10.1 law of copy sums | one copy; x = x′ | ν on both sides; diagonal law of ‖x‖Z, Σ w_c² = 1 | true | none |
| 10.2 ultralimit functionals | x = x′; common chain | max(ϑ, 0); d(F_P x, F_P x′) = d_I | true | none |
| 10.3 ultralimit models | x′ = x; x′ = zero | (p − q)² + r² = 0; q = r = 0 | true | none |
| 11.1 simultaneous transport | one block; two blocks to one target | h = g_p; impossible since transport is injective | true | none |
| 11.2 Følner weights | D_2 = {1, 2, 4}; D = {1}; i = 1 in (d) | 1/3 unmatched, weights 1/3 + 2/6 + 4/12 = 1, symmetric difference {1, 8}; ratio 2; no prime ≤ 1, so (d) makes no claim | true | none |
| 11.3 power invariance | Check with q_0 = 2 at i = 1, 2 | i = 1: 1 against 1/2; i = 2: 1/3 against 1/3 | Check false at i ≤ 1 | R01 |
| 11.4, L: `exists_isPowerInvariantModel` | — | fields of the model = README list | agrees | none |
| 11.5, L: `exists_isGaussianGeometry` | each field of the geometry against the model; zero family | add, lift, dist lift identical fields; scale from 8.1(e); pow_c(zeros) = zero | every field is supplied | none |
| L: definitions restated | 37 against the base's file, `IsSystemHom` against its owner | identical bodies | agrees | C01 for five new ones |
| L: `generatedFamily`, `IsRankDense`, `SubspaceWord.wordValue` | infinite index type; the symbol ∗ | empty family at infinite ι (no clause applies); comap of ⊥ under the zero matrix is ⊤ | intended objects | none |

## Dependency check

    depcheck: 39 roadmaps, 133 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. EntropyProfilesAndGaussianModelsPartII stands last in the merge order, directly after EntropyProfilesAndGaussianModels, and every supplier it names is earlier or on main.

## Verified sound

- Declarations read: 85 of 85 in `Suggested.lean` (9 theorems, 76 definitions and structures); every theorem is a headline of the README, none is padding, and the four headlines of the README (weighted central limit theorem, representation, rigidity in its three parts, the four steps of the existence chain) are all stated. No `sorry` in a definition, no `set_option`, no `lemma`, no `#check`.
- Targets read: 42 of 42, with their routes, Checks and `*Needs:*` lines.
- Checks tested: 69 Check items read and recomputed; 68 hold, one fails at a boundary (R01).
- Sibling and main citations checked: 188 `*Needs:*` citations of 8 roadmaps (table above); also the prose citations of ClassicalErgodicTheory 4.1 (Rokhlin distance, with √ρ ≤ e_J ≤ √(2ρ) recomputed), StandardDistributions 7.12 and the four central-limit roadmaps named in the scope section, which exist on main.
- Library declarations checked at the pins: the three Tau Ceti declarations of 1.2 and the four of the label entropy, with their files; `IsFoelner`, `Units.posSubgroup`, `Filter.hyperfilter`, `Nat.pair_eq_pair`, `Real.continuous_negMulLog`, `Real.binEntropy_continuous`, `ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.covarianceBilin`, the two `tendsto_iff_forall_integral_tendsto`, `MeasureTheory.tendsto_integral_of_dominated_convergence`. The pinned Tau Ceti has no statement of 1.2(b): its weighted-sum theorem `TauCeti.tendstoInDistribution_sum_smul_of_tendsto_vecMulVec` has scalar shocks and vector weights, the other way round.
- Locators verified: 48 of the 98 locator occurrences lie in the 21 files of AAC26 (of 61 cited) that were opened, through the sources service at the commit the manifest records. The definitions of 3.1, 5.1, 9.1, 11.3 and 11.4 and the statements of 1.1–1.3, 2.1, 3.2–3.4, the input lemma of 4.2, 4.3, 5.2–5.5, 7.2, 8.1–8.5, 9.5 and 11.5 are where the README says, with the hypotheses the README attributes to the source (linear growth on ℝ × ℝ in 1.2; GF in 7.2 and Layer 8; a field K in Layer 5; rational matrices in 11.5).
- The weakening of 7.2: in the files the README names for the route, the hypothesis GF is used for J only through its fields for CA, pair, scale and unit (AAC26, SRI/IdealBound.lean: 11 uses of the column axioms, 11 of pair, 3 of scale; SRI/CoordLeWithZero.lean line 168: unit; the prime-defect fields occur only in the statements about Δ_ℓ, lines 39 of SRI/SubUZero.lean and 165 of SRI/CoordLeWithZero.lean; the convexity field does not occur).
- Ownership: no roadmap on main, open pull request or board package states seed models, representing pairs, Gaussian geometries, the entropy distance e_J or the weighted law; the base names this roadmap as their planned owner.

## Not verifiable

- The remaining 50 locator occurrences (40 files) were not opened. Two of them could not be read: the sources service refuses the raw files SRI/SetoidComap.lean and CLM/MemInjInjectiveUnpairData.lean as an unrecognised file type (the manifest notes the same), so the locators of 2.2, the statement of 4.2, 11.2 and the matching of 11.3 rest on the README.
- That 7.2 holds under CA, pair, scale and unit alone was checked only in the files named above, not through everything they import. The three outlined routes (input lemma of 4.2, steps 3 and 5 of 7.2, 9.4) and the outlined supplier routes they rest on cannot be checked beyond their statements.
- The existence of a binary seed model: no source cited here and no roadmap constructs one, so the existence chain is conditional and the consistency of the seed axioms was not tested.
- No Lean was run in this pass: the signatures were read and compared with the README, binder by binder, not elaborated again.

## Copyright, licences and scope

Source independence: 16 passages compared with 1 source (definitions 3.1, 5.1, 9.1, 11.3, 11.4; statements 1.1, 1.2, 2.1, 3.2, 3.4, 4.2, 7.2, 8.3, 8.4, 8.5, 11.5), none shared in prose (the source is Lean code without prose); largest share AAC26, 98 of 98 locators; contents compared with AAC26's folders and files, which have no table of contents: independent (eleven layers against six folders, no one-to-one run; Layer 5 follows the order of one file, forced by 5.1 → 5.2, 5.3 → 5.4, 5.5).

Research link: none found. The headline targets are stated only in the Alpöge–Anonymous–Claude Lean project 11-abc-roth-subspace-class-groups (readable edition A. V. Sutherland, 2026), which the README's reference list calls machine-written and unrefereed; the consumers it names are planned roadmaps that exist nowhere. Rests on the README and the source files read.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails: the field is mathematics (probability and lattices of submodules), but seed models, Gaussian geometries, column-functional axioms and all headline theorems have one source, AAC26, a GitHub repository of machine-written Lean (2026), no refereed source found (the README's reference list has this one entry; no search beyond it was made). Only the Lindeberg–Feller input is standard. No cited author matches the pull request's author. Nearest formalised rung: Tau Ceti's Lindeberg–Feller theorem and label entropy.

## Source issues

- none

## For the human reviewers

- Scope: all 98 locators cite AAC26, an unrefereed machine-written Lean repository (`sources.toml`, README line 1294); no refereed text states seed models, Gaussian geometries or the representation theorem.
- Scope: 7.2 and Layer 8 are stated under weaker hypotheses than the source proves (README lines 719, 758); the weakening is the roadmap's reading of the source's proof, checked here in nine files only.
- Scope: the existence chain (4.3, 9.5, 11.4, 11.5) assumes a binary seed model that nothing cited constructs (README line 1205); its planned owner, GaussianModelsFromPlanarPricesPartII, exists nowhere.
- Scope: Layer 6 is assigned to RealisationOfMatrixRankFunctionalsPartII and six consumers are named (README lines 524, 1176–1184); none is on main, an open pull request or a board package.
- Licence: AAC26 is Apache-2.0 with a NOTICE (`sources.toml`). `weightedLaw` has the body of the source's definition (CLM/CastGtNeSec.lean line 24); the structures of `Suggested.lean` list the source's fields in its order under other names (GM/BinaryGaussianModel.lean, GM/GaussianGeometry.lean).
- Not tested: 40 of the 61 cited files of AAC26, two of them unreadable through the sources service (SRI/SetoidComap.lean, CLM/MemInjInjectiveUnpairData.lean).
- Supplier status: the base roadmap EntropyProfilesAndGaussianModels is a board package, not yet a roadmap pull request; its text was read at board commit 0a03263.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c15407798e49e0b8f59af3992e43622c44581ced", "job": "RT-EntropyProfilesAndGaussianModelsPartII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
