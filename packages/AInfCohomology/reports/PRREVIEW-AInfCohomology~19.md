# Review of AInfCohomology (pull request #4629 at 58e8cbd)

**Verdict:** accepted

**Summary.** An incremental re-review: `TauCetiRoadmap/AInfCohomology/` did not change since `279a23c` (0 lines), so this round checked the pull request's title and description against the head, the suppliers and consumers that changed around the folder, the automatic checks and the elaboration. Accepted: there is no finding and no small correction; two format notes on untouched text are carried over, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, References (line 4437) and §AI.3.4 (line 1942): the key `SCH18` is in capitals while Scholze's other paper is `Sch13`; `Sch18` would match.

## N02 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, §AI.3.4 (line 1942): the valuative strict containment is cited as "(SCH18, Lemma 3.5, p. 12)". In SCH18 (arXiv v1) the notion is Definition 3.4 on that page and Lemma 3.5 only uses it; "Definition 3.4 and Lemma 3.5" would send the reader to the definition.

## Previous findings

The previous review (of `279a23c`) had no finding and no small correction. Its other remarks:

- N01 — not repaired (untouched text): N01 above.
- N02 — not repaired (untouched text): N02 above.

<details><summary>What was checked</summary>

- The change since `279a23c`: none in the folder. Against main the folder still differs only in 22 lines of `README.md` (11 citations of EnhancedDerivedSheaves' layer E5:spectra-comparison that now name §E5:spectra-comparison.1 or .2). No heading, layer, anchor or Lean declaration is removed, added or restated.
- Suppliers of those lines at this head: since `279a23c` EnhancedDerivedSheaves changed in one needs line of its tower-comparison unit (E4.1 and E4.2 cited apart) and in the docstring of its `Suggested.lean`; §§E5:spectra-comparison.1 and .2, E5:abstract.2, E5:presentability.2, E2.1 and E2.6 are untouched and state what this roadmap uses. BordismFormalGroups, TangentialBordism and DerivedDeRhamCohomology did not change.
- Consumers changed since `279a23c`: RefinedTraceMethods now cites §AI.7.2 by the unit title "Circle actions, homotopy fixed points and Tate constructions" (for the Tate orbit lemma and the completed Tate comparison), and RelativeFarguesFontaine cites §AI.2.3 by the titles "Integral Robba Frobenius descent and no-leg shtukas" and "Analytic reconstruction of a finite free BKF module". Each title is a bold unit of that section at this head (README lines 3529, 1466, 1516), and the unit states the cited result.
- Title and description, as far as quoted to this review: for this folder they say only that citations naming a single section's object now name that section, and "EnhancedDerivedSheaves: E5:spectra-comparison → 2". The head agrees: 13 of the 15 mentions of that layer name a section; the two that stay layer citations (lines 158 and 4305) name objects of both sections, and line 3950 is a layer's Dependencies list. No layer of this roadmap is divided, and the description claims none. No sentence is contradicted and no change of this folder is left unstated.
- Files outside the folder: against main the pull request changes 96 files, each a `README.md` or `Suggested.lean` of one of its own 87 roadmap folders; nothing else.
- Automatic checks on this head: all passed, the targeted build included; none set aside. The check of the merge order and of citation cycles reports 26 roadmaps, 117 edges and 0 problems. Elaborating `TauCetiRoadmap/AInfCohomology/Suggested.lean` gives six `sorry` warnings and nothing else.
- Seeded sample: none of the fifteen seeded targets lies in changed text; they stand as in the earlier reviews.
- Not verifiable: see below.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §AI.7.2, Circle actions (line 3529), cited by the changed consumer lines: `E_2` terms `H^{−s}(B𝕋,π_tX)`, `π_tX[t^{±1}]`, `|t|=(−2,0)` | `X = Hℤ`, trivial action | `π_*X^{h𝕋} = H^{−*}(ℂP^∞) = ℤ[t]`, degrees `0,−2,−4,…` only; `π_*X^{t𝕋} = ℤ[t^{±1}]`; `can` inverts `t` | agrees: fixed-point term in nonpositive even `s` only | none |
| Same unit: `(X^{t𝕋})^∧_p ≃ (X^{tC_p})^{h(𝕋/C_p)}` for bounded-below `X` | `X = Hℤ` | left: `ℤ_p` in each even degree. Right: `π_*Hℤ^{tC_p} = ℤ/p` in even degrees; each even total degree has countably many `ℤ/p` layers, limit `ℤ_p` | agrees; without `p`-completion the left is `ℤ`, so the completion is needed | none |
| EnhancedDerivedSheaves §E5:spectra-comparison.2, Check cited through the needs lines: `H(ℤ/p) ⊗_{Hℤ} H(ℤ/p)` | `p` any prime | `Tor₀^ℤ(ℤ/p,ℤ/p) = ℤ/p`, `Tor₁ = (ℤ/p)[p] = ℤ/p`, `Tor_i = 0` for `i ≥ 2` | agrees with `π₀ = π₁ = ℤ/p` | none |

The rows for untouched statements stand as in the previous review, of `279a23c`.

No section of the README changed since `279a23c`. The supplier citations of the lines changed against main:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §AI.7.2 units (lines 3549, 3563, 3585, 3605, 3676, 3768) | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, heading at this head | yes: `HR ∈ CAlg(Sp)` and `Mod_{HR}(Sp) ≃ D(R)` | untouched since `279a23c` |
| §AI.7.2 units (lines 3529, 3549, 3628, 3630) and lines 4126, 4313 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, heading at this head | yes: symmetric monoidal `DK(SpΣ, W_st) ≃ Sp`, carrying concrete `HR` to the abstract one | untouched since `279a23c` |

- Source locators checked against the text: none new; nothing in the folder changed.
- Cross-roadmap citations resolved: 2 supplier sections of the 11 changed lines; 3 unit titles of this roadmap that changed consumers cite.
- Library declarations opened: none; no Lean statement changes and no library claim is added.
- Record: against the merge base, 0 headings, 0 layers and 0 declarations removed or retitled; no anchor touched.
- Overlaps: #5417 also changes this folder and merges cleanly with this head; no id this README cites is dropped by an open pull request, and this pull request drops none.
- Supplier order: `depcheck: 26 roadmaps, 117 edges, 0 problem(s)`; no upward citation, no cycle.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed; none set aside.
- Pull request text: title and the quoted description checked against the 22-line change of the folder and the head; nothing contradicted, nothing about this folder left unstated.

Overlap check: read CrystallineCohomology, CohomologyComparisons, PrismaticCohomology, PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; nothing shared. Their scopes stand as read in the previous review; this head changes no statement and no ownership of this roadmap.

Source independence: changed passages only: no passage of the README or of `Suggested.lean` changed since `279a23c`, so nothing was compared and nothing is shared. Largest share of locators: CK, as in the folder on main (not recounted). Contents not compared: no layer is added, removed or reordered.

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) and its semistable case (Česnavičius–Koshikawa, 2017); Layer AI.7 is the Breuil–Kisin cohomology of Bhatt–Morrow–Scholze (2018), resting on Nikolaus–Scholze's Tate constructions. Rests on the README summary and bms2 §§1.2, 2.3.

## Not verifiable

- The Nikolaus–Scholze page numbers at line 3549 (unchanged): the copy read in an earlier review is arXiv v2, where each cited statement stands one page later than the README's pages; the edition the README pages refer to was not read.
- The BMS2 Publ. IHÉS page for §2.3 (p. 216): the copy read is the arXiv version.
- The fifteen seeded targets lie in untouched text and were not read again.
- The part of the pull request's description beyond the quoted length was not read in this round.

## Source issues

- none

## For the human reviewers

- none
