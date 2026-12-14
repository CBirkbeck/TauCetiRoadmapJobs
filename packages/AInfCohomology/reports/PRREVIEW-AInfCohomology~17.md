# Review of AInfCohomology (pull request #4629 at f4a0a3a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `ff785d3`, together with the pull request's title and description. The one changed line adds EnhancedDerivedSheaves §E5:spectra-comparison.2 to the needs line of *Circle actions, homotopy fixed points and Tate constructions*, which repairs the small correction of the previous review; the section cited states the symmetric monoidal comparison the block uses, and the title and description agree with the folder's change at this head. Accepted: there is no finding and no small correction; two format notes on untouched text are carried over, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, References (line 4437) and §AI.3.4 (line 1942): the key `SCH18` is in capitals while Scholze's other paper is `Sch13`; `Sch18` would match.

## N02 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, §AI.3.4 (line 1942): the valuative strict containment is cited as "(SCH18, Lemma 3.5, p. 12)". In SCH18 (arXiv v1) the notion is Definition 3.4 on that page and Lemma 3.5 only uses it; "Definition 3.4 and Lemma 3.5" would send the reader to the definition.

## Previous findings

The previous review (of `ff785d3`) had no finding. Its other remarks:

- C01 — repaired: the needs line at line 3549 now reads "EnhancedDerivedSheaves, §E5:spectra-comparison.1 (`eilenbergMacLane`, `moduleSpectra_equiv_derived`); EnhancedDerivedSheaves, §E5:spectra-comparison.2 (`symmetricSpectra_equiv_spectra`)". The repair introduces no new problem.
- N01 — not repaired (untouched text): N01 above.
- N02 — not repaired (untouched text): N02 above.

<details><summary>What was checked</summary>

