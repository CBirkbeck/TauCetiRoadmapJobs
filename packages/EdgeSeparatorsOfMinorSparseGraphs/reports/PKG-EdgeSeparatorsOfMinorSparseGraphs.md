# PKG-EdgeSeparatorsOfMinorSparseGraphs

The accepted design (REV-DESIGN~5, accepted, 0 findings) is written out as
`packages/EdgeSeparatorsOfMinorSparseGraphs/README.md`, `Suggested.lean`, `metadata.toml`, with one
supplier addition, PlanarMaps §1.8 (`additions/deleting-and-contracting-an-edge-of-a-map.md` and
`.lean`, recorded in `additions.json`). `design/plan.json` is unchanged (its `gaps` list is empty).

## What changed against the design

1. **Design 3.5 became the supplier addition PlanarMaps §1.8.** The filed text writes the deletion
   and contraction of an edge of a map as an "Addition to PlanarMaps §1.2", PlanarMaps is an active
   roadmap on main, and the design itself said 3.5 "belongs with PlanarMaps Layer 1" (REV-DESIGN~4
   C01 called the move correct; FIX-DESIGN~4 deferred it to the package stage, the first stage that
   can write `additions/`). The brief's rule for a general statement whose home is a roadmap on main
   is an addition, so the unit is written in PlanarMaps' style and carrier (`CombinatorialMap D`,
   `facePerm`, `faceCount`, `vertexCount`, `edgeCount`, `eulerChar`, `genus`, `IsConnected`) as
   `### 1.8 Deleting and contracting an edge`, the next free id after `### 1.7 Plane trees as maps`
   (no "1.8" occurs in PlanarMaps' README). Its Lean declarations (`IsFirstReturn`,
   `CombinatorialMap.componentCount`, `.totalGenus`, `.IsEdgeDeletion`, `.IsEdgeContraction`,
   `.two_mul_totalGenus`, `.edgeDeletion_spec`, `.edgeContraction_spec`) are fully qualified,
   because the worker appends them after PlanarMaps' closing `end TauCetiRoadmap.PlanarMaps`, and use
   the predicate style of PlanarMaps 1.7 and 3.5 (no first-return map is constructed as data). In
   this README, 3.1 and 3.3 cite it; Layer 3 now has 3.1–3.4. Every statement, route and Check of
   design 3.5 is in the unit (the vertex counts of the deletion and contraction, which the design
   stated only in its route, are now clauses).
2. **The SurfaceTopology comparison lost the name.** The full gate refuses any mention of a
   roadmap on the brief's never-cite list (`dropped=1` on the 3.1 comparison paragraph). The
   comparison is kept as mathematics: rotation genus 0 is planarity by plane maps (Euler
   characteristic twice the number of components, one face per isolated vertex), and at g = 0 the
   edge bound, minor closure, excluded K₅ and (3, 0)-sparsity follow. See the filed-text row §3(d).
3. **9.3** now states the filed form a·e(P) ≤ n + 2g·K beside the stronger n + g·K.
4. **Conventions.** "Formal statements" rewritten for the Lean file actually written (headlines
   2.1, 2.2, 3.4, 5.3(a), 7.4, 9.2, 10.2(a)–(c); the minor relation restated as `HasMinor`, not as a
   structure named `MinorModel`, so that the README's `IsMinor.trans`, `IsMinor.of_injective` stay
   unambiguously the supplier's). The vertex and edge types are V and E (the design's α, β clashed
   with the reals β, γ of Layer 10). A sentence says the 2.1 consequence is stated for every
   multigraph, finite or not (the Lean statement has no finiteness hypothesis, and none is needed).
   The OAI26lib bullet no longer claims a comparison in 3.1 (there is none; the genus-sparsity
   class is compared in Scope and ownership).
5. **Summary.** § ids removed from the "Within Tau Ceti" list (the brief wants no locators there);
   the end-goal sentences are the accepted ones.
