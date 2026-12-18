# Review of PerfectAndChordalGraphs (pull request #7215 at 44427b4)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `f50dae0`. The change adds one word, "nonempty", to the reduction in the route of 4.2; the rest of the paragraph is only re-wrapped. The unrestricted reduction fails on the empty graph and only there (`α = 0`, and the empty independent set meets no clique). The restricted one holds on every nonempty perfect graph with at most six vertices, and the rest of the route is correct with the new hypothesis. The statement of 4.2 and `Suggested.lean` are unchanged and still elaborate. Accepted with no findings. There are three small corrections, one in text the change affects and two in untouched text for a separate pull request, and one format note in untouched text; none blocks. For a human: Diestel's Chapter 5, which the changed route cites, could not be opened, so the route was not compared with it.

## C01 — Untouched text: the overview (lines 32–33) and Scope and ownership (line 484) call GraphColouring an open roadmap that is not on main; it is on main, and it does not name this roadmap

A reader is told that GraphColouring is still a pull request and that it hands perfect graphs to this roadmap. On main, GraphColouring's scope paragraph (line 524 of `TauCetiRoadmap/GraphColouring/README.md`) lists perfect graphs among the topics it does not treat, and names no owner for them. The earlier review raised both points (its C01 and N01), and they are not repaired. The repair: "GraphColouring proves bounds on the chromatic number and lists perfect graphs outside its scope" at lines 32–33, and "GraphColouring proves bounds on the chromatic number …" at line 484. The remark about its §1.2, `n ≤ χ(G) · α(G)`, still holds on main.

## C02 — The Examples of Layer 4 (lines 446–447) say the route of 4.2 covers "a perfect graph's complement by cliques"; it covers the perfect graph itself

The route covers the perfect graph `H` by `α(H)` of its own cliques, which colours `Hᶜ`. Read literally, the Examples line describes a cover of `Hᶜ` by cliques of `Hᶜ`, which is a colouring of `H` and plays no part in the route. For example, on `H = C₄` the route covers `C₄` by the cliques `{0, 1}` and `{2, 3}`, which colours `C₄ᶜ = 2K₂` with two colours. One repair: "the covering of a perfect graph by `α` of its cliques, that is, a colouring of its complement, in the route of 4.2".

## C03 — Untouched text: Scope and ownership (lines 470–475) says Tau Ceti has no chordal, perfect or comparability graphs and no minimal separators; the pinned Tau Ceti has all of them and proves 1.2, 1.3, 1.4, 3.2 and 4.1

A reader of the record would conclude that nothing of Layers 1, 3 or 4 is formalised. Each of the following has the same body or the same hypotheses as this roadmap's statement:

- the definitions `SimpleGraph.IsChordal` (`TauCeti/Combinatorics/SimpleGraph/Chordal/Basic.lean`), `SimpleGraph.IsSimplicial`, `SimpleGraph.IsPerfectEliminationOrder`, `SimpleGraph.IsMinimalSeparator` (`Connectivity/Separator.lean`), `SimpleGraph.IsPerfect`, `SimpleGraph.IsComparabilityGraph` and `SimpleGraph.replicate`;
- the theorems `SimpleGraph.isChordal_iff_forall_isMinimalSeparator_isClique` (`Chordal/Separator.lean`, with no finiteness), `SimpleGraph.IsChordal.exists_isSimplicial_not_adj`, `SimpleGraph.isChordal_iff_exists_isPerfectEliminationOrder`, `SimpleGraph.IsComparabilityGraph.isPerfect`, `SimpleGraph.IsComparabilityGraph.isPerfect_compl` and `SimpleGraph.IsPerfect.replicate` (`Perfect/Replicate.lean`).

The pin has neither 2.2, 3.3, 4.2 nor 4.3. The repair would correct that sentence and the one on minimal separators. It would add an `*In Tau Ceti:*` line naming these declarations to 1.1–1.4, 2.1, 3.1, 3.2 and 4.1, keeping their statements. It would drop from `Suggested.lean` the five theorems the pin proves.

## N01 — Untouched text: the Checks of 1.2, 3.2, 3.3 and 4.3 report random samples (800 graphs, 2000 strict orders, 4000 and 5000 families) that a reader cannot recompute

The earlier review raised this (its N02), and it is not repaired. The exhaustive parts of these Checks are statable facts; the sampled parts describe an experiment.

## Questions for the author