- Automatic checks on this head: all passed, the targeted build of `Suggested.lean` included. The check that every supplier precedes this roadmap in the merge order and that no citation cycle exists reports 29 roadmaps, 129 edges and 0 problems: no upward citation and no cycle. Elaborating `TauCetiRoadmap/AInfCohomology/Suggested.lean` gives six `sorry` warnings and nothing else; the file is unchanged since the merge base. No file outside the pull request's own roadmap folders changes.
- The changed line: its six supplier citations were resolved against the suppliers as they are at this head (table in the report). EnhancedDerivedSheaves changed by four lines since `ff785d3` (the needs line of §E5:spectra-comparison.1 and the layer's Dependencies now name Layer E3's adjoint functor theorem); neither change touches what this roadmap uses.
- Title and description: read against the folder's change (22 lines against the merge base, each a section id of EnhancedDerivedSheaves' layer E5:spectra-comparison; no heading, layer or Lean declaration removed, added or restated). "Citations elsewhere that name a single section's title or object now name that section", "the *Needs:* paragraphs … cite a single section", "EnhancedDerivedSheaves: E5:spectra-comparison → 2", "against `main` it changes 87 READMEs" (87 counted) and the shared-folder line for this folder (also changed by #5417, which merges cleanly with this head) agree with the head. The two contract sentences that keep the layer citation (lines 158 and 4305) name objects of both sections, so they are layer citations as the description says. The description as read ends inside its shared-folder list; what follows that point was not read.
- Seeded sample: none of the fifteen seeded targets lies in the changed line or in a passage it affects (the change is in the block *Circle actions…* of §AI.7.2); they stand as in the earlier reviews.
- Not verifiable: see below.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Circle actions: needs line against statement and route (line 3549, changed) | the list of inputs against each supplier named in lines 3529 and 3549 | statement uses F6.5 "transported to (Sp) by … .2"; needs now lists F6.5, .1 and .2; .2 states symmetric monoidal `DK(SpΣ, W_st) ≃ Sp` identifying F6.5's `Sp∞` | every supplier of the statement is in the list | none (previous C01 repaired) |
| Circle actions: finite-group Tate functor transported through §E5:spectra-comparison.2 | `X = Hℤ`, trivial `C_p` action | concrete side: `π_*Hℤ^{tC_p} = Ĥ^{−*}(C_p; ℤ)`, ℤ/p in even degrees, 0 in odd; .2 carries G2.7's `Hℤ` to `eilenbergMacLane ℤ`, so abstract side is the same `𝔽_p[t^{±1}]` | agrees with the `(X^{tC_p})^{h(𝕋/C_p)}` bullet (reduction of `ℤ_p[t^{±1}]`) | none |
| EnhancedDerivedSheaves §E5:spectra-comparison.1 and .2, Checks on the same object | `R = ℤ`, `M = N = ℤ/p` | `ℤ →(p) ℤ` tensored with `ℤ/p` is the zero map: `π₀ = π₁ = ℤ/p`; .1 says `π₁ = Tor₁ = ℤ/p`, .2 says `π₀ = π₁ = ℤ/p`, no other | the two Checks agree | none |

The rows for untouched statements stand as in the previous review, of `ff785d3`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §AI.7.2, Circle actions (line 3549) | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes (*Comparison with concrete spectra*) | yes: *symmetricSpectra_equiv_spectra*, symmetric monoidal, identifies F6.5's `Sp∞` with the abstract stabilization, preserves mapping spectra and `HR` | added by this change |
| §AI.7.2, Circle actions (line 3549) | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes | yes: *eilenbergMacLane*, *moduleSpectra_equiv_derived* | — |
| §AI.7.2, Circle actions (line 3549) | BordismFormalGroups §F6.5 | yes (§6.5, F6.5) | yes: Borel actions, norm, Tate cofibre | — |
| §AI.7.2, Circle actions (line 3549) | EnhancedDerivedSheaves §E5:abstract.2 | yes (*Algebras, modules and the monoidal envelope*) | yes: *Operadic algebras* | — |
| §AI.7.2, Circle actions (line 3549) | EnhancedDerivedSheaves §E5:presentability.2 | yes (*Presentable categories, their limits and spectra*) | yes: *spectra* | — |
| §AI.7.2, Circle actions (line 3549) | EnhancedDerivedSheaves §E2.1 | yes | yes: *Countable products in a replete topos* | — |

- Source locators checked against the text: none new; the changed line changes no locator (its BMS2 and Nikolaus–Scholze locators were read in the previous review).
- Cross-roadmap citations resolved: the 6 rows above, at this head (EnhancedDerivedSheaves as this pull request leaves it, BordismFormalGroups as in the branch).
- Library declarations opened: none; no Lean statement changes and no library claim is added.
- Record: against the merge base, 0 headings, 0 layers and 0 declarations removed or retitled; no anchor touched.
- Overlaps: #5417 also changes this folder and merges cleanly with this head (the description lists it under shared folders); no id this README cites is dropped by an open pull request.
- Supplier order: the dependency check reports 29 roadmaps, 129 edges, 0 problems.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed; none set aside.
- Pull request text: title and description checked against the 22-line change of the folder and the head; no sentence contradicted, no change of this folder left unstated.

Overlap check: read CrystallineCohomology, CohomologyComparisons, PrismaticCohomology, PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; nothing shared. The change adds a citation to a needs line and touches no ownership.

Source independence: changed passages only: 1 changed line, changed by one added supplier citation; no prose of a source is involved and nothing is shared. Largest share of locators: CK, as in the folder on main (not recounted; no locator changes). Contents not compared: no layer is added, removed or reordered.

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) and its semistable case (Česnavičius–Koshikawa, 2017); Layer AI.7, where the change lies, is the Breuil–Kisin cohomology of Bhatt–Morrow–Scholze (2018), resting on Nikolaus–Scholze's Tate constructions. Rests on the README summary and bms2 §§1.2, 2.3.

## Not verifiable

- The Nikolaus–Scholze page numbers at line 3549 (unchanged by this head): the copy read in the previous review is arXiv v2, where each cited statement stands one page later than the README's pages; the edition the README pages refer to was not read.
- The BMS2 Publ. IHÉS page for §2.3 (p. 216): the copy read is the arXiv version.
- The fifteen seeded targets lie in untouched text the change does not affect and were not read again.
- The description beyond the point where the copy read ends (inside its shared-folder list).

## Source issues

- none

## For the human reviewers

- none