6. **Lean names attached** to the README items they state (1.1, 2.1, 2.2, 3.1, 3.4, 4.1, 5.3(a),
   7.4, 9.2, 10.2(a)–(c)). 4.1 gains the threshold forms "leaves flaps/components of weight at most
   a" that Layer 10 already used (εW). 10.2(c) is split into its edge form (Lean-stated) and its
   vertex form, both kept as targets.
7. **Applied review notes.** REV-DESIGN~5 had none blocking; its one remark (core = true) is in
   `metadata.toml` (`topic = "math.CO"`, `core = true`, as GraphConnectivityAndFlows and PlanarMaps
   on main).
8. `sources.toml`: Diestel6Ch7 `cited_for` updated from the filed "2(a)" to "2.1" (entry otherwise
   untouched, still waived). No new source.

## Headline theorems

| headline | README | Lean |
|---|---|---|
| Mader's density bound: t ≥ 3, n ≥ 1, e ≥ 2^(t−3)n ⇒ K_t minor | 2.1 | stated, `hasMinor_completeGraph_of_two_pow_mul_card_le` |
| No H minor (H simple on t ≥ 3 vertices) ⇒ (2^(t−3), 0)-minor-sparse | 2.1 | stated, `isMinorSparse_of_not_hasMinor` |
| Alon–Krivelevich–Sudakov: d ≥ d₀, e ≥ dn ⇒ K_s minor for s ≤ d/(10√ln d) | 2.2 | stated, `exists_hasMinor_completeGraph_of_density` |
| Rotation genus ≤ g ⇒ (3, 2g)-minor-sparse, no K_h minor for (h−3)(h−4) > 12g | 3.4 | stated, `isMinorSparse_of_hasRotationGenusLE` |
| Alon–Seymour–Thomas: no K_h minor ⇒ balanced vertex separator ≤ h^(3/2)n^(1/2) | 5.3(a) | stated, `exists_balanced_vertex_separator` |
| Joret–Lochet–Seweryn: no K_t minor, degree ≤ Δ ⇒ balanced edge separator ≤ (t−1)⌊√((t−3)mΔ)+Δ⌋ | 7.4 | stated, `exists_balanced_edge_separator` |
| Partition theorem: connected parts ≤ K, a·e(P) ≤ n + Kk/2 for every admissible k | 9.2 | stated, `exists_connected_partition` |
| Recursive division, weighted vertex / weighted edge / size (edges) | 10.2(a)–(c) | stated, `division_weighted_vertex`, `division_weighted_edge`, `division_size_edge` |

Every headline is statable at the pins; none is named in the docstring as not statable. Not
restated in Lean, as not headlines: the minor form 1.2 (an equivalence of definitions), the
passages of Layer 4, the haven theorem 5.2 (the route of 5.3), tree decompositions and the
line-graph theorems [JLS] Theorems 2–3 (7.3, the route of 7.4), 7.1 (5.3 composed with 4.2(a)),
7.5, merging rounds and their iteration (8.1–9.1, the route of 9.2), and the instances 9.3, 10.3.
Definitions kept only to state them: `HasMinor`, `IsConnectedFamily`, `quotientGraph`,
`IsMinorSparse`, `dartReversal`, `IsRotationSystem`, `twiceRotationGenus`, `HasRotationGenusLE`,
`totalWeight`, `FlapsWeighAtMost`, `ComponentsWeighAtMost`, all with real bodies on Mathlib's
`Graph`/`SimpleGraph` and Tau Ceti's `Graph.Connected`, `TauCeti.orbitCount`,
`Graph.nonloopIncidenceCount`.

## Elaboration

