# Review of PolynomialPartitioningAndIncidences (pull request #7280 at e177323)
**Verdict:** accepted

**Summary.** Accepted with no blocking findings, no small corrections and one carried format note. The README and Lean statements are unchanged since the previous review; the 51 added lines are generated progress files inherited from main. The description now explains the changes to §2.4 and its ownership, repairing the earlier correction; nothing further is left for a human to decide beyond final approval.

## N01 — The realised line statement of §2.4 could use the usual library record line

In `TauCetiRoadmap/PolynomialPartitioningAndIncidences/README.md`, line 282, “This is not a target” could be replaced by an `*In Tau Ceti:*` line naming `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`. The full mathematical statement already stays in place; this is form only.

## Previous findings

The review of `4cd81a7` had no R-numbered findings.

- C01 — repaired: the description now explicitly says that §2.4 keeps the line-intersection statement supplied by Tau Ceti and relates the planar line count to LinesOnSurfacesInThreeSpace §1.2.
- N01 — not repaired: README §2.4, line 282, still ends “This is not a target”; the optional format note is retained above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.4 line-intersection bound, cited by the updated description and N01 | `f=x₁²−1`, x₁-axis; `f=1`; `f=0` | Two intersections ≤ degree 2; zero intersections ≤ degree 0; zero polynomial contains the whole line. | Consistent with the pinned restriction theorem. | none |
| §1.2 bisection, cited in the inherited progress text | `f=x₁`, counting measure on `{−1,0,1}`; Dirac mass at 0 | First: side masses 1,1 and total 3, so 2≤3 twice. Second: 0,0 and total 1, so 0≤1 twice. | Inequality permits mass on the zero set. | none |

The untouched statement rows stand as in the previous review of `4cd81a7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | LinesOnSurfacesInThreeSpace §1.1 | yes | yes, line-intersection bound | Unchanged boundary citation, not a need. |
| Scope and ownership | LinesOnSurfacesInThreeSpace §1.2 | yes | yes, lines in a plane not contained in the zero set | Unchanged real planar specialization. |

- Incremental scope: 0 changed README statements, 0 changed Lean declarations, 0 new sources or layers; generated progress files coincide with the merge base. No PR changes outside the sixteen declared folders and its fingerprint record.
- Source sample: reopened KaplanMatousekSharir2012 Lemmas 2.1–2.2, printed page 4, supporting the line remark and boundary; no newly changed sampled target requires a fresh full source review.
- Pinned declarations opened: 2, `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero` and `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`, `TauCeti/RingTheory/MvPolynomial/LineRestriction.lean`, lines 235 and 245. Nonzero direction makes parameters injective.
- Signatures: read all 23 supplied elaborated types; no changed signature or lost binder. Fresh `lake env lean` succeeds with 12 `sorry` warnings only; the worker's targeted build passed.
- Dependency check output: `depcheck: 143 roadmaps, 709 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: every check passed, including the supplier-gap check. Fingerprint §2.4 is classified and read as strengthened; no new classification change. Metadata retains `core = true`.
- Filed text: none found.

Overlap check: read the scopes of DistinctDistances, LinesOnSurfacesInThreeSpace, PolynomialMethodInCombinatorics, IncidenceGeometryAndTheCrossingLemma and TopologicalCombinatorics, including the listed open heads. Owners remain: spatial incidences and distinct distances — DistinctDistances; lines on surfaces — LinesOnSurfacesInThreeSpace; line vanishing — PolynomialMethodInCombinatorics via Tau Ceti; crossing-lemma incidences — IncidenceGeometryAndTheCrossingLemma; hyperplane ham sandwich — TopologicalCombinatorics; polynomial partitioning and line/circle incidences — this roadmap. No ownership changes since the previous review; #6810 merges cleanly and drops no cited id.

Source independence: changed passages only; 0 new mathematical prose passages in README or Lean, 0 new sources, no new reuse. The description's repaired summary was compared with §2.4. The previous comparison stands: KaplanMatousekSharir2012 has the largest share, 14 of 21 locators; arrangement unchanged, so not compared again.

Research link: §2.2 is the cell decomposition (Guth–Katz 2015, Theorem 4.1) behind the distinct-distances theorem; §3.2 is the Pach–Sharir incidence bound in Kaplan–Matoušek–Sharir's (2012) partitioning proof, §4; DistinctDistances consumes both. Rests on the README's overview and GuthKatz2015 §4.

Scope: mainstream mathematics — the headline targets are in Guth–Katz, Ann. of Math. 181 (2015) 155–190, and Kaplan–Matoušek–Sharir, Discrete Comput. Geom. 48 (2012). Both venues were verified by search (the Annals article page; dblp and arXiv records). No cited author matches the pull request's author. Tau Ceti and the roadmap on main supply the lowest rungs.

## Not verifiable

- Published Discrete Comput. Geom. numbering was not compared; the README cites the arXiv numbering used in the previous review and the cached text.

## Source issues

- none

## For the human reviewers

- none
