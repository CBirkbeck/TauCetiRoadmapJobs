# Review of PadicComparisonForFunctorCohomology (pull request #3533 at 67bfd4d)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 212 changed lines since `c5393aa`. I checked every changed passage against the suppliers it cites, as they stand at this head or on main, and against the pinned Mathlib. That covers the identification in 6.1 of `B_S` with Mathlib's `BDeRhamPlus S p` modulo the square of `ker θ_T`, the new statements 8.1 (e) and 8.3 (d), the counterexample added to 7.6, the derived Nakayama paragraph in 3.2, the new definition of `LC(A)` in 5.1, the 4.3 (c) route through CohomologyOfFunctorsOnTestRings §5.2 (c), and the citations moved from CrystallineRepresentationsAndKisinModules Layer 7 to its §§1.4 (f), 1.5 (e), 3.1 (a) and 3.5 (c), (d), (f). Each is true as stated, and its supplier section says what is claimed. No layer, section or lettered statement of the README on main is lost. The verdict is accepted with no finding and no small correction, and one format note that does not block. Nothing is left for a human to decide.

## N01 — The identification in 6.1 does not say that [ShortProof] does not prove it

The family's labels (the ShortGRH index, "Origin and method of each statement") say that the method line and the [ShortProof] pointer of a section record how [ShortProof] proves its statements. The identification of `B_S` with `BDeRhamPlus S p` modulo the square of `ker θ_T`, new in 6.1 (README lines 795–803), comes with its own proof sketch. Neither the method line nor any declaration on the pointer line refers to it. A closing clause such as "[ShortProof] does not state this identification" would help, or a `*Proof route:*` label on its sketch, as the family uses for derived statements.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 6.1: `B_S ≅ BDeRhamPlus S p/(ker θ_T)²` | `S = O_C`; `n = 1`; `S = O_C × O_C` | `W(O♭)[1/p]/ξ²` and `B_dR⁺/ξ²` agree; at `n = 1` both are `T`; for the product, both sides are products. Lean: `BDeRhamPlus` is the `AdicCompletion` (`rfl`), and `I²•⊤ = ker eval₂` once `I` is finitely generated | holds |
| 6.1: binders of `BDeRhamPlus` | nonempty test; empty family | Pin needs `Fact p.Prime`, `¬IsUnit p` and `IsAdicComplete (p)`. A nonempty product of cells is complete with `p` a nonunit. The empty family gives the zero ring, which a test excludes | holds |
| 8.1 (e): `Hⁿ(Y_{Ω′}, 𝔽_p)` finite for every proper `Y` | `Spec R`; `ℙ¹`; nodal cubic (not charted) | `𝔽_p` in degree 0 only; `𝔽_p` in degrees 0 and 2; `H¹ = 𝔽_p`. Route: Cohom §8.2 (c), then Etale §F.3 (proper, separably closed, `p` invertible) | holds |
| 8.1 (e): finite generation and continuity | `Y = ℙ¹` | `V² = ℚ_p(−1)`, with `g` acting by `χ(g)^{−1}`, continuous. Cohom §3.4 (c) needs `Hⁿ(N, 𝔽_p)` finite, given by the row above. Etale §F.4.6 gives a continuous `G_L` action | holds |
| 8.3 (d): smooth `Y` gives `MaxAdmissible` | `Y = ℙ¹_ℤ`, `K = ℚ`; Tate curve | `t⊗e` is fixed and spans, since `t` is a unit of `B_max`, and `dim D_cris = 1`. The Tate curve is not smooth over `R`, so it is excluded | holds |
| 7.6: counterexample to the cycle form | `W = Y = Spec R ⊔ Spec R`, swap, `m = (1, −1)` | Both push-forwards are `[pt₁] + [pt₂]`. `u₁* − u₂* = [[1,−1],[−1,1]] ≠ 0` on `V⁰ = ℚ_p²`, and `β_i = 1` | holds |
| 3.2: derived Nakayama paraphrase | DerivedModuleAlgebra §1.3 on main; `ℤ[1/p]` | §1.3: for `I` f.g. and `M` complete, `M ⊗^L A/I = 0` implies `M = 0`, as paraphrased. `ℤ[1/p] ⊗^L 𝔽_p = 0`, and `ℤ[1/p]` is not complete | matches |
| Crystalline §3.1 (a): `MaxAdmissible ⇔` crystalline | `ℚ_p(−1)`; ramified quadratic `η` | At this head, §3.1 (a) is an "iff" with no finiteness or continuity hypothesis. For `ℚ_p(−1)` both sides hold; for `η` both fail (`D_cris(η) = 0`) | matches |
| 7.6 standard terms: Crystalline §3.5 (d), (f) | `D_A ≅ G_F` via `j` | (d): crystalline iff the invariants span `B_max ⊗ T`, for continuous `V`. (f): groups acting through `j` | matches |
| 8.3 (b) route: Crystalline §§1.4 (f), 1.5 (e), 3.5 (c), (f) | the map `ι : B_cris → B_max` | §1.5 (e): the supplied `ι` is injective. §1.4 (f): `φ` and Galois compatibility. §3.5 (c): `ι⊗1 : D_cris ≅ D_max` | matches |
| 4.3 (c) route via Cohom §5.2 (c) | `d = 0`, `a` a unit; `a = 0` | A unit `a` gives `Q = 0`, trivially good. `a = 0` gives the standing pair (point, point°). §5.2 (c) assumes the Layer 4 hypotheses | consistent |
| 5.1 (ii): `LC(A) = LC_{𝔽_p}(A)` (Cohom §1.3) | `ℂ_p × ℂ_p`; a field; `S = O_C` | `𝔽_p²` with pointwise ring structure; `𝔽_p`; `LC(ℂ_p) = 𝔽_p → O♭` by constants | matches |
| Headline (1), 5.2 | `Y = Spec R`, `M = 𝔪` | Left side `H⁰ = O♭⊗𝔽_p⊗𝔪 = 𝔪`; right side `H⁰ = 𝔪` (2.1 (c), `b = O♭`). Higher groups are `0` on both sides | holds |
| Headline (2), 5.5 | `(O_C, ℂ_p)`, `Y = Spec R` | Source `ℂ_p ⊗ V⁰ = ℂ_p`; target `ℂ_p ⊗ P(O♭) = ℂ_p` by 6.1 (d); the map is bijective | holds |
| Headline (3), 6.5 | `Y = Spec R`, `q = 0`, `h = 0, 1` | `h = 0`: `v = 1`, of weight 0. `h = 1`: `H⁰(Ω¹) = 0`, so 8.2 (b) gives `λ₁ = 0` | holds |
| Headline (4), 7.6 | `Y = Spec R`; `u₁ = u₂ = id`, `m = (1, −1)` | `1⊗1` is fixed and spans `V⁰ = ℚ_p`. The hypothesis `[x] − [x] = 0` holds and the conclusion `β₁ − β₂ = 0` holds | holds |
| Summary, Layer 8 intro, 5.3 paragraph | pointers to 8.1 (e), 8.3 (d) | Both exist, with the stated scope: proper and charted or not; smooth over `R` | consistent |

