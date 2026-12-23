Triage (claude) of REPORT-CombinatorialHeegaardFloer~1 at 2caccc4
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/CombinatorialHeegaardFloer/README.md` §4.1 asks to
prove `nonempty_latticeChainHomology_blowUpEdge` "for a negative-definite `P` and every odd value
`ε`", and `TauCetiRoadmap/CombinatorialHeegaardFloer/Suggested.lean` pins it with hypotheses
`hP : P.IsNegativeDefinite`, `h : P.toSimpleGraph.Adj u v`, `hε : Odd ε` only: no hypothesis on the
shape of the graph. The Summary paragraph of the README ("For plumbings the headline is invariance
under Némethi's blow-ups … at a vertex or along an edge") says the same. The text at main is
unchanged from the commit the reporter read.

**Definitions read in the pinned Tau Ceti.** `TauCeti.PlumbingGraph.blowUpEdge` (new vertex of
framing `−1` joined to `u` and `v`, edge `uv` removed, framings of `u`, `v` lowered by one),
`blowUpEdgeCovectorEquiv` / `blowUpEdgeCharacteristic` (value `ε` on the new vertex, `k − ε` at `u`
and `v`, `k` elsewhere), `characteristicWeight` (`χ_k(x) = −(⟨k, x⟩ + x·x)/2`), `intersectionMatrix`
(framings on the diagonal, adjacency off it), the cube weight as the maximum over the cube's
vertices, `latticeDifferentialOnGenerator` (lower and upper faces with `U` to the weight drop), and
`sublevelCubeChains` / `sublevelCubeChainComplex` (chains on cubes of weight `≤ n`). With these, the
degree `−2n` part of the lattice complex is the cubical complex of `S_n` (basis `U^j c` with
`w(c) + j = n`, `j ≥ 0`), which is also what §4.1 itself asks to prove; so
`latticeChainHomology k q ≅ ⊕ₙ H_q(S_n; 𝔽₂)` and an isomorphism of `𝔽₂[U]`-modules in degree `q`
forces equal total `𝔽₂`-dimension `Σₙ dim H_q(S_n)` when these are finite.

**Counterexample, recomputed by me.** `P` = the triangle on `u, v, w`, all framings `−3`. Its
intersection matrix `−3·I + (J − I)` has eigenvalues `−1, −4, −4`, so `P` is negative definite. Take
the canonical covector `k = (1, 1, 1)` (characteristic: `1 ≡ −3 mod 2`) and blow up the edge `uv`
with `ε = 1`: the blow-up `P′` is the 4-cycle `u – e – v – w – u` with framings `−4, −4, −3, −1` (on
`u, v, w, e`) and `k′ = (0, 0, 1, 1)`. I wrote an independent stdlib script (enumeration of the
lattice points of weight `≤ n` in a box whose boundary is checked to be empty, all cubes with every
vertex in the sublevel set, ranks of the cubical boundary over `𝔽₂` by Gaussian elimination) and
obtained the Betti numbers `(b₀, b₁, b₂, …)` of `S_n`:

| `n` | `P` (triangle) | `P′` (edge blow-up, `ε = 1`) | `P′` (`ε = −1`) | vertex blow-up of `P` at `u`, `ε = 1` |
|---|---|---|---|---|
| `≤ −1` | empty | empty | empty | empty |
| `0` | `(2,0,0)` | `(2,0,0)` | `(2,0,0)` | `(2,0,0)` |
| `1` | `(1,0,0)` | `(1,0,1)` | `(1,0,1)` | `(1,0,0)` |
| `2, 3` | `(1,0,0)` | `(1,0,0)` | `(1,0,0)` | `(1,0,0)` |
| `4` | `(1,0,0)` | `(1,0,0)` | not run | not run |

For `P` I also ran `n = 5, …, 30`: `(1,0,0)` throughout; for `P′` with `ε = 1`, `n = 5, 6` give
`(1,0,0,0)`.

So `H₂(S₁(P′, k′); 𝔽₂) = 𝔽₂` and `H₂(S₂(P′, k′)) = 0`: the degree-2 lattice homology of the blow-up
contains a nonzero class killed by `U`, for both `ε = 1` and `ε = −1` (Némethi's value). An
isomorphism of `𝔽₂[U]`-modules would give a nonzero class killed by `U` in
`P.latticeChainHomology k 2 ≅ ⊕ₙ H₂(S_n(P, k))`, hence some `n` with `H₂(S_n(P, k)) ≠ 0`. There is
none for `n ≤ 30` by the computation (and `S₁(P)` is, by hand, the solid unit cube at `0`, with
vertex weights `0, 1, 1, 1, 1, 1, 1, 0`). The computation does not cover `n > 30`; there the
sublevel sets of the positive-definite weight
`χ_k(x) = ½ Σ_{i<j} (x_i − x_j)² + Σ_i x_i(x_i − 1)/2` are the large filled regions and I take their
`H₂` to vanish as in every computed level, without a written proof. Subject to that one point the
headline as pinned is false for this `P`.

Controls with the same script: the vertex blow-up of the same triangle agrees with `P` (column 4,
as the merged vertex theorem requires), and the tree `A₃` (framings `−2`, `k = 0`) and its edge
blow-up with `ε = 1` both give `(1,0,0,…)` for `n = 0..3` and empty below.

**Where the route breaks (checked by hand).** §4.1's route for the edge case is the pullback
`x ↦ x + (x_u + x_v)E_new`. In the triangle the cube at `0` spanning `u, v, w` has the corner `E_w`
(exceptional multiplicity base `0`) and the corner `E_u + E_v` (base `2`) both of the maximal weight
`1`; the fibre term `s(s − ε)/2` is minimal only at two adjacent values of `s`, so no single height
lifts both corners without raising the weight. This is the reporter's account and I verified the
weights.

**Taken from the reporter (read as data in the linked pull request and its merged commit).** The
merged declaration is
`TauCeti.PlumbingGraph.nonempty_latticeChainHomology_blowUpEdge (hP : P.toSimpleGraph.IsBipartite) (ε : ℤ) (hε : Odd ε) (q : ℕ)`
with the same conclusion as the pin; it assumes bipartiteness and does not assume negative
definiteness. I read the statement in the commit; I did not re-elaborate the proof (it is newer
than the roadmap's pin). `TauCetiRoadmap/CombinatorialHeegaardFloer/STATUS.md` on main already
describes the edge result as "blowing up an edge of a bipartite graph", so the README and
`Suggested.lean` are the items out of step.

**Not settled here.** Whether a weaker hypothesis than bipartiteness suffices (the counterexample
only shows that some hypothesis excluding the triangle is needed). And §4.2: its edge-blow-up
invariance is stated "under the source's graph and negative-definiteness hypotheses (Némethi
§3.4)"; I did not re-read Némethi §2 for whether cyclic graphs lie in that domain. If they do, the
same example bears on §4.2 in genus zero, since `H₂(S₁(P′); 𝔽₂) ≠ 0` forces `H²(S₁(P′); ℤ) ≠ 0`
by universal coefficients while `S₁(P)` is contractible.

## Correction

- **Layer 4, §4.1** (`TauCetiRoadmap/CombinatorialHeegaardFloer/README.md`): restate the edge
  headline with the hypothesis that the graph of `P` is bipartite
  (`P.toSimpleGraph.IsBipartite`; every tree qualifies), keeping the vertex headline as it is:
  "`nonempty_latticeChainHomology_blowUpVertex` (blow-up at a vertex, valence one), for every `P`
  of the stated domain, and `nonempty_latticeChainHomology_blowUpEdge` (blow-up along an edge,
  valence two) when the graph of `P` is bipartite". The route sentence for the edge case should say
  that the pullback along the total transform does not by itself respect weights, and that a height
  chosen cube by cube exists on a bipartite graph because a corner below the edge and a corner above
  it are never both of maximal weight. Add to the **Checks** a negative control: the triangle with
  framings `−3`, `k = (1, 1, 1)`, `ε = ±1`, edge `uv`: `H₂(S₁) = 𝔽₂` for the blow-up and `0` for the
  triangle, so the edge statement fails on an odd cycle although `P` is negative definite. Add
  Mathlib `SimpleGraph.IsBipartite` to *Needs*.
- **Summary** (same file, the paragraph "For plumbings the headline is invariance under Némethi's
  blow-ups"): say "at a vertex, or along an edge when the graph is bipartite (in particular a
  tree)".
- **`TauCetiRoadmap/CombinatorialHeegaardFloer/Suggested.lean`**,
  `nonempty_latticeChainHomology_blowUpEdge`: add `(hb : P.toSimpleGraph.IsBipartite)` (with the
  Mathlib import for bipartite graphs) and amend the docstring accordingly. The hypothesis
  `hP : P.IsNegativeDefinite` may stay (the roadmap's stated domain) or go (the merged Tau Ceti
  theorem does not use it); either is a true statement.
- **Layer 4, §4.2 and the L.1 row of the conventions table** (same file): a person should check
  Némethi's standing graph hypothesis for Proposition 3.4.2 and, if cyclic graphs are admitted
  there, restrict the valence-two case of §4.2 in the same way; the README must not assert the
  edge case on graphs with odd cycles on the strength of a verification the source leaves to the
  reader.
