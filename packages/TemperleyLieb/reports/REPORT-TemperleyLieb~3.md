Triage (claude) of REPORT-TemperleyLieb~3 at 3fd8c0f
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/TemperleyLieb/README.md` §2.1 (Layer 2, "The diagram
category") describes the composite `f ≫ g` of `f : n → m` and `g : m → p` and says: "The middle
points have degree at most two in the union of the two matchings, so its components are paths and
cycles, and the new circles are the cycles." The anchor is unchanged on main at `3fd8c0f` (README
line 311). The same item gives as its route "Mathlib's `SimpleGraph` connectivity" and lists
`SimpleGraph` under *Needs*, so the graph a formaliser is directed to is a simple graph on the
points of the three rows. `TauCetiRoadmap/TemperleyLieb/Suggested.lean` is not involved: the
sentence is explanatory text of §2.1 and is the only statement of the characterisation.

What I checked myself.

- The mathematics, by hand. In the stack, each outer point (bottom row of `f`, top row of `g`) lies
  on one arc, and each middle point lies on exactly one arc of `f` and exactly one arc of `g`. As a
  multigraph (the arcs of `f` and of `g` kept as separate edges), every middle point has degree
  exactly 2 and every outer point degree 1, so the finite components are paths with two outer ends
  and closed curves all of whose points are middle points; the closed curves are the new circles.
  In that reading the sentence is right, with a closed curve through two points being a 2-cycle
  made of a doubled edge.
- The sentence fails for the union as a set of edges, which is what a `SimpleGraph` is. When an arc
  of `f` and an arc of `g` join the same two middle points, the two arcs are one edge; the component
  is two vertices and one edge, both of degree 1, and it is a path, not a cycle. Pinned Mathlib,
  `Mathlib/Combinatorics/SimpleGraph/Paths.lean`: `SimpleGraph.Walk.IsCircuit.three_le_length`
  states `3 ≤ p.length` for a circuit `p : G.Walk v v`, and a cycle is a circuit, so a simple graph
  on two vertices has no cycle.
- Counterexamples inside §2.1's own Checks. `cup ≫ cap`: the middle row has two points, joined by
  the arc of `cup` and by the arc of `cap`; the Check says the composite has one circle, and the
  simple graph is a single edge with no cycle. `e₁ ≫ e₁` on two strands: the top arc of the first
  `e₁` and the bottom arc of the second join the same two middle points, the Check says one circle
  is formed, and again the component is a single edge. So with "cycles" read in the simple graph
  the item names, the count of new circles would be 0 in both Checks, contradicting them.
- The degenerate case is not excluded by planarity or by any hypothesis of §2.1; it is the generic
  small case (every `eᵢ ≫ eᵢ`).

What I take from the reporter, read as data in TauCeti pull request 67899 (merged; newer than the
pinned Tau Ceti, where `TauCeti/Combinatorics/PlanarMatching/Compose.lean` has `circles_comp` and
`PlanarMatching.glueMiddleCircles` but no `closedComponents`). I read the statements in its diff and
did not elaborate them:

- `TauCeti.PerfectMatching.glueGraph D E : SimpleGraph (α ⊕ β ⊕ γ)` for perfect matchings `D` of
  `α ⊕ β` and `E` of `β ⊕ γ`, adjacency being "joined by an arc of `D` or by an arc of `E`";
  `TauCeti.PerfectMatching.closedComponents D E`, the set of connected components `C` with
  `C.supp ⊆ Set.range fun j => .inr (.inl j)` (all points on the common side).
- `TauCeti.TLDiagram.circles_comp_eq_add_ncard_closedComponents`:
  `(f.comp g).circles = f.circles + g.circles + (f.rowMatching.closedComponents g.rowMatching).ncard`,
  and `TauCeti.TLDiagram.glueMiddleCircles_append_eq_ncard_closedComponents`, the same count for
  `glueMiddleCircles m (f.matching.append g.matching)`. These state the correct characterisation
  and agree with the hand analysis above.
- The closing `example` of `TauCeti/Combinatorics/PlanarMatching/Strand.lean` states that
  `cup.rowMatching.closedComponents cap.rowMatching` has one element and that no walk of
  `cup.rowMatching.glueGraph cap.rowMatching` is a cycle, which is the counterexample worked above.

Conclusion. The sentence is right for the multigraph and wrong for the simple graph that the same
item names as its route and under *Needs*; "the union of the two matchings" does not say which is
meant, and a union of edge sets is the simple graph. Right in substance but imprecise: confirmed.
The other clauses of §2.1 (the matching of the composite, the circles being those of `f`, of `g`
and the closed components formed in the middle, associativity and the identity
`c(f, g) + c(f ≫ g, h) = c(g, h) + c(f, g ≫ h)`) are not affected.

## Correction

Layer 2, §2.1 of `TauCetiRoadmap/TemperleyLieb/README.md`, the one sentence at the anchor; nothing
is deleted and `TauCetiRoadmap/TemperleyLieb/Suggested.lean` is unchanged.

It should say: in the graph on the points of the three rows whose edges are the arcs of `f` and the
arcs of `g`, each outer point lies on one arc and each middle point lies on one arc of `f` and one
arc of `g`. Its connected components are therefore of two kinds: those containing an outer point,
which are paths joining two outer points (the strands of the composite), and those all of whose
points lie in the middle row. The new circles are the components of the second kind. They are
identified by their points, not as cycles of the graph: when an arc of `f` and an arc of `g` join
the same two middle points (as in `cup ≫ cap` and in `e₁ ≫ e₁`) the closed curve is a single edge
of a simple graph, which has no cycle of length below three; only in the multigraph that keeps the
two arcs as separate edges is every such component a cycle.

Items this changes:

- Layer 2, §2.1, body: the sentence "The middle points have degree at most two in the union of the
  two matchings, so its components are paths and cycles, and the new circles are the cycles" is
  restated as above.
- Layer 2, §2.1, *Route* and *Needs* (optional, same file): the `SimpleGraph` route may name the
  components by `SimpleGraph.ConnectedComponent` and its support, which is the notion the restated
  sentence uses; once the Tau Ceti pin includes pull request 67899, *Needs* may cite
  `TauCeti.PerfectMatching.glueGraph`, `TauCeti.PerfectMatching.closedComponents` and
  `TauCeti.TLDiagram.circles_comp_eq_add_ncard_closedComponents` as the Tau Ceti form of the
  restated sentence.
- Layer 2, §2.1, Checks: they stand as written; a clause may be added to the first that the circle
  of `cup ≫ cap` is a closed component with two points and one edge.
