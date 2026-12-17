<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37550#issuecomment-7821420536 -->
Red team round 2 pass b (claude) of 331fc36

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: mathematics (probability, lattices of submodules). Seed models, Gaussian geometries, representing pairs, power invariance and all four headline targets have one source, AAC26, a GitHub repository of machine-written Lean (2026), a formalisation repository and no refereed venue; no refereed source found in the README, its suppliers or the files read (no search beyond them). Only Lindeberg–Feller and Fano are textbook inputs. No cited author matches the pull request's author. Nearest formalised rung: Tau Ceti's Lindeberg–Feller theorem and label entropy.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 24 passages compared with 1 source (the definitions of 2.1, 3.1, 5.1, 6.1, 6.3, 9.1, 11.3, 11.4; the statements of 1.2, 3.2, 3.4, 4.2, 4.3, 6.5, 7.2, 8.1, 8.2, 8.3, 8.4, 8.5, 9.4, 9.5, 11.1, 11.5), none shared in prose (the files are Lean code with no prose); largest share AAC26, 100 of 100 locators; contents compared with AAC26, which has no table of contents: independent (eleven layers against six folders; Layer 5 follows the order of GM/GaussianGeometry.lean, forced by 5.1 → 5.2, 5.3 → 5.4, 5.5).

**Research link:** none found. The headline targets are stated only in the Lean development AAC26 (Alpöge, readable edition Sutherland, 2026), which the README's References call machine-written and unrefereed; Layer 1 is a corollary of the Lindeberg–Feller theorem; the consumers the README names are planned roadmaps that exist nowhere. Rests on the README and the source files read.

**For the human reviewers:** this review raises 7 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline target and central notion rests on one unrefereed, machine-written Lean repository (AAC26); no refereed source states them. All three findings of round 1 are repaired at this head, and every small correction and format note of round 1 is applied; no repair introduced an error. The full pass was run again on all 42 targets and all 85 declarations, with the base roadmap now read at its open pull-request head and two siblings at heads newer than those of round 1. No new finding. Accepted; two small corrections and two format notes, none blocking.

## Round 1 findings at this head

**Round 1, pass a, F01 (P2): the route of 9.4 applied 8.3 to the lifted maps x ↦ F_m(L^K_ϱ x), which do not send zero to const_0. Repaired.** The route (README lines 936–942) now reads, in its third bullet, "Put F_n(zero) = const_0, F_n(x) = G_n(F_m(L^I_n x)) for a nonzero filtration x on I, and F_n(x) = G′_n(F_m(L^(I′)_n x)) for a nonzero filtration x on I′", and in its sixth, "Let Q′ be the paths that are filtrations on I or on I′. It contains zero, F_n(zero) = const_0, and icr_(F_n) → J on Q′-admissible systems. So 8.3 passes the formula to F." I recomputed the refuting instance: the word (zero, 0) has rank 1 at F_n(zero) = const_0 and at F(zero) = const_0, so the hypothesis of 8.3 holds; the old maps give P(n·H(K)^(1/2)Z ≥ 0) = 1/2 against 1, which the new Check "The lifted maps do not satisfy the hypothesis of 8.3" (line 949) records. The repaired route agrees with the source: AAC26, SRI/InfiniteExistsNotMemFinset.lean lines 24–40 applies the rigidity theorem with Q the filtrations on I or on I′, to maps into auxiliary systems that send zero to 0, with I and I′ nonempty, which is the first bullet's reduction. Every supplier section the new text cites was opened at the current heads (rows 9.4 of the table below). No new error: the bound "within 2/(n + 1)" follows from d(a, a ∗ b) ≤ ‖b‖ (ContinuousRankLatticesAndFiltrationsPartII 4.2(a)) applied once or twice, and the lower bound for every τ, σ ≥ 0 follows from the decrease clause of base 9.5 applied to the larger of the two after 3.2.

**Round 1, pass a, F02 and pass b, F01 (P2): the second Check of 11.3 asserted 1/(v_2((i!)^i) + 1) ≤ 1/(i + 1) with no restriction on i. Repaired.** Line 1124 now reads "which is at most 1/(i + 1) for i ≥ 2 (11.2(d)). At i = 1, D_1 = {1} and every piece is unmatched." Values: i = 1: 1 against 1/2, no claim made; i = 2: 1/3 ≤ 1/3; i = 3: v_2(216) = 3, 1/4 ≤ 1/4; i = 4: v_2(24⁴) = 12, 1/13 ≤ 1/5.

The small corrections and format notes of round 1, each checked at this head:

