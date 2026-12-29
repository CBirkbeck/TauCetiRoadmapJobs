# Review of RandomTessellations (pull request #4859 at f993330)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `d8cc149` (0 changed lines; the head differs by a merge of `main` and by a revision of the pull request's other folder), and this round read the pull request's title and description against the head. Accepted: no finding. The description states the edit to RandomTessellations (the new section 1.3, the re-pointed route and *Needs:* line of 3.1, the scope bullet, the consumers paragraph, the module docstring and the fingerprint record), and every one of those sentences holds at this head. Two small corrections on untouched text and one format note are carried over, none blocking; the Schneider–Weil locator of 1.3 could not be read and is left to the human reviewers.

## C01 — Untouched text: README, Conventions, "Flat and hyperplane processes live on parameters" (lines 96–97): distinct atoms give distinct flats only for `k < d`

The Conventions say of `k`-flats in general: "Because the offset measure is diffuse, almost surely distinct atoms of the parameter process give distinct flats, so counting atoms counts flats." For `k = d`, which 4.1 admits, the offset space is one point with unit mass, not diffuse: the process has a Poisson number of atoms of mean `γ`, and every atom gives the flat `ℝ^d`. No stated result is touched, since the mean content counts with multiplicity. Adding "for `k < d`" makes the sentence true. This text is not part of the change; it is a remark for a separate pull request.

## C02 — Untouched text: README, 5.3, Sources line (lines 595–596): the Calka locator names the subsection on the zero cell, and the inradius of the typical cell is in the next one

5.3 cites "Coupier (Calka), §1.3.4.1, pp. 17–18" for a subsection whose headline is the inradius of the typical cell. In the open version of the chapter the subsection on the zero cell gives the containment probability and the law of the largest centred ball (C lines 672–690), and the statement that the inradius of the typical cell has the same exponential law is in the following subsection (C lines 691–706). Citing both ("§§1.3.4.1–1.3.4.2") would cover the headline. This text is not part of the change; it is a remark for a separate pull request.

## N01 — The References entry for Schneider–Weil does not list the place 1.3 cites

Section 1.3 has one source, "Schneider–Weil, (14.63), p. 626", while the References entry lists §§4.1–8.2 and Chapter 10 (pp. 446–505) only. Adding "(14.63) (p. 626)" to that entry would let a reader find it from the list.

## Previous findings

The previous review, of `d8cc149`, had no finding. Its small corrections and format note, at this head:

- C01 (distinct atoms, `k = d`) — not repaired: "Because the offset measure is diffuse, almost surely distinct atoms of the parameter process" stands at line 96. Untouched text the change does not affect: C01 above.
- C02 (Calka locator of 5.3) — not repaired: 5.3 still cites "§1.3.4.1, pp. 17–18" at line 596. Untouched and unaffected: C02 above.
- N01 (References entry for Schneider–Weil) — not repaired: the entry still ends "Chapter 10 (pp. 446–505)". N01 above.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|

No row: nothing in the folder changed since `d8cc149`, and the sections the pull request changes (1.3, 3.1) cite this roadmap's own sections only (1.3 needs 1.1; 3.1 needs 1.3, 2.1, 2.2).

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.3 Euler relation, `∑_{k ≤ j} (-1)^k #faces K k = 1`, `j = finrank (vectorSpan ℝ K)` (cited by the description and by 3.1) | point; tetrahedron; triangular prism; square in a plane of `ℝ³`; 4-simplex | `1 = 1`; `4-6+4-1 = 1`; `6-9+5-1 = 1`; `4-4+1 = 1` with `j = 2`; `5-10+10-5+1 = 1` | true on each | none |
| 1.3 as CombinatorialConvexPolytopes 2.1 uses it at this head | hypotheses of 1.3 against the use | 2.1 applies it to `e '' P`, the hull of a nonempty finite set in `Eucl m`, with the `k`-faces of 1.1; its *Needs:* line names RandomTessellations §1.1 and §1.3 | 1.3 states what is used; the consumers paragraph is still true | none |
| Description: "∑_{k ≤ j} (-1)^k of the numbers of k-faces is 1, j the dimension of K; three Checks" | the statement and Checks of 1.3 at the head | statement as quoted; one Checks bullet with three computed instances (`2-1`, `4-4+1`, `8-12+6-1`) | the description agrees with the head | none |

