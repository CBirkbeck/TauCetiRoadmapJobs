# Review of PolynomialPartitioningAndIncidences (pull request #7280 at 61292a5)
**Verdict:** needs changes

**Summary.** The roadmap's mathematics is unchanged since the previous review, and no new mathematical defect was found. Changes are needed because two goal inventories outside the declared roadmap folders are included in this head. There is one blocking finding, no small corrections and one carried format note; no additional question requires a human decision.

## R01 (P2) — The pull request changes two goal inventories outside its declared scope

The change includes unrelated goal records as well as the declared roadmap corrections. Against the merge base, `goals/GRH-items.md` has 198 added and 197 removed lines, and `goals/LMFDB-items.md` has 59 added and 59 removed lines. For example, the integral Tate module entry in `goals/GRH-items.md`, line 111, changes its fingerprint from `8c1127447079` to `ebd44e2e55c0` and changes its prerequisites; the openness entry in `goals/LMFDB-items.md`, line 246, changes its fingerprint from `04681ae2f4fe` to `132521dc7791`. Neither file is a supplier addition or the pull request's fingerprint-change record.

Remove these two files' changes from this pull request, leaving their maintenance to a separate change. The evidence is reproducible with `git diff --numstat origin/main...HEAD -- goals/GRH-items.md goals/LMFDB-items.md` and the corresponding textual diff.

## N01 — The realised line statement of §2.4 could use the usual library record line

In `TauCetiRoadmap/PolynomialPartitioningAndIncidences/README.md`, line 282, “This is not a target” could be replaced by an `*In Tau Ceti:*` line naming `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`. The full mathematical statement already stays in place; this is form only.

## Previous findings

The review of `e177323` had no R-numbered findings.

- N01 — not repaired: README §2.4, line 282, still ends “This is not a target”; the optional format note is retained above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.4 line-intersection bound, cited by N01 and the description | `f=x₁³−x₁`, line `(t,0)`; line `(0,t)` | First line: zeros at −1, 0, 1, so 3 ≤ degree 3. Second line: restriction identically 0. | Both alternatives hold. | none |
| §2.2 finite-set partitioning, cited by the inherited progress update | `n=1, J=1, S={−2,0,2}, f=x₁` | Degree 1 ≤ 4; each sign class contains 1 point, so 2·1 ≤ 3. Zero-set count is 1. | Degree and mass bounds hold. | none |

The untouched statement rows stand as in the previous review of `e177323`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3, unchanged supplier | TopologicalCombinatorics §5.1 | yes | yes | Finite hyperplane-null measures; fewer measures handled by zero padding. |
| Scope and ownership | LinesOnSurfacesInThreeSpace §1.1 | yes | yes | Line-intersection bound, supplied through Tau Ceti. |
| Scope and ownership | LinesOnSurfacesInThreeSpace §1.2 | yes | yes | Nonzero planar polynomial, extended independently of x₃; plane x₃=0 is not contained in its zero set. |

- Incremental scope: 0 changed README statements, 0 changed Lean declarations, 0 new sources or layers; all 45 changed folder lines are in generated progress files identical to the merge base.
- Source sample: reopened 2 locators, KaplanMatousekSharir2012 Lemmas 2.1–2.2, printed page 4; no sampled README target changed.
- Pinned declarations opened: 2, `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero` and `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`, `TauCeti/RingTheory/MvPolynomial/LineRestriction.lean`, lines 235 and 245; nonzero direction makes parameters injective.
- Signatures: read all 23 supplied elaborated types; no signature changed or binder disappeared. Fresh `lake env lean` succeeded with 12 `sorry` warnings only; the worker's targeted build passed.
- Dependency check output: `depcheck: 162 roadmaps, 1075 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: the outside-folder changes are the sole reported failure, confirmed in R01; supplier-gap check passed. Fingerprint §2.4 remains classified and read as strengthened; `core = true` remains present. The description still accurately describes §2.4.
- Filed text: none found.

Overlap check: read the scopes of DistinctDistances, LinesOnSurfacesInThreeSpace, PolynomialMethodInCombinatorics, IncidenceGeometryAndTheCrossingLemma and TopologicalCombinatorics, including the listed open heads. Owners remain: spatial incidences and distinct distances — DistinctDistances; lines on surfaces — LinesOnSurfacesInThreeSpace; line vanishing — PolynomialMethodInCombinatorics via Tau Ceti; crossing-lemma incidences — IncidenceGeometryAndTheCrossingLemma; hyperplane ham sandwich — TopologicalCombinatorics; polynomial partitioning and line/circle incidences — this roadmap. No ownership change; the overlap report records #6810 as merging cleanly and no cited id as dropped.

Source independence: changed passages only; 0 changed mathematical prose passages in README or Lean, 0 new sources, no new reuse. The previous comparison stands: KaplanMatousekSharir2012 has the largest share, 14 of 21 locators; arrangement unchanged, so not compared again.

Research link: §2.2 is the cell decomposition (Guth–Katz 2015, Theorem 4.1) behind the distinct-distances theorem; §3.2 is the Pach–Sharir incidence bound in Kaplan–Matoušek–Sharir's (2012) partitioning proof, §4; DistinctDistances consumes both. Rests on the README's overview and GuthKatz2015 §4.

Scope: mainstream mathematics — the headline targets are in Guth–Katz, Ann. of Math. 181 (2015) 155–190, and Kaplan–Matoušek–Sharir, Discrete Comput. Geom. 48 (2012). Both venues were verified by search (the Annals article page; dblp and arXiv records). No cited author matches the pull request's author. Tau Ceti and the roadmap on main supply the lowest rungs.

## Not verifiable

- Published Discrete Comput. Geom. numbering was not compared; the README cites the arXiv numbering used in the previous review and the cached text.

## Source issues

- none

## For the human reviewers

- none

