# Review of AInfCohomology (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review: since `7bbc75a` the folder `TauCetiRoadmap/AInfCohomology/` changed by one line, `core = true` in `metadata.toml`, which is `main`'s own line brought in by a merge and is right for a `math.AG` roadmap in arithmetic geometry. Accepted: there is no finding and no small correction; two format notes on untouched text are carried over, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, References (line 4437) and §AI.3.4 (line 1942): the key `SCH18` is in capitals while Scholze's other paper is `Sch13`; `Sch18` would match.

## N02 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, §AI.3.4 (line 1942): the valuative strict containment is cited as "(SCH18, Lemma 3.5, p. 12)". In SCH18 (arXiv v1) the notion is Definition 3.4 on that page and Lemma 3.5 only uses it; "Definition 3.4 and Lemma 3.5" would send the reader to the definition.

## Previous findings

The previous review (of `7bbc75a`) had no finding and no small correction. Its other remarks:

- N01 — not repaired (untouched text, not the pull request's): N01 above.
- N02 — not repaired (untouched text, not the pull request's): N02 above.

<details><summary>What was checked</summary>

- The change since `7bbc75a`: one line, `core = true` in `TauCetiRoadmap/AInfCohomology/metadata.toml`. The file on `main` has the same two lines, so the line came with the merge of `main` (merge base now `b25317f`) and is not the pull request's own. It is correct: the topic is `math.AG`, the roadmap builds integral p-adic Hodge theory (algebra, number theory and geometry), and the key is written as `core = true`.
- Against `main` the folder still differs only in 22 lines of `README.md`: 11 citations of EnhancedDerivedSheaves' layer E5:spectra-comparison that name §E5:spectra-comparison.1 or .2. Of the 15 mentions in this README, 11 name a section (lines 3529, 3549, 3563, 3585, 3605, 3628, 3630, 3676, 3768, 4126, 4313) and four stay layer citations (lines 158, 3619, 3950, 4305). No heading, layer, anchor or Lean declaration is removed, added or restated.
- The supplier at this head: EnhancedDerivedSheaves has the headings `### E5:spectra-comparison.1` and `### E5:spectra-comparison.2`; its README changed since `7bbc75a` only outside that layer. BordismFormalGroups §F6.5 has its heading at this head and on `main`.
- Title and description against this head, for what bears on this folder: "Citations elsewhere of a single section's title or object name that section; the rest stay layer citations" (as counted above); "EnhancedDerivedSheaves: E5:spectra-comparison → 2" (two sections at this head); "Against `main` this pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" (91, 15, and the one file under `goals/fingerprint-changes/` are what the diff against `main` shows; nothing else outside `TauCetiRoadmap/` changes). No change of this folder is left unstated: the `metadata.toml` line is `main`'s.
- The check of scope and fit was not repeated: the change adds no section, no target and no source, so the previous report's line on scope is written again as it stands.
- Automatic checks on this head: all passed, the targeted build included; none set aside. The check of the merge order and of citation cycles covers 104 roadmaps and 487 citation edges and reports 0 problems. The check of the sections' needs reports 0 findings against `b25317f`. Elaborating `TauCetiRoadmap/AInfCohomology/Suggested.lean` gives six `sorry` warnings (lines 81, 89, 98, 117, 124, 133) and nothing else.
- Seeded sample: none of the fifteen seeded targets lies in changed text; they stand as in the earlier reviews.
- Overlaps: no other open pull request changes this folder; no id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids. The ids this pull request adds to ReductiveGroups and SchemeAndStackFoundations that other open pull requests add too belong to those folders' reviews; this README cites none of them.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `ker_fontaineTheta_eq_span_xi` (Suggested.lean line 81; AI.0): `ker θ = (ξ)`, `ξ = Σ_{i<p} [ε^{i/p}]`; the diff changes no statement, this is the row for a headline | `p = 2`, `p = 3`; the wrong generator `μ = [ε] − 1` | `p = 2`: `θ(ξ) = 1 + (−1) = 0`; `p = 3`: `1 + ζ₃ + ζ₃² = 0`. `θ(μ) = 0` but `μ = ξ·φ⁻¹(μ)`, `θ(φ⁻¹(μ)) = ζ_p − 1`, nonzero non-unit | agrees: `ξ` generates, `μ` is in the kernel and does not generate | none |
| `metadata.toml`: `core = true` | topic class; what the roadmap builds; the file on `main` | topic `math.AG`; headline targets in arithmetic geometry; `main` has the identical two lines | correct, and `main`'s own | none |

The rows for untouched statements stand as in the previous review, of `7bbc75a`.

No section of the README changed since `7bbc75a`. The supplier citations of the lines the pull request changes against `main`, resolved again at this head:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §AI.7.2 units (lines 3549, 3563, 3585, 3605, 3676, 3768) | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, heading at this head | yes: `HR ∈ CAlg(Sp)` and the symmetric monoidal `Mod_{HR}(Sp) ≃ D(R)` | section read at this head |
| §AI.7.2 units (lines 3529, 3549, 3628, 3630) and lines 4126, 4313 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, heading at this head | yes: `DK(SpΣ, W_st) ≃ Sp`, carrying the concrete `HR` to the abstract one | section read at this head |

- Source locators checked against the text: none new; no passage of the README changed.
- Cross-roadmap citations resolved: the 2 supplier sections of the 11 changed lines and BordismFormalGroups §F6.5; the citation resolver lists no cross-roadmap citation found nowhere.
- Library declarations opened: none; no Lean statement changes and no library claim is added.
- Record: against the merge base `b25317f`, 0 headings, 0 layers and 0 declarations removed or retitled; no anchor touched.
- Supplier order: 104 roadmaps, 487 citation edges, 0 problems; no upward citation, no cycle. Sections' needs: 0 findings.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed; none set aside.
- Pull request text: title and description checked against the 22-line change of the folder and the head; nothing contradicted, nothing about this folder left unstated.
- Filed text: none found.

Overlap check: read CrystallineCohomology, CohomologyComparisons, PrismaticCohomology, PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; nothing shared. Their scopes stand as read in the earlier reviews; this head changes no statement and no ownership of this roadmap.

Source independence: changed passages only: no passage of the README or of `Suggested.lean` changed since `7bbc75a`, so nothing was compared and nothing is shared. Largest share of locators: CK, as in the folder on main (not recounted). Contents not compared: no layer is added, removed or reordered.

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) and its semistable case (Česnavičius–Koshikawa, 2017); Layer AI.7 is the Breuil–Kisin cohomology of Bhatt–Morrow–Scholze (2018), resting on Nikolaus–Scholze's Tate constructions. Rests on the README summary and bms2 §§1.2, 2.3.

Scope: mainstream mathematics — Bhatt–Morrow–Scholze, Publ. Math. IHÉS 128 (2018) (venue read in BMS2's bibliography) and 129 (2019) (Numdam item page); Česnavičius–Koshikawa, Compos. Math. 155 (2019) (arXiv journal reference). No cited manuscript is the pull request author's. The lowest rung states `ker θ` on Mathlib's Witt vectors.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the worker's fingerprint report could not be made, so they were not checked and are not guessed here.
- The Nikolaus–Scholze page numbers at line 3549 (unchanged): the copy read in an earlier review is arXiv v2, where each cited statement stands one page later than the README's pages; the edition the README pages refer to was not read.
- The BMS2 Publ. IHÉS page for §2.3 (p. 216): the copy read is the arXiv version.
- The fifteen seeded targets lie in untouched text and were not read again.

## Source issues

- none

## For the human reviewers

- none
