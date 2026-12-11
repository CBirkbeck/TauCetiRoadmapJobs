# Review of AbelianSchemesAndArithmeticModuliPartII (pull request #4811 at c8fbd94)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ff56e8c`, so this round reads the pull request's title and description against this head and re-resolves what §B3.11 cites, one supplier of which changed in between. The description's sentences about this roadmap (the table row for §B3.11, the paragraph on its statement and route, the note on its sources, the new supplier) agree with the head. Accepted with no finding; one small correction (the title counts 77 closed gaps where the description counts 78) and four format notes, three of them carried over on untouched text, none blocking. Nothing is left for a human to decide.

## C01 — The title says 77 gaps are closed; the description says 78, and its itemised counts add up to 78.

A reader who takes the number from the title and then checks it against the description finds two figures and cannot tell which one the change supports. The title reads "Close 77 declared supplier gaps of the analytic, explicit and Diophantine number theory roadmaps"; the opening paragraph reads "This pull request closes 78 of them", and the counts the description itemises are 56 (citations) + 8 (AutomorphicPadicLFunctionsPartII) + 4 (HabiroNahmSeries) + 5 (MordellLawrenceVenkateshPartII) + 3 (stated in the consumer itself) + 2 (MappingClassGroupsAndCanonicalRepresentations) = 78. The title would read "Close 78 declared supplier gaps of the analytic, explicit and Diophantine number theory roadmaps".

## N01 — Untouched text: README, References, the Pila09 entry: the link definitions follow the entry with no blank line, so a renderer reads them as part of that list item.

## N02 — Untouched text: README, B2.25: the height of a rational number is stated in prose; Mathlib's `Height.mulHeight₁` (`Mathlib/NumberTheory/Height/Basic.lean`) is that height, and naming it would tie B2.25 to the convention its consumers use.

## N03 — Untouched text: README, B2.6: "lie on the graphs of finitely many continuous definable maps f_i" does not say that those graphs lie in Z; "whose graphs lie in Z" would say it.

## N04 — The description has two paragraphs that open "In MordellLawrenceVenkateshPartII, five gap declarations, beyond the 56 counted above": they list the same five closures (the citation of §B3.11 among them), so a reader adding the counts may take them twice. Merging them into the second, which also describes §B3.11 and §C5.8, would avoid it.

## Previous findings

- none: the previous report, of `ff56e8c`, had no finding (no R-numbered point) and no small correction; its three format notes concern untouched text and are carried over as N01–N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| B3.11, statement (cited by the description's paragraph and table row) | curve with nonisotrivial elliptic H¹, W = X × ℙ¹, U = Δ; constant variation | codim U = 2 − 1 = 1, codim W + codim Δ = 0 + 1; constant: D_mon a point, codim Δ = 0, equality | holds |
| B3.11, D_mon derivation against MappingClassGroupsAndCanonicalRepresentations §5.12 as it reads now | §5.12 at this head (changed since `ff56e8c`) | still states: H semisimple, normal in M^der, at a Hodge-generic point, S smooth connected; B3.11 uses exactly that | citation stands |
| Description: "five gap declarations … `gap:period-map-ax-schanuel` of §3.3" | MordellLawrenceVenkateshPartII §3.3 *Needs:* | reads "§3.2; AbelianSchemesAndArithmeticModuliPartII §B3.11"; no `gap:` token left there | true |
| Description: counts | title; opening sentence; itemised counts; table rows | 77; 78; 56+8+4+5+3+2 = 78; 27 rows for "27 supplier roadmaps" | title off by one (C01) |
| Description: note on sources of §B3.11 | README B3.11 and References | BT Theorems 1.1–1.2 p. 2, Proposition 3.2 and Theorem 4.2 p. 8, Lemma 5.1, Proposition 5.2, Lemma 5.3 pp. 10–12 all cited in B3.11; BT entry in References | true |
| Headlines F2.2, F6.4, F6.5 | `Suggested.lean` unchanged | three `sorry` warnings, lines 69, 101, 111, nothing else | unchanged |

The rows of the previous review for the untouched statements stand as in the previous review, of `ff56e8c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| B3.11 | ShimuraVarieties §3.5a, §3.5b.1, §3.5c, §3.5d | yes, on main; README unchanged since `ff56e8c` | yes | o-minimal structure, nilpotent-orbit factorization, period-map definability, definable Chow |
| B3.11 | MappingClassGroupsAndCanonicalRepresentations §5.4 | yes, at this head | yes | "Prove the theorem of the fixed part" stands in §5.4 |
| B3.11 | MappingClassGroupsAndCanonicalRepresentations §5.12 | yes, at this head (text changed since `ff56e8c`) | yes | H semisimple and normal in M^der |
| B3.11 | B2.25 (this roadmap) | yes | yes | unchanged |

- Change since `ff56e8c` in the folder: 0 lines; against the merge base the folder still differs by 106 insertions and 2 deletions in the README (B3.11 and one supplier subsection), no heading or layer removed, `Suggested.lean` untouched. Nothing is changed outside the roadmap folders the pull request owns.
- Cross-roadmap citations resolved again: ShimuraVarieties §§3.5a, 3.5b.1, 3.5c, 3.5d; MappingClassGroupsAndCanonicalRepresentations §§5.4, 5.12 and its consumer line naming B3.11; MordellLawrenceVenkateshPartII §3.3. The seeded sample falls in untouched text and in no changed passage; no citation of the README is unresolved, and the README flags no locator as unverified.
- Source locators checked this round: none new (no passage changed); the eleven of the previous review stand.
- The pull request's text: title and full live description read (they extend past the quoted part); every sentence on this folder compared with the head: the table row "§B3.11", both MordellLawrenceVenkateshPartII paragraphs, the note on Bakker–Tsimerman's locators, "a new supplier of AbelianSchemesAndArithmeticModuliPartII", "No other Lean changes", the shared-folder line.
- Dependency check: `depcheck: 28 roadmaps, 141 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else.
- Open pull requests: the conflicting heads of other open pull requests lie in other folders; none drops an id this README cites, and no other adds an id B3.11 here. The description's shared-folder list gives the order for this folder.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, AbelianSchemesAndArithmeticModuli, AbelianVarietiesOverFiniteFields; nothing shared.

Source independence: changed passages only; no passage of the folder changed since `ff56e8c`, so none was compared this round (the previous review compared 9 passages with 2 sources, none shared); arrangement not compared, as no layer is added, removed or reordered.

Research link: B3.11 is the Ax–Schanuel theorem of Bakker–Tsimerman (2017) for variations of Hodge structure, which Lawrence–Sawin (2020, Lemma 6.3) use for non-density of period maps in Shafarevich-type finiteness; Layer B3 otherwise holds Gao's mixed Ax–Schanuel for Kuga varieties. Rests on README B3.11 and on BT and LS as read.

## Not verifiable

- The published version of Bakker–Tsimerman (Invent. Math. 217, 2019), to compare its numbering and pages with arXiv v1: not read; the README cites v1, which was read in the previous review.
- Green–Griffiths–Kerr, *Mumford–Tate groups and domains*, III.A: no legal copy at hand; B3.11 derives what it needs from its cited sections instead.
- The description's total of closed gaps was checked as arithmetic on its own itemised counts, not by recounting every closed declaration across the pull request's other folders.

## Source issues

- **Gap** in BT at proof of Proposition 5.2, p. 11: the source applies its induction hypothesis to the split period map to D₁, though dim X, the defect and dim U, its minimal data, are unchanged; it should be an induction that also lowers the dimension of the period domain, as B3.11 orders it; affects the proof.

## For the human reviewers

- none