`lake env lean packages/EdgeSeparatorsOfMinorSparseGraphs/Suggested.lean` (from the content
checkout): exit 0, **10** warnings `declaration uses 'sorry'` (the 10 theorems), no other message.
Header: `module`, then four `public import`s (`Mathlib.Analysis.SpecialFunctions.Pow.Real`,
`TauCeti.Combinatorics.Graph.Connectivity.Component`, `TauCeti.Combinatorics.Graph.Incidence.Basic`,
`TauCeti.GroupTheory.Perm.OrbitCount.Basic`), the list `#min_imports` printed, re-elaborated
after. No `set_option`, no sorry'd data, no `variable` block: every declaration carries its binders.

`#check @name` for all 21 declarations, in one scratch file, elaborated once; every elaborated type
was compared with its README statement. Changes it prompted: none to the statements; it confirmed
that `exists_hasMinor_completeGraph_of_density` quantifies the graph's universe inside the
existential, that `exists_connected_partition` keeps K as a `let`, and that every weight hypothesis
is in the signature (`hw`, `hw'`, `hwε`).

The addition's Lean was elaborated against a scratch copy of PlanarMaps' `Suggested.lean` up to the
end of its Layer 1 (lines 1–407, without the import of the unbuilt
`TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested`, which Layer 1 does not use), closed with
`end TauCetiRoadmap.PlanarMaps`, followed by the addition, as the worker places it: no error, the
three new theorems each with one `sorry` warning. The full PlanarMaps file was not elaborated (its
BGW import is not built at the pin).

## Checks run

- Dependency check: `depcheck: 70 roadmaps, 253 edges, 0 problem(s)` (no UPWARD, CYCLE or moved
  line; earlier the same day 69 roadmaps, 250 edges, as the index changed).