- The route of 4.2 is still attributed to "Diestel, proof of Theorem 5.5.4, p. 143, discussed on p. 144". The route written here is direct: one copy of each maximum independent set, and the transversal clique read off a maximum clique of the replicated graph. Does Diestel's proof proceed this way? Or does it argue by contradiction, choosing one independent set for each clique? In that case "a variant of Diestel's proof" would be the accurate attribution. The chapter could not be opened here either (see below).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2 route lemma as changed: nonempty finite perfect `H` has a clique meeting every independent set of size `α(H)` | empty `H`; `K₁`; path `0 1 2`; `C₄`; `C₅`; all labelled graphs on 1–6 vertices | empty: `α = 0`, only `∅` maximum, no clique meets it; path: `{0}` meets `{0,2}`; `C₄`: `{0,1}` meets `{0,2}`, `{1,3}`; `C₅`: no clique meets its five pairs | false only on empty `H` (perfection needed: `C₅`); true on all 1087 perfect graphs ≤5 vertices, 30824 on 6 | none: "nonempty" is the needed hypothesis |
| 4.2 route, replicated graph `H′` | every perfect graph on 1–5 vertices; empty `H` | nonempty: `α(H′) = α(H)`, `#H′ = mα`, `χ(H′) = ω(H′) = m` in all 1087; empty: `m = 1`, `H′` empty, `χ = 0 ≠ 1` | "its chromatic number is their number" needs `α ≥ 1`, which nonemptiness gives | none |
| 4.2 route, removing `α(H)` cliques | every perfect graph on 1–5 vertices | `α` drops by exactly one per clique; empty after `α(H)` steps; each graph the lemma meets has `α ≥ 1` | lemma used only on nonempty graphs; `s = ∅` gives `0 = 0` | none |
| 4.2 `isPerfect_compl_iff` (unchanged) | `C₇`; `C₅`; all graphs ≤6 vertices; `s = ∅` | `C₇`: `χ = 3`, `ω = 2`; complement `χ = 4`, `ω = 3`; complements of all 30824 perfect 6-vertex graphs perfect; `0 = 0` | holds; Checks true; probes `simp [IsPerfect]`, `rfl` fail | none |
| 4.3 `α · ω` characterization | all graphs ≤5 vertices; `C₅`; `s = ∅` | equivalence holds on all 1099; `C₅`: `2 · 2 = 4 < 5`; `0 ≤ 0` | holds | none |
| 4.1 replication lemma | every vertex of every perfect graph ≤5 vertices | all 6-vertex replications perfect | holds; proved at the pin | C03 |
| 1.1 `IsChordal` | all labelled graphs on 1–6 vertices | chordal counts `1, 2, 8, 61, 822, 18154`, as the Check says | Check true | none |
| 1.2 Dirac's separator theorem | all 1099 graphs ≤5 vertices, every pair, every set | chordal ⇔ every minimal `a`–`b` separator a clique, no exception | holds; proved at the pin | C03 |
| 1.3 simplicial vertices | chordal non-complete graphs ≤5 vertices; triangle | each has two nonadjacent simplicial vertices; triangle is `⊤` | holds | C03 |
| 1.4 Fulkerson–Gross | all graphs ≤5 vertices, all orderings | a perfect elimination ordering exists ⇔ chordal, no exception | holds | C03 |
| 2.1 `IsPerfect` | labelled graphs on 5 vertices; `s = ∅` | 1012 perfect, the 12 labelled 5-cycles not; `χ = 0 = ω` | Check true | none |
| 2.2 chordal ⇒ perfect | chordal graphs ≤5 vertices; `C₄` | all 822 five-vertex chordal graphs perfect; `C₄` perfect, not chordal | holds; converse fails | none |
| 3.1, 3.2 comparability graphs | `C₅`; `K₂,₃` | `C₅` triangle-free, so a transitive orientation has only sources and sinks, impossible on an odd cycle; `K₂,₃` and complement `χ = ω = 2`, `3` | Checks true | C03 |
| 3.3 interval graphs | `[0,2],[1,3],[2,4]`; open versions; `{0,1},{1,2},{2,3},{3,0}` in `ℕ` | triangle; path; `C₄` | Checks true | none |
| Layer 4 Examples line | the route on `H = C₄` | cover of `C₄` by cliques `{0,1}`, `{2,3}`, a 2-colouring of `C₄ᶜ = 2K₂` | route covers the perfect graph, not its complement | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | no other roadmap (only 2.1, 4.1 and Mathlib) | — | — | the change adds and drops no citation |