The rows for the untouched statements stand as in the previous review, of `d8cc149`.

- Change since `d8cc149`: 0 lines in the folder; the other folder of the pull request changed (two files) and `main` was merged. The folder's change against the merge base is the same 49 lines the previous review read (README 29, `Suggested.lean` 20, the module docstring only; no declaration added, removed or restated).
- Pull request text against the head, sentence by sentence for what concerns this folder: the prose target was named without a formula in the route of 3.1 at the merge base (true); new section 1.3 with *Needs:* 1.1 (true, lines 162–175); 3.1's route and *Needs:* cite 1.3 (true); scope bullet says (1.3) (true); consumers paragraph names CombinatorialConvexPolytopes 2.1 (true); module docstring lists the target under (1.3) (true); record file with 3.1 `editorial` and 1.3 `strengthened` (true, both entries read). The title names the added roadmap only; the description's second paragraph states the revision of this one. Nothing contradicted, nothing left unstated.
- Outside the folder the pull request changes only its own CombinatorialConvexPolytopes folder and its record file (the diff against `main` lists six files, all of these).
- Dependency check: `depcheck: 170 roadmaps, 1170 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` at this head: exit 0, 37 `sorry` warnings, no error, no other warning.
- Fingerprints: 2 transitions, 3.1 `editorial` (its targets are word for word those of `main`; only the route and the *Needs:* line re-point) and 1.3 `strengthened` (a new section under an id that named no section); both right, and the check reads both as the record says.
- Record against the merge base: 6 layers before and after, none removed, retitled or renumbered. `metadata.toml` is unchanged and has `core = true`.
- Overlaps: one other open pull request changes this roadmap and merges cleanly with this head; no id dropped on either side. Downstream-use check: not made, as this is an incremental re-review.

Overlap check: read IntegralGeometryOfConvexBodies (scope and Beyond), RandomClosedSetsAndBooleanModels, SpatialPointProcessFoundations and CombinatorialConvexPolytopes; the Euler relation for polytopes in Euclidean space is owned here (1.3), cited by CombinatorialConvexPolytopes 2.1 and disclaimed by IntegralGeometryOfConvexBodies; nothing else shared by the change.

Source independence: changed passages only: no passage changed since `d8cc149`, so 0 passages and 0 sources compared in this round; largest share Schneider–Weil, whose text and contents could not be read; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the typical-cell and zero-cell calculus and the containment probabilities are the starting formulas for the study of large cells (Kendall's conjecture; Hug, Reitzner and Schneider) and for exact distributional results, as Calka's 2019 survey describes (C lines 645–669); rests on that source and the README's Beyond section.

Scope: mainstream mathematics — the added section states the Euler relation for polytopes of Schneider and Weil, Stochastic and Integral Geometry, Springer 2008 (book, verified from Crossref metadata of its DOI); the roadmap's other headline sources are the Wiley, Oxford, Cambridge and Springer LNM texts its References list, not verified again.

## Not verifiable

- Schneider–Weil, (14.63), p. 626, the one source of 1.3 (in the seeded sample): the book is paywalled and cited by locator alone; that the equation is the Euler relation in this form was not read.
- The other seeded targets lie in text that did not change since `d8cc149` and were not read again.

## Source issues

- none

## For the human reviewers

- Not tested: Schneider–Weil carries the one locator of the new section 1.3 and the largest share of the roadmap's locators; its text and table of contents could not be read, so wording and locator were not compared with it.
