# Review of EntropyProfilesAndGaussianModels (pull request #7099 at 2b25862)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 84 lines changed since 578e744 found no false, unsupported or unowned statement. The new complete route of 9.7 (secants of the integrated column rank in the shift of one block of identity columns) was recomputed step by step and agrees with the source; the filtration hypothesis now written into the pair axiom (8.4) and the chain law (10.1) is the one the Lean definition already had; the new Checks and the Layer 7 example were recomputed. There are no small corrections and two format notes, neither blocking. The two questions left for a human are unchanged.

## N01 — The route of 4.3 for the empty set still invokes (iv) and monotonicity, which it does not use

In the route of 4.3 (line 373), "(vii) gives x_t = π_∅ ⊓ π^∅ = ⊥ for t ≤ 0, by (iv) and monotonicity": (vii) alone gives it, since x_t ⊔ π_∅ = ⊤ = π_∅ and π^∅ = ⊥. The clause could be dropped.

## N02 — In the route of 9.7 the letter m is card(ρ), while m(·) is the first moment everywhere else in Layer 9

The route of 9.7 (line 1114) sets "m = card(ρ)" two paragraphs after 9.6 uses m(F(x)) for the first moment. Another letter (say k), or a line under "Overloaded letters" in the Conventions, would remove the clash.

## Previous findings

The previous report (of 578e744) had no finding; its two remarks are accounted for.

- C01 — repaired: "the existence of a binary model from a planar price, a statement outside this roadmap that GaussianModelsFromPlanarPrices and its Part II are planned to state" (Scope and ownership, line 1271).
- N01 — not repaired: "(vii) gives x_t = π_∅ ⊓ π^∅ = ⊥ for t ≤ 0, by (iv) and monotonicity" (4.3, line 373); written again as N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.7 Check, 5.5 Check (witness without injectivity) | binary, x = F(π_{0}), ι₀ = ι₁ = id, w = 1/√2 | T_W x = D_(1/√2) x; ‖x‖² = log 2 (5.4 Check); ‖D_(1/√2) x‖² = (log 2)/2 ≠ log 2 | holds | none |
| Layer 7 Examples (full class of Kⁿ) | n = 1, 2, 3; ι = κ = 1, S = T = ℓ; n = 1, general S, T | ℓ ⊠ ℓ = ℓ ∩ ℓ = ℓ: 1/n against 1/n² (1/2, 1/4; 1/3, 1/9); n = 1: dim(S ⊗ T) = dim S·dim T, rank = dim | holds | none |
| 8.4 (pair) and its Check | x′ = x, ϑ = −1, 0, 2 | d = 0, ϑ + G(0, ϑ) = ϑ + max(−ϑ, 0) = max(ϑ, 0): 0, 0, 2; 9.3 with const_0 twice: max(0, ϑ) | holds | none |
| 8.7 Check | x′ = x, each x_i a filtration on I_i | x_i on a common chain with itself (5.4 route); J(T(x_i, x_i, 0)) = 0 + G(0, 0) = 0; bound reads 0 ≤ 0 | holds | none |
| 9.7 encoding | column (a, ℓ): shift −ℓ; column W: const_0, shift 1 | level b: z(a)_(b+ℓ), at b = 0 the step z(a)_ℓ; const_0 at b − 1 is W iff b ≤ 1 | holds | none |
| 9.7 identity block | m identity columns, const_0, shift h; s < t | D_b = W^ρ for b ≤ h, span of v for b > h; integrand differs by m − r(b) exactly on (s, t] | holds | none |
| 9.7 secants and limits | r decreasing; δ > 0 | avg of m − r on (0, δ] ≥ m − r(0) ≥ avg on (−δ, 0]; limsup r_i(0) ≤ r(−δ), liminf ≥ r(δ); rd(z_b, z_b′) = μ[b, b′) | holds | none |
| 9.7 Check (constant columns) | v = (1 1), const_0 twice, shifts 0, h | icr = max(0, h): slope 0 for h < 0, 1 for h > 0; μ_(const_0) = δ_0 | holds | none |
| 10.1 chain law (README against Lean) | hypotheses of `Alphabet.IsGaussianOnChains` | Lean: Q x, Q x′, filtration on I twice, common chain; README now the same five | agree | none |
| 10.3 remark and new Check | Q = {constant path ⊤}, F ≡ const_1 | ⊤ fails (iv), so no I; chain law vacuous; m(const_1) = 1 ≠ 0 at mass 1 | holds | none |

