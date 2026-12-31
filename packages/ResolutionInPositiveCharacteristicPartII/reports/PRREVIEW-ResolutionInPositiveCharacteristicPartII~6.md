# Review of ResolutionInPositiveCharacteristicPartII (pull request #9181 at 078d2a2)
**Verdict:** accepted

**Summary.** Accepted: the roadmap folder is unchanged since the last review, and the one change of the pull request since then removes a stray merge-conflict marker that stood after the Checks of DerivedDeRhamCohomology §0.28, so the section this roadmap cites now ends cleanly before the layer's Examples. The title and description were read against this head: the sentence the last review asked about is corrected, and one small correction remains, on what the description says of another pull request's numbering. No format note. The deferred numbering item stands, and the licence question recorded earlier remains for the human reviewers.

## C01 — The description says the DerivedDeRhamCohomology numbers no longer collide, but the section of ResolutionInPositiveCharacteristicPartVII's pull request still carries §0.27 at its head

The fifth paragraph of the description says "In DerivedDeRhamCohomology the numbers no longer collide: §0.27 is the section of #7897 (merged), … and #9143 takes the next free id for its own." At the head of ResolutionInPositiveCharacteristicPartVII's pull request (a24b44a) the section it adds to Layer 0 is headed `### 0.27 Intersections and the Frobenius chain of a p-independent family`, the id that main gives to *p-bases of local rings and regularity over a perfect field*. A reader who checks that pull request finds a collision the sentence denies. Nothing in this pull request depends on it: its own section is §0.28, and ResolutionInPositiveCharacteristicPartIII's is §0.29 at its head (c21305b). The text that would be right: "…the section of Part III (#9170) is §0.29, and #9143, whose section still carries §0.27 at its head, renumbers it to the next free id when it merges main."

## Deferred findings

- D01 — stands

## Previous findings

The previous report has no finding (R); its one small correction is accounted for.

- C01 — repaired: the description now reads "*p-bases of rings* also goes on from DerivedDeRhamCohomology §0.27, *p-bases of local rings and regularity over a perfect field*, on main: it cites that section by title for the definition of p-bases of rings…".

## Verified sound

Incremental re-review of 0 changed lines since 9dfa4a8. The folder's three files are identical to those reviewed. Outside it, `TauCetiRoadmap/DerivedDeRhamCohomology/README.md` lost two lines (a conflict marker and a blank line) between the last Check of §0.28 and the layer's `### Examples`; no statement changed. No section, target or source is added.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| DerivedDeRhamCohomology §0.28(g) and its last Check, cited by 8.2: derivation count ≥ trdeg, equality iff regular | R = k[t², t³] at the origin, k perfect; R = k[t] at the origin | cusp: m/m² spanned by t², t³, so Der_k(R, κ) has dimension 2; trdeg 1; 2 > 1, not regular. Line: m/m² spanned by t, 1 = 1, regular | holds in both directions on these instances | none |

Rows for untouched statements stand as in the previous review, of 9dfa4a8.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | DerivedDeRhamCohomology §0.28 | yes, `### 0.28 p-bases of rings` at this head | yes: clause (a), algebraic independence over perfect subfields | section text unchanged; the line removed stood after its Checks |
| 8.2 | DerivedDeRhamCohomology §0.28 | yes | yes: clauses (a), (f), (g) | as above |
| 3.1 | ResolutionInPositiveCharacteristicPartIII §2.2 | yes, `### 2.2 Cartier frames and denominators` at the head of that roadmap's pull request (c21305b, moved since the last review) | yes: denominators for (A, x) | unchanged item, reopened at the new head |
| 1.4 | LocalFieldsRamificationPartII Layer 5 (section *The graded ring of a valuation and Gauss valuations*) | yes, label 5.7 at c21305b | yes: the graded ring and principal symbols | unchanged item; numbering is D01 |

- No conflict marker remains in the README of any of the five folders the pull request carries.
- Supplier ids at this head: DerivedDeRhamCohomology §0.28 *p-bases of rings*; LocalFieldsRamificationPartII 5.7 *Graded rings of valuations*; DefectOfValuedFields §§2.7 and 8.5; SaturationAndQuantifierElimination §3.5. Each is the id the README cites.
- Part III's head c21305b: DerivedDeRhamCohomology §0.29, LocalFieldsRamificationPartII 5.7 and DefectOfValuedFields §8.5 carry the three titles the README cites; its own §§2.1 and 2.2 exist.
- Description against the head: five supplier sections (counted); one theorem appended to the `Suggested.lean` of LocalFieldsRamificationPartII and three to that of SaturationAndQuantifierElimination (read in the diff against main); the `Suggested.lean` of DefectOfValuedFields and of DerivedDeRhamCohomology unchanged; the only removed lines in a supplier are those of SaturationAndQuantifierElimination §§1.3, 2.2 and its supplier contracts, as the description says; it says that the pull request adds the roadmap. C01 is the one sentence that the heads contradict.
- Lean: `lake env lean` on `Suggested.lean` gives three `sorry` warnings and nothing else; the file is unchanged, so the binder and padding checks stand.
- Automatic checks: dependency check and section check pass (output below); no supplier gap; the diff outside the five declared folders and the fingerprint record is empty; `core = true` is present; no unit of this folder changes fingerprint.
- Filed text: no changed passage to compare (0 sections); departures: none.

```text
depcheck: 159 roadmaps, 1120 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartIII (#9170 at c21305b)
sections: 0 finding(s) against fb0459e8f4e0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: the earlier audit of ResolutionInPositiveCharacteristicPartIII, ResolutionInPositiveCharacteristicPartV, ResolutionInPositiveCharacteristicPartVII, ResolutionInPositiveCharacteristicPartIV, ResolutionInPositiveCharacteristicPartVI and LocalUniformization stands; the heads of Part III and Part VII were reopened; nothing newly shared. Two adders of one id remain for LocalFieldsRamificationPartII §5.7 (also ValuationsOfOrderedFields' pull request) and DefectOfValuedFields §8.5: the second to merge renumbers its addition and its citations (D01).

Source independence: changed passages only; no passage of the folder changed, 0 passages newly compared with 0 sources, none shared. The previous comparison stands: OAI26lib has the largest share, 48 of 48 locators; no layer was added, removed or reordered.

Research link: the graded ring of a valuation and its transcendence-degree formula, used in 1.4 and 8.3, are tools of Teissier's valuative programme for local uniformization (Teissier 2003, §2.3 and Proposition 3.5; README References). GAR_k is the affine core of log resolution in positive characteristic (README Summary).

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the published, personal and importance tests: openai/math, lean/OAI at 25d68c0 (unrefereed, read at the repository), carries `affine_resolution`, `exists_finite_frame_cover`, `Weight.exists_of_multigrading` and the central notions. Field: algebraic geometry. No cited author matches CBirkbeck.

## Not verifiable

- none

Automatic checks set aside as false positives: the two reports that the README and the `Suggested.lean` of SaturationAndQuantifierElimination change existing lines and so are more than a supplier addition; that folder is one of the pull request's own, with a review of its own, the description names those edits, and nothing outside the declared folders and the fingerprint record changes.

## Source issues

- none

## For the human reviewers

- Licence: `Weight`, `MarkedAlgebra`, `ValuationFamily` and `ExtensionData` in `Suggested.lean` follow, field for field with new names, structures in openai/math (lean/OAI/AlgebraicGeometry/Resolution, commit 25d68c0, Apache-2.0). Whether a notice is needed remains for a human to decide.
