# Review of SchemeAndStackFoundations (pull request #3798 at 67017aa)

**Verdict:** accepted

**Summary.** An incremental re-review of the 21 lines changed since `1422e98`, and a reading of the title and description against this head. The three corrections the change makes (the EGA IV₃ locator for the locus of base points, the property named in the `ℤ_(p)` example, and `dense_iUnion_image_fiber` without quasi-compactness of `π`) are each correct, and the description now states what the change touches outside the new sections and the order with respect to the other open revision. No finding; no small correction and one format note carried over, not blocking; nothing is left for a human to decide.

## N01 — The module docstring of `Suggested.lean` still does not mention the §0.9a theorems that have no Lean statement

The README's *Lean:* paragraph of §0.9a says that `exists_model`, `model_inherits`, `exists_good_model`, `goodReduction_almost_all`, `hasGoodReduction_of_model`, `goodReduction_morphism` and `goodReduction_configuration` are specified in prose only, for want of a carrier for models with an identified generic fibre. The module docstring's list of statements not written at the pins has entries for §§1.22a, 1.23, 2.19–2.20, 2.22, 3.6, 4.4, 5.7 and 5.8 and none for §0.9a; one line there would say the same.

## Previous findings

- none: the review of `1422e98` had no finding (R). Its small corrections and format notes at this head:
- C01 — repaired: the description now reads "Outside it the change touches the Layer 0 row of the summary table, the Mathlib and Tau Ceti paragraphs of the supplier contracts […], and one name on §0.8's *Needs:* line", and says the other revision is rebased on this one.
- C02 — repaired: "EGA IV₃, Théorème 9.7.7, p. 79, Proposition 9.9.4, p. 93, and Corollaire 9.9.5, p. 94" (line 1451).
- C03 — repaired: "has good set for geometric integrality the closed point, which is cofinite, and empty generic fibre" (lines 1467–1468).
- C04 — repaired: `[QuasiCompact π]` is gone from the signature and "quasi-compact" from the prose; the route now says why the restriction to `V` is quasi-compact (lines 1643–1649).
- N01 — not repaired: written again above.
- N02 — repaired: the docstring of `dense_iUnion_image_fiber` says "locally of finite presentation", as the signature does.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `dense_iUnion_image_fiber` (no `QuasiCompact π`) | `π = Φ = id` on `𝔸¹_ℚ`, `S = ℤ`; `π` the open immersion `T ∖ {0} → T = Spec k[x₁, x₂, …]`, `Φ = π` | integer points dense; second: `π` not quasi-compact, union `= S ∩ C`, dense since `U ∩ C` is nonempty open and `S` dense | holds | repaired (C04) |
| same, dominance of `π` needed | `π : 𝔸¹ → 𝔸¹` constant at `0`, `Φ = id`, `S = 𝔸¹ ∖ {0}` | union `= ∅`, not dense; `π` not dominant, so not an instance | hypothesis used | none |
| Route step: `π∣V` quasi-compact, Chevalley applies | `V` affine open of `C`, `T` qcqs | a probe elaborated at the pin: `quasiCompact_of_compactSpace (V.ι ≫ π)`, then `Scheme.Hom.isConstructible_image` gives `IsConstructible (range (V.ι ≫ π))` | elaborates | none |
| `goodLocus_constructible` prose, locator | EGA IV₃ 9.9.4 against 9.9.5 | 9.9.4: points `x` of the source, `f` locally of finite presentation; 9.9.5 (p. 94): points `s` of the base, `f` of finite presentation, properties (i)–(v) | locator supports the sentence | repaired (C02) |
| `ℤ_(p)` example | geometric integrality; smoothness | integrality: closed fibre `Spec 𝔽_p` good, generic fibre `∅` not; good set `{𝔪}`, complement `{η}` finite. Smoothness: both points good (no longer claimed) | true as now worded | repaired (C03) |

The rows for the untouched statements stand as in the previous review, of `1422e98`.

- Source locators checked against the text: 2 (EGA IV₃, Proposition 9.9.4, printed p. 93, `ega-iv-3` lines 3714–3722; Corollaire 9.9.5, printed p. 94, lines 3744–3746).
- Library declarations opened at the pin: 3 (Mathlib `quasiCompact_of_compactSpace`, `Mathlib/AlgebraicGeometry/Morphisms/QuasiSeparated.lean`: `[CompactSpace X] [QuasiSeparatedSpace Y] : QuasiCompact f`; `Scheme.Hom.isConstructible_image`, `Mathlib/AlgebraicGeometry/Morphisms/FinitePresentation.lean`: needs `QuasiCompact f` and the target compact and quasi-separated; Tau Ceti `Scheme.Hom.genericPoint_eq_of_isDominant`, `TauCeti/AlgebraicGeometry/Morphisms/Dominant.lean`).
- Cross-roadmap citations in the changed passages: none new. EllipticSurfacesAndUniruledness and GeometricTopologyPartII are both still open pull requests, as the description says; HyperellipticCurves and SieveMethodsAndPrimePatterns are on main.
- Title and description against the head: the five hunks of the README against the base are the Layer 0 table row, the Mathlib contract paragraph, the Tau Ceti contract paragraph, the §0.8 *Needs:* name, and the new §§0.9a–0.9b; the description names each. Headings: 0 removed, 2 added; Lean declarations: 26 added, 0 removed. *Needs:* of the new sections are §§0.3, 0.7–0.9, 2.6 and §0.7, §0.9a, as the description lists. No sentence contradicted.
- Automatic checks: all passed. Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`. No file changed outside the folder.
- Elaboration of `Suggested.lean` with `lake env lean`: 66 `sorry` warnings, nothing else. One-tactic probe (`rfl`, `simp_all`, `infer_instance`, `trivial`, `aesop`) on the changed `dense_iUnion_image_fiber`: does not close. Its elaborated type agrees with the README statement (dominant, locally of finite presentation, `C` irreducible, `T` quasi-compact and quasi-separated, `Φ` dominant, `S` dense).
- Overlap check: read StackPointsAndResidualGerbes, PurityForFlatCohomology, FunctorOfPoints and VirtualFundamentalClassPartII as in the previous review; nothing shared. Of the nine open pull requests that change this roadmap, eight merge cleanly with this head; the ninth (the other revision of this roadmap) conflicts in the README, and the description states the order (this change first).

Source independence: changed passages only; 3 passages compared with 1 source (EGA IV₃ §9.9), none shared; largest share stacks-project, 37 of 42 locator occurrences in the change against the base; contents not compared, since no layer is added, removed or reordered.

Research link: §0.9a's spreading out and constructibility of fibre properties (Grothendieck, EGA IV₃ §9, 1966) give the "good reduction outside finitely many primes" step that SieveMethodsAndPrimePatterns §5.4 uses for its Lang–Weil estimate over `O[1/m]` (Lang–Weil 1954); rests on the README and that roadmap's text.

## Not verifiable

- The seeded targets (§§0.5, 0.7a, 0.22, 1.8, 2.1, 2.4, 2.6, 2.19, 3.3, 3.6, 4.6, 4.14, 4.19, 5.4, 5.9) lie in text this change neither touches nor affects; they were not re-verified in this incremental round.
- Hartshorne 1977, III, Exercise 5.5(b): recorded as uncertified, not read; untouched by this change.

## Source issues

- none

## For the human reviewers

- none
