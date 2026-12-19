# Review of BirmanHildenTheory (pull request #7183 at 0acc430)
**Verdict:** accepted

**Summary.** Accepted: the only change since the previous review is the line `core = true` in `metadata.toml`, which is right for a roadmap in low-dimensional topology (`math.GT`) and stands after the topic as the repository's filing rules ask. The README and `Suggested.lean` are unchanged, the previous review left no finding open, and the title and description still describe the head. There are no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- none: the previous report (of `48471db`) raised no finding, small correction or format note; its three earlier points (R01, C01, N01) were recorded there as repaired, and the passages they concern are unchanged at this head.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `metadata.toml`, `core = true` | subject of the headline targets against the list of core fields | mapping class groups of surfaces, branched covers, braid groups: topology; topic `math.GT`; key after the topic line, value `true` | correct | none |
| 3.1 / `exists_lift_of_degree_two_of_sphere` (unchanged; the row the changed file bears on least indirectly, a statement of the roadmap the key classifies) | `z ↦ z²` marked at `{0, 1, ∞}` with `z ↦ 1 − z`; fully ramified double cover with `2g + 2` branch points | a lift `f` would satisfy `f² = 1 − z²`, a simple zero at `z = 1`, winding number 1, no continuous square root; `e(±1) = 1` so full ramification fails; `χ(S) = 2·2 − (2g + 2) = 2 − 2g` | holds; negative control excluded by `hfr` | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `48471db`.

- Changed passages reviewed: the one added line of `TauCetiRoadmap/BirmanHildenTheory/metadata.toml`; no section, target, source or supplier citation is added or changed, so there is no citation table and the seeded sample falls in no changed passage (no source was opened again).
- Automatic checks: all passed at this head; nothing set aside. Dependency check: `depcheck: 51 roadmaps, 177 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BirmanHildenTheory/Suggested.lean` gives five `sorry` warnings (lines 104, 118, 136, 152, 182) and nothing else; the file is unchanged since `4d93ec2`.
- No file outside the folder is changed by the pull request.
- Pull request text against this head: title and description agree with it (adds a roadmap; suppliers, sources read and the hypotheses of §2.2 item 2 as at the previous head); the metadata key needs no mention.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites, or adds an id it adds.

Overlap check: no layer, target or object added since `48471db`; as in the previous review, read SurfaceBundlesAndMappingClassGroupsOfSpheres, TeichmullerGeometry, MappingClassGroupsAndCanonicalRepresentations; nothing shared beyond what is cited (the annulus lemma and Riemann–Hurwitz formula are TeichmullerGeometry's, §§0.0d and 0.0g).

Source independence: changed passages only — 0 passages of prose changed (the diff is one metadata line), nothing to compare; largest share MargalitWinarski, about 20 of 52 locators, as recorded before; no layer added, removed or reordered, arrangement not compared again.

Research link: Layers 2–4 are the Birman–Hilden theorem and its braid-group embeddings, used by Bigelow–Budney and Korkmaz for the linearity of `Mod(S_2)` and by Brendle–Margalit–Putman (2015) for the hyperelliptic Torelli group; Layer 5 is Ghaswala–Winarski's correction of Birman–Hilden 1973, Theorem 5 (rests on MargalitWinarski §§5, 6, 11, read).

Scope: mainstream mathematics — headline targets in Winarski, Geom. Dedicata 177 (2015); Margalit–Winarski, Bull. London Math. Soc. 53 (2021); Aramayona–Leininger–Souto, Geom. Topol. 13 (2009); Ghaswala–Winarski, Michigan Math. J. 66 (2017); venues verified from Crossref records and the arXiv texts' bibliographies. No author matches the pull request's.

## Not verifiable

- Birman–Hilden 1971 and 1973, Maclachlan–Harvey 1975, Perron–Vannier 1992, Kerckhoff 1983: not openly available; the README cites them through texts that were read in earlier reviews.
- Farb–Margalit, *Primer* (Propositions 2.8 and 7.7, Theorems 8.8 and 9.2): a book with no open copy; cited by locator alone.
- The published versions of Margalit–Winarski and of Winarski: only the arXiv versions the README names were read (in an earlier review).

## Source issues

- **Error** in Winarski at Lemma 4.5, printed p. 15: the source says disjoint isotopic preimages force isotopic curves, for any finite cover and any simple closed curves; it should be assumed that the curves are essential and their preimage components essential, as under property NU; affects a stated result.
- **Misprint** in MargalitWinarski at §4, the genus-two presentation, printed p. 6: the source says the commutation relations hold for `|i − j| > 2`; it should be `|i − j| ≥ 2`, the braid relations of `B_6`; affects nothing.

## For the human reviewers

- none
