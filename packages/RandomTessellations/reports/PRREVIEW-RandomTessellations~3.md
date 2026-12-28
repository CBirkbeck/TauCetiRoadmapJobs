# Review of RandomTessellations (pull request #4859 at d8cc149)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `9c0ef69`. Accepted: no finding. The change moves the Euler relation for polytopes, a prose target named in the route of 3.1 on `main`, into a new section 1.3 with a full statement and Checks, and re-points the route and the *Needs:* line of 3.1, the scope bullet, the consumers paragraph and the module docstring; the statement, its Checks, the dependency edges and the fingerprint record were checked and hold. Two small corrections on untouched text (carried over from the previous review) and one format note, none blocking; the Schneider–Weil locator of 1.3 could not be read and is left to the human reviewers.

## C01 — Untouched text: README, Conventions, "Flat and hyperplane processes live on parameters" (lines 96–97): distinct atoms give distinct flats only for `k < d`

The Conventions say of `k`-flats in general: "Because the offset measure is diffuse, almost surely distinct atoms of the parameter process give distinct flats, so counting atoms counts flats." For `k = d`, which 4.1 admits, the offset space is one point with unit mass, not diffuse: the process has a Poisson number of atoms of mean `γ`, and every atom gives the flat `ℝ^d`. No stated result is touched, since the mean content counts with multiplicity. Adding "for `k < d`" makes the sentence true. This text is not part of the change; it is a remark for a separate pull request.

## C02 — Untouched text: README, 5.3, Sources line (lines 595–596): the Calka locator names the subsection on the zero cell, and the inradius of the typical cell is in the next one

5.3 cites "Coupier (Calka), §1.3.4.1, pp. 17–18" for a subsection whose headline is the inradius of the typical cell. In the open version of the chapter the subsection on the zero cell gives the containment probability and the law of the largest centred ball (C lines 672–690), and the statement that the inradius of the typical cell has the same exponential law is in the following subsection (C lines 691–706). Citing both ("§§1.3.4.1–1.3.4.2") would cover the headline. This text is not part of the change; it is a remark for a separate pull request.

## N01 — The References entry for Schneider–Weil does not list the place 1.3 cites

Section 1.3 has one source, "Schneider–Weil, (14.63), p. 626", while the References entry lists §§4.1–8.2 and Chapter 10 (pp. 446–505) only. Adding "(14.63) (p. 626)" to that entry would let a reader find it from the list.

## Previous findings

The previous review (of an earlier pull request for this roadmap) had no finding. Its two open small corrections, at this head:

- C01 (distinct atoms, `k = d`): not repaired; "Because the offset measure is diffuse, almost surely distinct atoms of the parameter process give distinct flats" stands unchanged. It lies in untouched text the change does not affect: C01 above.
- C02 (Calka locator of 5.3): not repaired; 5.3 still cites "§1.3.4.1, pp. 17–18". Untouched and unaffected: C02 above.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|

No row: the changed sections cite this roadmap's own sections only (1.3 needs 1.1; 3.1 needs 1.3, 2.1, 2.2).

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.3 Euler relation, `∑_{k ≤ j} (-1)^k #faces K k = 1`, `j = finrank (vectorSpan ℝ K)` | point; `d = 0`; segment; square in a plane of `ℝ³`; triangle; cube; octahedron | point: `j = 0`, `1 = 1`; `d = 0`: `K = {0}`, `1`; `2-1 = 1`; `4-4+1 = 1` with `j = 2`, not `3`; `3-3+1`; `8-12+6-1 = 1`; `6-12+8-1 = 1` | true on each | none |
| 1.3 conventions: `K` its own `j`-face, `∅` no face | `faces` of `Suggested.lean` (members are `NonemptyCompacts`, `IsExposed ℝ K F`) | `K` exposed by `l = 0`, span of dimension `j`: counted once; `∅` not a `NonemptyCompacts`. With `∅` added (sign `-1`) the sum would be `0`; without `K`, `1-(-1)^j` | the stated normalisation is the one giving `1` | none |
| 1.3 Checks against the statement | segment, square, cube | `2-1`, `4-4+1`, `8-12+6-1`, each `1`; the planar square in `ℝ³` separates `j` from `d` (`d = 3` would add no term, sum still `1`, but `j` bounds the range) | true, and test the range | none |
| 3.1 `incidenceNumber_euler`, route through 1.3 | unit squares, `j = 2` and `j = 1` | typical cell: `n_20 - n_21 + n_22 = 4-4+1 = 1`; typical edge: `n_10 - n_11 = 2-1 = 1`, each 1.3 for the face averaged | route consistent with 1.3 | none |
| CombinatorialConvexPolytopes 2.1 (cites 1.1, 1.3) | hypotheses of 1.3 against its use | uses the relation for `e '' P`, the hull of a nonempty finite set in `Eucl m`, with `k`-faces in the sense of 1.1: exactly the hypotheses of 1.3 | 1.3 states what is used | none |

