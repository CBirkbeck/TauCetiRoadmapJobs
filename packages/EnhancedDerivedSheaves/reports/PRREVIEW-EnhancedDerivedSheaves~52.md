# Review of EnhancedDerivedSheaves (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 109 lines changed since `1fc077c`. The previous review had no finding; this head takes up its first small correction (the *Needs:* line of §E5:spectra-comparison.1 is now complete, and the layer's Dependencies name Layer E3), and the rest of the change is main's new §E5:abstract.6 (bar and cobar resolutions of an adjunction), which arrives through the merge of main and which I checked statement by statement and locator by locator. There is no finding. Two small corrections remain, neither blocking and both in text this pull request does not change against main: a pointer to the wrong E4 section, and a reason in the `Suggested.lean` docstring that the pinned Tau Ceti contradicts. Nothing is left for a human to decide.

## C01 — Untouched text: the second *Needs:* line of §E5:spectra-comparison.2 (README line 1973) places *completeSheaf* under E4.2, but it is a target of E4.1

A reader who looks in E4.2 for *completeSheaf* does not find its statement there: it is stated at line 2695, inside §E4.1 (which begins at line 2657; §E4.2 begins at line 2720 and holds *regularIdeal_quotients*, line 2740). "E4.1 (*completeSheaf*); E4.2 (*regularIdeal_quotients*)" would be right. The line is the same on `main`, so this can go in a separate pull request.

## C02 — Main's text: the `Suggested.lean` docstring says the bar and cobar resolutions lack colimits inside a quasicategory and the stability predicate, and the pinned Tau Ceti has both

The sentence that the merge of main brings into the module docstring (lines 74–77) gives as the missing carriers "colimits and limits inside a quasicategory (geometric realizations and totalizations) and the stability predicate". At the pinned Tau Ceti (`f98bd9c`) these exist: `SSet.slice.IsLimit` and `SSet.coslice.IsColimit` (`TauCeti/AlgebraicTopology/Quasicategory/Limit/Basic.lean`), `SSet.HasLimitsOfSize` and `SSet.HasColimitsOfSize` (`TauCeti/AlgebraicTopology/Quasicategory/HasLimits.lean`), and `SSet.IsStable` (`TauCeti/AlgebraicTopology/Quasicategory/Stable.lean`); the earlier bullet of the same docstring (line 53) lists the stability predicate as lacking too. The statements of §E5:abstract.6 are still not statable, but for another reason: the pin has no adjunction between quasicategories, and no cofibre or shift functor on a stable quasicategory in which the layers `F dⁿ G(D)[n]` could be written (I found no declaration of either under `TauCeti/AlgebraicTopology/Quasicategory/`). Naming those as the missing carriers would make the sentence true. This pull request does not change the sentence against `main`, so it does not block and can go in a separate pull request.

## Previous findings

- The previous review, of head `1fc077c`, had no finding. Its small correction C01 (the *Needs:* line of §E5:spectra-comparison.1) is repaired: line 1945 now lists *adjointFunctorTheorem*, *commutativeAlgebras*, E5:abstract.3 (the supplied relative adjunctions) and *barrBeckLurie*. Its C02 was not taken up and stands as C01 above.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
| --- | --- | --- | --- |
| §E5:spectra-comparison.1 *Needs:* (line 1945) | each added item against its target | *adjointFunctorTheorem* at line 1137 (E3.2); *barrBeckLurie* at line 1573 (E5:abstract.5); E5:abstract.3 at line 1495 / all exist, none needs §.1 | complete; no cycle |
| Layer E5:spectra-comparison Dependencies (line 1981) | E3 added | §.1 cites *adjointFunctorTheorem*, a target of E3.2 / Dependencies now name E3 | agrees |
| *counitBarResolution* | G conservative, G-split realizations preserved | `G(Bar_•D) → G(D)` split, so a colimit preserved by G; `G|Bar| ≃ G(D)` / conservativity gives `|Bar| ≃ D`; HA 4.7.2.2–4.7.2.4, 4.7.3.14–15 | holds |
| *counitBarResolution_layers* | n = 0; identity adjunction; free–forgetful | `gr₀ = F d⁰ G = FG`; `d = cofib(id → id) = 0`, layers 0 for n ≥ 1; `d = cofib(1 → A) ⊗ −`, `gr_n = A ⊗ Ā^{⊗n} ⊗ M[n]` / normalized bar complex | holds |
| *unitCobarResolution* | opposite adjunction `Gᵒᵖ ⊣ Fᵒᵖ` | `Bar_n = (GF)^{n+1}C`; `cofib` in `Dᵒᵖ` of the unit is `fib(ε) = e`; layer `G eⁿ F(C)[n]` in `Cᵒᵖ` / `G eⁿ F(C)[−n]` in C | holds |
| Check, conservativity (pr₁) | `G = pr₁`, `F = (id, 0)`, C pointed | `Hom((X,0),(Y₁,Y₂)) = Hom(X,Y₁)`; `FG(Y₁,Y₂) = (Y₁,0)`, Bar constant / realization `(Y₁,0) ≠ (Y₁,Y₂)` | holds |
| Check, flatness (`ℤ[ε]/(2ε, ε²)`) | N representable | `FG(N) = C ⊗ᴸ_ℤ C`, `H⁻¹ ⊇ Tor₁^ℤ(ℤ/2, ℤ/2) = ℤ/2` / `B₀ = C ⊗ C` in degree 0 | holds |
| Check, `C = k[x]`, `N = k[x]/(x)` | homotopy equivalence against quasi-isomorphism | if `B ≃ k` in K, then `Ext¹(k, k) = K(k, k[1]) = 0` / `Ext¹_{k[x]}(k, k) = k` | holds: not a homotopy equivalence |
| *realization_skeletalFiltration* | n = 0; `X_m = 0` for m < n | `|sk₀X| = X₀`; colimit `X_n[n]` / HA Remark 1.2.4.3 and Corollary 1.2.4.18 | holds |
| `Suggested.lean` docstring, lines 74–77 | carriers named as missing, at the pin | "colimits … and the stability predicate" lacking / `SSet.coslice.IsColimit`, `SSet.IsStable` exist; no quasicategory adjunction | C02 |
| §E5:spectra-comparison.2 *Needs:* line 1973 | E4.1 against E4.2 | *completeSheaf* at line 2695, in E4.1 / line says E4.2 | C01 (untouched) |

