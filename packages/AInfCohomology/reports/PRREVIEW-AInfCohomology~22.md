# Review of AInfCohomology (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review: `TauCetiRoadmap/AInfCohomology/` did not change since `d6ad8f0` (0 lines), so this round checked the pull request's title and the quoted part of its description against the head, the scope of the roadmap, the automatic checks and the elaboration. Accepted: there is no finding and no small correction; two format notes on untouched text are carried over, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, References (line 4437) and §AI.3.4 (line 1942): the key `SCH18` is in capitals while Scholze's other paper is `Sch13`; `Sch18` would match.

## N02 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, §AI.3.4 (line 1942): the valuative strict containment is cited as "(SCH18, Lemma 3.5, p. 12)". In SCH18 (arXiv v1) the notion is Definition 3.4 on that page and Lemma 3.5 only uses it; "Definition 3.4 and Lemma 3.5" would send the reader to the definition.

## Previous findings

The previous review (of `d6ad8f0`) had no finding and no small correction. Its other remarks:

- N01 — not repaired (untouched text): N01 above.
- N02 — not repaired (untouched text): N02 above.

<details><summary>What was checked</summary>

- The change since `d6ad8f0`: none in the folder. Against main (merge base `05dde72`) the folder differs only in 22 lines of `README.md`: 11 citations of EnhancedDerivedSheaves' layer E5:spectra-comparison that now name §E5:spectra-comparison.1 or .2. No heading, layer, anchor or Lean declaration is removed, added or restated.
- Title and description, as far as they are quoted to this review (the opening two paragraphs and the entries from AbelianSurfacesModularity to the middle of KloostermanMomentsAndPotentialAutomorphy; the rest is outside this round's check). The head agrees with each sentence that bears on this folder:
  - "Citations elsewhere that name a single section's title or object now name that section … the rest stay layer citations": of the 15 mentions of E5:spectra-comparison in this README, 11 name §.1 or §.2 and four stay layer citations (lines 158, 3619, 4305, which name objects of both sections, and the Dependencies list at line 3950). No layer of this roadmap is divided, and the description claims none.
  - "EnhancedDerivedSheaves: E5:spectra-comparison → 2. The layer's Dependencies also name Layer E3": the layer has the two sections §E5:spectra-comparison.1 and .2 at this head, and its Dependencies name Layers E1, E3, E5:abstract and E5:presentability.
  - "`main` was last merged on 2026-12-16 (merge base `05dde72`)" and "the 91 changed READMEs": the merge base is `05dde72`, the last merge of main into the branch is dated 2026-12-16, and the pull request changes 91 `README.md` files against main.
- No change of this folder is left unstated: the 22 lines are citation refinements of the kind the opening paragraph describes.
- Files changed outside the folder since `d6ad8f0` (DiamondsAndVStacksPartII and EllipticCurveModularity): none of the changed lines cites this roadmap. Against main the pull request changes nothing outside `TauCetiRoadmap/`.
- The scope check was made in full this round, since no earlier report of this folder carries its line (the line is below).
- Automatic checks on this head: all passed, the targeted build included; none set aside. The check of the merge order and of citation cycles covers 42 roadmaps and 144 citation edges and reports 0 problems: no supplier later in the order, no cycle. Elaborating `TauCetiRoadmap/AInfCohomology/Suggested.lean` gives six `sorry` warnings and nothing else.
- Seeded sample: none of the fifteen seeded targets lies in changed text; they stand as in the earlier reviews.
- Overlaps: one other open pull request (#5417) changes this folder and merges cleanly with this head; no id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `ker_fontaineTheta_eq_span_xi` (Suggested.lean line 81; AI.0): `ker θ = (ξ)`, `ξ = Σ_{i<p} [ε^{i/p}]`, against `μ = [ε] − 1` | `p = 2`; general `p`; the wrong generator `μ` | `θ(ξ) = 1 + ζ_p + … + ζ_p^{p−1} = 0`; `p = 2`: `1 + (−1) = 0`. `θ(μ) = 1 − 1 = 0` but `μ = ξ·φ⁻¹(μ)` with `θ(φ⁻¹(μ)) = ζ_p − 1`, a nonzero non-unit | agrees: `ξ` generates, `μ` lies in the kernel and does not generate | none |
| EnhancedDerivedSheaves §E5:spectra-comparison.1, cited by the lines changed against main: `Mod_{HR}(Sp) ≃ D(R)` | `R = ℤ`, `M = N = ℤ/p`; `R = 0` | `π₀(M ∧_{Hℤ} N) = ℤ/p`, `π₁ = Tor₁^ℤ(ℤ/p, ℤ/p) = ℤ/p`, zero above, equal to `H_*(ℤ/p ⊗ᴸ ℤ/p)`; `R = 0`: both sides the zero category | agrees with the section's third Check | none |

The rows for untouched statements stand as in the previous review, of `d6ad8f0`.

No section of the README changed since `d6ad8f0`. The supplier citations of the lines changed against main:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §AI.7.2 units (lines 3549, 3563, 3585, 3605, 3676, 3768) | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, heading at this head | yes: `HR ∈ CAlg(Sp)` and the symmetric monoidal `Mod_{HR}(Sp) ≃ D(R)` | supplier section read at this head |
| §AI.7.2 units (lines 3529, 3549, 3628, 3630) and lines 4126, 4313 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, heading at this head | yes: the comparison of the concrete spectral models with the abstract stabilization | supplier section read at this head |

- Source locators checked against the text: none new; nothing in the folder changed. The venue of BMS1 was read in the bibliography of BMS2 (bms2 line 3600).
- Cross-roadmap citations resolved: the 2 supplier sections of the 11 changed lines; the citation resolver lists no cross-roadmap citation found nowhere.
- Library declarations opened: none; no Lean statement changes and no library claim is added.
- Record: against the merge base, 0 headings, 0 layers and 0 declarations removed or retitled; no anchor touched.
- Supplier order: the check of the merge order (42 roadmaps, 144 citation edges) reports 0 problems; no upward citation, no cycle.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed; none set aside.
- Pull request text: title and the quoted part of the description checked against the 22-line change of the folder and the head; nothing contradicted, nothing about this folder left unstated.

Overlap check: read CrystallineCohomology, CohomologyComparisons, PrismaticCohomology, PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; nothing shared. Their scopes stand as read in the earlier reviews; this head changes no statement and no ownership of this roadmap.

Source independence: changed passages only: no passage of the README or of `Suggested.lean` changed since `d6ad8f0`, so nothing was compared and nothing is shared. Largest share of locators: CK, as in the folder on main (not recounted). Contents not compared: no layer is added, removed or reordered.

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) and its semistable case (Česnavičius–Koshikawa, 2017); Layer AI.7 is the Breuil–Kisin cohomology of Bhatt–Morrow–Scholze (2018), resting on Nikolaus–Scholze's Tate constructions. Rests on the README summary and bms2 §§1.2, 2.3.

Scope: mainstream mathematics — Bhatt–Morrow–Scholze, Publ. Math. IHÉS 128 (2018) (venue read in BMS2's bibliography) and 129 (2019) (Numdam item page); Česnavičius–Koshikawa, Compos. Math. 155 (2019) (arXiv journal reference). No cited manuscript is the pull request author's. The lowest rung states `ker θ` on Mathlib's Witt vectors.

The four tests: the field is arithmetic geometry (integral p-adic Hodge theory); the headline targets (the `A_inf`-cohomology with its de Rham, crystalline and étale specializations, the torsion inequality, Breuil–Kisin–Fargues modules, the semistable case, Breuil–Kisin descent) are stated in the three refereed articles above; no author or owner of a cited manuscript or repository matches the pull request's author, and the pull request adds no section or target to this roadmap; the targets are used by prismatic cohomology (Bhatt–Scholze, Ann. of Math. 196 (2022), as the README's references give it), and `Suggested.lean` states its first headline against Mathlib's `WittVector` and Fontaine's map at the pin.

## Not verifiable

- The Nikolaus–Scholze page numbers at line 3549 (unchanged): the copy read in an earlier review is arXiv v2, where each cited statement stands one page later than the README's pages; the edition the README pages refer to was not read.
- The BMS2 Publ. IHÉS page for §2.3 (p. 216): the copy read is the arXiv version.
- The fifteen seeded targets lie in untouched text and were not read again.
- The description beyond the quoted part (from the middle of the KloostermanMomentsAndPotentialAutomorphy entry on) was not available to this round.

## Source issues

- none

## For the human reviewers

- none