- Source locators checked against the text: 0 of 1 in the changed passages (Schneider–Weil (14.63), p. 626, unreadable); C lines 672–706 reread for C02.
- Library and roadmap text opened: `faces`, `tessFaces` in `TauCetiRoadmap/RandomTessellations/Suggested.lean` (lines 370–378); IntegralGeometryOfConvexBodies README line 767 (the Euler relation for polytopes is listed in its Beyond section, as 1.3 says); CombinatorialConvexPolytopes README lines 143–174 (2.1 needs RandomTessellations §1.1 and §1.3, as the consumers paragraph says).
- Stated edges, read with the content repository's own closure: 1.3 → {1.1}; 3.1 → {1.3, 2.1, 2.2}; 2.1 → {1.1, RandomClosedSetsAndBooleanModels 1.2, 1.3, 1.4}, so the new own id 1.3 does not capture the supplier's §1.3; CombinatorialConvexPolytopes 2.1 → {its 1.1, RandomTessellations 1.1, 1.3}.
- Dependency check: `depcheck: 170 roadmaps, 1020 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 9c0ef690386a (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: exit 0, 37 `sorry` warnings, no error, no other warning. The diff changes the module docstring only: no declaration added, removed or restated, so no signature changed and the one-tactic probe was not repeated.
- Record against the merge base: 6 layers before and after, none removed, retitled or renumbered; the prose target of 3.1 is kept, with a fuller statement, as 1.3. Fingerprints: 3.1 `editorial` (its remaining targets are word for word those of `main`; only the route and the *Needs:* line re-point) and 1.3 `strengthened` (a new section under an id that named no section) are both right.
- Pull request text against the head: the description states the edit to RandomTessellations, the new §1.3, the re-pointed lines and the record; nothing contradicted. Outside the folder the pull request changes only its own CombinatorialConvexPolytopes folder and its record file.
- Duplication by object: no Euler relation for polytopes in the pinned Mathlib or Tau Ceti; among the roadmaps on `main` and the open heads it is stated as a target here only (IntegralGeometryOfConvexBodies lists it as beyond its scope; LatticePointEnumeration's Euler relations are for cone triangulations; CombinatorialConvexPolytopes 2.1 cites 1.3 and transports it).
- Downstream-use check: not made, as this is a review of a change; the one consumer the change names was checked in the table.

Overlap check: read IntegralGeometryOfConvexBodies (scope and Beyond), RandomClosedSetsAndBooleanModels, SpatialPointProcessFoundations and CombinatorialConvexPolytopes; the Euler relation for polytopes in Euclidean space is owned here (1.3), cited by CombinatorialConvexPolytopes 2.1 and disclaimed by IntegralGeometryOfConvexBodies; nothing else shared by the change.

Source independence: changed passages only: 1 passage (the statement of 1.3) and 0 sources compared, since its one source, Schneider–Weil, could not be read; the statement is a formula with its conventions, which the mathematics forces; largest share Schneider–Weil, whose text and contents could not be read; the diff adds no layer, so the arrangement was not compared.

Research link: the typical-cell and zero-cell calculus and the containment probabilities are the starting formulas for the study of large cells (Kendall's conjecture; Hug, Reitzner and Schneider) and for exact distributional results, as Calka's 2019 survey describes (C lines 645–669); rests on that source and the README's Beyond section.

Scope: mainstream mathematics — the added section states the Euler relation for polytopes of Schneider and Weil, Stochastic and Integral Geometry, Springer 2008 (book, verified from Crossref metadata of its DOI); the roadmap's other headline sources are the Wiley, Oxford, Cambridge and Springer LNM texts its References list, not verified again.

## Not verifiable

- Schneider–Weil, (14.63), p. 626, the one source of 1.3 (in the seeded sample): the book is paywalled and cited by locator alone; that the equation is the Euler relation in this form was not read. IntegralGeometryOfConvexBodies cites the same locator for the same relation.
- The other seeded targets (1.1, 1.2, 2.1, 2.4, 3.1, 3.2, 4.1, 5.1, 5.3, 5.4, 6.1–6.4) lie outside the change except the route and *Needs:* line of 3.1, which carry no locator.

## Source issues

- none

## For the human reviewers

- Not tested: Schneider–Weil carries the one locator of the new section 1.3 and the largest share of the roadmap's locators; its text and table of contents could not be read, so wording and locator were not compared with it.
