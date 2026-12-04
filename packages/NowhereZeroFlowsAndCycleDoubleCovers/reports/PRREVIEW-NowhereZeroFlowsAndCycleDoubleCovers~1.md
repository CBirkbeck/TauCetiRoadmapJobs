# Review of NowhereZeroFlowsAndCycleDoubleCovers (pull request #3515 at a9319a0)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings, all P2. One Lean statement (the change-of-orientation equivalence) is false as written because it lacks the finiteness hypothesis the README's conventions promise; the headline count of nowhere-zero flows by a polynomial is statable at the pins and absent from `Suggested.lean`; and two objects this roadmap says it owns (the flow polynomial, and the integral and binary cycle theory of finite multigraphs) already have owners on main that the text never names. The mathematics of the five layers otherwise checked out, including the cubic step of the cycle double cover theorem, which I read in Oum's exposition and recomputed on every nowhere-zero `(ℤ/2)³`-flow of the Petersen graph. There are five small corrections and five format notes, none blocking; the standing of the 2026 proof of the cycle double cover theorem as a source is left to the human reviewers.

## R01 (P2) — The change-of-orientation equivalence is false in Lean without a finiteness hypothesis

`Graph.Orientation.isFlow_reorient_iff` (`Suggested.lean`, line 51) carries no `[Finite G.edgeSet]`, while the boundary is a `finsum`, which is `0` on an infinite support. An implementer cannot prove it, and `hasNowhereZeroFlow_iff_forall`, which rests on it, is stated with the hypothesis, so the two disagree.

Take two vertices `x, y` joined by parallel edges `e_i`, `i ∈ ℕ`, with `A = ℤ` and `f = 1`. Let `o` direct every edge from `x` to `y`. At `x` the outgoing sum has infinite support, so it is `0`, and the incoming sum is empty: boundary `0`. At `y` likewise `0 − 0 = 0`. So `o.IsFlow f`. Let `o'` reverse `e_0` only; the transported function is `−1` on `e_0` and `1` elsewhere. At `x` the outgoing sum is again `0` (infinite support) and the incoming sum is `−1`, so the boundary is `1`: not a flow. The right side of the equivalence holds and the left fails.

The smallest change is to add `[Finite G.edgeSet]` to the statement, as Conventions 1 of the README already says for flows. The counterexample is worth keeping as a Check under Layer 1, item 2.

## R02 (P2) — Tutte's count of nowhere-zero flows by a polynomial is a headline, is statable at the pins, and is not in `Suggested.lean`

The Summary's first headline says that the number of nowhere-zero `A`-flows is the value at `|A|` of a polynomial depending only on the multigraph (lines 13–15), and Layer 2, item 1 is its target. `Suggested.lean` states only the corollary on groups of equal order, and its module docstring names no headline as not statable, so the acceptance test does not test the theorem Layer 2 is built around.

It is statable with the definitions the file already keeps. This elaborates against the pins (with `sorry` the only warning), appended to a copy of the file inside its `Graph` namespace:

```lean
theorem exists_flowPolynomial {α β : Type*} {G : Graph α β}
    [Finite G.vertexSet] [Finite G.edgeSet] (o : G.Orientation) :
    ∃ P : Polynomial ℤ, ∀ (A : Type) [AddCommGroup A] [Finite A],
      (Nat.card {f : G.edgeSet → A // o.IsFlow f ∧ ∀ e, f e ≠ 0} : ℤ) =
        P.eval (Nat.card A : ℤ) := by
  sorry
```

Either state it in this form (or with `Graph.flowPolynomial` given a real body; `Graph.componentCount` is in the pinned Tau Ceti), or say in the module docstring which carrier is missing. See R03 before choosing the form.

## R03 (P2) — The flow polynomial has two owners: this roadmap and TuttePolynomialAndArrangements on main

"This roadmap owns group-valued flows on multigraphs, even edge sets, the flow polynomial" (Scope and ownership, line 207). TuttePolynomialAndArrangements, on main, lists "and the flow polynomial" among what it owns (its scope paragraph, README line 557), and its 4.5 proves that the number of nowhere-zero `ℤ/k`-flows of a finite simple graph is `(−1)^(|E| − n + c) T_M(0, 1 − k)` by the same route as Layer 2, item 1 here: count the flows supported in each edge set through the fundamental cycles of a maximal forest, then inclusion–exclusion. The two formulas agree (`n(S) = |S| − r(S)`; I checked the four-cycle, `K₄` and the Petersen values of its Checks against the polynomial here), so nothing is false, but a reader finds two plans for one object and this README names the other nowhere.

