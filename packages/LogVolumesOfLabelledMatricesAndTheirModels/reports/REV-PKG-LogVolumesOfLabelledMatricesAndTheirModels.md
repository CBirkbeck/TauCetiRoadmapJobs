<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40784#issuecomment-7901663993 -->
Review (claude) of cbebd24

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Headlines 3 and 4 (raising, realisation of convex log volumes) and the central notions are carried only by LSABC26, an unrefereed GitHub Lean repository (lsernau/abc-lean, 2026; files read); headline 1's comparison is the roadmap's own; headline 2 is the classical product formula (Mathlib). Maintainers' decision 1 not applied: the files of the Alpöge–Anonymous–Claude release that I read contain none of these notions by name. Field: number theory and probability.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 22 passages compared with 1 source, none shared; largest share LSABC26, 30 of 30 source lines; contents compared with the folder layout of LSABC26: independent.

**Research link:** Layers 1–4 and 6–8 are the "Gaussian model" step of LSABC26 (Sernau with Claude, 2026, proof credited to Alpöge et al.), a machine-written Lean development of abc and related statements; Layer 5 is the classical product formula. This rests on the source files read; the README names no refereed paper.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check of 2.2 counts the fibres of the pair (ω(0), ω(0)) on Ω_({0}) as 2, 0, 0 and 2, but Ω_({0}) has two points and the fibres there have 1, 0, 0 and 1 elements.

   A reader who recomputes the Check of 2.2 (line 189) gets other numbers than the text and cannot tell whether the definition of a uniform pair or the Check is at fault; a Check is the place where the definition is tested, so it has to be right as printed. On the binary alphabet Ω_({0}) = Fin 2, and a ↦ (a, a) has the fibres {0}, ∅, ∅, {1} over (0, 0), (0, 1), (1, 0), (1, 1). The numbers 2, 0, 0, 2 are those of the same pair read on Ω_({0,1}), the set of the sentence before. The conclusion of the Check (the pair is not uniform, hence the two members are not independent, by 2.2(a)) is true either way.

   The smallest change: write "fibres with 1, 0, 0 and 1 elements on Ω_({0})", or keep the numbers and write "on Ω_({0,1})". Either version was checked against 2.1(a) (a uniform variable is onto) and 2.2(a).

**Summary.** Possibly out of scope: the central notions and two of the four headlines rest only on an unrefereed Lean repository, and one headline is the roadmap's own. The mathematics of all 30 sections was recomputed and holds, `Suggested.lean` elaborates with `sorry` as its only warning, and all 30 source lines resolve; the one finding is a Check of 2.2 that states a false count of fibres. Changes are needed for that Check alone; there are also three small corrections and five format notes, none blocking.

## C01 — The definitions of the two DimensionModules roadmaps are said to be "restated with identical bodies", but neither roadmap has a companion Lean file yet.

The Conventions (Formal statements, line 42), the supplier contracts (lines 926 and 935) and eight docstrings of `packages/LogVolumesOfLabelledMatricesAndTheirModels/Suggested.lean` ("Restated with its body", and for `CalculusData.IsExactMap` "from DimensionModulesAndDefinableSubspacesPartII") describe `CalculusData`, `CalculusData.IsSubmoduleCalculus`, `CalculusData.objDist`, `CalculusData.IsComplete`, `CalculusData.IsStrict`, `CalculusData.IsBox`, `CalculusData.IsExactMap` and `LogVolumeFunction` as copies of declarations of DimensionModulesAndDefinableSubspaces and its Part II. Both roadmaps are accepted designs on the board, with a README and no Lean file, and no roadmap on main or in an open pull request declares any of these names; so a reader who looks for the originals finds nothing. I compared the eight bodies with the prose of the designs (§§1.1, 1.2, 2.1, 3.2(b), 7.3 and 13.1) and they agree, clause by clause.

Say what is true now: these eight are written out from the definitions of those sections, to be replaced by the suppliers' declarations when they exist. For EntropyProfilesAndGaussianModels and RealisationOfMatrixRankFunctionals the sentence is right: the eight restated declarations and `IsLabelIncreasing` are token for token those of the two companion files at their open heads.

## C02 — "No declaration name of the companion Lean file is one of its declaration names" has two exceptions.

