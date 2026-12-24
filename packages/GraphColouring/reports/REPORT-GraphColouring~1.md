Triage (claude) of REPORT-GraphColouring~1 at 48a0805
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the third check of §3.1 (Layer 3) of
`TauCetiRoadmap/GraphColouring/README.md`, unchanged on main at `48a0805` (line 282):
"For `Kₙ` every orientation, a tournament, has a directed path through all `n` vertices
(Bondy–Murty, Corollary 10.1, p. 175)." No restriction on `n` is stated in the check, in §3.1 or
in Layer 3. The Conventions of the same README fix the reading:

- under "Graphs": `n` is `Fintype.card V` and "the empty vertex type is allowed"; a graph is
  complete when it is `⊤`. So `K₀`, the graph `⊤` on an empty vertex type, is inside the range of
  the check.
- under "Orientations and directed paths": a directed walk is a Mathlib `Quiver.Path` in
  `TauCeti.DoubledQuiver.OrientedQuiver G o`, and its list of vertices has one more entry than
  its number of arcs; a directed path is a directed walk with no repeated vertex. So every
  directed path has a start vertex and at least one vertex in its list.

**Checked by hand.** For `n = 0` the vertex type is empty. The graph `⊤` has no edge and no dart,
so it has exactly one orientation (the empty set of darts), and the check quantifies over a
nonempty set of orientations. A `Quiver.Path a b` needs vertices `a` and `b`, and there are none,
so that orientation has no directed path whatever, hence none "through all `n` vertices". The
check as written therefore fails at `n = 0`. It is not saved by reading "through all 0 vertices"
as vacuous: the assertion is the existence of a path, and the roadmap's own fourth check of §3.1
relies on the same fact in the other direction ("a single vertex is a directed path with no arc"
on a nonempty type, while the empty type is treated separately).

For `n ≥ 1` the check is right: `K₁` has the trivial path on its one vertex, and for a general
`n ≥ 1` this is §3.1 itself applied with `k = n − 1`. If every directed path had fewer than
`n − 1` arcs, `Kₙ` would be `(n − 1)`-colourable, which it is not since `χ(Kₙ) = n`; so some
directed path has at least `n − 1` arcs, hence at least `n` distinct vertices, hence all of them.

The neighbouring text shows that the omission is a slip and not a convention: the same list of
checks handles the empty type explicitly for `k = 0`, and the Conventions state the values of
`Colorable 0`, `chromaticNumber`, `maxDegree`, `indepNum` on the empty type. The cited source
does not cover `n = 0` either; I did not reread Bondy–Murty Corollary 10.1 for this triage, and
the verdict does not depend on it, since the failure at `n = 0` follows from the roadmap's own
definitions.

`TauCetiRoadmap/GraphColouring/Suggested.lean` pins only `colorable_of_forall_length_lt` and
`exists_isAcyclic_orientation_of_colorable` for Layer 3; neither is affected. The defect is
confined to the prose check.

**Taken from the reporter (read as data).** The declaration named in the report is newer than the
pinned Tau Ceti, so I read it in the diff of TauCeti pull request 68175:
`TauCeti.DoubledQuiver.Orientation.isGreatest_nodupPathLengths_top` takes `[Fintype V]`, an
orientation `o` of `(⊤ : SimpleGraph V)` and `hV : Fintype.card V = k + 1`, and concludes
`IsGreatest (nodupPathLengths (OrientedQuiver _ o)) k`. The hypothesis `card V = k + 1` is
exactly `n ≥ 1`, and the conclusion (a repetition-free directed path with `k` arcs, the maximum)
is the check for `n = k + 1`. This agrees with the hand argument above; the verdict rests on that
argument, not on the name.

## Correction

Layer 3, §3.1, **Checks**, third item, in `TauCetiRoadmap/GraphColouring/README.md`: restate the
check with the hypothesis `n ≥ 1` and record the empty case, for instance:

- For `n ≥ 1`, every orientation of `Kₙ`, a tournament, has a directed path through all `n`
  vertices (Bondy–Murty, Corollary 10.1, p. 175). For `n = 0` the one orientation of `K₀` has no
  directed path at all, since a directed path has a starting vertex.

No other item changes: the statements of §3.1 and §3.2, the other checks, the Examples of
Layer 3 and `TauCetiRoadmap/GraphColouring/Suggested.lean` are correct as written.
