# Review of PolynomialPartitioningAndIncidences (pull request #7280 at 89e4dea)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, the one small correction of that review (the description's paragraph on files outside the roadmap folders) is repaired, and the title and description agree with this head for this roadmap. One carried format note remains, not blocking. Nothing is left for a human to decide.

## N01 — The realised line statement of §2.4 could use the usual library record line

In `TauCetiRoadmap/PolynomialPartitioningAndIncidences/README.md`, §2.4 (line 282), “This is not a target” could be replaced by an `*In Tau Ceti:*` line naming `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`. The full mathematical statement already stays in place; this is form only.

## Previous findings

- C01 — repaired: the description now ends “Outside the roadmap folders, this pull request adds only `goals/fingerprint-changes/AutomorphismsOfTheAffinePlane-74a8f7ef.toml`, classifying the changed section fingerprints”, which the diff against the merge base confirms.
- N01 — not repaired: README §2.4, line 282, still ends “This is not a target”; the optional format note is retained above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.4 line-intersection bound, cited by N01 and by the description | `f = x₁x₂`, degree 2; lines `(t,t)`, `(t,1)`, `(t,0)` | Restrictions `t²`, `t`, `0`: 1 ≤ 2 points, 1 ≤ 2 points, whole line. Library hypothesis `totalDegree < T.card` met by 3 zeros on `(t,0)`. | Both alternatives hold; the pinned theorem gives the second. | none |

The untouched statement rows stand as in the previous review, of `6911ccf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 | TopologicalCombinatorics §5.1 | yes | yes | Unchanged line; heading “5.1 The ham sandwich theorem” present at this head. |
| Scope and ownership | LinesOnSurfacesInThreeSpace §§1.1–1.2 | yes | yes | §1.2 bounds the lines of a plane not in `Z(P)` by `deg P`; the planar real case is the one §2.4 proves. |
| Scope and ownership | PolynomialMethodInCombinatorics §3.3 | yes | yes | Vanishing along a line, realised by the pinned Tau Ceti theorem. |

- Incremental scope: 0 changed folder lines since `6911ccf`; the only change of the pull request since then is in `TauCetiRoadmap/Forcing/README.md`, a folder of the pull request with its own review. No change outside the sixteen folders and the fingerprint-change record.
- The pull request's text: read against the folder's change from the merge base (15 lines of the README, no heading or Lean declaration added or removed). Its paragraph on this roadmap (the line bound of §2.4 no longer a target, the statement kept; Scope and ownership relating the planar line count to LinesOnSurfacesInThreeSpace §1.2) agrees with §2.4 and with Scope and ownership at this head; “Six Lean files change” agrees with the diff, none of them in this folder.
- Pinned declarations opened: `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero` and `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` in `TauCeti/RingTheory/MvPolynomial/LineRestriction.lean`; the *Needs:* line of §2.4 names both.
- Elaboration: `lake env lean` on `Suggested.lean` succeeded with 12 `sorry` warnings only; the worker's targeted build passed.
- Dependency check output: `depcheck: 168 roadmaps, 1147 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: every worker check passed, the supplier-gap check included; none set aside. The fingerprint change of §2.4 is recorded and read as `strengthened`; `core = true` is present.
- Filed text: none found.

Overlap check: read DistinctDistances, LinesOnSurfacesInThreeSpace, PolynomialMethodInCombinatorics (and IncidenceGeometryAndTheCrossingLemma, TopologicalCombinatorics as cited); owners unchanged: spatial incidences and distinct distances — DistinctDistances; lines on surfaces — LinesOnSurfacesInThreeSpace; line vanishing — PolynomialMethodInCombinatorics via Tau Ceti; polynomial partitioning and line/circle incidences — this roadmap. The other open pull request that changes this roadmap's neighbours merges cleanly with this one; no cited id is dropped.

Source independence: changed passages only; 0 changed passages, 0 new sources, no new reuse. The earlier comparison stands: KaplanMatousekSharir2012 has the largest share, 14 of 21 locators; arrangement unchanged, so not compared again.

Research link: §2.2 is the cell decomposition (Guth–Katz 2015, Theorem 4.1) behind the distinct-distances theorem; §3.2 is the Pach–Sharir incidence bound in Kaplan–Matoušek–Sharir's (2012) partitioning proof, §4; DistinctDistances consumes both. Rests on the README's overview and GuthKatz2015 §4.

Scope: mainstream mathematics — the headline targets are in Guth–Katz, Ann. of Math. 181 (2015) 155–190, and Kaplan–Matoušek–Sharir, Discrete Comput. Geom. 48 (2012). Both venues were verified by search (the Annals article page; dblp and arXiv records). No cited author matches the pull request's author. Tau Ceti and the roadmap on main supply the lowest rungs.

## Filed text

Filed text: none found.

## Not verifiable

- Published Discrete Comput. Geom. numbering was not compared; the README cites the arXiv numbering of the cached text.
- The description is quoted with a cut inside its generated merge-order block; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- none