- Section check: `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD,
  NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. The Needs lines of 3.1 and 3.3 cite the
  addition as `PlanarMaps Layer 1 (deleting and contracting an edge of a map, the section this
  roadmap adds at the end of that layer)`, a layer on main; the exact `PlanarMaps §1.8` stands in
  the layer guide, routes, Dependencies, Scope and contracts. This is a departure from the brief's
  `§` form on Needs lines, forced by the section check, which applies no addition: the exact id
  there would read as UNRESOLVED.
- `roadmaps resolve` on the README: one lead, `PlanarMaps §1.8: PlanarMaps has no 1.8 (checked main,
  #7229)`, the section this package adds; no Lean name found nowhere.
- Worker checks (worker python, `-I`): `additions.package_problems(...) == []`;
  `additions.apply_package(...)` applies the unit as `### 1.8` after `### 1.7` and before
  PlanarMaps Layer 1's `### Examples`, and its Lean after the file's last line, with
  `supplier_addition(...).problems == []`.
- Full gate on a throwaway shared clone of the content checkout with the package placed and the
  addition applied (`gate <clone> EdgeSeparatorsOfMinorSparseGraphs --base 18fd259…`): all counters
  0, `OK` (the first run had `dropped=1`, fixed as above).

## Supplier citations of changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | PlanarMaps §§1.1 and 1.2 | yes, main | yes | carrier, faces, `eulerChar`, `genus`, χ ≤ 2c |
| 3.1 | PlanarMaps §1.8 (Needs: PlanarMaps Layer 1) | added by this package | yes | total genus c − χ/2; deletion of a parallel edge does not raise it |
| 3.3 | PlanarMaps §1.8 (Needs: PlanarMaps Layer 1) | added by this package | yes | deletion and contraction of a non-loop edge, total genus monotone / fixed |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | minors in steps |
| PlanarMaps §1.8 (unit) | PlanarMaps 1.1, 1.2 | yes, main | yes | cells, `eulerChar`, components as monodromy orbits, `IsConnected.eulerChar_le_two` |
| PlanarMaps §1.8 (unit) | Tau Ceti SwapFactors, EulerCharacteristic | yes, pin (`SwapFactors.lean` 306, 332, 371; `EulerCharacteristic.lean` 112, 137) | yes | swap merges/splits cycles; χ even, χ ≤ 2c |

The other citations are the design's, unchanged and re-confirmed by the two gates and `resolve`.

## Supplier addition

| slug | supplier | layer | id | title |
|---|---|---|---|---|
| deleting-and-contracting-an-edge-of-a-map | PlanarMaps | Layer 1: combinatorial maps | 1.8 | Deleting and contracting an edge |

- It rests only on PlanarMaps 1.1–1.2, Mathlib and Tau Ceti (no other roadmap), so it creates no
  cycle. It cites no source (the design's 3.5 was "written here"); the statement is derived in its
  route from the sections and lemmas on its Needs line.
- It carries no record line and no gap wording.
- For the maintainer: PlanarMaps' "Not treated here" lists "maps of positive genus beyond the
  definitions of Layer 1 (their enumeration, …)". The new unit concerns maps of any genus at the
  level of Layer 1's own definitions (cells, Euler characteristic, components), not their
  enumeration, and PlanarMaps 3.5 uses its first-return rotation for the root edge. I read it as
  inside that scope; a reviewer of PlanarMaps may judge otherwise.
- Open PR #7229 changes PlanarMaps text (wording of Layer 1 citations, Scope); it keeps ids
  1.1–1.7 and `### Examples` of Layer 1 where they are, so the unit applies at either head.
  NoPatchRuleByDiagonalizationPartII's board target also plans an addition to PlanarMaps Layer 1;
  if both are written, the second to merge renumbers its addition and its citations.
- Not written in the package (the package format holds the unit only): an entry for this roadmap
  in PlanarMaps' `## Downstream consumers`, which the port may add.

## Duplication sweep and ownership

By object, against main, the open roadmap pull requests (`roadmaps grep`), the board packages and
the pins:

- Minor-sparsity, balanced vertex/edge separators, havens, coveys: no match on main or in any open
  pull request. Tau Ceti's `Graph/Connectivity/Separator.lean` and
  `SimpleGraph/Connectivity/SetSeparator.lean` are terminal (Menger) separators, a different
  notion; the connecting lemma 5.1 is not stated there.
- Graph minors: none in Mathlib or Tau Ceti at the pins (only `Matroid.IsMinor`);
  LaplacianSpectraAndSpanningTrees §11.3 owns them and is cited; the Lean file restates the
  relation only to state the headlines.
- Treewidth and tree decompositions: mentioned on main only as exclusions
  (GraphConnectivityAndFlows Scope, PerfectAndChordalGraphs Scope, also at the head of its revision
  #7215) or in titles; none in the pins. Layer 6 keeps them.
- Rotation systems: PlanarMaps owns the map carrier (cited); Foams 2.4 and KhovanovHomology 1.6
  (main) state a componentwise Euler test for rotation systems of webs and planar diagram codes, a
  narrower object; Tau Ceti's `RibbonGraph` is bipartite ribbon graphs (dessins). No rotation genus
  of graphs elsewhere. IncidenceGeometryAndTheCrossingLemma (#3375) mentions rotation systems only
  in a comparison.
- Strong product: LovaszThetaFunction §3.1 (cited, as the design had). Isoperimetric constant: Tau
  Ceti `SimpleGraph.isoperimetricConstant` (cited through ExpanderGraphs §1.1).
- Map surgery (design 3.5): no first-return or edge contraction of maps elsewhere; moved to
  PlanarMaps §1.8 as above.

Removals: design 3.5, from this roadmap to PlanarMaps §1.8 (an ownership move, not a duplicate).
No other statement is removed. Notions moved down from later roadmaps: none. Ownership against
the open pull requests was checked with `roadmaps grep` over all 421 open heads.

## Adversarial pass

Computed with two scratch scripts of my own (`maps_check.py`, `adversarial.py`, models written from
the definitions, not from the design's text) and the Lean elaborator.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 minor-sparse (family form) | K₄, 2×K₄, W₆, C₅, K₄−e, K_{1,3}, K₅ | least k at c = 1: K₄ 2, 2×K₄ 4, C₅ 0, K₄−e 1, K_{1,3} 0, K₅ 5; W₆: 0 at c = 2, 4 at c = 1 | Checks of 1.1, 1.3, 1.4 hold (subfamily pitfall: K₅ + isolated needs k = 5 > 0) | none |
| 1.1 Lean `IsMinorSparse`, empty family | S = ∅ | 0 ≤ c·k | needs c·k ≥ 0, true for c, k ≥ 0 as in every theorem | none |
| 1.4 Kₙ threshold | n = 2…6 at c = (n−1)/2 and c − 0.01 | least k 0, and > 0 (0.041…0.024) | n − 1 ≤ 2c exact | none |
| 2.1 Mader | 400 random graphs n ≤ 7, t = 3, 4 | 146 instances meeting e ≥ 2^(t−3)n, 0 without a K_t minor | holds | none |
| 2.1 route (minimal minor) | t → t+1, d = 2^(t−2) | contraction: e − 1 − τ < d(n − 1) = e − d ⇒ τ ≥ d; nbhd min degree ≥ d ⇒ e ≥ 2^(t−3)·|N| | consistent | none |
| 2.2 consequence arithmetic | t = 3, 4, 5, 10, 100, 10⁵ | d = 63, 95, 127, 304, 4292, 6786141; ratio 3.095, 4.452, 5.770, 12.71, 148.4, 171101 ≥ t; d ≤ t⁴ all | holds | none |
| 2.2 Lean, s = 0 | K₀ | `HasMinor G (completeGraph (Fin 0))` true (empty branch family) | consistent with the source (≥ d/(10√ln d) vertices) | none |
| 3.1 genus distributions | K₄, K₃,₃, K₅, dipole×3, K₂, K_{1,3}, edgeless n = 3 | {0:2,1:14}, {1:40,2:24}, {1:462,2:4974,3:2340}, {0:2,1:2}, {0:1}, {0:2}, {0:1} | table and Checks agree | none |
| 3.1 Lean `twiceRotationGenus` | K₄ planar, K₂, edgeless n | 2−4+6−4 = 0; 2−2+1−1 = 0; 2n−n+0−(0+n) = 0 | isolated vertices must count in F | none |
| 3.3 contraction lowers genus | K₃,₃ / e | 96 rotation systems, {0:2,1:58,2:36} | Check holds | none |
| 3.4 excluded K_h | g = 0…5 | h = 5, 8, 9, 11, 11, 12; (h−3)(h−4) = 2, 20, 30, 56, 56, 72 > 12g; at g = 1, h = 7: 12 = 12 not excluded | holds; "in particular" h need not be least (g = 3: h = 10 also excluded) | none |
| 3.4 Lean, infinite V(G) | junk Nat.card | rotation defect 0 for any graph with a one-orbit rotation | false without finiteness, so `hV : V(G).Finite` kept | none |
| PlanarMaps §1.8 faces/vertices/genus | 20,000 random maps ≤ 6 edges, degree-1 ends forced in 30% | 80,116 non-loop deletions and as many contractions; F, V, E, total genus, components all as stated; 0 failures | holds | vertex clauses added from the route |
| PlanarMaps §1.8 loop exclusion | single loop | F = 2 → 0, formulas give 1 and 2 | hypothesis `¬ σ.SameCycle d (α d)` needed | none |
| PlanarMaps §1.8 hand Checks | single edge, triangle, theta (same / opposite orders), P₄ | F 1→0/0; 2→1, digon 2; γ 1→0 (deletion), 1 (contraction); c 1→2, γ 0 | holds | P₄ Check reworded (truncated `genus` is junk −1 → 0) |
| 4.2(a) needs w(x) ≤ W/2 | edge, w = (1, 0) | least vertex sep 1, no edge sep | Check holds | none |
| 4.2(c) vs W/2 | K₃ uniform | least W/2-separator 2; {a} gives sides 2 ≤ 2, 0 | Check holds | none |
| 4.3 stars | K_{1,n−1}, n = 2…8 | least edge sep 1,2,2,3,3,4,4 = ⌈n/2⌉; vertex sep 1 | holds | none |
| 4.3 isoperimetric | K_{1,3}, K₄, P₁₀₀ | i = 1 ≤ 1.5; i = 2 ≤ 3; i(P₁₀₀) = 0.02 | holds | none |
| 4.3/7.5 K₄ weights | (1,1,1,1), (1,1,1,0) | least edge sep 4, 5 | Check holds | none |
| 5.3 complete graphs | K₁…K₇ uniform | least vertex sep 1,1,2,2,3,3,4 = ⌈n/2⌉ ≤ (n+1)^1.5 n^0.5 (2.83…59.9) | holds; h = 1 forces V = ∅ | none |
| 5.3 constant | h = 5 | 5^(3/2) = 11.1803 | holds | none |
| 7.4 reading of the formula | K_{1,100}, t = 3 | need ≥ 51; bound 2⌊0+100⌋ = 200; Δ under the root: 20 (false) | Check holds | none |
| 7.4 Lean, W = 0 / m = 0 | — | all components weigh 0 ≤ 0; F = ∅, bound (t−1)Δ ≥ 0 | holds | none |
| 7.5 K₄ planar bounds | n = 4, Δ = 3 | 4⌊√72 + 3⌋ = 44; (e): 27 and 27 | holds | none |
| 7.5(e) limit | t = 3, Δ = 2 | 12/n: 3 at n = 4, 0.12 at n = 100 | tends to 0 | none |
| 8.1–8.3 merging rounds | 1,500 random multigraphs (n ≤ 7, deg ≤ 5, loops, n+2 labels with empty parts), C ≤ 5, Q ≤ 3, c ∈ {0.5, 1, 2, 3.7}, k least | f∘f = f, (H), (L), empty parts centres, (b)–(e), both (f) inequalities in 6,475 cases: 0 failures | holds | none |
| 8.1 path a–b–c | Q = 1 | loads 2, 3, 2; C = 4 merges, C = 2 does not | Check holds | none |
| 9.2 constants | c = 3, Δ = 4, a = 10; Δ = 0 | b = `Nat.clog 2 40` = 6, R = 144, K = 13^144·41; Δ = 0: b = R = 0, K = 1 | holds | none |
| 9.2 decay | c = 1, 2, 3, 10, 100, 200 | (1−1/(8c))^(8c) = 0.34361, 0.35607, 0.36008, 0.36557, 0.36765, 0.36776 < 1/2 | holds | none |
| 9.2 route constant | C = 4c, Q = a | c/(Q(C−2c)) = 1/(2a); a·λ^R·e(G) ≤ n/2 ⇒ a·e(P) ≤ n + Kk/2 | holds; implies filed n + Kk | none |
| 9.3 loose constant | K₆, c | least k at c = 2: 1.5; at c = 2.5: 0 | Check holds | filed n + 2gK added |
| 9.1 collection constants | C = 1024, c = 100 | λ^4096 = 0.039954 < 1/16 | holds | none |
| 10.1 series / dyadic | Σ2^(−j/2); J = 1…7 | 3.41421 = 2 + √2; Σ√|D| = 1.41…281.7 < (1+√2)2^J | holds | none |
| 10.2(b) reweighting | heavy v with w(v) > w(D)/2 | w′(v) = w(D) − w(v) = w′(D)/2; others ≤ w(D) − w(v); component of v keeps w(v) ≤ εW | admissible; route sound | none |
| 10.2(c) connectivity | component D of G − F | G[D] ⊇ (G − F)[D] connected; new pieces ⊆ pieces of G[D] − F_D | hypothesis on connected members suffices | none |
| 10.3 constants | rotation genus 0, Δ = 4 | β = 44.7214; (2+√2)β = 152.688; (2+2√2)β = 215.934 | Check holds | none |

Context: no `variable`, so every hypothesis is in its signature; the elaborated types (above) carry
`hV`, `hE`, `hw`, `hw'`, `hwε`, `hε`, `hr`, `hh`, `ht`. Generality: each Lean statement has the
README's generality; the two places where the Lean form is narrower or wider were aligned in the
README (5.3(a) multigraph form is the README's own; 10.2(c) split into edge and vertex forms; 2.1
consequence for every multigraph).

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope, Neighbours, Conventions, status words | Summary, Conventions (incl. *Routes*), Scope and ownership | reworded; the neighbour SurfaceTopology is no longer named (see §3(d)) |
| §1 | 1.1–1.4 | reworded (as accepted) |
| §2 | 2.1–2.2 | reworded (as accepted); 2.1 and 2.2 Lean-stated |
| §3 (definition, (a)–(c)) | 3.1–3.4 | reworded (as accepted) |
| §3(d) | 3.1 comparison paragraph, 3.4 | reworded: the comparison with the planarity of SurfaceTopology Layer 10 is stated as mathematics without the roadmap's name or its declaration names (`isPlanar_of_isMinor`, `edge_bound_of_isPlanar`, `not_isPlanar_K5`), because the full gate's dropped-names check refuses any mention of that never-cite roadmap |
| §3, Addition to PlanarMaps §1.2 | PlanarMaps §1.8 (supplier addition), cited from 3.1 and 3.3 | moved: written as the filed addition to PlanarMaps, at the end of its Layer 1 under the next free id 1.8 (the addition rule appends, never inserts at §1.2); the filed (i), (ii), the root-edge comparison and the computed check are all in the unit |
| §4 | 4.1–4.3 | reworded (as accepted) |
| §5 | 5.1–5.3 | reworded (as accepted); 5.3(a) Lean-stated |
| §6 | 6.1–6.3, 7.1–7.5 | reworded (as accepted); 7.4 Lean-stated |
| §7 | 8.1–8.3 | reworded (as accepted) |
| §8 | 9.1–9.3 | reworded; 9.3 now also states the filed a·e(P) ≤ n + 2g·K; 9.2 Lean-stated |
| §9 | 10.1–10.3 | reworded (as accepted); 10.2(d) keeps the filed form; 10.2(a)–(c) Lean-stated |
| Why it matters (end goal) | Summary, first two sentences | reworded (as accepted) |

No row is `corrected:` (no repair report has one).

## Beyond the filed text

- The Lean acceptance test (21 declarations, 10 theorems).
- In PlanarMaps §1.8: the number of components and the total genus as named definitions, the
  identity 2·totalGenus = 2c − χ with the connected case, uniqueness of the deletion and
  contraction, and their vertex and edge counts (the filed text gives faces only).
- 4.1: the threshold predicates (flaps/components of weight at most a), which Layer 10 needed.
- Everything else beyond the filed text is the accepted design's, as REV-DESIGN~5 lists it.

## Doubts about the filed text

- §3(d) names SurfaceTopology's declarations (`isPlanar_of_isMinor`, `edge_bound_of_isPlanar`,
  `not_isPlanar_K5`) and its Layer 10. SurfaceTopology is on the brief's never-cite list and the
  gate refuses the name, so the comparison is carried as mathematics only (row above). I did not
  open SurfaceTopology for this package.
- §3's addition is filed "to PlanarMaps §1.2"; the addition rule places it at the end of Layer 1
  as §1.8. Its content is unchanged.
- The filed Conventions cite the collection's Lean files by line ("D/SeparatorSpec.lean:42–44");
  the README cites them by file and declaration name, as the accepted design does.

No passage of any fetched text asked for an action; nothing suspicious to quote.