The rows of the previous review for untouched statements stand as in that review, of `1fc077c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E5:spectra-comparison.1 | no other roadmap in the added items; E5:abstract.3 names BordismFormalGroups F6.5 for relative adjunctions | yes, on main: "6.5 Local group actions and completion comparisons (F6.5)" | yes, as resolved in the previous review | the added items are this roadmap's own targets |
| §E5:abstract.6 | no other roadmap in its *Needs:*; stability through E0.4, which takes it from BordismFormalGroups F6.5 | yes, on main | yes | main's text, unchanged by this pull request |

- The change since `1fc077c`: this pull request's own part is one *Needs:* line (1945) and one word in the layer Dependencies (1981). The rest (§E5:abstract.6, the summary and scope lines that name it, a consumer line, four docstring lines, and the generated progress and status files) is main's, brought by the merge; against `main` the folder differs by 20 lines, README only.
- The record: no layer removed, retitled or added against the merge base; the README's other text is main's line for line.
- Source locators checked against the text: 14, all in HA and all agreeing with the printed pages. Lemma 1.2.4.17, p. 75 (HA line 2900); Theorem 1.2.4.1, p. 66 (2615); Remarks 1.2.4.2–1.2.4.3, p. 67 (2619, 2624); Corollary 1.2.4.18, pp. 75–76 (2920); Construction 1.3.1.6, p. 81 (3119); Construction 4.4.2.7, p. 576 (22000); Definition 4.7.2.2, p. 677 (25822); Remarks 4.7.2.3–4.7.2.4, pp. 677–678 (25827, 25833); Example 4.7.2.7, pp. 678–679 (25864); Proposition 4.7.3.14 and Remark 4.7.3.15, p. 689 (26271, 26278); Corollary 4.7.5.3, p. 705 (26863). The seeded sample (§§0.1–0.4) lies in text the change does not touch.
- Library declarations opened at the pin: `SSet.IsStable` (`TauCeti/AlgebraicTopology/Quasicategory/Stable.lean`), `SSet.slice.IsLimit`, `SSet.coslice.IsColimit` (`…/Quasicategory/Limit/Basic.lean`), `SSet.HasLimitsOfSize`, `SSet.HasColimitsOfSize` (`…/Quasicategory/HasLimits.lean`).
- Pull request text: the entry "EnhancedDerivedSheaves: E5:spectra-comparison → 2. The layer's Dependencies also name Layer E3, whose adjoint functor theorem the *Needs:* paragraph of §E5:spectra-comparison.1 cites" agrees with the head. No file outside `TauCetiRoadmap/` is changed against `main`.
- Overlaps: the E1.6 revision still conflicts with this head in this folder and is covered by the description's rule for shared folders; no cited id is dropped anywhere. `LocalizationOfDGCategories`, named as a consumer of §E5:abstract.6, is an open new roadmap; a consumer is not a supplier.
- Automatic checks: all passed. Dependency check: `depcheck: 24 roadmaps, 106 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else; no declaration changed, so the elaborated types stand as in the previous review.

Overlap check: read QuasicoherentSheavesOnPrestacks, PresentableNCategories, DerivedInfinityCategories, PresheavesAndCompletions (open), DerivedModuleAlgebra, AnalyticStacks, SolidAnalyticRings (main), as in the previous review; this pull request's change adds no object; nothing shared.

Source independence: 6 passages compared (changed passages only) with 1 source, none shared beyond forced phrases: the four statements of §E5:abstract.6 against HA Remarks 1.2.4.2–1.2.4.3, Lemma 1.2.4.17, Definition 4.7.2.2 and Proposition 4.7.3.14, its second Check against Example 4.7.2.7, and the dg case against Construction 1.3.1.6; largest share in the changed passages HA, 14 of 14 locators; contents not compared, since no layer is added, removed or reordered.

Research link: the changed layer states Lurie's identification of `D(R)` with `HR`-module spectra (Higher Algebra, 2017, Theorem 7.1.2.13) and its comparison with symmetric spectra (Nikolaus–Scholze, Theorem A.7); the README names PrismaticCohomology, HabiroRings, RefinedTraceMethods and StableHomotopyKTheory among its consumers. Rests on the README and on HA as read.

## Not verifiable

- The description's section-checker counts (unsectioned layers, unresolved and cycle counts): they concern the whole tree and the script was not run in this review.
- Nikolaus–Scholze Theorem A.7, pp. 130–131, cited in the unchanged text of §E5:spectra-comparison.2: not among the texts read for this review.

## Source issues

- none

## For the human reviewers

- none
