# Review of GlNLinkHomologyFunctoriality (pull request #3771 at 06b9950)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the one line changed since `f08d9bc` finds the edit correct. The change marks the roadmap as core in `metadata.toml`, which is right for a roadmap in low-dimensional topology; the README and `Suggested.lean` are unchanged and the file elaborates as before. There are no findings, one small correction (the description still calls two suppliers open that are now on main) and no format notes; nothing is left for a human to decide.

## C01 — The description calls EquivariantGlNLinkHomology and KnottedSurfaceMovies open pull requests, and both are on main

A reader of the description concludes that this pull request waits for two others, while its own merge-order paragraph says that none must merge first. The second paragraph of the description says "EquivariantGlNLinkHomology (open PR 3924: specializations, …" and "KnottedSurfaceMovies (open PR 3921: tangle cobordisms in a ball, …". Both roadmaps are on main: `TauCetiRoadmap/EquivariantGlNLinkHomology/README.md` since 13 December 2026 and `TauCetiRoadmap/KnottedSurfaceMovies/README.md` since 17 December 2026, each with every section this README cites (EquivariantGlNLinkHomology §§1.1, 1.3, 1.5, 2.1–2.3, 3.1–3.3, 5.1, 5.2; KnottedSurfaceMovies §§1.2, 3.1, 4.1, 4.2, 4.4).

The smallest change is to drop the two parentheses' openers, so that the clauses read "EquivariantGlNLinkHomology (specializations, …" and "KnottedSurfaceMovies (tangle cobordisms in a ball, …". The branch itself forked from main on 9 December and has neither folder in its tree; merging main brings them in, and the citations then resolve in the branch's own tree as well.

## Previous findings

- none: the previous report, of `f08d9bc`, had no finding (R), no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed (README / Lean / library at the pin) | Result | Change |
| --- | --- | --- | --- | --- |
| `sliceGenus_torusKnot_of_isSliceTorusBound` (§9.3), the Milnor conjecture from a slice-torus bound; the diff changes no statement, so one row for a headline of the roadmap the new key classifies | `(p,q)` = `(2,3)`, `(2,5)`, `(3,4)`, `(3,5)`; `(2,2)`; `(1,q)` | `(p−1)(q−1)/2` = `1`, `2`, `3`, `4`; coprime `p, q` are not both even, so the product is even and the division exact; `(2,2)` excluded by coprimality; `p = 1` excluded by `2 ≤ p` (the formula would give `0`) | holds | none |

The rows for untouched statements stand as in the previous review, of `f08d9bc`.

- The change: `core = true` after `topic = "math.GT"` in `metadata.toml`. The roadmap builds link homology functors, cobordism maps and concordance invariants: topology, so the key is right, and it is written as the content repository's README asks (after the topic; never `core = false`).
- Source locators checked against the text: none; the diff changes no prose and no statement, and the seeded sample does not fall in the changed line. The source issue recorded by the earlier reviews (etw, display (3-2)) was not read again this round.
- Venues verified for the scope line from the arXiv records of the papers (journal reference and DOI): etw `10.1112/plms.12154`, mww `10.2140/gt.2022.26.3367`, lobb-note `10.2140/agt.2012.12.293`; the others as the sources manifest records them from the same records.
- Cross-roadmap citations resolved on main: 11 sections of EquivariantGlNLinkHomology and 5 of KnottedSurfaceMovies, each present under the id cited. No open pull request drops an id this README cites.
- Dependency check on this head: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check, run with main's script: on the branch's own tree, 41 UNRESOLVED lines and nothing else (0 CYCLE, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED); on main's tree with this folder added, `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`.
- Other automatic checks: all passed. Nothing changes outside the folder against the merge base.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else; the four declarations and their elaborated types are as in the previous review.
- Overlap check: read EquivariantGlNLinkHomology, KnottedSurfaceMovies and KhovanovHomology (main, and the open revisions of the first two), EquivariantKhovanovHomology and AnnularKhovanovHomology (open); the change moves no ownership, and the owners stand as in the previous review. Nothing shared has two owners.

Source independence: changed passages only; the diff changes one line of `metadata.toml` and no prose, so 0 passages compared; largest share etw, about 69 of about 124 locators; the diff adds, removes and reorders no layer, so the comparison of contents with etw stands as before: independent.

Research link: Layers 5–6 are Ehrig–Tubbenhauer–Wedrich's functoriality theorem (2018) over ℤ; Layer 8 is Morrison–Walker–Wedrich's sweep-around theorem (2022), the input of skein lasagna modules; Layer 9 is the concordance theory of Lobb (2009, 2012), Lewark (2014), Lewark–Lobb (2016, 2019) and Wu (2011). Rests on the README and the sources read.

Scope: mainstream mathematics — low-dimensional topology; headlines in Ehrig–Tubbenhauer–Wedrich, Proc. Lond. Math. Soc. 117 (2018), Morrison–Walker–Wedrich, Geom. Topol. 26 (2022), Lobb, Adv. Math. 222 (2009) and Algebr. Geom. Topol. 12 (2012); the first, second and fourth venues verified from the papers' arXiv journal references and DOIs.

Scope tests in full (the earlier reports carry no such line). Field: knot theory and link homology, mathematics. Published: every headline (functoriality in `ℝ³ × [0,1]`, the sweep-around extension to `S³`, the concordance homomorphisms and the Milnor conjecture) is a stated theorem of a refereed article above. Personal: no headline, notion or constant rests on an unrefereed manuscript, repository or note, of the pull request's author or of anyone else. Importance and fit: the functor on 3-spheres is the input of skein lasagna modules (Morrison–Walker–Wedrich 2022) and the concordance invariants are those of Lobb, Lewark and Lewark–Lobb; the lowest rung stands on the Foams and EquivariantGlNLinkHomology roadmaps on main and on the pinned Tau Ceti's knot cobordisms, slice genus and torus knots.

## Not verifiable

- The sign with which the comparison isomorphisms of EquivariantGlNLinkHomology §3.3 fail to commute with renumbering (untouched text, carried from the previous reviews): recomputed from the Koszul rule under the reading that they are shift isomorphisms taken in the crossing order.

Automatic checks set aside as false positives: the check that every section cited on a `*Needs:*` line exists reports 41 citations of EquivariantGlNLinkHomology and KnottedSurfaceMovies as naming no roadmap; it reads only the branch's own tree, which forked before those two roadmaps reached main, and on main's tree with this folder it reports nothing.

## Source issues

- none

## For the human reviewers

- none
