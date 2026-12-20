# Review of PerfectAndChordalGraphs (pull request #7215 at 5b43495)
**Verdict:** accepted

**Summary.** An incremental re-review of the three lines changed since `44427b4`, and a check of the pull request's title and description against this head. The change rewrites the Examples line of Layer 4 so that it describes what the route of 4.2 does (a covering of the perfect graph by `α` of its cliques, which is a colouring of its complement); the new sentence is true and was recomputed on small graphs. The title and description agree with the head. Accepted with no findings; two small corrections and one format note, all in untouched text and none blocking. For a human: Diestel's Chapter 5, which the route of 4.2 cites, still cannot be opened.

## C01 — Untouched text: the overview (lines 32–33) and Scope and ownership (line 485) call GraphColouring an open roadmap that is not on main and say it leaves perfect graphs to this roadmap

GraphColouring is on main, and its scope paragraph (line 524 of `TauCetiRoadmap/GraphColouring/README.md`) lists perfect graphs among the topics it does not treat, naming no owner. The repair: "GraphColouring proves bounds on the chromatic number and lists perfect graphs outside its scope" at lines 32–33, and line 485 without the parenthesis "(an open roadmap, not on main)". Carried from the previous review; it lies outside this change.

## C02 — Untouched text: Scope and ownership (lines 471–476) says Tau Ceti has no chordal, perfect or comparability graphs and no minimal separators; the pinned Tau Ceti has them

At the pin, `TauCeti/Combinatorics/SimpleGraph/Chordal/` (`Basic.lean`, `Simplicial.lean`, `EliminationOrder.lean`, `Separator.lean`) and `TauCeti/Combinatorics/SimpleGraph/Perfect/` (`Basic.lean`, `Comparability.lean`, `Replicate.lean`) hold the definitions of 1.1, 2.1, 3.1 and 4.1 and the theorems of 1.2, 1.3, 1.4, 3.2 and 4.1, as the previous review listed by name. A separate pull request would correct the two sentences, add an `*In Tau Ceti:*` line to those items (their statements stay) and take the theorems the pin proves out of `Suggested.lean`. Carried from the previous review; it lies outside this change.

## N01 — Untouched text: the Checks of 3.3 and 4.3 report random samples (4000 and 5000 families, 800 graphs) that a reader cannot recompute

The exhaustive parts are statable facts; the sampled parts describe an experiment. Carried from the previous review.

## Questions for the author

- The route of 4.2 is attributed to "Diestel, proof of Theorem 5.5.4, p. 143, discussed on p. 144". The route written here is direct (one copy of each maximum independent set, the transversal clique read off a maximum clique of the replicated graph). Does Diestel's proof proceed this way, or by contradiction? In the second case "a variant of Diestel's proof" would be the accurate attribution. The chapter could not be opened (see below).

## Previous findings