A roadmap on main is the earlier owner. Cite TuttePolynomialAndArrangements 4.5 in Scope and ownership and in Layer 2, item 1; say in one clause how the statement kept here differs (multigraphs with loops and parallel edges, every finite abelian group rather than `ℤ/k`, no matroid); and add the comparison as a target: on `Graph.ofSimpleGraph H` the polynomial here evaluates at `k` to that roadmap's `(−1)^(|E| − n + c) T_M(0, 1 − k)`.

## R04 (P2) — The `ℤ`-flows and `ℤ/2`-flows of a finite multigraph are already owned by FreeGroupsAndLimitGroups §2.2a and exist in the pinned Tau Ceti

Layer 1 builds the boundary of an edge function, its kernel, the `ℤ/2` case and (in the route of Layer 2, item 1) the basis of the flows supported in an edge set by the fundamental cycles of a spanning forest, with rank `|S| − |V| + c(S)`. FreeGroupsAndLimitGroups §2.2a on main has as its target the "integral and binary cycle theory for every finite multigraph, with loops and parallel edges allowed", with exactly that rank formula, and the pinned Tau Ceti realises it: `TauCeti.SerreGraph.incidenceBoundary` (over any ring), `TauCeti.SerreGraph.cycleLattice`, `TauCeti.SerreGraph.modTwoCycleSpace` (`TauCeti/Combinatorics/Graph/Serre/Cycle/Basic.lean`), `TauCeti.SerreGraph.cycleSpace` (`.../Cycle/Coordinates.lean`), `TauCeti.SerreGraph.exists_spanningForest` and `TauCeti.SerreGraph.IsSpanningForest.card_add_card_connectedComponent` (`.../Cycle/Forest.lean`), and the bridge `Graph.toSerreGraph` from Mathlib's `Graph` (`.../Serre/OfGraph.lean`). The README mentions none of these, so an implementer would build the kernel of the incidence map on finite multigraphs a second time, with the opposite sign (tail minus head here, target minus source there).

The general-coefficient theory on `Graph.Orientation` is a legitimate variant; it needs to say so. In Scope and ownership name FreeGroupsAndLimitGroups §2.2a as the owner of the integral and binary cycle modules and the forest basis; list the declarations above under the supplier contracts; add the comparison target (for `A = ℤ` and for `A = ZMod 2` the flows of an orientation correspond to `cycleLattice` and `cycleSpace` of `G.toSerreGraph`, up to the sign of the boundary); and take the count `|A|^{n(S)}` in Layer 2, item 1 from that forest basis rather than re-deriving it.

## C01 — Veblen's theorem is stated on main for simple graphs; say how item 7 of Layer 1 differs

SpanningTreesAndShortestPaths 4.2 on main states Veblen's theorem for a finite simple graph (all degrees even exactly when the edge set is a disjoint union of cycle edge sets). Layer 1, item 7 is the version for an even subset of the edges of a multigraph, with loops; that is a real variant, but the README should cite 4.2 and say the difference in one clause, and Scope and ownership should list it.

## C02 — Layer 2, item 3 needs `k ≥ 1`

"`G` has a nowhere-zero `ZMod k`-flow exactly when it has an integer flow with `0 < |f e| < k`" (line 111) fails for `k = 0`: `ZMod 0 = ℤ`, a triangle has a nowhere-zero `ℤ`-flow, and no integer satisfies `|f e| < 0`. The Lean statement has `0 < k`; add it to the sentence.

## C03 — DeVos and Nurse induct on the number of vertices

Layer 3, item 1 describes their proof as "an induction on the number of edges" (line 130). Their Theorem 2 is proved by induction on `|V|`, with base case `|V| = 1` (DeVosNurse2023 line 41). Either measure works, since both cases contract edges; say "on the number of vertices", or attribute the induction on edges to the formalization the paragraph goes on to cite.

## C04 — The locators of Layer 5 cannot be found from the References

