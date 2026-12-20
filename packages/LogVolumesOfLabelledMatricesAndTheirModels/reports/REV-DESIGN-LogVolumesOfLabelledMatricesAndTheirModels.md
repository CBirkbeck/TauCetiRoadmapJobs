<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39952#issuecomment-7878101633 -->
Review (claude) of 7ee2430

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: number theory and probability (log volumes of matrices, counting probability on product spaces). The headlines 6.2(c), 8.1 and 8.3 and the central notions (convex log volume, family at all primes) are carried only by LSABC26, a GitHub repository (2026, unrefereed, 13 files read at its commit). It is a rewriting of the Alpöge release, not that repository, so decision 1 is not applied. 5.4 is classical; 2.6 is the design's own. No refereed source is cited.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 16 passages compared with 1 source (the 15 sampled sections and the Summary, the definitions of 6.1 and 6.4 and the route of 7.2, against the docstrings of 13 files of LSABC26); none copied; the longest common runs are 8 and 9 words, symbols included, in two sentences of the Summary (N01); largest share LSABC26, 30 of 30 source citations; contents compared with LSABC26's folders and its stated reading order: independent (the source's file Profile/Copies.lean is split over 1.3, 2.5, 3.3, 3.4 and 3.5; 2.6 has no counterpart; Layer 5 gathers four folders; the orders 1 → 2, 1.3 → 3 → 4 → 6 → 8 and 5, 6 → 7 are forced by the needs of 2.1, 3.3, 4.1, 6.1, 8.1 and 7.1).

**Research link:** the source presents convex log volumes and their families at the primes as the Gaussian-model step of its Lean proofs of abc-type theorems (Sernau, with Alpöge et al., 2026); 5.4 is the classical product-formula inequality for algebraic integers. The README states no published result that uses the headlines; this rests on the source's docstrings.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests on an unrefereed Lean repository that is not one of the two developments the maintainers' decision names. The design is accepted: I recomputed the statements, routes and Checks of all thirty sections, read the fifteen sampled sections against the source files, and opened every supplier citation and library name, and found no false, vacuous or unowned statement. There are four small corrections and three format notes, none blocking. The scope question is for the maintainers and does not change the verdict.

Source independence: 16 passages compared with 1 source (the 15 sampled sections and the Summary, the definitions of 6.1 and 6.4 and the route of 7.2, against the docstrings of 13 files of LSABC26); none copied; the longest common runs are 8 and 9 words, symbols included, in two sentences of the Summary (N01); largest share LSABC26, 30 of 30 source citations; contents compared with LSABC26's folders and its stated reading order: independent (the source's file Profile/Copies.lean is split over 1.3, 2.5, 3.3, 3.4 and 3.5; 2.6 has no counterpart; Layer 5 gathers four folders; the orders 1 → 2, 1.3 → 3 → 4 → 6 → 8 and 5, 6 → 7 are forced by the needs of 2.1, 3.3, 4.1, 6.1, 8.1 and 7.1).

Research link: the source presents convex log volumes and their families at the primes as the Gaussian-model step of its Lean proofs of abc-type theorems (Sernau, with Alpöge et al., 2026); 5.4 is the classical product-formula inequality for algebraic integers. The README states no published result that uses the headlines; this rests on the source's docstrings.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: number theory and probability (log volumes of matrices, counting probability on product spaces). The headlines 6.2(c), 8.1 and 8.3 and the central notions (convex log volume, family at all primes) are carried only by LSABC26, a GitHub repository (2026, unrefereed, 13 files read at its commit). It is a rewriting of the Alpöge release, not that repository, so decision 1 is not applied. 5.4 is classical; 2.6 is the design's own. No refereed source is cited.

## C01 — Layers 3–4 are not independent of Layers 1–2: sections 3.3 and 3.5 need 1.3