- Source locators checked against the text: Scholze2013 Theorems 1.1, 1.3, 5.1, 8.4, Corollary 1.8 and Lemmas 4.5, 5.5 (Scholze2013 lines 39, 83, 141, 1055, 1279, 1379, 2217). All are in untouched sections (5.2, 5.3, 5.5, 6.3, 6.5, 7.1), and none is in a changed passage.
- Library declarations opened at the pin: `BDeRhamPlus` and `fontaineThetaInvertP` (Mathlib/RingTheory/Perfectoid/BDeRham.lean), `AdicCompletion.pow_smul_top_eq_ker_eval` (Mathlib/RingTheory/AdicCompletion/Completeness.lean) and `AdicCompletion.surjective_evalₐ` (Mathlib/RingTheory/AdicCompletion/Algebra.lean). A Lean probe of the 6.1 identification elaborates.
- Cross-roadmap citations resolved: 19. At this head: CohomologyOfFunctorsOnTestRings §§1.3, 3.4 (c), 4.4, 5.2 (c), 8.2 (a), (c), 8.3, and CrystallineRepresentationsAndKisinModules §§1.2 (b), 1.4 (f), 1.5 (e), 2.4 (b), 3.1 (a), 3.5 (c), (d), (f), 3.7 (a), (c). On main: DerivedModuleAlgebra §1.3, EtaleCohomologyFoundations §§F.3, F.4.6 and PadicHodgeTheory §8.1. The README no longer cites any CrystallineRepresentationsAndKisinModules §7.x, so it is unaffected by the absence of that layer at this head.
- Record: the README at the merge base and the README at this head have the same 8 layers and section ids. Two headings gain words (5.3 and 8.1), with the same ids and subjects, and no roadmap links to their anchors. No lettered statement is removed. The 6.1 identification, 8.1 (e) and 8.3 (d) are added.
- Dependency check: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Automatic checks: the worker's run passed every check. My own run flagged only the check that the pull request changes no file outside this roadmap's folder (below). Elaboration of `Suggested.lean`, unchanged and with no declarations, produced no output (exit 0). Ownership against open pull requests was checked with the roadmaps grep. The `B_S` identification has no other owner: AInfCohomology AI.0 and CrystallineRepresentationsAndKisinModules §1.4 (d) treat only `O_C`.
- Overlap check: read CohomologyOfFunctorsOnTestRings, CrystallineRepresentationsAndKisinModules, PerfectoidQuotientsPartII. Shared objects: `LC_Λ`, `Vⁿ` and the comparison with étale cohomology (owner CohomologyOfFunctorsOnTestRings, cited); `B_max` and `MaxAdmissible` (owner CrystallineRepresentationsAndKisinModules, cited); nothing shared with PerfectoidQuotientsPartII.
- Source independence: changed passages only. I compared 9 passages with 1 cached source and the supplier texts they cite (the Mathlib docstring of `BDeRhamPlus`, DerivedModuleAlgebra §1.3, EtaleCohomologyFoundations §§F.3, F.4.6, PadicHodgeTheory §8.1). Nothing is shared beyond statements that the mathematics forces. Largest share: Scholze2013, 10 of 44 literature locators. Contents not compared, because the diff adds, removes and reorders no layer.
- Research link: Layers 5–7 prove, for the cohomology of functors on test rings, forms of the primitive comparison and period isomorphism (Scholze 2013, Theorems 1.3, 5.1, 8.4), the crystalline comparison (Bhatt–Morrow–Scholze 2018, Theorem 1.1(i)) and Hodge–Tate weights (Scholze 2013, Corollary 1.8). These serve the ShortGRH family's Galois representations of unitary eigenforms. Based on the README's summary and origins, and on the Scholze2013 text I read.

## Not verifiable

- Bhatt–Morrow–Scholze (2018), Scholze (2012), Scholze (2017) and the other literature locators of untouched sections: not in the sources cache and outside the changed passages, so I did not fetch them.
- The [ShortProof] repository at the cited commit: not fetched, so whether it proves the 6.1 identification is unchecked (N01 relies only on the README text).

Automatic checks set aside as false positives: the check that a pull request changes no file outside the reviewed roadmap's folder protects other roadmaps from edits their own reviews never see. My own run of it, made without the list of the pull request's own folders, flagged the other ShortGRH roadmap folders and the family index. This pull request owns those folders and that index, and each folder has its own review. Outside `TauCetiRoadmap/ShortGRH/` the pull request changes nothing.

## Source issues

- none

## For the human reviewers

- none