"Source: OpenAI (2026), Lemma 2.2; Oum (2026)" and "the conditions (5) of the source" (lines 188–189) point into a preprint the References list without a URL or identifier, and Oum is cited without a locator. In Oum's arXiv version 3 the criterion is Proposition 14, the dual conditions are display (2) in the proof of Proposition 15, the consistency statement is display (1) there, and items 1 and 3 are Lemmas 11 and 12 (in a symmetric form: the label sets differ from the README's by the shift `t v ↦ t v + f(b)`, which I checked gives the same three sets at each vertex). Add these locators, and a URL for the OpenAI preprint (Oum's reference 22 gives one). Oum states Proposition 15 for 3-edge-connected cubic graphs; the argument uses only a nowhere-zero flow on a loopless cubic multigraph, as the README says.

## C05 — Proper edge colourings of multigraphs belong to GraphConnectivityAndFlows §6.9

Layer 2, item 4 defines a proper edge colouring inline (line 119) and the supplier section defers to a declaration that is not at the pin. GraphConnectivityAndFlows §6.9 on main owns the notion for multigraphs, with the same definition (distinct edges with a common end receive distinct colours). Cite §6.9 at the item and in Scope and ownership; the inline form in `Suggested.lean` can stay, since no carrier is at the pin.

## N01 — Imports

`Suggested.lean` opens with four `Mathlib.<submodule>` imports. The house form is the single line `import Mathlib`, then the two `TauCeti.*` modules.

## N02 — Namespace

The declarations sit in the library's own `Graph` namespace (`Graph.Orientation.boundary`, `Graph.IsEvenEdgeSet`, …) rather than `TauCetiRoadmap.NowhereZeroFlowsAndCycleDoubleCovers`, so they will collide with the library's declarations of the same names when these are added. Would the roadmap namespace with `open Graph` do?

## N03 — Text bound to a moment

The paragraph "Tau Ceti after the pin" ("has since added", "once the pin moves"), the matching sentence of the module docstring, and the Provenance section describe the state of other repositories on a date. A supplier contract states what is at the pin; the rest would read better as one timeless sentence, or in the pull-request description.

## N04 — Names and citations

`Graph.Orientation.flows` and `Graph.flowPolynomial` are in code font and declared nowhere, so a reader cannot tell a proposed name from an existing one; write them in prose or declare them. GraphConnectivityAndFlows is cited throughout without section numbers (bridges are its §2.1, edge Menger its Layer 5, circulations its Layer 8).

## N05 — Targets and locators

The layers are numbered lists with no `k.n` headings and no *Needs:* lines, so each item's dependencies are left to the reader and the tools that count targets find none. Diestel is cited by chapter only; theorem numbers would let a reader check each item (SpanningTreesAndShortestPaths on main cites Proposition 1.9.1 for Veblen's theorem).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `boundary`, `IsFlow` | loop; single edge; triangle | loop: `f e − f e = 0`; single edge: boundary `±f e`, flow only if `0`; triangle `ℤ`-flows = multiples of cycle flow | sound | none |
| `sum_mul_boundary` | one edge `x→y` | left `g x·f − g y·f`; right `(g x − g y)·f` | sound | none |
| `isFlow_reorient_iff` | two vertices, parallel edges `e_i`, `i ∈ ℕ`, `f = 1`, reverse `e_0` | `o`: boundaries `0, 0`; `o'`: boundary at `x` is `0 − (−1) = 1` | false without finite `E` | R01 |
| `IsFlow.eq_zero_of_isBridge` | cut `S` with one crossing edge | sum of boundaries over `S` is `±f e`, so `f e = 0` | sound | none |
| `IsCycleEdgeSet` | loop; two parallel edges; one edge back and forth | supports `[x,x]`, `[x,y,x]`: tails nodup, cycles; `[e,e]` not nodup, excluded | sound | none |
| `isFlow_zmod_two_iff`, Veblen | loop in `F`; `F = ∅` | loop contributes `0` to boundary and is ignored by evenness; `n = 0` family for `∅` | sound | C01 |
| Flow polynomial (2.1) | cycle `C_m` incl. `m = 1`; three parallel edges; `K₄` | `X − 1`; `(X−1)(X−2)`; `(X−1)(X−2)(X−3)`: `0` at 3, `6` at 4, matching TuttePolynomialAndArrangements 4.5 Checks | sound; absent in Lean; two owners | R02, R03 |
| `hasNowhereZeroFlow_zmod_iff` | `k = 1`; `k = 0` (README) | `k = 1`: both sides "no edges"; `k = 0`: triangle has `ℤ`-flow, `|f| < 0` impossible | Lean sound; README lacks `k ≥ 1` | C02 |
| `hasNowhereZeroFlow_pi_zmod_two_iff` | `k = 0`; `k = 2` | `k = 0`: trivial group, both sides "no edges"; `k = 2`: coordinates are the two even sets | sound | none |
| Cubic 4-flow / 3-colouring | cubic vertex, values `a, b, c ≠ 0` in `(ℤ/2)²` | `a + b + c = 0` forces distinct (`a = b ⇒ c = 0`); three parallel edges: both sides hold | sound | C05 |
| 6-flow, 8-flow (Layer 3) | DeVos–Nurse Theorem 2 read; second factor `B` | case 1 uses an automorphism matching two nonzero values; case 2 needs `|B| ≥ 3` on ≥ 2 parallel edges; both hold for `(ℤ/2)²` | sound | C03 |
| Flows to covers (4.4) | nonzero `v` in `𝔽₂²`, `𝔽₂³` | functionals with `φ(v) = 1`: 2 of 3; 4 of 7 | sound | none |
| `not_isCycleDoubleCover_of_isBridge` | `n = 0`; bridge | `Nat.card = 0 ≠ 2`; bridge on no cycle (pinned `Graph.isBridge_iff_forall_cycle_notMem`) | sound, no finiteness needed | none |
| Reduction to cubic (4.6) | degree-`d` vertex → `d`-cycle; loop at cubic vertex | new vertices: 2 + 1 = 3 edges; loop uses two ends, third edge a bridge | sound | none |
| Label sets (5.3) | vertex with edges `a, b, c`, shift by `t v` | sets `{0,fa}`, `{fa,fa+fb}`, `{0,fc}`; each of `0, fa, fc` in exactly 2; `fc = fa+fb` | sound | none |
| Consistency lemma (5.2) | theta, `K₄`, `K₃,₃`, prism, Petersen, two digons joined; random enumerations | 42, 210, 1092, 1050, 28560, 252 nowhere-zero `(ℤ/2)³`-flows; linear system over `𝔽₂` consistent for all | sound; Oum2026 lines 253–310 read | C04 |
| `exists_isCycleDoubleCover_iff` | empty graph; single edge; Petersen; `K₄` | both sides true; both false; six 5-cycles: `6·5 = 2·15`; four triangles: each edge in 2 | sound | none |