The sentence in Conventions (Sources, line 39) lets a reader assume that the names can be searched without collisions. `symmetries` (here `Alphabet.Splitting.symmetries`) is also a declaration name of the source, for another object, in its file New/Foundations/Place/Basic.lean, and the field `vol` of `LogVolumeFunction` is the field name of the source's structure in New/Foundations/RankModule/LogVolume.lean. Name the two exceptions in that sentence, as the supplier EntropyProfilesAndGaussianModels does for its own.

## C03 — The second inequality of 5.4 is one step from a lemma the pinned Tau Ceti has, which the README does not cite.

The supplier contract "From Tau Ceti" lists the house lemmas only. The pinned Tau Ceti has `NumberField.abs_norm_le_pow` in `TauCeti/NumberTheory/NumberField/RingOfIntegers/Norm.lean`: if every complex embedding has `‖σ x‖ ≤ C`, then `|N(x)| ≤ C ^ finrank ℚ K`. With C = house(z) (Mathlib `NumberField.norm_embedding_le_house`) and the monotonicity of log this is log abs(N(z))/d ≤ log house(z). The two routes of 5.4 through Mathlib are correct; cite this lemma in the route and in the contract, so that an implementer does not prove it again.

## N01 — The needs lines and Dependencies paragraphs cite the sections of other roadmaps as "EntropyProfilesAndGaussianModels 1.1", without the section sign.

The house form is `EntropyProfilesAndGaussianModels §1.1`, or `§§1.1, 2.1 and 2.2` for a list. Each id here carries the roadmap's name, and the dependency check reads the edges correctly, so nothing is lost; it is form only.

## N02 — In 3.2, "For every real ξ and every g ∈ 𝒢" should read "for every finitely supported ξ": ξ is a family of coefficients, not a number.

## N03 — In the contract "From Mathlib", `Finsupp` is declared in `Data/Finsupp/Defs.lean` (`Finsupp.mapDomain` is in `Data/Finsupp/Basic.lean`), and `Setoid` is core Lean (`Setoid.ker`, `Setoid.comap` and the lattice are in `Order/Setoid/Basic.lean`).

## N04 — Several Checks are the source's own examples, and the source lines do not say so.

The first Check of 1.1 (three points to two, ℤ/6 → ℤ/3), the Check "A negative coefficient" of 3.1 and both Checks of 4.2 are the examples in the descriptions of the source's balanced maps, profiles and frames (Lib/Probability/Balanced.lean, New/Model/Gaussian/Profile/Basic.lean and Frame.lean), rewritten in this roadmap's notation. The source lines are careful about what is "this roadmap's"; a clause "the examples of the Checks are the source's" would complete them, as 6.3 and 7.2 already do.

## N05 — The module docstring calls 2.3(b), 2.4(b) and 3.3(c) headline theorems, while the Summary names four headlines, none of them these.

Would either name them in the Summary, or call them "further statements" in the docstring and in Conventions (Formal statements)? None closes by one tactic, so they are not padding.

## Verified sound

**Elaboration.** `lake env lean` on `packages/LogVolumesOfLabelledMatricesAndTheirModels/Suggested.lean` from the content repository: nine warnings "declaration uses `sorry`" (lines 316, 326, 342, 350, 360, 412, 481, 520, 533), no error, no other warning. No `set_option`, no `lemma`, no sorried data, 555 lines, nine Mathlib module imports, no Tau Ceti import.

**Padding probe, all nine theorems.** Each `sorry` replaced by `first | rfl | (simp; done) | infer_instance | (exact?) | sorry` on a copy of the file: all nine still use `sorry`. None restates a definition, mirrors a Check or treats a boundary case.