The rows of the previous review for untouched statements stand as in that review, of 578e744.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1 | ContinuousRankLatticesAndFiltrations §1.3, §7.1, §7.2, §8.1 | yes, open head | yes | 7.2(b), 8.1(d) reread |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.3, §3.1, §3.3, §7.1, §7.2 | yes | yes | 1.3(d) directed distributivity reread |
| 7.1 | ContinuousRankLatticesAndFiltrations §9.1, §9.2, §9.4, §10.2, §12.5, §13.3 | yes | yes | rectangle product of 9.2 reread |
| 7.2 | ContinuousRankLatticesAndFiltrations §9.2, §10.2 | yes | yes | |
| 7.3 | ContinuousRankLatticesAndFiltrations §1.3, §2.2, §§4.1–4.3, §5.1, §7.1, §7.2 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.3, §12.4 | yes | yes | 12.4(a) reread |
| 9.1 | RealisationOfMatrixRankFunctionals §1.3; ContinuousRankLatticesAndFiltrations §3.1, §10.2, §10.3 | yes, open heads | yes | |
| 9.2 | ContinuousRankLatticesAndFiltrations §1.2, §1.3, §3.1, §3.4, §4.3, §10.2, §10.3, §12.4; RealisationOfMatrixRankFunctionals §1.3 | yes | yes | |
| 9.3 | ContinuousRankLatticesAndFiltrations §4.3, §5.2, §7.2 | yes | yes | 5.2 reread |
| 9.4 | ContinuousRankLatticesAndFiltrations §1.2, §1.3, §3.3, §5.2, §7.1, §7.2, §8.1 | yes | yes | |
| 9.5 | ContinuousRankLatticesAndFiltrations §3.3, §3.4, §7.1, §7.2, §8.1, §10.2, §10.3 | yes | yes | |
| 9.6 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 9.7 | RealisationOfMatrixRankFunctionals §1.3 | yes | yes | monotone in U |
| 9.7 | ContinuousRankLatticesAndFiltrations §1.2, §4.2, §10.2 | yes | yes | 1.2(c): rd of comparable elements, joint Lipschitz; 4.2: μ_x[a, ∞) = val(x_a); 10.2: images do not increase rd, rank W^ι = card(ι)·mass |
| 10.2 | ContinuousRankLatticesAndFiltrations §4.1, §4.2, §5.1; ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes, open heads | yes | |
| 10.3 | ContinuousRankLatticesAndFiltrations §4.3, §5.1, §5.3, §10.2; ContinuousRankLatticesAndFiltrationsPartII §4.1, §7.2 | yes | yes | |
| 10.3 | GaussianTailsAndOrthantProbabilities §2.4 | yes, main | yes | Sheppard's quadrant formula; Check only |
| 10.4 | ContinuousRankLatticesAndFiltrations §4.1 | yes | yes | |

- Source locators checked against the text: the three files newly cited for 9.7, read at commit 91ea0fd. AAC26, SRI/IntegralCongrAeOfForallEq.lean line 102 has the statement with the no-atom hypothesis and the encoding (shift 1 for W, minus the level otherwise, line 111); SRI/FromColsIntervalIntegrableConst.lean lines 17 and 81 have the secant argument and the integral identity of the appended identity columns; SRI/StepGt.lean line 64 has continuity of step ranks at levels without atoms. The source works over a field; Layer 9 says that the ring form is this roadmap's. No seeded target other than these falls in a changed statement.
- Supplier sections reopened at their heads: 9 (ContinuousRankLatticesAndFiltrations 1.2, 1.3, 4.2, 5.2, 7.2, 8.1, 9.2, 10.2, 12.4), with RealisationOfMatrixRankFunctionals 1.3, Part II 4.1 and 7.2, and GaussianTailsAndOrthantProbabilities 2.4 on main.
- Cross-roadmap citations resolved: 18 rows above, 0 missing. The supplier contracts agree with the new Needs line of 9.7 (the Mathlib three-slope entry is gone and nothing else names it; column spans now list 9.7).
- Elaboration: `Suggested.lean`, unchanged since 578e744, elaborates with nine `sorry` warnings and nothing else.
- Dependency check: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`. The automatic checks all pass on this head. Nothing outside the pull request's two roadmap folders changes, and nothing outside this folder changed since 578e744.
- Pull request text: the title and description were read against this head; no sentence is contradicted and the change adds no section, target, supplier roadmap or declaration that they leave unstated.

Overlap check: read ContinuousRankLatticesAndFiltrations, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrationsPartII, EntropyAndSourceCoding; nothing shared (associativity on flat sets, Part II 4.4(a), and independence of generated families, base 13.3, are different statements, as the scope section says; the closed systems of LatticeSystemsWithRealScalingAndPlaces are another object than the closed classes of 7.1).

Source independence: changed passages only: 4 passages compared with 1 source (3 of its files), none shared in prose (the route of 9.7 is mathematical prose against Lean proof terms); largest share AAC26, all locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the targets are the Gaussian-model layer of the Alpöge–Anonymous–Claude Lean development (2026, project 11-abc-roth-subspace-class-groups, edition by Sutherland); the classical contacts are the quantile isometry of the 2-Wasserstein space and Sheppard's quadrant formula. Rests on the README's References and Checks and on the AAC26 files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics and importance-and-fit tests for AAC26, the only source (GitHub AndrewVSutherland/alpoge-anon-claude, unrefereed, read at commit 91ea0fd); field: mathematics (probability, lattices); personal mathematics: no cited author or owner is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Scope: several statements generalise AAC26 and are marked "this roadmap's" in the README: the Gram formula on every alphabet with negative times (5.6), 6.2(a), Layers 7, 9, 10 over a commutative ring, 7.3(b), 8.7, 10.4 on ℝⁿ. Decision 1 was applied to them as generalisations.
- Licence: several definition bodies of `Suggested.lean` (filtration fields, path sum, quantile, pairing, chain law, unit-column condition) agree with AAC26's PP/PartitionPathsAndColumnAxioms.lean under other names; AAC26 is Apache-2.0, and the README's Conventions (Sources) say so.