- Earlier review: no findings. Its C01 and N01 are not repaired (C01 here); its N02 is not repaired (N01 here); one of its questions is repeated above.
- The change: the word diff inserts only "nonempty" (line 399); lines 398–406 otherwise carry the same words. At the merge base and at this head the README has the same 4 layers and the same headings and ids. Main has not changed the folder since `f50dae0`. Nothing changes outside the folder.
- Computation: brute force over labelled graphs (all graphs on ≤5 vertices; the 4.2 lemma, the complement statement and the chordal counts also on 6).
- Library declarations opened at the pins: Mathlib `SimpleGraph.cliqueNum_compl`, `SimpleGraph.indepNum`, `SimpleGraph.IsIndepSet.card_le_indepNum` (`Clique.lean`), `SimpleGraph.cliqueNum_le_chromaticNumber`, `SimpleGraph.Coloring.isIndepSet_colorClass`, `SimpleGraph.Colorable.chromaticNumber_le` (`Coloring/Vertex.lean`); the thirteen Tau Ceti declarations of C03.
- Consumers of 4.2 resolved on main: StrongPerfectGraphTheorem (its §§1.3, 1.4, 2.3–2.5, 2.7 and 3.3) and LovaszThetaFunction (Scope section) use the statement of 4.2 only, which is unchanged. StrongPerfectGraphTheorem §2.1 (3) states the dual transversal for nonempty sets, consistent with the new hypothesis.
- Automatic checks: all passed; the only note concerns the bare `import Mathlib`. Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else. `#check @` of `IsPerfect`, `replicate`, `IsPerfect.replicate`, `isPerfect_compl_iff` and `isPerfect_iff_card_le_indepNum_mul_cliqueNum` agrees with the README, and no binder is lost.
- Pull request text: the title and description agree with the head. It is a revision of a roadmap on main that changes the route of 4.2 only. #5417, the other open pull request that changes this folder, leaves the README as main has it, and the two merge cleanly.

Downstream use: `isPerfect_compl_iff`, 3 clauses: `G : SimpleGraph V` → Mathlib; `IsPerfect` → 2.1 (`Suggested.lean`; `SimpleGraph.IsPerfect` at the Tau Ceti pin); `Gᶜ` → Mathlib `SimpleGraph.compl`.

Overlap check: read GraphColouring, StrongPerfectGraphTheorem, LovaszThetaFunction and CocliquesColouringsAndTheta (all on main); nothing has two owners. Perfect graphs, replication and the perfect graph theorem are owned here and cited by the last three. StrongPerfectGraphTheorem owns its transversal lemma for maximum cliques (its §2.1). GraphColouring §1.2 (`n ≤ χ · α`) is a step of the 4.2 route, not a target here.

Source independence: changed passages only: 1 passage (the route of 4.2) compared with 1 source (VandenbergheAndersen2014 §5.3, p. 298, line 2102, which states the theorem without proof), nothing shared; its cited source, Diestel's Chapter 5, could not be opened; largest share Diestel6Ch5, 20 of 33 locators; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 4 is Lovász's perfect graph theorem (1972), on which the strong perfect graph theorem of Chudnovsky, Robertson, Seymour and Thomas (2006) builds; StrongPerfectGraphTheorem on main consumes 2.1, 4.1 and 4.2. Layer 1 is the chordal graph theory under Vandenberghe–Andersen's (2014) sparse semidefinite methods. Rests on the README and VandenbergheAndersen2014 §§3–5 (read).

Scope: mainstream mathematics — Diestel, Graph Theory, 6th ed., Springer GTM 173, 2025 (publisher's page), carries 2.1–4.3; Vandenberghe–Andersen, Foundations and Trends in Optimization 1(4), 2014 (the source's first page), carries 1.2–1.4. No source author matches the pull request's. The change adds no target or source.

## Not verifiable

- Diestel6Ch5 (Diestel, *Graph Theory*, sixth edition, Chapter 5 preview on the author's site): fetched again through the sources service as an author page, but the file is encrypted and no tool here can read it. The locators of 2.1, 2.2, 3.1–3.3, 4.1–4.3, the attribution of the 4.2 route and the exercise numbers were not checked against it. The section range of §5.5, pp. 139–145, was confirmed from the contents page (Diestel6Contents line 55).
- The primary papers (Dirac 1961, Fulkerson–Gross 1965, Lovász 1972, Gasparian 1996 and the others): the README gives no locator into them, and none was opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Diestel6Ch5, the source with the largest share of locators (20 of 33) and the one the changed route of 4.2 cites, could not be read: the author's preview file is encrypted. The changed passage was not compared with it.