- *Five supplier notions without a companion definition* (pass a C01, pass b C01): applied. README line 63 and the module docstring (Suggested.lean lines 38–41) now say that `generatedFamily`, `IsRankDense`, `IsRankPreservingAction`, `SubspaceWord` and `SubspaceWord.wordValue` "formalise notions that the suppliers state in prose only". True at the current heads of the four siblings. (The neighbouring sentence about the base's companion file is now out of date: C01 below.)
- *Truncated column spans in the route of 6.3* (pass a C02): applied, line 599: "with the truncated column spans v[U_N∘l] + O_φ^ρ = [v 1](⊕_i G(l_i, φ) ⊕ O_φ^ρ), since [v 1] has a right inverse". Checked for v = (2), ρ a point: [2 1](G ⊕ O_φ) = 2U + 2O_φ + O_φ = 2U + O_φ, right inverse (0, 1)ᵀ.
- *Nearest pinned central limit theorem* (pass a C03): applied, line 1218; `TauCeti.tendstoInDistribution_sum_smul_of_tendsto_vecMulVec` is in `TauCeti/Probability/CentralLimitTheorem/Multivariate.lean` at the pin.
- *Contracts lines* (pass a N01, pass b N01): applied, lines 1257 and 1281.
- *ϱ > 0 in the second Check of 9.2* (pass a N02): applied, line 899.
- *Axiom labels are the source's field names* (pass a N03, pass b C02): applied, line 67. Confirmed in AAC26: move, normal, add, prod in SRI/RepresentsColumnFunctional.lean lines 27–34; chain, normal, scale, add, lift, dist_lift, power in GM/GaussianGeometry.lean lines 34–42.
- *Convergence at every level in 4.3(c)* (pass b C03): applied, line 368. The added argument is sound: for x ≠ zero the limit has the atomless law of ‖x‖Z, so monotone steps that converge for almost every level converge at every level.
- *The empty set in the Check of 9.4* (pass b C04): applied, line 948; rank(S ⊠ (V ⊗ W)) = rank(S)·dim V at mass 1.
- *Restriction of scalars in the Check of 6.3* (pass b C05): applied, lines 604 and 608; LatticeSystemsWithRealScalingAndPlaces 4.5 has this very Check ("ℚ read over ℤ").
- *The 38 restated names* (pass b N02): applied, line 62.
- *A Check that the zero pattern of 8.4 is needed* (pass b N03): applied, line 818. Recomputed: with every label F y, the column filtration at level b has rank E rank(v_(S_t)) for t of law μ_(F y), so J(s′) = J(s) + card(ρ)·m(F y) = J(s) by raise, while rank((F y)_0) = 1/2 against 1.

## New findings

None.

## C01 — The Conventions say that `upperBlockMatrix` and `columnScaled` are restated with the same bodies as in the base's companion file, which declares neither

A reader who opens the companion file of EntropyProfilesAndGaussianModels to compare, as the sentence invites, finds no block matrix and no column scaling there. In the "Formal statements" paragraph (README line 62) the list "From the base: … the block matrices and column scalings of the column axioms (`upperBlockMatrix`, `columnScaled`, 8.1)" stands under "restated there with the same bodies as in their companion files". At the base's open head (578e744) the companion file has 49 declarations, none of them these two; the column axioms are prose there, so the two definitions belong with the base notions "that the base states in prose only", which the same paragraph lists next. The same paragraph also gives `constFiltration` and `filtrationDilation` under "From ContinuousRankLatticesAndFiltrations": the sections 3.2 and 3.3 are that roadmap's, but its companion file does not declare them; the companion file of ContinuousRankLatticesAndFiltrationsPartII does, with these bodies (the module docstring of `Suggested.lean` names that roadmap). The other 38 declarations of that list agree body for body with a companion file at the current heads (compared mechanically, whitespace normalised; `Alphabet.IsStablePathPredicate` up to the place of its namespace).

Smallest change: move `upperBlockMatrix` and `columnScaled` to the sentence on notions the base states in prose only, and say that const_c and the dilation are restated from the companion file of ContinuousRankLatticesAndFiltrationsPartII.

## C02 — The route of 6.5 uses the scaling flow of LatticeSystemsWithRealScalingAndPlaces 4.4, which no line of the roadmap cites

An implementer who works from the needs line of 6.5 (line 654: "LatticeSystemsWithRealScalingAndPlaces 3.2, 3.3, 4.1–4.3") has the axioms (C1)–(C7) but not the two facts the route leans on. Step (a) says that scaled subspaces are stable under scale_s and under integer images "since q·1 commutes with integer matrices and scale_t commutes with them on closed subspaces" (line 650); step (b) passes from q·scale_(−t)(U(x)) ⊆ U(x) to the same inclusion after scale_(−β′), which again moves scale past q. That scale_s ∘ scale_t = scale_(s+t) and that scale_t commutes with S ↦ gS, +, ∩ and ⊕ on closed subspaces is 4.4(a), (b) there, derived from (C3), (C4), (L7) and 4.3(b); it is not among the axioms of 4.1. The section exists and states exactly what is used, so nothing is unsupported; only the pointer is missing, in the needs line of 6.5, in the Dependencies paragraph of Layer 6 and in the supplier contracts (line 1281 lists 4.1–4.3, 5.1, 5.3).

Smallest change: add 4.4 to those three places ("4.4: the scaling flow and its commutation with images; used in 6.5").

## N01 — 10.2 defines Δ_ℓ = lim_𝒰 Δ_P,ℓ(T_(W_i) s) "for ℓ prime" and leaves Δ_ℓ at other ℓ unsaid, where 9.2(c) writes "put Δ_ℓ = 0 for ℓ not prime". The same clause in 10.2(a) would make the family Δ of 10.2(b), 10.3 and 11.4 a definite object.

## N02 — The Check of 8.5 cites base 4.4 (a renaming on I fixes a filtration on a disjoint set), which the needs line of 8.5 does not list; "base 4.4, used by a Check only", as 8.4 does for base 9.4, would match the roadmap's own practice.

## Supplier citations

One row for each roadmap cited by each needs line, with the sections cited. "base" is EntropyProfilesAndGaussianModels, now an open roadmap pull request and read at its head 578e744 (round 1 read it as a board package); ContinuousRankLatticesAndFiltrations at 6bd1b31 and RealisationOfMatrixRankFunctionals at e4af498 (the heads of round 1); ContinuousRankLatticesAndFiltrationsPartII at 6d5d3bc and LatticeSystemsWithRealScalingAndPlaces at 2a3a659 (both newer than in round 1, all cited sections read again); the three others on main. Every cited section was opened this round.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | base 4.7 | yes | yes | weighted copy data: finite S, weights w_c > 0, Σ w_c² = 1 |
| 1.2 | MathematicalStatisticsAsymptotic 1.2 | yes | yes | multivariate Lindeberg–Feller; pinned as `TauCeti.tendstoInDistribution_sum_of_lindeberg`, singular S allowed |
| 1.3 | base 10.1 | yes | yes | γ_(p,q,r), covariance p², pq, q² + r² |
| 2.1 | base 3.1–3.3 | yes | yes | strictness needs Y supported on I; Y ⊓ Y′ is |
| 2.1 | ProbabilisticAndMetricNumberTheory 5.1a | yes | yes | label entropy, chain rule |
| 2.2 | EntropyAndSourceCoding 1.3 | yes | yes | H(X given Y) ≤ h(Pₑ) + Pₑ log(card A − 1), any estimator g |
| 3.1 | base 4.1, 7.1, 8.1, 8.4, 9.1, 10.1 | yes | yes | nonnegative filtrations, closed classes, PD, icr_F, chain law |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1, 13.3 | yes | yes | finite-mass systems; independence through generated families |
| 3.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | v[U] = Σ_i v_i·U_i |
| 3.2 | base 4.2, 5.3, 10.3 | yes | yes | 5.3(c) lift pairing, 5.3(d) common chains, 10.3 isometry |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes | 4.1(b), 4.2(a), criterion 4.2(f) |
| 3.3 | base 8.3–8.5, 9.5, 9.6, 10.3 | yes | yes | equality case of 9.5 for context; unit over ℚ in 9.6 |
| 3.4 | base 8.2 | yes | yes | row allocations, E(v, w); allocations exist only without zero rows |
| 4.1 | base 1.1, 1.2, 4.1 | yes | yes | sizes ≥ 2, supports, (i)–(vii) |
| 4.2 | base 5.3, 10.3 | yes | yes | chain law distances |
| 4.2 | ContinuousRankLatticesAndFiltrations 5.1, 5.2 | yes | yes | d² = ∫(s − t)² dν; levelwise L¹ bound |
| 4.3 | base 5.3, 8.7, 9.3, 10.1 | yes | yes | 8.7 under CA(Q, f) and f ≤ J; 9.3 bound at ϑ = 0 needs m(y′) = 0 |
| 4.3 | ContinuousRankLatticesAndFiltrations 4.1, 5.2, 6.2, 13.3 | yes | yes | quadrants determine ν; completeness |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | 4.2(e) continuity of the box sum |
| 4.3 | RealisationOfMatrixRankFunctionals 3.3 | yes | yes | rd(w(U), w(V)) ≤ Σ rd of generators |
| 5.1 | base 2.2, 4.2, 4.6, 10.1, 10.2 | yes | yes | block-copy data and pow_c on every alphabet |
| 5.1 | ContinuousRankLatticesAndFiltrations 10.1, 12.1 | yes | yes | actions by rank-preserving morphisms |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes | dilation with 0·x = const_0; box sum |
| 5.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | column spans over R |
| 5.2 | base 4.4 | yes | yes | 𝒢 preserves finite support |
| 5.2 | ContinuousRankLatticesAndFiltrations 9.3, 9.4, 12.1 | yes | yes | morphisms commute with the operations; generated families |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | (c), (d): isometries preserving ν, ∗, dilations, const_0 |
| 5.3 | base 4.5, 5.3, 5.5, 8.5, 10.3 | yes | yes | L^I_1 N_I(⊤) = zero; norm additive on disjoint sets |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2, 9.1, 9.2 | yes | yes | 9.2(b) criterion, 9.2(d) E stable under ∗ |
| 5.4 | base 2.3, 3.3, 4.5, 4.7, 5.3 | yes | yes | 2.3 conjugacy from equal fibre counts; 5.3(e) |
| 5.5 | base 2.4, 7.1, 7.3 | yes | yes | 7.3(b) with const_0 in two slots gives 2(‖z‖² − m²) |
| 5.5 | ContinuousRankLatticesAndFiltrations 5.1, 5.2, 6.4, 9.4, 13.3 | yes | yes | 6.4(a) and its bound d² ≤ 2A·∫ rd |
| 6.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | complete strict measured systems, mass may be infinite |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 3.1, 3.3 | yes | yes | (L1)–(L7), chain, tails; (f5) is (L6), (f6) is tails |
| 6.1 | RealisationOfMatrixRankFunctionals 2.1, 3.3, 3.4 | yes | yes | lattice words, Lipschitz bound, dense generation |
| 6.2 | RealisationOfMatrixRankFunctionals 2.3, 9.1, 9.4, 9.5 | yes | yes | (s1)–(s4), (r1)–(r8); realisation with rel(v[U∘l], U(o_φ)^ρ) = r_φ |
| 6.2 | LatticeSystemsWithRealScalingAndPlaces 3.1–3.3 | yes | yes | ind, rank–nullity 3.3(a) |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1, 4.3, 10.1; 4.5, 6.1 (Check) | yes | yes | e commutes with tA for right-invertible t, A ∩ t⁻¹B, ⊕; ind(scale_t o) = −t |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axiom (iv) |
| 6.3 | RealisationOfMatrixRankFunctionals 9.5 | yes | yes | O_φ decreasing, equivalent tags |
| 6.4 | base 4.2, 5.3, 5.5, 8.1–8.6 | yes | yes | diag, mono, raise, add, triangular; 8.6 diagonal bound |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 4.1, 4.3 | yes | yes | 4.3(c): lattice iff rel(o, S) finite, ind(trunc_φ A) → ind A |
| 6.4 | RealisationOfMatrixRankFunctionals 9.1 | yes | yes | the twelve axioms, tested on the tag form below |
| 6.5 | base 8.1, 8.4 | yes | yes | unit for one column and q ≠ 0 |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 3.2, 3.3, 4.1–4.3 | yes | yes for these | the route also uses 4.4 there, not cited: C02 |
| 6.5 | RealisationOfMatrixRankFunctionals 3.4 | yes | yes | dense generation |
| 6.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | strictness |
| 7.1 | base 8.5, 9.1 | yes | yes | Q(zero); icr_F |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.4, 12.5 | yes | yes | the closure is a finite-mass system with the same module and rel |
| 7.2 | base 4.2, 8.3–8.5, 9.1, 10.1 | yes | yes | CA, pair, scale, unit |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 4.2, 5.1, 5.3, 9.1–9.3 | yes | yes | 5.1(a); 9.2 rank ρ(S) = lr(S); 9.3(b) over ℚ under the trivial scalar condition |
| 7.2 | ContinuousRankLatticesAndFiltrations 10.1, 12.5 | yes | yes | |
| 8.1 | base 5.3, 5.5, 8.4, 9.3, 9.4 | yes | yes | 9.3 one-row formula; 9.4 convexity |
| 8.1 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | 5.1(b) |
| 8.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes | 4.1(b) |
| 8.2 | base 8.7 | yes | yes | |
| 8.3 | base 9.7 | yes | yes | labels from A or const_0; no atoms; integer matrices |
| 8.3 | RealisationOfMatrixRankFunctionals 1.3, 3.2 | yes | yes | 3.2 asks every matrix over R; over ℚ the route reduces to integer ones |
| 8.4 | base 9.7; 9.4 (Check) | yes | yes | constant filter |
| 8.5 | RealisationOfMatrixRankFunctionals 2.1, 3.1, 3.3 | yes | yes | rank formula from column spans |
| 8.5 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 12.1, 12.5 | yes | yes | |
| 8.5 | base 8.3 | yes | yes | move |
| 9.1 | base 8.4, 8.5 | yes | yes | GF; finitely supported satisfies the closure conditions |
| 9.2 | base 4.4, 4.5, 5.3, 8.4–8.6, 9.5 | yes | yes | lifts nonnegative for large ϱ; sum law of lifts; D_ξ L^I_ϱ = L^I_(ξϱ) D_ξ; decrease clause |
| 9.3 | base 4.5, 5.3, 5.5, 7.3, 10.3 | yes | yes | 7.3(b) with equal first moments |
| 9.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes | 4.2(e), 4.2(f) |
| 9.4 | base 4.3–4.5, 7.1, 7.4, 9.4, 9.5, 10.3 | yes | yes | 4.3: larger sets, only zero on ∅; 7.1 Checks: least class; 7.4 graded systems; 9.4 Lipschitz; 9.5 decrease |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.4, 13.3 | yes | yes | 12.4(b) graded system and its lax morphism; base 9.2 gives icr ≤ under lax morphisms |
| 9.5 | base 8.5 | yes | yes | |
| 10.1 | base 4.7, 7.1, 7.3 | yes | yes | 4.7(a), (b), (e); 7.3(a) |
| 10.1 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | joint rank measures preserved |
| 10.2 | base 4.7, 5.5, 8.4–8.6 | yes | yes | ‖T_W x‖ = ‖x‖; T_W zero = zero |
| 10.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | |
| 10.3 | base 4.7, 10.2, 10.4 | yes | yes | 10.4 needs a nontrivial filter; 𝒰 is an ultrafilter |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | 4.2(f) |
| 11.1 | base 1.2, 2.1, 2.2, 4.1 | yes | yes | 2.2(b) renamings on U from permutations of Ω_U |
| 11.2 | base 4.7 | yes | yes | mixed-alphabet copies ι_c, injective in (c, n) |
| 11.3 | base 4.5–4.7, 5.5, 8.3 | yes | yes | ‖pow_c(x)‖ = ‖Σ_j x_j‖ |
| 11.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | 4.2(a), (e) |
| 11.5 | base 4.6, 5.5, 10.1, 10.2 | yes | yes | |

Prose citations outside the needs lines: ClassicalErgodicTheory 4.1 (Rokhlin distance, item 6 there) and `TauCeti/Dynamics/Ergodic/MeasureEntropy/FinitePartition.lean`; StandardDistributions 7.12; MathematicalStatisticsNonparametric (Fano's method, §2.4); the four central-limit roadmaps of the boundary paragraph: all exist on main and say what the README says of them. LatticeSystemsWithRealScalingAndPlaces (its downstream paragraph and scope) and RealisationOfMatrixRankFunctionals (its scope) both place the closed-system realisation of shift-preorder functionals in a planned RealisationOfMatrixRankFunctionalsPartII, which is neither on main, nor an open pull request, nor a board package; so Layer 6 has no other owner, and the sentence at line 524 says where it belongs.

Library declarations at the pins (name and file each opened): `TauCeti.tendstoInDistribution_sum_of_lindeberg`, `TauCeti.tendstoInDistribution_sum_smul_of_tendsto_vecMulVec` (`TauCeti/Probability/CentralLimitTheorem/Multivariate.lean`); `TauCeti.exists_setLIntegral_le_of_tendsto_lintegral`, `TauCeti.tendsto_lintegral_of_forall_exists_setLIntegral_le` (`TauCeti/MeasureTheory/Measure/FiniteMeasure/UniformIntegrable.lean`); `TauCeti.labelEntropy_pair_eq_add`, `TauCeti.condLabelEntropy`, `TauCeti.labelEntropy_pair_eq_add_iff_indepFun` (`TauCeti/InformationTheory/LabelEntropy.lean`); Mathlib `IsFoelner`, `Units.posSubgroup`, `Filter.hyperfilter`, `Nat.cofinite_eq_atTop`, `IsCompact.ultrafilter_le_nhds`, `Ultrafilter.of`, `Nat.pair_eq_pair`, `Real.binEntropy_continuous`, `Real.continuous_negMulLog`, `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `ProbabilityTheory.covarianceBilin`, `ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.IsGaussian`, `padicValNat`. All exist. The two uniform-integrability statements have the hypotheses the route of 1.2(b) supplies: weak convergence, a continuous nonnegative g, and convergence of ∫ g, here constant in i.

## The adversarial pass

"L:" rows are declarations of `Suggested.lean`. The file has no `variable` or `include` line, so every binder stands in its own signature.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 weighted law | w = (1/√2, 1/√2), μ Rademacher; w = (1) | (δ_(−√2) + 2δ_0 + δ_(√2))/4, variance 1 = Var μ; μ itself | true | none |
| 1.2(a) Lindeberg step | max_c w_c = m → 0 | Σ_c w_c² ∫_(‖ξ‖>ε/w_c) ‖ξ‖² ≤ ∫_(‖ξ‖>ε/m) ‖ξ‖² → 0; row covariances sum to Σ | true | none |
| 1.2(b) tails | f⁺ ≤ C(1 + g), g = ‖z‖² | on {f⁺ ≥ R}: g ≥ R/C − 1 and f⁺ ≤ 2Cg once g ≥ 1, so tails of f⁺ ≤ 2C·tails of g | true | none |
| 1.2 Check, cubic growth | density ∝ (1 + abs z)^(−4) | ∫ z² finite (integrand ~ z^(−2)); ∫ abs(z)³ = ∞ (~ z^(−1)) | true | none |
| L: `tendsto_integral_weightedLaw` | S_i empty; μ = δ_0; negative weights | Σ w² = 0 ≠ 1, excluded; both sides f(0); excluded by hw | true as typed, equals 1.2(b) for sequences | none |
| 1.3 planar case | Σ₁₁ = 0; Σ = [[1,1],[1,1]] | Σ₁₂ = 0 by Cauchy–Schwarz, (0, Σ₂₂^(1/2), 0); (1, 1, 0), law of (Z, Z) | true | none |
| 2.1 entropy distance | (π_({0}), π_({1})) binary; (π_J, ⊤); e = 0 | 2(log 2)^(1/2); (2 log 2)^(1/2); H(Y ⊓ Y′) = H(Y) = H(Y′) and Y ⊓ Y′ supported on J force Y = Y′ | true | none |
| 2.1 against Rokhlin | a, b ≥ 0 | (a + b)^(1/2) ≤ a^(1/2) + b^(1/2) ≤ (2(a + b))^(1/2) | true | none |
| 2.2 inner estimate | the Check; I = ∅ | H(L′) = 0.5623, H(L, L′) = 1.0397, conditionals 0.4774 and 0.3466 ≤ h(1/4) = 0.5623; log card Ω_∅ = 0 | true | none |
| 3.1 seed model | x = x′ = zero in (normal); empty coordinate set | p = q = r = 0 gives rank 1_(a ≤ 0, b ≤ 0), so F(zero) = const_0; Ω one point, ⊥ = ⊤, one path, F = const_0 | consistent | none |
| 3.2 lift identity | ϱ = 0; x = zero; both sides of the criterion | L^I_0 x = x and const_0 ∗ F x = F x; ϱ·F(F(π_I)); ϱ²H(I) + 2ϱ⟨F(π_I), x⟩_I + ‖x‖² on both | true | none |
| 3.3 icr of a seed | pair at x = x′; context | ϑ + G(0, ϑ) = max(ϑ, 0); equality case of base 9.5 adds card(ρ)·m(F x′) = 0 | true | none |
| 3.4 star in the limit | v = (1 1); v with a zero row | allocations (λ, 1 − λ), E continuous, 0 at λ = 0; no allocation, hypothesis fails | true | none |
| 4.1 dyadic letters | s = 2; s = 3 with k = 2, 3 | leading digit; letters 0,0,1,2 and 0,0,0,1,1,1,2,2, only d_3 = 3 differs from its parent, 1/8 ≤ 3/4 | true | none |
| 4.1(c) | interval [d_k/2^k, (d_k + 1)/2^k) | letters differ iff some c/s lies strictly inside; at most s − 1 values of d_k | true | none |
| 4.2 seed values | A = A′; input lemma for one-step paths, T = 1 | 0; d ≤ e_I(Y, Y′), which is 5.4(a) | consistent | none |
| 4.3(c) move | renaming g on I, fibres of approx_k of sizes ∏ ⌊2^k/s⌋ or ⌈2^k/s⌉ | unmatched fraction ≤ E abs(∏(1 + ε_n) − 1) with E ε_n = 0, abs ε_n ≤ s(n)/2^k; second-moment bound gives ≤ Σ s(n)/2^k when that sum is ≤ 1 | true (the bound of the route holds) | none |
| L: `exists_of_countable` | A.Coord empty; A = binary | F′ = const_0 with Δ′ the values at zero labels; identity on I by the Check | true as typed | none |
| 5.1 geometry | lift at x = N_I(⊤), ϱ = 1/2 | D_(1/2) N_I(⊤) on the left; (1/2)T ∗ T′ = (1/2)T′ for opposite T, T′ | consistent | none |
| 5.3 opposite pair | I = {(0,0)} of size 2 | log 2 + log 2 − 2 log 2 = 0 | true | none |
| 5.4 entropy formulas | Y ≤ Y′; two size-2 coordinates | H(Y) − H(Y′) both ways; d² = 2 log 2 ≤ e_I² = 4 log 2 | true | none |
| 5.5 fixed filtrations | y = const_c; the estimate | m = c; 2ε, then 2^(1/2)ε, then (2 + 2^(1/2))ε | true | none |
| 6.1 flowing families | well-definedness of shift_s; A = {a₀} | e(G) = e′(G) gives rel 0 both ways after σ_s by (f2), equal by strictness; (f5) asks rel(o, o) = s | true | none |
| 6.2, 6.3 signs | κ empty; T = ℝ, v = (1), φ = 0 | ind O_φ^ρ = −card(ρ)·φ = r_φ − card(ρ)·φ; both sides max(0, x); U(o_φ) = scale_φ(o), ind = −φ | true | none |
| 6.3(3) | truncation of scale_(−ϑ)(U x) | (C3): scale_(−ϑ)(U x + scale_(φ+ϑ) o) = shift_ϑ e(G(x, φ + ϑ)) = e(G(sh_ϑ x, φ)) | true | none |
| 6.4 tag form | (r2); (r3); (r6) for arbitrary p; (r8) | duplicate unit columns absorbed by mono both ways; raise cancels card(ρ)·ϑ; triangular on [[1, v, 0],[0, pv, 1]], a row operation and one column operation give f([pv 1]) + c′φ ≤ f(s_φ) + cφ; f(T(x, zero, ϑ)) − ϑ ≤ G(‖x‖, ϑ) → 0 | the tag form is a shift-preorder functional | none |
| 6.5 scalar laws | q = 1, t = 0; q = 0 | every S scaled; the hypothesis of (b) fails at zero labels: max(β, β′) against β | true | C02 (citation) |
| 7.1 closure | Q = {zero} | sum, dilation and transport of zero are zero; Sub(1) = {0, W} | true | none |
| 7.2 representation | Q = {zero}; step 4 at x = zero | ℚ with F ≡ const_0; ranks 1 for b ≤ 0, 0 after | consistent; steps 3 and 5 outlined | none |
| L: `exists_isRepresentation` | universes; Q = (· = zero) | W and L in the universe of the alphabet, enough for sets of functions on paths; conclusion holds with ℚ | true as typed | none |
| 8.1 laws | x = x′ = zero; (c), (d); (e) | max(ϑ, 0); ∫_0^∞ max(u − ϑ, 0) dϑ = max(u, 0)²/2, 4∫_0^∞ G(d, ϑ) dϑ = d²; ξ²‖x‖² + ξ²‖x‖² − 2ξ²‖x‖² = 0 | true | none |
| 8.2 relabelling | s = s′ | 0 ≤ 0 | true | none |
| 8.3 rigidity | F_i = const_(−1/i) off zero (no pair); F_i(zero) = const_(−1/i) | icr within card(κ)/i, word (x, 0): rank 0 against 1 in both | both hypotheses needed, as the Checks say | none |
| L: `tendsto_rel_wordValue` | l = ⊥; Q′ = Q | trivial; README's case | agrees with 8.3 | none |
| 8.4 equal functionals | zero pattern dropped; x_(a₁) = x_(a₂) = y, x′_(a₂) = y′ | J equal everywhere, ranks 1/2 against 1; hypothesis forces d(F y, F y′) = 0 | true, hypothesis needed | none |
| L: `rel_colSpan_eq` | α empty | ha₀ fails | agrees with 8.4 | none |
| 8.5, L: `exists_action` | g = 1; Q = {zero} | identity; least system, φ_g = id | true | N02 |
| 9.2 lift limit | identity systems; scale; non-prime ℓ | Σβ_j for every ϱ; icr_m((D_ξ s)_ϱ) = ξ·icr_m(s_(ϱ/ξ)) → ξJ(s); Δ_ℓ = 0 | true | none |
| 9.3 | (a) monotone convergence; (c) | brackets ∫ max(s − t − ϑ, 0) dν ≥ 0 decrease in ϱ; ⟨F(x + x′), F x⟩ ≥ ‖x‖² from d ≤ ‖x′‖, criterion with ‖F x ∗ F x′‖² = ‖x‖² + ‖x′‖² | true | none |
| 9.4 independence | I′ = ∅; word (zero, 0) at F_n; labels within 2/(n + 1); τ ≠ σ | least class, product formula; rank 1 = rank 1; d(a, a ∗ b) ≤ ‖b‖ twice; value(τ, σ) ≥ value(max, max) ≥ J(s) | consistent with 8.3; lower bound outlined | none |
| 10.1 copy sums | one copy; x = x′ | ν on both sides; diagonal law of ‖x‖Z | true | none |
| 10.2 ultralimit | x = x′; bound of (a) | max(ϑ, 0); Σ_j β_(c(j)) ≤ f(T_W s) ≤ J_P(zero labels) + Σ_i ‖x_i‖ | true | N01 |
| 10.3 | x′ = x; x′ = zero | (p − q)² + r² = 0; law of (‖x‖Z, 0) | true | none |
| 11.1 transport | A's and B's overlapping; two blocks to one target | route still valid: σ on Ω_U with remainders of equal size, h·π^(A_p) = π^(B_p); impossible, transport injective | true | none |
| 11.2 Følner | D_2 = {1, 2, 4}; D = {1}; a/b | 1/3, weights 1/3 + 2/6 + 4/12 = 1, symmetric difference {1, 8}; ratio 2; (a/b)D ∆ D ⊆ (1/b)((aD ∆ D) ∪ (D ∆ bD)) | true | none |
| 11.3 power invariance | matching (j, d, k′, k) ↦ (j, dq_j, k′q_j + k); i = 1, 2 | injective, weights (card(D)·d·q_j)^(−1/2) on both; unmatched 1 (no claim) and 1/3 ≤ 1/3 | true | none |
| 11.5, L: `exists_isGaussianGeometry` | each field; no block; zero family | action 8.5, scale 8.1(e), power from 8.4 with pow_c(x) = zero iff Σ_j x_j = zero; both sums zero | true | none |
| L: `IsSeedModel`, `IsGaussianGeometry`, `IsRepresentedModel`, `IsPowerInvariantModel` | against AAC26 structures | same hypotheses field by field: ϱ : ℝ≥0, ξ ≠ 0, labels on the blocks, add without a positivity hypothesis in the geometry and with one in the seed | agree with the README and the source | none |
| L: restated definitions | the 40 named in the Conventions, against five companion files at the current heads | 38 identical bodies; `upperBlockMatrix`, `columnScaled` in none | agrees for 38 | C01 |

## Dependency check

    depcheck: 39 roadmaps, 130 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. The roadmap stands last in the merge order, directly after EntropyProfilesAndGaussianModels; every supplier it names is earlier or on main.

## Verified sound

- Declarations read: 85 of 85 in `Suggested.lean` (9 theorems, each a headline of the README; 76 definitions, structures and one instance, each used by a headline). No `sorry` in a definition, no `set_option`, no `lemma`, no `#check`, no process words; imports are individual Mathlib modules and one Tau Ceti module. The four headlines of the README (representation, rigidity in three parts, the weighted central limit theorem, the four steps of the existence chain) are all stated; none is forced through a stand-in. No declaration is padding.
- Targets read: 42 of 42, with routes, Checks and needs lines; every needs line compared with its route (one section missing: C02; one Check-only citation: N02).
- Checks tested: 71 Check items read and evaluated against the statements of their sections (values in the table above); all hold at this head.
- Sibling and main citations checked: 80 needs-line citations (table), every cited section opened at the current head; the prose citations listed under the table.
- Locators verified: 22 of the 61 cited files of AAC26 opened this round through the sources service at the commit the manifest records (GM/GaussianGeometry, GM/BinaryGaussianModel; SRI/RepresentsColumnFunctional, RepresentedGaussianModel, IdealBound, SubEqApp, CoordLeWithZero, IoiIicInterIoi, TendstoFstNormal, DirectSumSubmodules2, InfiniteExistsNotMemFinset, NonemptyMixedAlphabetSeedOfBinary, NonemptyPowerInvariantGaussianModel; CLM/CastGtNeSec, PowerInvariantGaussianModel, MassRep, MoveMulCarry, ExistsUltrafilterFilter, NonemptyRepresentedGaussianModelOfSeed; TFR/Shift, ShiftPreorder, SubEqApp). They cover the definitions of 2.1, 3.1, 5.1, 6.1, 6.3, 9.1, 11.3, 11.4 and the statements of 1.1–1.3, 3.2–3.4, 4.2 (input lemma), 4.3, 5.2–5.5, 6.2, 6.5, 7.1, 7.2, 8.1–8.5, 9.4, 9.5, 11.1, 11.3–11.5. Each is where the README says, with the hypotheses the README attributes to the source (ℝ × ℝ and linear growth in 1.2; GF in 7.2 and Layer 8; a field K in Layer 5; nonempty I, I′ in 9.4; the mixed alphabet in 4.3).
- Ownership: seed models, representing pairs, Gaussian geometries, the entropy distance, the weighted law and Layer 6 are stated by no roadmap on main, no open roadmap pull request and no board package; the base and both lattice siblings name this roadmap, or the planned second part of RealisationOfMatrixRankFunctionals, as their place. No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap's file (the namespaces differ).
- Policy: the change is the package folder and its reports; the one planned supplier statement is recorded as a section of this roadmap (6.4), its natural supplier being neither on main nor a roadmap this package may add to; no gap wording anywhere.

## Not verifiable

- The remaining 39 cited files of AAC26 were not opened this round (round 1 opened others; two, SRI/SetoidComap.lean and CLM/MemInjInjectiveUnpairData.lean, are recorded in the manifest as readable only as repository pages). The locators of 2.2, of the statement of 4.2, and of 11.2 rest on the README.
- The three outlined routes (the input lemma of 4.2; steps 3 and 5 of 7.2; the lower bound in 9.4) and the outlined supplier routes they rest on (base 7.3(a), 7.4, 9.7; LatticeSystemsWithRealScalingAndPlaces 10.1) were checked for consistency of statements and hypotheses only.
- That 7.2 and Layer 8 hold under the weaker hypotheses (CA, pair, scale, unit; CA and pair) is the roadmap's reading of the source's proofs; I checked the uses in SRI/SubEqApp.lean and SRI/CoordLeWithZero.lean (unit at line 168, pair through the bound at lines 62–64) but not everything those files import.
- The existence of a binary seed model: nothing cited constructs one, so the existence chain is conditional and the joint consistency of the seed axioms was not tested.
- No Lean was run in this pass. The signatures were read in the file and compared with the README binder by binder.

## Questions for the author

- none

## Copyright, licences and scope

Source independence: 24 passages compared with 1 source (the definitions of 2.1, 3.1, 5.1, 6.1, 6.3, 9.1, 11.3, 11.4; the statements of 1.2, 3.2, 3.4, 4.2, 4.3, 6.5, 7.2, 8.1, 8.2, 8.3, 8.4, 8.5, 9.4, 9.5, 11.1, 11.5), none shared in prose (the files are Lean code with no prose); largest share AAC26, 100 of 100 locators; contents compared with AAC26, which has no table of contents: independent (eleven layers against six folders; Layer 5 follows the order of GM/GaussianGeometry.lean, forced by 5.1 → 5.2, 5.3 → 5.4, 5.5).

Research link: none found. The headline targets are stated only in the Lean development AAC26 (Alpöge, readable edition Sutherland, 2026), which the README's References call machine-written and unrefereed; Layer 1 is a corollary of the Lindeberg–Feller theorem; the consumers the README names are planned roadmaps that exist nowhere. Rests on the README and the source files read.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: mathematics (probability, lattices of submodules). Seed models, Gaussian geometries, representing pairs, power invariance and all four headline targets have one source, AAC26, a GitHub repository of machine-written Lean (2026), a formalisation repository and no refereed venue; no refereed source found in the README, its suppliers or the files read (no search beyond them). Only Lindeberg–Feller and Fano are textbook inputs. No cited author matches the pull request's author. Nearest formalised rung: Tau Ceti's Lindeberg–Feller theorem and label entropy.

## Source issues

- none

## For the human reviewers

- Scope: all 100 locators cite AAC26, an unrefereed machine-written Lean repository (`sources.toml`; README References, line 1300); no refereed text states seed models, Gaussian geometries or the representation theorem.
- Scope: 7.2 and Layer 8 are stated under weaker hypotheses than the source's statements (README lines 719, 758, 798); the weakening is the roadmap's reading of the source's proofs.
- Scope: the existence chain (4.3, 9.5, 11.4, 11.5) assumes a binary seed model that nothing cited constructs (README line 1210); its planned owner, GaussianModelsFromPlanarPricesPartII, exists nowhere.
- Scope: Layer 6 is assigned to RealisationOfMatrixRankFunctionalsPartII, and six consumers are named (README lines 524, 1181–1189); none is on main, an open pull request or a board package.
- Licence: AAC26 is Apache-2.0 with a NOTICE (`sources.toml`). `weightedLaw` has the body of the source's definition (CLM/CastGtNeSec.lean line 24), and the structures of `Suggested.lean` list the source's fields in the source's order under other names (GM/GaussianGeometry.lean lines 27–46).
- Not tested: 39 of the 61 cited files of AAC26 this round; two are readable only as repository pages (SRI/SetoidComap.lean, CLM/MemInjInjectiveUnpairData.lean).
- Supplier status: the base roadmap EntropyProfilesAndGaussianModels is an open roadmap pull request, not on main; its text was read at head 578e744.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "331fc36a710b5ce13c68b36b6b2cc3af3a2a744f", "job": "RT-EntropyProfilesAndGaussianModelsPartII~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