The guide to the build says that "Layers 1–2, Layer 5 and Layers 3–4 are independent of each other" (How to read the build, line 23). A reader who schedules from that sentence would start Layer 3 without Layer 1 and stop at 3.3: the rotation is defined with the splitting τ_0, τ_1 and the halves h_a of 1.3, the route of 3.3(d) uses the renaming k of 1.3(c), and 3.5(b) uses the relabelling renaming g_D of 1.3(d). The needs lines say so themselves: "*Needs:* §§1.3, 3.1 and 3.2" in 3.3 and "*Needs:* §§1.3, 3.1 and 3.3" in 3.5.

The smallest change: "Layer 5 is independent of Layers 1–4. Layers 3–4 need of Layers 1–2 only 1.3, from 3.3 on; Layer 6 needs Layer 4, …".

## C02 — The sharp form of 7.2 through powers of a is the source's, not this roadmap's

The source line of 7.2 (line 716) ends "The sharp form, through powers of a, is this roadmap's." The description of the structure it cites already makes that step: after the bound log(house(a) + 1) it says that powers of a remove the 1 (LSABC26, New/Model/Gaussian/ProductFormula/Defs.lean, the docstring of LocalLogVolumeFamily; LSABC26 line 136 of that file's text), and the source also states the sharp inequality for a nonzero algebraic integer of house at most exp(h) in ProductFormula/LocalFunctional.lean. A reader is told that a step is new when it is the source's.

The smallest change: replace the sentence by "Local coefficients in any 𝓞_K-algebras are this roadmap's", or drop it.

## C03 — The complete lattice of partitions is not in the Mathlib file the contracts name

Under "From Mathlib" (line 838) the contracts give "`Data/Setoid/Basic.lean`: `Setoid` with its complete lattice". At the pin that file has no such instance; `Setoid.completeLattice` is declared in `Order/Setoid/Basic.lean`. In the same list `Function.End` stands after `Algebra/Group/Submonoid/Basic.lean` with no file of its own; it is declared in `Algebra/Group/End.lean`. An implementer who opens the named files finds neither.

The smallest change: name `Order/Setoid/Basic.lean` for the lattice, and `Algebra/Group/End.lean` for `Function.End`.

## C04 — The lattice system and the steps of labels are given to a roadmap that is so far only planned

Under "Outside this roadmap" (line 826) the lattice system of a convex log volume and the steps of labels "belong to LogVolumesOfLabelledMatricesAndTheirModelsPartII". That roadmap is neither on main nor an open roadmap nor a design on the board; the list of consumers above it rightly calls it "(planned)". The scope sentence reads as if an owner existed.

The smallest change: "are outside this roadmap and planned for LogVolumesOfLabelledMatricesAndTheirModelsPartII", as the next bullet already says for the existence of families.

## N01 — Two sentences of the Summary run close to the source's docstrings

"that is the sum of the shifts on identity matrices, invariant under the symmetries of coefficient paths and convex in the labels" (line 3) shares "the sum of the shifts on identity matrices" and two further phrases with the docstring of ConvexLogVolume (LSABC26, LogVolume/Basic.lean), and "The pairs (c, φ) of a real number and a symmetry act on" (line 10) shares nine words, symbols included, with the docstring of labelAction (LogVolume/Realization.lean). Both are short statements of definitions; a rewording ("takes the value Σβ_i at every identity matrix, …") would remove the echo.

## N02 — A shorter route for the second inequality of 5.4

Mathlib `NumberField.norm_norm_le_norm_mul_house_pow` (`NumberTheory/NumberField/House.lean`) bounds the norm by one conjugate times house^(d−1); with `NumberField.norm_embedding_le_house` it gives abs(N(z)) ≤ house(z)^d directly. The route through infinite places is also correct; this is an offer.

## N03 — "Everything from 3.3 on" uses a splitting, except Layer 5

In the Generality bullet (line 38), Layer 5 uses no alphabet at all. "Sections 2.5, 3.3–3.5 and Layers 4, 6, 7 and 8" would be exact.

## Verified sound

**Principles.** No route-specific shortcut: the filed two-copy splitting of one alphabet is generalised to every coordinate alphabet with a splitting, local coefficients to any 𝓞_K-algebras, and nothing is restricted to good cases. No re-planning: sample space, renamings, paths, copies and norms are imported from EntropyProfilesAndGaussianModels, log-volume functions and their realisation from DimensionModulesAndDefinableSubspacesPartII. No algorithm, no gap, no "must provide", no machine path, no pull-request number in the three files. No Lean file exists at the design stage, so nothing was elaborated and the padding probe and the headline-in-Lean check do not apply yet; the Conventions name the headlines the Lean file is to state (2.6, 5.4, 6.2(c), 8.3, with 2.3(b), 2.4(b), 3.3(c)).

**Sources, the seeded sample.** All 15 sampled sections were read against the files of LSABC26 at commit 6b1a33c, fetched from the repository owner's pages. Every declaration named in the source lines of these sections exists in the named file, with the hypotheses the README states:

- 1.1: Lib/Probability/Balanced.lean, all 15 names; the definition is the README's (a bijection a ↦ (f a, r a) onto β × γ); exists_perm and of_comp stand under "finite nonempty", as 1.1(d), (e) say.
- 1.2: Lib/Probability/SampleSpace.lean, mem_localPerms has exactly the two hypotheses of 1.2(d). The source's sites are ℕ+ × ℕ with ZMod q, so one-letter coordinates occur there, as the Conventions say.
- 2.1, 2.3, 2.6: Lib/Probability/Independent.lean; Uniform and Independent are the README's definitions; exists_smul_eq_and, shear, splitAt, exists_fixing_factorsThrough, exists_smul_smul_eq, add_comp_and_independent, independent_pair, independent_of_notMem match 2.1(c), (d) and 2.3(a)–(e). The file uses no measure, as 2.6 says.
- 2.5, 3.3, 3.5: Profile/Copies.lean (read from its repository page; the raw file was refused as not a document); exists_restrictCopy_inv_apply, UnitPair, exists_mul_sqrt_eq, rotation_smul_iff, copy_smul_iff, rotate_ofCoeffs, exists_smul_rotate, exists_smul_copy, exists_smul_copy_eq_copy_rev, exists_smul_rotate_rotate match.
- 4.1, 4.2: Profile/Frame.lean (Label, the two actions, frame, exists_frame, frame_smul, frame_zero, exists_map_rotate_frame) and LogVolume/Basic.lean (the preorder on profiles is equality).
- 5.3, 5.4: Lib/NumberField/Prime/Weight.lean (normalizedLogNorm, divisor, exists_divisor_eq, the two product-formula statements), Lib/Valuation/Discrete/Dedekind.lean (four names), House/MeanLogNorm.lean, ProductFormula/LocalFunctional.lean.
- 6.3: LogVolume/Basic.lean, pairLogVolume and HasOrderGE are the README's pair value and order (row (1 1) with labels p, (zero, r); row (a 1) with (zero, 0), (zero, −e)).
- 8.2, 8.3: LogVolume/Realization.lean (convexOn_val_mapSup for one g and four points, as the README says; apply_smul, labelAction, labelAction_lattice, action) and RankModule/LogVolume.lean (exists_action).
- Also read, outside the sample: ConvexLogVolume and GaussianLogVolume (the laws (C1)–(C3), (H), (U), (N) with the constants 12, 1, −5, e^(−5)), LocalLogVolumeFamily ((O), (B), coefficients 𝓞 of the algebraic closure), Lib/Convex/Bounded.lean (6.2(a), (b)).

**Adversarial pass.** Values computed by hand, or with an own exact-arithmetic script where marked (s).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(c), (e) | {0,1,2,3} → {0,1} with fibres 3, 1; ℤ/6 → ℤ/3; empty domain; f = id on 4 points, h with fibres 3, 1 | sizes (3, 1); (2, 2, 2); γ empty and f not onto; h∘f fibres (3, 1) | criterion holds both ways; "nonempty" needed in (b) | none |
| 1.2 convention and (d) | 3-cycle g, X = indicator of 0; flip of all binary coordinates | g·X = indicator of 1 = g(0), X∘g = indicator of 2; moves every coordinate | left action; finite I needed | none |
| 1.3(a), (d) | one coordinate of size 3 among size-2 ones; mixed alphabet, e = τ_1, D = {(0, 1)} | τ_0 = τ_1 on it; σ(0,1) = (0,3), g_D⁻¹ω = ω∘σ, g_D·ω(0,1) = ω(0,3) | no splitting; (d) holds, agrees with r_σ⁻¹(ω) = ω∘σ of the supplier's §2.4(a) | none |
| 2.1(c) | ω(0) against ω(0)·ω(1) on Ω_({0,1}); f′∘g = f of the supplier's §2.3 | fibres (2, 2) against (3, 1); E_2∘g = E_1 gives g·E_1 = E_1∘g⁻¹ = E_2 | direction right | none |
| 2.2(c) last clause | alphabet with all sizes 6, α of 2 elements | parity of one coordinate is uniform, 2 is no product of sizes, g·(·)\|_J has 6^#J classes | false without "alphabet product"; the clause stands under it | none |
| 2.3(b), (c) | one coordinate of size 2; E = ω(0), Y = ω(1) | pair takes 2 of 4 values; E + Y uniform, pair with ω(1) a bijection | fresh coordinates needed; (c) holds | none |
| 2.4(a), (b) | ℤ/4, T = ω(0), U = 2ω(1) and U = 2ω(0); Λ = 2ℤ/4, Λ′ = 0; route of (b): ψ injective and onto | values {0,1,2,3}; {0, 3}; #υ = 1; z + λ ≡ y mod Λ′, r unchanged | hold | none |
| 2.5 | binary, X = ω(0) | X∘h_0 = ω(0), X∘h_1 = ω(1) | holds | none |
| 2.6(a), (b) | ω(0) changed at one point; size 8, h = 1_({4..7}), h′ = 1 off {0, 4} (s) | law uniform, not finitely dependent; cells 1, 3, 1, 3 = n_a·m_b/8, blocks 8, 24, 8, 24 | hold; finite dependence needed | none |
| 3.1(a)–(e) | ξ = 1_n; ξ = 1_m − 1_n; c = 0; two negative coordinates | ⊥, π_({n}), ⊤; ⊥, π^({n}), π_({m}), ⊤; meet formula gives zero; π^({m}) ⊔ π^({m′}) = π^({m,m′}) | filtration axioms (vi), (vii) hold by the supplier's §1.3(a), (c) | none |
| 3.2 | coin; (3/2)·1_m − 2·1_n, sizes 2, 3 (s) | log 2; 5.95403 = (9/4) log 2 + 4 log 3 | holds for negative coefficients | none |
| 3.3(b), (c) | c = (1, 0) at t ≤ 0 and t > 0; c = (1, 1); coin | join with ⊥ and meet with ⊤ give C_(τ_0)x; var doubles; (c_0² + c_1²) log 2 | zero weight gives a copy; unit pairs needed | none |
| 3.3(d) | rot_c(g·x) against k·rot_c(x) at level t | both: g⁻¹h_a(ω) ~ g⁻¹h_a(ω′) in (c_a·x)_t | holds with k of 1.3(c) | none |
| 3.5(a)–(d) | levels at t ≤ 0 of C_e C_(e′); exchange n ↦ n + 1 − 2(n mod 2); quarters τ_aτ_b(N) | agree off e(e′(N)); e∘τ_a = τ_(1−a); e∘τ_aτ_b = τ_bτ_a a size-preserving permutation | hold; "finitely many" needed in (b) | none |
| 4.1 | (1) from ((x,0)) to ((x,1)) and back; 0·(x, β) | allowed, not allowed; (zero, 0) | direction as in RealisationOfMatrixRankFunctionals §1.1 | none |
| 4.2 | flip at n; ω(0) against majority of three bits (s) | fixes x_(1_n); agreement 3/4, not 1/2 or 1 | frame not unique; no common frame | none |
| 4.3(b) | three vectors, Σβ = 1.5 (s) | slope 1.5000629 at t = 10⁻⁵ | holds | none |
| 5.3 | ord_2(12), ord_2(3/4), ord_(1+i)(2), ord(0) | 2, −2, 2, 0 by Mathlib's `WithZero.log` 0 = 0 | holds | none |
| 5.4 | 12 with {2, 3}; 1 + i; 1 + √2; 2/3; z = 0 (s) | 0 gap; (log 2)/2 thrice; 0 = 0 < 0.8814; log 2 − log(2/3) = 1.0986 > 0; 0 ≤ 0 ≤ 0 | equality, strictness, integrality as stated | none |
| 6.1(a), (b), Checks | zero ring with labels (zero, 1), (zero, 0); Δ_ℓ under (V1) with unimodular l and label-increasing θ, ℓ ∈ {none, 2, 3} (s) | 1 ≤ 0; 0 failures in 1872 cases | no convex log volume over the zero ring; J₀ and Δ_ℓ are log-volume functions | none |
| 6.2(b), (c) | F = max(b, 0), w = γ = 1; J₀, Δ_2, Δ_3 on surjective matrices (s); zero 1 × 1 matrix | F(0) = 0 ≠ 1; 0 failures in 2338; raise by 0 | both signs of t and surjectivity needed | none |
| 6.3(a), (b) | θ = unit columns, (1 1), (a 1), diag(b, 1), (u⁻¹, 0)ᵀ; Δ_ℓ, ℓ = 2, 3, abs(a) ≤ 40, half-integers −3 ≤ e ≤ 5 (s) | each θ label-increasing in the direction (V1) asks; 0 mismatches in 2754; Δ_2((1 1), 0, −1) = 0 ≠ −1 | hold | none |
| 6.4 | J₀; (ℓ 1) with shifts 0, −1 and 0, −2 (s) | max(1,0) − max(1,−5) = 0 < e^(−5); −1 and −1 | J₀ fails (N); Δ_ℓ not homogeneous | none |
| 7.1 Check, 7.2 | J₀, Δ_2, Δ_3, Δ_5 on integer surjective matrices (s); a = 12 | 0 failures of (B) in 1667; log 13 against log 12, log(12ⁿ + 1)/n − log 12 = 0.080, 8·10⁻⁷ at n = 1, 5 | (O), (B) consistent; limit gives the sharp bound | C02 |
| 8.1–8.3 | J₀: d(U(x, β), U(zero, β)); hypothesis of the supplier's §13.5 with d(c, φ) = ±c | 2β − 2β = 0; β + c against β − c | hold; sign of d fixed | none |

Definitions determine their objects: the wrong variants are excluded by Checks that I recomputed (X∘g against X∘g⁻¹ in the Conventions; onto against balanced in 1.1; c = (1, 1) in 3.3; the reversed label order in 4.1; d = −c in 8.3; the constant per row against (C1) in 6.1). Layer 7 defines families without exhibiting one; the README says so and quantifies no headline over them, and 7.2's conclusion is 5.4.

**Supplier citations.** EntropyProfilesAndGaussianModels and RealisationOfMatrixRankFunctionals were read at the heads of their open roadmaps; DimensionModulesAndDefinableSubspaces and DimensionModulesAndDefinableSubspacesPartII as accepted designs on the board, where the merge order places them at positions 10 and 11, before this roadmap.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | Ω_I, restriction splits over disjoint sets |
| 1.2 | EntropyProfilesAndGaussianModels §2.1 | yes | yes | definition of a renaming on I; transport |
| 1.2 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (a) subgroups, (b) permutations of Ω_I |
| 1.3 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | sample space |
| 1.3 | EntropyProfilesAndGaussianModels §2.1 | yes | yes | renamings |
| 1.3 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | 𝒢 |
| 1.3 | EntropyProfilesAndGaussianModels §2.4 | yes | yes | (a) r_σ⁻¹(ω) = ω∘σ; (b) extension off I ∪ ι(I) |
| 2.1 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | Ω_I finite, nonempty |
| 2.1 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (b) |
| 2.1 | EntropyProfilesAndGaussianModels §2.3 | yes | yes | equal fibre counts give f′∘g = f, g a renaming on I |
| 2.2 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | bijection Ω_(I∪I′) → Ω_I × Ω_(I′) |
| 2.3 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | same |
| 2.6 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | #Ω_I, restriction |
| 3.1 | EntropyProfilesAndGaussianModels §1.2 | yes | yes | π_I, π^I, supports |
| 3.1 | EntropyProfilesAndGaussianModels §1.3 | yes | yes | (a), (c) |
| 3.1 | EntropyProfilesAndGaussianModels §2.1 | yes | yes | action; g·ker f = ker(f∘g⁻¹) |
| 3.1 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (d) |
| 3.1 | EntropyProfilesAndGaussianModels §4.1 | yes | yes | conditions (i)–(vii) |
| 3.1 | EntropyProfilesAndGaussianModels §4.2 | yes | yes | F(Y), N_I(Y), D_ξ, sum, zero |
| 3.1 | EntropyProfilesAndGaussianModels §4.5 | yes | yes | g·D_ξ x = D_ξ(g·x), g·zero = zero, g·F(Y) = F(g·Y) |
| 3.2 | EntropyProfilesAndGaussianModels §5.2 | yes | yes | q = 1 and q = −1 |
| 3.2 | EntropyProfilesAndGaussianModels §5.4 | yes | yes | the norm |
| 3.2 | EntropyProfilesAndGaussianModels §5.5 | yes | yes | dilation, disjoint sums, invariance under 𝒢 |
| 3.3 | EntropyProfilesAndGaussianModels §4.2 | yes | yes | sum |
| 3.3 | EntropyProfilesAndGaussianModels §4.5 | yes | yes | laws |
| 3.3 | EntropyProfilesAndGaussianModels §4.7 | yes | yes | C_ι, T_W with weights > 0, (a) |
| 3.5 | EntropyProfilesAndGaussianModels §2.4 | yes | yes | (a), (b) |
| 3.5 | EntropyProfilesAndGaussianModels §4.3 | yes | yes | one finite set for finitely many filtrations |
| 3.5 | EntropyProfilesAndGaussianModels §4.5 | yes | yes | transport commutes with sums, dilations |
| 3.5 | EntropyProfilesAndGaussianModels §4.7 | yes | yes | (a), whose route builds r from ι and I alone |
| 4.1 | RealisationOfMatrixRankFunctionals §1.1 | yes | yes | t_ki ≠ 0 implies a_i ≤ b_k |
| 6.1 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (V1)–(V3), (c) |
| 6.2 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (b) |
| 6.3 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (V1), (e) |
| 6.3 | RealisationOfMatrixRankFunctionals §1.1 | yes | yes | |
| 7.2 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (V1), (e) |
| 7.2 | RealisationOfMatrixRankFunctionals §1.1 | yes | yes | |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII §10.2 | yes | yes | strict, complete in every arity |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII §13.3 | yes | yes | asks for nonempty labels; Lab is nonempty |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII §13.4 | yes | yes | (a)–(d) |
| 8.1 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | (a): A ⊔ A′ = A + A′ |
| 8.1 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | boxes |
| 8.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (c) |
| 8.3 | DimensionModulesAndDefinableSubspacesPartII §13.5 | yes | yes | hypothesis vol(v, g·a) = vol(v, a) + #κ·d(g), met by 6.2(c) and (C2) |
| 8.3 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | exact maps and their monoid |

The citations in Checks and in the scope were opened too: EntropyProfilesAndGaussianModels §§2.2, 3.1, 4.4, 5.1, 8.1; DimensionModulesAndDefinableSubspacesPartII §13.5, Checks; ArithmeticTensorPrices §2.1 on main (its inequality times −log 2 is the first inequality of 5.4: for 1 + i in ℚ(i), −log 2·(−1/2) = (log 2)/2); InformationTheoreticCryptography §1.3, RandomMatrices §§0.1 and 0.3 and the completed Exchangeability exist with the content described.

**Library names.** Every Mathlib name of the contracts list and the 2 Tau Ceti names were opened at the pins; all exist under the namespaces written (`NumberField.HeightOneSpectrum.one_lt_absNorm` and `NumberField.HeightOneSpectrum.embedding_mul_absNorm` in `NumberTheory/NumberField/Completion/FinitePlace.lean`; `WithZero.log` with `log 0 = 0`; `MeasureTheory.Measure.infinitePi_map_restrict`; `Matrix.det_fromBlocks_zero₂₁`; `TauCeti.house_eq_numberField_house`, `TauCeti.house_map`). Two file pointers are imprecise (C03).

**Duplication audit.** Searched the open roadmaps and main for balanced maps, convex log volumes, Hadamard sizes, row masses, coefficient paths, log-volume functions and pair values: none of this roadmap's objects is stated elsewhere. "Pair value" in GaussianModelsFromPlanarPricesPartII is the value exp(‖ξ − ζ‖²/2) of a Euclidean Gaussian functional, another object. The pinned Tau Ceti has none of the objects (searched for balanced maps, the bijection onto β × γ, Hadamard sizes). 5.4 is a variant of ArithmeticTensorPrices §2.1 on other carriers (orders at height-one primes and the house); the scope says so in one clause.

Overlap check: read EntropyProfilesAndGaussianModels, EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII, ArithmeticTensorPrices; sample space, renamings, paths, copies, norm: owner EntropyProfilesAndGaussianModels, cited here; product formula in log₂ form: owner ArithmeticTensorPrices, 5.4 a stated variant; nothing else shared.

**Supplier-order audit.** The dependency check printed:

    candidate: LogVolumesOfLabelledMatricesAndTheirModels is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModels (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 178 edges, 0 problem(s)

No UPWARD or CYCLE line. DimensionModulesAndDefinableSubspacesPartII is not in the merge order of the branch this design was written on; on the board's main branch its design is accepted and it stands at position 11, right after DimensionModulesAndDefinableSubspaces. The edge is therefore downward; the merge-order paragraph of the port should name it. The needs lines write every supplier with its full name and a sign, hold prerequisites only, and have no cycle among sections (1.1 → 1.2 → 1.3; 2.1 → … → 2.6; 3.1 → … → 3.5; 4, 6, 8 in order; 5 → 7).

The section check printed 45 lines of one kind and its total, for example:

    UNRESOLVED: TauCetiRoadmap/LogVolumesOfLabelledMatricesAndTheirModels/README.md:298: EntropyProfilesAndGaussianModels §2.2: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/LogVolumesOfLabelledMatricesAndTheirModels/README.md:414: RealisationOfMatrixRankFunctionals §1.1: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/LogVolumesOfLabelledMatricesAndTheirModels/README.md:581: DimensionModulesAndDefinableSubspacesPartII §13.1: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/LogVolumesOfLabelledMatricesAndTheirModels/README.md:740: DimensionModulesAndDefinableSubspaces §3.1: no roadmap has that name
    sections: 45 finding(s) against af7c3fd2b964

The 45 lines are the 45 citations of the table above. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

**Completeness.** Every section has its hypotheses, a source line or the statement that it is the roadmap's own, and a needs line; every layer ends with Examples and Dependencies. The Checks of all thirty sections were evaluated; each is true, and each can fail for a named wrong variant.

Downstream use: the definition of a family of log volumes at all primes (7.1; taken from the consumers' list and the plan), 9 clauses: number field and primes → Mathlib; coefficients 𝓞_K̄ → Mathlib `NumberField.RingOfIntegers` of `AlgebraicClosure`; log-volume function → DimensionModulesAndDefinableSubspacesPartII §13.1; labels and their order → 4.1; symmetries → 3.4; convexity in the labels → 4.2; homogeneity and tail bounds → 6.4 with 4.3; orders → 6.3; weights and row masses → 5.3, 5.1.

Downstream use: the realisation val(v(∏U(p_i)) + ∏U(q_j)) = f([v | 1], (p, q)) with the action of ℝ × S (8.1(b), 8.3; headline of the Summary), 6 clauses: convex log volume → 6.1; completion Ĉ_f → DimensionModulesAndDefinableSubspacesPartII §§13.3, 10.2; U(p) → §13.4 there; sums, products, val → DimensionModulesAndDefinableSubspaces §§3.1, 3.2; exact maps → §7.3 there; the shift law → 6.2(c).

Downstream use: counting independence is independence under the product law (2.6(b); named for PrimePowerFiltrationSystems), 5 clauses: Ω → EntropyProfilesAndGaussianModels §1.1; μ → Mathlib `MeasureTheory.Measure.infinitePi` of `ProbabilityTheory.uniformOn`; counting independence → 2.2; `ProbabilityTheory.IndepFun` with discrete σ-algebras → Mathlib and the statement; infinite size classes → Conventions.

## Not verifiable

- The companion Lean file: none exists at the design stage, so elaboration, the one-tactic probe and the comparison of signatures with the README were not made. The elaboration command is not available in this lane.
- The files of LSABC26 cited outside the sample and not opened: Profile/Basic.lean (3.1, 3.2), House/Bounds.lean, House/RowNorm.lean, AsymptoticSpectrum/Tensor/Mass.lean and Adelic/Lattices/BuiltFrom.lean (5.1, 5.2). Their statements were checked mathematically, not against the text.
- Whether the release of Alpöge et al. itself carries convex log volumes and their families: not searched.

Automatic checks set aside as false positives: the 45 unresolved lines of the section check. The check reads the content repository's main, where none of the four suppliers is yet; each cited section was opened at the supplier's head and is in the table above. The two cross-roadmap citations reported as found nowhere (DimensionModulesAndDefinableSubspacesPartII §13.1 and DimensionModulesAndDefinableSubspaces §3.1) are designs on the board, both accepted.

## Source issues

- none

## For the human reviewers

- **Scope.** Every headline but 5.4 and 2.6 cites only LSABC26, the repository lsernau/abc-lean (unrefereed, machine-written by its own description). Decision 1 names the Alpöge release, of which this is a rewriting: does it extend to it?
- **Scope.** Marked as the design's own, with no source: 1.1(c), 1.3(a), 2.6, 3.1(b), (d), the norm identities of 3.2 and 3.4(b), 3.5(a), 5.1(c), 6.1(a), (b), the laws of 6.3, 7.1(a), (b), uniqueness in 8.3. Their routes were checked in full.
- **Scope.** The source's authors and owner (Sernau; Alpöge et al.; Claude) do not match the operator who wrote the design; no statement rests on the design author's own manuscripts.
- **Licence.** LSABC26 states Apache-2.0 (NOTICE: Anthropic, PBC); `sources.toml` classes it as an author's page. The design takes statements and examples, no code; two Summary sentences are close to docstrings (N01).
- **Not tested.** Five files of LSABC26 cited by 3.1, 3.2, 5.1 and 5.2 were not opened; wording and locators there were not compared.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7ee2430bb22755534c703ad22cece675c391ade9", "job": "REV-DESIGN-LogVolumesOfLabelledMatricesAndTheirModels", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