- Downstream use: cycle double cover theorem (README Summary; `exists_isCycleDoubleCover_iff`), 4 clauses: finite multigraph → Mathlib `Graph` with `Finite` instances; bridge → Mathlib `Graph.IsBridge`; cycle → Tau Ceti `Graph.Walk.IsCycle` through `IsCycleEdgeSet` (Conventions 4); double cover → `IsCycleDoubleCover` (Layer 4, item 1). In Lean, elaborates.
- Downstream use: Seymour's 6-flow theorem (README Summary; `hasNowhereZeroFlow_zmod_six`), 4 clauses: orientation → Tau Ceti `Graph.Orientation`; flow → `boundary`, `IsFlow` (Layer 1, item 1); nowhere-zero, orientation-free → `HasNowhereZeroFlow` (Layer 1, item 2); bridgeless → Mathlib `Graph.IsBridge`. In Lean, elaborates. The README names no downstream consumer.
- Source locators checked against the text: DeVos–Nurse Theorems 1–2 and proof; Oum Lemmas 11–12, Propositions 14–15, Theorems 9, 18, 23; bibliographic data of 8 references against the two bibliographies.
- Library declarations opened at the pin: `Graph.IsBridge`, `Graph.incidenceSet`, `Graph.loopSet`, `Graph.IsLoopAt`, `Graph.Inc` (Mathlib); `Graph.Orientation`, `Graph.Walk`, `Graph.Walk.IsCycle`, `Graph.IsEdgeConnected`, `Graph.isEdgeConnected_two_iff_connected_and_forall_not_isBridge`, `Graph.exists_paths_edgeSeparator_card_eq`, `TauCeti.exists_isCirculation_iff`, `Graph.componentCount`, the `SerreGraph` cycle modules (Tau Ceti).
- Cross-roadmap citations resolved: GraphConnectivityAndFlows (§2.1, §6.9, Layers 5 and 8), GraphColouring, on main; TuttePolynomialAndArrangements 4.5, FreeGroupsAndLimitGroups §2.2a, SpanningTreesAndShortestPaths 4.2 read for the overlaps.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (17 theorems). `#check`-level signatures compared with the README: no binder lost; the one mismatch is R01. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded): none of the 17 closes; nothing is padding.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Ownership against open pull requests: searched at their heads for nowhere-zero flows, flow polynomial, cycle double cover, 6-flow, Veblen, cycle space, even subgraph; only the roadmaps named in R03, R04 and C01 share an object.
- Overlap check: read GraphConnectivityAndFlows, MatchingTheory, TuttePolynomialAndArrangements, MinimumCostFlowsAndWeightedBipartiteMatching, GraphSearchStructure, SurfaceTopology; flow polynomial → TuttePolynomialAndArrangements 4.5; integral and binary cycle modules → FreeGroupsAndLimitGroups §2.2a; edge colourings of multigraphs → GraphConnectivityAndFlows §6.9; nothing shared with the others.
- Source independence: 9 passages compared with 2 sources (DeVos–Nurse, Oum), none shared; largest share Diestel, 5 of 21 locators; contents not compared with Diestel, whose text and table of contents could not be read. Layers 1, 4 and 5 have no counterpart in its Chapter 6, and Layer 3 follows a different proof.
- Research link: Layer 3 proves the 6-flow theorem (Seymour 1981) and 8-flow theorem (Jaeger 1979) by DeVos–Nurse (2023); Layer 5 is the cycle double cover conjecture (Szekeres 1973, Seymour 1979) as proved in OpenAI (2026) and Oum (2026), whose §9 lists consequences (Lai–Yu–Zhang, Jamshy–Tarsi). Rests on the README and Oum.