- The previous report (of `44427b4`) had no finding (no R01). Its small corrections: C01 (GraphColouring called open) — not repaired, C01 here; C02 (Examples of Layer 4) — repaired: "the covering of a perfect graph by `α` of its cliques, that is, a colouring of its complement, in the route of 4.2"; C03 (Tau Ceti said to lack these graphs) — not repaired, C02 here; N01 — not repaired, N01 here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 4 Examples line as changed: the route of 4.2 covers a perfect `H` by `α(H)` cliques of `H`, which is a colouring of `Hᶜ` | `C₄`; path `0–1–2`; edgeless on 3 vertices; `K₃`; no vertices; `C₅` as control | `C₄`: `α = 2`, cliques `{0,1}`, `{2,3}`, `χ(C₄ᶜ) = 2 = ω`; path: `α = 2`, `{0,1}`, `{2}`, complement `χ = 2`; edgeless: 3 singletons, `χ(K₃) = 3`; `K₃`: one clique, `χ = 1`; empty: `0` cliques; `C₅`: `α = 2`, two cliques cover at most 4 of 5 | true; the cliques removed are disjoint, each independent in `Hᶜ`, so they are colour classes; agrees with the route's last sentence (`χ(Hᶜ) ≤ ω(Hᶜ) = α(H)`); fails only without perfection | none |
| 4.2 route, reduction for nonempty `H` (cited by the changed line; text unchanged since `44427b4`) | empty `H`; `K₁`; `C₄` | empty: `α = 0`, `∅` is a maximum independent set met by no clique; `K₁`: `{v}` meets `{v}`; `C₄`: `{0,1}` meets `{0,2}` and `{1,3}` | holds with "nonempty", fails without | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `44427b4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 4 Examples | no other roadmap (the route of 4.2 and 4.1 of this roadmap only) | — | — | the change adds and drops no citation |

- The change since `44427b4`: lines 446–448 of the README (the Examples of Layer 4), nothing else; no heading, id, layer, declaration or supplier added or removed; nothing changed outside the folder; `Suggested.lean` identical to main's.
- Source locators checked against the text: none (the changed line carries no locator; Diestel6Ch5 unreadable, see below).
- Library declarations opened at the pins: the files of the pinned Tau Ceti named in C02 exist; Mathlib declarations of the changed line: none.
- Cross-roadmap citations resolved on main: GraphColouring (present on main; its scope line 524), for C01.
- Automatic checks: all passed; the only note is the bare `import Mathlib`. Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f50dae0cdcdd`.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else.
- Pull request text against the head: the title (a nonempty graph in the route of 4.2) and each sentence of the description hold: the reduction is stated for nonempty finite perfect graphs (line 399); the instance on the empty vertex type is the computed one; the covering by `α(H)` cliques is as on main; the Examples of Layer 4 are changed as described; the statement of `isPerfect_compl_iff` and `Suggested.lean` are unchanged; the whole change against main is these two passages (19 lines, no heading or declaration added or removed, no supplier changed). No correction. No other open pull request changes this folder.

Overlap check: read StrongPerfectGraphTheorem, GraphColouring and LovaszThetaFunction (on main) and CocliquesColouringsAndTheta; nothing shared with two owners (as in the previous review; the change adds no object).

Source independence: changed passages only: 1 passage (the Examples line of Layer 4) compared with 1 source (VandenbergheAndersen2014 §5.3, which gives no such sentence), nothing shared; its route's cited source, Diestel6Ch5, could not be read; largest share Diestel6Ch5, 20 of 33 locators (count of the earlier reviews, locators unchanged); arrangement not compared (no layer added, removed or reordered).

Research link: Layer 4 is Lovász's perfect graph theorem (1972), which the strong perfect graph theorem of Chudnovsky, Robertson, Seymour and Thomas (2006) builds on; StrongPerfectGraphTheorem on main consumes 2.1, 4.1 and 4.2. Layer 1 is the chordal-graph theory behind Vandenberghe–Andersen (2014). Rests on the README and VandenbergheAndersen2014 §§3–5.

Scope: mainstream mathematics — Diestel, Graph Theory, 6th ed., Springer GTM 173, 2025, carries 2.1–4.3 (venue as the previous review verified it on the publisher's page); Vandenberghe–Andersen, Foundations and Trends in Optimization 1(4), 2014 (the source's first page), carries 1.2–1.4. No source author matches the pull request's. The change adds no target or source.

## Not verifiable

- Diestel6Ch5 (Diestel, *Graph Theory*, sixth edition, Chapter 5 preview on the author's site): the cached file has no text extraction. The attribution of the 4.2 route (proof of Theorem 5.5.4, pp. 143–144), which the changed line refers to, was not checked against it.
- The seeded-sample locators lie in text this change does not touch and were not re-read in this incremental re-review.

## Source issues

- none

## For the human reviewers

- **Not tested.** Diestel6Ch5, the source with the largest share of locators (20 of 33) and the one the route of 4.2 cites, could not be read: no text could be extracted from the author's preview file. The changed passage was not compared with it.
