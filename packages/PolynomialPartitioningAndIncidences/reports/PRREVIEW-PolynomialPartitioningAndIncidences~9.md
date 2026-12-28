# Review of PolynomialPartitioningAndIncidences (pull request #7280 at 6911ccf)
**Verdict:** accepted

**Summary.** Accepted: the previous blocking finding is repaired, and the roadmap's mathematics is unchanged. There is one small correction to the pull-request description and one carried format note, neither blocking. No additional question requires a human decision.

## C01 — The description still reports changes to the two restored goal inventories

The description says, “Outside the roadmap folders the pull request changes three files.” It also says the merge regenerates `goals/GRH-items.md` and `goals/LMFDB-items.md`. Both inventories now match the merge base: `git diff origin/main...HEAD -- goals/GRH-items.md goals/LMFDB-items.md` is empty. Replace that paragraph with: “Outside the roadmap folders, this pull request adds only `goals/fingerprint-changes/AutomorphismsOfTheAffinePlane-74a8f7ef.toml`, classifying the changed section fingerprints.”

## N01 — The realised line statement of §2.4 could use the usual library record line

In `TauCetiRoadmap/PolynomialPartitioningAndIncidences/README.md`, line 282, “This is not a target” could be replaced by an `*In Tau Ceti:*` line naming `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`. The full mathematical statement already stays in place; this is form only.

## Previous findings

- R01 — repaired: `goals/GRH-items.md` and `goals/LMFDB-items.md` now match the merge base. Changes are confined to the sixteen declared roadmap folders and their fingerprint-change record, as required to exclude unrelated edits.
- N01 — not repaired: README §2.4, line 282, still ends “This is not a target”; the optional format note is retained above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.4 line-intersection bound, cited by N01 and the description | `f=x₁²−1`; lines `(t,0)`, `(0,t)`, `(1,t)` | Restrictions: `t²−1`, `−1`, `0`. Intersection counts: `2 ≤ 2`, `0 ≤ 2`, or the entire line. | Both alternatives hold. | none |

The untouched statement rows stand as in the previous review of `61292a5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 | TopologicalCombinatorics §5.1 | yes | yes | Finite hyperplane-null measures; zero padding supplies fewer measures. |
| Scope and ownership | PolynomialMethodInCombinatorics §3.3 | yes | yes | Vanishing along a line; implemented in the pinned Tau Ceti. |
| Scope and ownership | LinesOnSurfacesInThreeSpace §§1.1–1.2 | yes | yes | Restriction bound and plane-contained line count; the planar specialization satisfies the hypotheses. |
| Scope and ownership | IncidenceGeometryAndTheCrossingLemma §§2.0–2.1 | yes, #3375 | yes | Boundary comparison: planar incidence count and explicit line bound; no supplier edge. |

- Incremental scope: 0 changed folder lines since `61292a5`; no new target, source, layer or Lean declaration. R01's outside-folder repair verified; other declared folders have separate reviews.
- Source sample: no sampled target changed; reopened KaplanMatousekSharir2012 Lemmas 2.1–2.2 for §2.4. No new source issue.
- Pinned declarations reopened: `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero` and `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`, `TauCeti/RingTheory/MvPolynomial/LineRestriction.lean`, lines 235 and 245.
- Signatures: read all 23 supplied elaborated types; none changed. Fresh `lake env lean` succeeded with 12 `sorry` warnings only; the worker's targeted build passed.
- Dependency check output: `depcheck: 165 roadmaps, 1106 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: every worker check passed, including the supplier-gap check; none set aside. Fingerprint §2.4 remains classified and read as strengthened; `core = true` is present.
- Filed text: none found.

Overlap check: reread the scopes of DistinctDistances, LinesOnSurfacesInThreeSpace, PolynomialMethodInCombinatorics, IncidenceGeometryAndTheCrossingLemma and TopologicalCombinatorics, on main where present and at the listed open heads. Owners remain: spatial incidences and distinct distances — DistinctDistances; lines on surfaces — LinesOnSurfacesInThreeSpace; line vanishing — PolynomialMethodInCombinatorics via Tau Ceti; crossing-lemma incidences — IncidenceGeometryAndTheCrossingLemma; hyperplane ham sandwich — TopologicalCombinatorics; polynomial partitioning and line/circle incidences — this roadmap. No ownership change; the overlap report records #6810 as merging cleanly and no cited id as dropped.

Source independence: changed passages only; 0 changed mathematical prose passages, 0 new sources, no new reuse. The previous comparison stands: KaplanMatousekSharir2012 has the largest share, 14 of 21 locators; arrangement unchanged, so not compared again.

Research link: §2.2 is the cell decomposition (Guth–Katz 2015, Theorem 4.1) behind the distinct-distances theorem; §3.2 is the Pach–Sharir incidence bound in Kaplan–Matoušek–Sharir's (2012) partitioning proof, §4; DistinctDistances consumes both. Rests on the README's overview and GuthKatz2015 §4.

Scope: mainstream mathematics — the headline targets are in Guth–Katz, Ann. of Math. 181 (2015) 155–190, and Kaplan–Matoušek–Sharir, Discrete Comput. Geom. 48 (2012). Both venues were verified by search (the Annals article page; dblp and arXiv records). No cited author matches the pull request's author. Tau Ceti and the roadmap on main supply the lowest rungs.

## Not verifiable

- Published Discrete Comput. Geom. numbering was not compared; the README cites the arXiv numbering used in the previous review and the cached text.

## Source issues

- none

## For the human reviewers

- none