## Not verifiable

- OpenAI (2026), Lemma 2.2 and its conditions (5): the preprint's host is not one I may read from; the mathematics was checked in Oum's exposition and by computation instead.
- Diestel, Chapters 1 and 6 (five locators): no legal copy found.
- Tutte (1949, 1954), Veblen (1912), Seymour (1979, 1981), Jaeger (1979), Kilpatrick (1975), Bermond–Jackson–Jaeger (1983), Szekeres (1973), Zhang (1997): paywalled or not found; attributions agree with Oum's and DeVos–Nurse's bibliographies.
- The declarations listed under "Tau Ceti after the pin" (`Graph.edgeDifferential`, `Graph.edgeDivergence`, `Graph.harmonicCochains`, `Graph.Orientation.reverseOn`, `Graph.EdgeColoring`, `Graph.IsRegularOfDegree`): not at the pin, so not checked.
- The description's claims that the file builds against current Tau Ceti main and that a topics script passes.
- The two formalizations named under Provenance: not read; `Suggested.lean` was not compared with them.

Automatic checks set aside as false positives: the two names reported as this roadmap's own undeclared declarations (the edge form of Menger's theorem and the criterion for 2-edge-connectedness) are declarations of the pinned Tau Ceti, cited as suppliers.

## Source issues

- none

## For the human reviewers

- Scope: the headline cycle double cover theorem rests on an unrefereed 2026 preprint by OpenAI (README line 262), an arXiv exposition (Oum, arXiv:2607.16356v3) and two Lean formalizations; no refereed source states it. I verified the cubic step in Oum and by computation.
- Licence: the OpenAI preprint is on a host I could not classify and was not read; README line 248 says the repository `openai/cdc-lean` states no licence (it is cited, not used).
- Licence: CDC_lean (Apache-2.0; the pull request's author is among its authors) is named as a source; `Suggested.lean` was not compared with it or with `openai/cdc-lean`.
- Not tested: Diestel, *Graph Theory*, has the largest share of the locators (5 of 21); its text and table of contents could not be read, so wording and arrangement were not checked against it.