**Signatures.** The 48 elaborated types were compared with the README statements: no declaration lost a binder; `Alphabet.productLaw` finds the probability instance of `ProbabilityTheory.uniformOn Set.univ` through the `NeZero` instance of the file; in `Alphabet.isCountingUniform_iff` the clause `Finite α` is implied by the other two (for infinite α Mathlib's `uniformOn Set.univ` is the zero measure) and is harmless.

**Headline theorems (Summary) against the Lean file.**

- Counting and measure, 2.6(a) and (b): `Alphabet.isCountingUniform_iff`, `Alphabet.IsCountingIndependent.indepFun`, `Alphabet.isCountingIndependent_iff_indepFun`. Stated.
- Product inequality, 5.4: `sum_primeWeight_mul_primeOrder_le`, both inequalities and the equality. Stated.
- Raising, 6.2(c): `ConvexLogVolumeFunction.vol_addShift`. Stated.
- Realisation, 8.1 and 8.3: `ConvexLogVolumeFunction.exists_realisation`, existence of the calculus, of U, of the value formula and of the action with (a) and (b). The uniqueness of the action is named in the docstring as not statable: it speaks of the images of labelled formulas in the completion of the calculus of formulas, which neither pinned library nor any roadmap file has. The reason holds: the only carriers are the designs' prose (DimensionModulesAndDefinableSubspacesPartII §§10.2, 13.3 and 13.4), and a completion is not a simple definition.

**Backticked names.** All 48 names the README attributes to this roadmap are declared in the Lean file, and every declaration of the Lean file is named in the README.

**Library names at the pins.** Every Mathlib declaration that the contract places in a file was opened in that file at the pin (two file names in N03). `TauCeti.house_eq_numberField_house` and `TauCeti.house_map` are in `TauCeti/NumberTheory/Height/House.lean`.

**Sources: the seeded sample and the rest.** All 30 source lines were checked: every one of the 188 declarations and fields they name exists in the file named (LSABC26, commit 6b1a33c). For the fifteen sampled sections the statements were compared with the declarations:

- 1.1: `IsBalanced`, `of_fibre_equiv`, `card_preimage`, `exists_perm`, `of_comp`, `isBalanced_restrict`, `bijective_shear` (Balanced.lean lines 33–128); hypotheses "finite nonempty source" for (d), (e) as in the source.
- 1.2: `mem_localPerms` (SampleSpace.lean line 180) is the criterion (d); `smul_eq_self_of_disjoint`, `factorsThrough_smul`.
- 2.2, 2.3: Independent.lean lines 149–311; the source needs no hypothesis on the alphabet because its own has infinitely many sites of each size, and the README adds "infinite size classes" exactly where a fresh copy is used.
- 2.5: Copies.lean lines 1576–1608.
- 3.1, 3.2: Profile/Basic.lean lines 76–254 (`siteVariance`, `ofCoeffs_iff_of_subset`, `iInf_dilate`, `smul_block_one`).
- 3.4: Copies.lean lines 1750–1848; the source also notes that the monoid is not a group.
- 4.3: Frame.lean lines 115–125.
- 6.1–6.4: LogVolume/Basic.lean lines 73–160 (`pairLogVolume`, `HasOrderGE`, the fields `one`, `invariant`, `convexOn`, `raise`, `homogeneous` for c > 0, the upper bound, the lower bound at variance 12 with e^(−5)); Lib/Convex/Bounded.lean line 61 is 6.2(b).
- 7.1, 7.2: ProductFormula/Defs.lean lines 141–157 (Δ over the integers of the algebraic closure, `hasOrderGE` for e ∈ ℕ, the interval [0, Σ_j log mass(v_j)] for matrices surjective over 𝓞_K); the route of 7.2 expands the example in that structure's description, as the source line says.

Nothing was unreadable.

**Adversarial table.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(c), (b) | α = ∅ → β; {0,1,2,3} → {0,1} with fibres {0,1,2}, {3}; ℤ/6 → ℤ/3 | ∅ → β: balanced with γ = ∅, onto only for β = ∅; fibres 3, 1: not balanced; fibres 2, 2, 2 and 6 = 3·2 | holds | none |
| 1.2(d), Checks | flip at 0 on the binary alphabet; flip of every coordinate; cycle 0→1→2→0 on one coordinate of size 3 | g·ω(0) = 1 − ω(0), g·ω(1) = ω(1); the full flip moves every coordinate; g·1_{0} = 1_{1}, 1_{0}∘g = 1_{2} | holds | none |
| 1.3(a), (d) | one coordinate of size 3 with infinitely many of size 2; τ_a(m, l) = (m, 2l + a) | τ_0, τ_1 both fix the size-3 coordinate, images not disjoint; (0, 3) = τ_1(0, 1), (1, 4) = τ_0(1, 2); g_D⁻¹ω = ω∘σ gives g_D·X = X∘(ω ↦ ω∘e) | holds | none |
| 2.2(a), Checks | (ω(0), ω(0) + ω(1)); (ω(0), ω(0)); 3-element α on the binary alphabet | first pair a bijection of (ℤ/2)²; second pair: fibres 1, 0, 0, 1 on Ω_({0}) and 2, 0, 0, 2 on Ω_({0,1}); 3 ∤ 2^n | statement holds; the Check's count is wrong | R01 |
| 2.3(b), (c) | one coordinate of size 2; E = ω(0), Y = ω(1), κ = id; Z constant | g·ω(0) ∈ {ω(0), 1 − ω(0)}, each pair with ω(0) takes 2 of 4 values; E + Y uniform and independent of ω(1); g = 1 | holds | none |
| 2.4(a), (b) | A = ℤ/4, H = {0, 2}: T = ω(0), U = 2ω(1) and U = 2ω(0); Λ = H, Λ′ = 0 | T + U takes 0, 1, 2, 3 once each on Ω_({0,1}); 3ω(0) takes 0, 3 only; υ has one element | holds | none |
| 2.5(a) | τ_a(n) = 2n + a, X = ω(0), a = 1, D = {0} | X∘h_1 = ω(1) = g_D·X with σ the swap of 0 and 1 | holds | none |
| 2.6(a), (b) | E = ω(0) changed at the all-zero outcome; one coordinate of size 8, h = 1_{4..7}, h′ = 1 off {0, 4}; α infinite | law uniform, E not a function of finitely many coordinates; n = (4, 4), m = (2, 6), cells 1, 3, 1, 3 = n_a·m_b/8 and 8, 24, 8, 24 after the fresh copy; `uniformOn Set.univ` = 0 for infinite α | holds | none |
| 3.1(a)–(e) | ξ = 1_n; ξ = 1_m − 1_n; c = 0; block(1, I) | ⊥, π_({n}), ⊤ with jumps at 0, 1; ⊥, π^({n}), π_({m}), ⊤ with jumps at −1, 0, 1; meet over all s is ⊥ for t ≤ 0, empty meet ⊤ for t > 0, so 0·x = zero; levels ⊥, π_I, ⊤ fixed by g with g·(·)|_I = (·)|_I | holds | none |
| 3.2 | ξ = 1_n at size 2; ξ = (3/2)·1_m − 2·1_n, sizes 2, 3; ξ = 1_m + 1_n | log 2; (9/4)·log 2 + 4·log 3 ≈ 5.954; log 6; var = 0 forces ξ = 0 as log s(n) ≥ log 2 | holds | none |
| 3.3(b), (c) | x_(1_n) rotated; c = (1, 0); c = (1, 1) | coefficients c_0, c_1 at τ_0(n), τ_1(n), var = (c_0² + c_1²)·log 2; copy_0 at t ≤ 0 also asks equal 1-st halves; var doubles | holds | none |
| 3.4(a)–(c) | rot_c(zero); copy_0∘copy_1 against copy_1∘copy_0 on x_(1_n); x_(1_m) with m = τ_1(n) | zero; x at τ_0(τ_1(n)) against τ_1(τ_0(n)), different coordinates; not a copy_0(y), whose levels at t > 0 ignore the 1-st half | holds | none |
| 4.2, Checks | flip at n on F(π_({n})); ω(0) against the majority of three bits | same label from g and 1; agreement 6/8 = 3/4, neither 1, 0 nor 1/2 | holds | none |
| 4.3(b) | (1_n, 0.7), (ξ, −1.2) with var ξ ≈ 5.954, (0, 2), t = 10⁻⁵ | slope ≈ 1.5 + 10⁻⁵·6.29 = 1.50006; limit 1.5; L(1_n, β) = e^β·√2 | holds | none |
| 5.4 | ℚ, z = 12, P = {2, 3}; ℚ(i), z = 1 + i; ℚ(√2), z = 1 + √2; z = 2/3, P = {2}; z = 0 | 2·log 2 + log 3 = log 12 = log house; (log 2)/2 three times; 0 = 0 < log(1 + √2); log 2 > log(2/3); every term 0 | holds | none |
| 6.1(a), (b), Checks | zero ring; Δ_ℓ at (ℓ); J₀ and Δ_ℓ against (V1)–(V3), (C1)–(C3) | (V1) at v = l = θ = (1) gives 1 ≤ 0; β − 1 ≠ β; Cauchy–Binet with det l = ±1, block minors multiply, maxima of affine functions of the shifts | holds | none |
| 6.2(b), (c) | F = max(b, 0), w = 1, γ = 1; zero 1 × 1 matrix for J₀; ρ empty | F(−1 + 1) = 0 ≠ F(−1) + 1 = 1 with the bound failing at t = −1; J₀((0)) = 0 for every β; both sides equal | holds | none |
| 6.3(a), (b) | J₀; Δ_ℓ with a ≠ 0; a unit u; Δ_2 at (1 1), shifts 0, −1 | pair = max(β, r); max(−ord_ℓ a, −e), equal to −e iff ord_ℓ a ≥ e; value ≥ 0 > −e for e > 0; 0 ≠ −1 | holds | none |
| 6.4 | J₀; Δ_ℓ at (ℓ 1) with shifts 0, −1 and 0, −2; ξ = 0 | (H), (U) hold, (N): 0 < e^(−5) fails; −1 and −1, not −2; max(β, 0) ≤ e^β | holds | none |
| 7.1(a), (b), Check | K = ℚ, J₀ over ℚ with Δ_ℓ over ℤ, v surjective over ℤ; P = {𝔭}; a zero row | 0 ≤ J₀ − Δ_ℓ ≤ ord_ℓ(det v_I), Σ_ℓ log ℓ·ord_ℓ ≤ log abs(det v_I) ≤ Σ_j log mass(v_j); Δ_𝔭 ≤ J as w_𝔭 > 0; excluded by surjectivity | holds | none |
| 7.2 | a = 12, P = {2, 3}; each step of the route | J((a 1), p) = 0 from θ = (a⁻¹, 0)ᵀ and θ = (a 1) with −R ≤ 0; loss ≥ ord_𝔭(a); first step log 13, limit of log(12ⁿ + 1)/n is log 12, attained | holds | none |
| 8.1, 8.3 | J₀; Δ_ℓ; sign of d; (c, φ)(c′, φ′) | d(U(x, β), U(zero, β)) = 2β − 2β = 0; max(−ord_ℓ a, −e); d = −c fails at v = (1); (φφ′(x), β + c + c′) on both sides | holds | none |

The remaining sections (2.1, 3.5, 4.1, 5.1–5.3, 8.2) were recomputed in the same way, with every Check evaluated; all hold.

**Supplier citations.** EntropyProfilesAndGaussianModels and RealisationOfMatrixRankFunctionals were read at the heads of their open pull requests, DimensionModulesAndDefinableSubspaces and its Part II in their accepted designs on the board (see Not verifiable), ArithmeticTensorPrices on main. "EPGM" is EntropyProfilesAndGaussianModels, "DMDS" DimensionModulesAndDefinableSubspaces, "RMRF" RealisationOfMatrixRankFunctionals.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | EPGM §1.1 | yes | yes | Ω_I, restriction, splitting over disjoint sets |
| 1.2 | EPGM §2.1 | yes | yes | renaming on I, transport |
| 1.2 | EPGM §2.2 | yes | yes | (a), (b): larger sets, induced permutation of Ω_I |
| 1.3 | EPGM §1.1 | yes | yes | |
| 1.3 | EPGM §2.1 | yes | yes | |
| 1.3 | EPGM §2.2 | yes | yes | |
| 1.3 | EPGM §2.4 | yes | yes | (a) r_σ, (b) extension of a size-preserving injection |
| 2.1 | EPGM §1.1 | yes | yes | |
| 2.1 | EPGM §2.2 | yes | yes | |
| 2.1 | EPGM §2.3 | yes | yes | equal fibre counts, kernels supported on I |
| 2.2 | EPGM §1.1 | yes | yes | |
| 2.3 | EPGM §1.1 | yes | yes | |
| 2.6 | EPGM §1.1 | yes | yes | |
| 3.1 | EPGM §1.2 | yes | yes | π_I, π^I, supports |
| 3.1 | EPGM §1.3 | yes | yes | (a), (c) |
| 3.1 | EPGM §2.1 | yes | yes | g·ker(f) = ker(f∘g⁻¹) |
| 3.1 | EPGM §2.2 | yes | yes | (d) |
| 3.1 | EPGM §4.1 | yes | yes | conditions (i)–(vii) |
| 3.1 | EPGM §4.2 | yes | yes | F(Y), N_I(Y), D_ξ, sums |
| 3.1 | EPGM §4.5 | yes | yes | D_ξ D_ξ′ = D_ξξ′, transport commutes |
| 3.2 | EPGM §5.2 | yes | yes | quantiles 1 and −1 |
| 3.2 | EPGM §5.4 | yes | yes | the norm |
| 3.2 | EPGM §5.5 | yes | yes | disjoint sums, ‖D_ξ x‖ = ξ‖x‖, invariance |
| 3.3 | EPGM §4.2 | yes | yes | |
| 3.3 | EPGM §4.5 | yes | yes | |
| 3.3 | EPGM §4.7 | yes | yes | C_ι, T_W with positive weights |
| 3.4 | EPGM §4.5 | yes | yes | |
| 3.4 | EPGM §4.7 | yes | yes | |
| 3.5 | EPGM §2.4 | yes | yes | |
| 3.5 | EPGM §4.3 | yes | yes | finitely many filtrations on one finite set |
| 3.5 | EPGM §4.5 | yes | yes | |
| 3.5 | EPGM §4.7 | yes | yes | (a) |
| 4.1 | RMRF §1.1 | yes | yes | label-increasing matrices |
| 6.1 | DMDS PartII §13.1 | yes | yes | (V1)–(V3), (c) |
| 6.2 | DMDS PartII §13.1 | yes | yes | (b), (d) |
| 6.3 | DMDS PartII §13.1 | yes | yes | (e) |
| 6.3 | RMRF §1.1 | yes | yes | |
| 7.2 | DMDS PartII §13.1 | yes | yes | (V1), (e) |
| 7.2 | RMRF §1.1 | yes | yes | |
| 8.1 | DMDS PartII §10.2 | yes | yes | strict, complete in every arity |
| 8.1 | DMDS PartII §13.3 | yes | yes | needs T nonempty; Lab is |
| 8.1 | DMDS PartII §13.4 | yes | yes | (a)–(d), every matrix v |
| 8.1 | DMDS §3.1 | yes | yes | (a) |
| 8.1 | DMDS §3.2 | yes | yes | boxes, (b) |
| 8.1 | DMDS §4.1 | yes | yes | (c) |
| 8.3 | DMDS PartII §13.5 | yes | yes | no condition relating action and order; hypothesis holds by 6.2(c) and (C2) |
| 8.3 | DMDS §7.3 | yes | yes | |

In Checks and prose: EPGM §§3.1, 4.4, 5.1, 8.1 and Layer 8, DMDS PartII §13.5 (Checks) and DMDS §8.2 exist and say what is quoted; ArithmeticTensorPrices §2.1 states the inequality for a nonzero algebraic integer over finite sets of finite places with log₂ and the weights n_v, and multiplied by −log 2 it is the first inequality of 5.4 (checked on 1 + i in ℚ(i): −1/2 against (log 2)/2). InformationTheoreticCryptography §1.3, RandomMatrices §§0.1 and 0.3 and the completed Exchangeability exist on main.

**Supplier order.** Output of the dependency check: `depcheck: 55 roadmaps, 191 edges, 0 problem(s)`. Output of the section check: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Every section has a needs line; I compared each with its route and its layer's Dependencies paragraph and found no missing or forward item. All suppliers are earlier in the merge order; no gap and no supplier addition (`additions.json` is empty).

**Duplication audit.** By object, in the pinned libraries, on main and at the open heads: no other roadmap or library file has balanced maps in this sense, uniform or independent variables by counting, coefficient paths, splittings of an alphabet, convex log volumes, row masses or Hadamard sizes. The product formula in the place normalisation is ArithmeticTensorPrices §2.1, cited as an equivalent form; 5.4 is kept as the ideal-theoretic form with the house bound and the equality clause. One library lemma to cite is in C03.

Overlap check: read EntropyProfilesAndGaussianModels, EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII, RealisationOfMatrixRankFunctionals and EffectiveCountsOfNumberFieldsAndClassGroupTorsion; alphabets, renamings, paths, copies and the norm: EntropyProfilesAndGaussianModels (cited, not restated); label-increasing matrices: RealisationOfMatrixRankFunctionals (cited); nothing else shared.

Downstream use: realisation of a convex log volume with the action of ℝ × S (what LogVolumesOfLabelledMatricesAndTheirModelsPartII takes from §§8.1 and 8.3), 8 clauses: convex log volume → 6.1; labels and their order → 4.1; symmetries → 3.4; strict calculus complete in every arity → DimensionModulesAndDefinableSubspaces §2.1 and PartII §10.2; U(p) → PartII §13.4; value formula for every v → PartII §13.4(d); the action → PartII §13.5 with its hypothesis from 6.2(c) and (C2); exact maps → DimensionModulesAndDefinableSubspaces §7.3. In Lean: `ConvexLogVolumeFunction.exists_realisation`.

Downstream use: counting and measure (what PrimePowerFiltrationSystems takes from Layer 2 and 2.6), 5 clauses: uniform → 2.1; independent → 2.2; product law → Mathlib `MeasureTheory.Measure.infinitePi` of `ProbabilityTheory.uniformOn`; independence under it → Mathlib `ProbabilityTheory.IndepFun`; infinite size classes → Conventions. In Lean: the three theorems of 2.6.

Downstream use: the product inequality from a family, 7.2, 6 clauses: family → 7.1; homogeneous convex log volume with tail bounds → 6.4; orders of scalars → 6.3; weights and orders → 5.3; row masses → 5.1; house → Mathlib `NumberField.house`. Not in Lean, as the Conventions say: the conclusion is 5.4, stated without a family.

**Copyright and arrangement.** Longest run of words shared with any file of the source: 10, in a statement the mathematics fixes ("is independent of Y, then E is independent of Y"); no sentence, list or proof plan follows the source's wording. The layers do not map onto the source's files: Copies.lean is spread over 1.3, 2.5 and 3.3–3.5, LogVolume/Basic.lean over 4.1 and 6.1–6.4, and Layer 5 gathers six files of its number-field library; the order of the layers is the one the needs lines force (variables, paths, labels, log volumes, families, realisation).

Source independence: 22 passages compared with 1 source, none shared; largest share LSABC26, 30 of 30 source lines; contents compared with the folder layout of LSABC26: independent.

Research link: Layers 1–4 and 6–8 are the "Gaussian model" step of LSABC26 (Sernau with Claude, 2026, proof credited to Alpöge et al.), a machine-written Lean development of abc and related statements; Layer 5 is the classical product formula. This rests on the source files read; the README names no refereed paper.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Headlines 3 and 4 (raising, realisation of convex log volumes) and the central notions are carried only by LSABC26, an unrefereed GitHub Lean repository (lsernau/abc-lean, 2026; files read); headline 1's comparison is the roadmap's own; headline 2 is the classical product formula (Mathlib). Maintainers' decision 1 not applied: the files of the Alpöge–Anonymous–Claude release that I read contain none of these notions by name. Field: number theory and probability.

## Not verifiable

- DimensionModulesAndDefinableSubspaces and DimensionModulesAndDefinableSubspacesPartII are neither on main nor in an open pull request: they are accepted designs on the board, earlier in the merge order. Every citation of them was checked against `packages/DimensionModulesAndDefinableSubspaces/design/README.md` and `packages/DimensionModulesAndDefinableSubspacesPartII/design/README.md`; their package stage may still change section contents.
- Automatic checks set aside as false positives: the citation lookup reports DimensionModulesAndDefinableSubspaces §8.2 and DimensionModulesAndDefinableSubspacesPartII §13.3 as found nowhere (both exist in the designs above), and 27 Lean names as occurring nowhere in the pinned libraries (all are declared in this package's `Suggested.lean`).

## Source issues

- none

## For the human reviewers

- **Scope.** Sole source LSABC26 is a GitHub repository (lsernau/abc-lean, commit 6b1a33c, 2026), machine-written and unrefereed by its own manifest entry; convex log volumes and counting independence appear in no refereed text I could name.
- **Scope, personal mathematics.** The package's author is not named to me; the source's authors are Luke Sernau and, by credit, Levent Alpöge et al. No match could be established or excluded.
- **Licence.** LSABC26 carries an Apache-2.0 LICENSE and a NOTICE; `sources.toml` records it as `author-page`. `LogVolumeFunction` and `IsEquifibred` in `Suggested.lean` have the same formulas as the source's structures in New/Foundations/RankModule/LogVolume.lean and Lib/Probability/Balanced.lean, under other names.
- **Suppliers.** Layers 6–8 rest on two roadmaps that exist only as accepted board designs (DimensionModulesAndDefinableSubspaces and its Part II); their texts were not yet reviewed as packages.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "cbebd2493c01a4bb5eb5281c2ad35ccb495a801d", "job": "REV-PKG-LogVolumesOfLabelledMatricesAndTheirModels", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
