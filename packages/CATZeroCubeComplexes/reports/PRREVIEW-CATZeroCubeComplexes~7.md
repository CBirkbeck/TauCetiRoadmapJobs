# Review of CATZeroCubeComplexes (pull request #7208 at 22767a3)
**Verdict:** needs changes

**Summary.** Changes are needed, for one statement: the second form of rank rigidity in §7.6 offers "a product of two cube subcomplexes" as an alternative, which every complex satisfies, so the dichotomy as written says nothing; the factors must be unbounded. The three findings of the previous review are repaired, and so are its small correction and its format note. Beside the finding there are one small correction and one format note, neither blocking. Nothing is left for a human to decide beyond the deferred `core = true` line.

## R01 (P2) — The second statement of rank rigidity in §7.6 is satisfied by every complex, because its product alternative does not ask the factors to be unbounded

In the rank rigidity item of §7.6, `TauCetiRoadmap/CATZeroCubeComplexes/README.md`, lines 1146–1148, the text reads: "then either X is a product of two cube subcomplexes or every hyperplane of X is skewered by a contracting isometry in Γ". Every cube complex is the product of itself with a point, so the first alternative always holds and an implementer who states the theorem as written proves nothing. The sentence after it ("the same conclusion holds even if Γ fixes a point of `∂X`") inherits the defect.

The roadmap's own derivation needs the stronger reading. Lines 1151–1156 deduce the first statement (Theorem A) from this one applied to the essential core Z, saying "A product decomposition of Z gives one of `Y = Z × C` into two unbounded factors". With the trivial decomposition `Z = Z × point` this gives `Y = Z × C` with C bounded, and the deduction fails. Instances: for ℤ translating the line (essential, cocompact, irreducible) the intended statement holds by the second alternative, every hyperplane being skewered by the translation; the written one holds already by `line = line × point`. The source has the same wording (CS11, Theorem 6.3, printed p. 31 of the arXiv version; CS11 line 1337), and its proof begins "suppose X is irreducible", so the meaning there is a product with no trivial factor.

Write "X is a product of two unbounded cube subcomplexes" (for an essential action a factor with at least one hyperplane is unbounded, both halfspaces of `ĥ × Z₂` being Γ-deep, so this is the same as asking that neither factor be a point), as the first statement of the item already does.

## C01 — The reference list keeps Druțu–Kapovich with "whose numbering is cited", and no section cites it any more

`TauCetiRoadmap/CATZeroCubeComplexes/README.md`, lines 1786–1787: the entry ends "read in the authors' draft, whose numbering is cited (DK18)". Since Layer 0 now takes the Švarc–Milnor lemma and the Morse lemma from GromovHyperbolicGroups §§1.2 and 3.2, the key DK18 occurs nowhere else in the README, so the entry points a reader at locators that are not there. Drop the entry, or drop the clause about its numbering.

## N01 — In the prose of §0.7 the later section signs read as this roadmap's own

Lines 316–319: "Use GromovHyperbolicGroups §§4.1, 4.3–4.4 for …; §6.1 for infinite-order elements; §§7.1–7.3 for …; and §§8.1–8.2, 9.1–9.2 for …". After the semicolons the bare `§6.1`, `§§7.1–7.3` look like this roadmap's wallspaces and group actions. The `*Needs:*` line of the section is unambiguous; writing "its §6.1", "its §§7.1–7.3" in the prose would match it.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §6.2, lines 887–889, now reads "the supremum of the sizes of finite families of pairwise transverse nonvacuous walls" and "finite maximal families of pairwise transverse nonvacuous walls (HW, Proposition 3.14)"; the one-point wallspace with its vacuous wall is the first Check of the section (dimension 0, empty family).
- R02 — repaired: §5.1, lines 693–697, now reads "CATZeroSpacesPartII §9.4 gives completeness of its intrinsic length metric and makes its inclusion a metric local isometry; CATZeroSpacesPartII §7.1 applies to these complete connected NPC length spaces". The false general sentence is gone, and the cited §7.1 has exactly these hypotheses.
- R03 — repaired: §§0.1–0.7 no longer ask to prove supplier results; each says "Use PolyhedralAndCubicalComplexesDictionary §§…" or "Use GromovHyperbolicGroups §§…" and lists those sections on its `*Needs:*` line. The one statement kept, limit sets of arbitrary subsets in §0.7, is marked as "extending the subgroup statements of GromovHyperbolicGroups §7.3". Scope and ownership says "These are supplier results, not targets of this roadmap".
- C01 — repaired: the Conventions now say "the combinatorial notion of §0.2".
- N01 — repaired: neither docstring of `Suggested.lean` carries a pull-request number.
- The earlier small correction on `core = true` — not repaired: deferred (D01).

## Verified sound

Unqualified Lean names are in `TauCetiRoadmap.CATZeroCubeComplexes`. Values are computed on the instances named; they are tests, not proofs.

| statement | instances tried | computed on the roadmap's side | compared with | result / change |
|---|---|---|---|---|
| §0.2 links and local isometries | boundary 4-cycle in a square; one-square torus | corner: two germs, no edge in the cycle's link, an edge in the square's; torus link `C₄` | image not full; simple | agree |
| §0.3 NPC and CAT(0) | torus; `∂[0,1]³`; one-edge loop | `C₄` flag, `π₁ = ℤ²`; links 3-cycles with no 2-simplex; `π₁ = ℤ` | NPC not CAT(0); not NPC; NPC not CAT(0) | agree |
| §3.1 separation | square tiling, `x = 1/2`; torus hyperplane of `a` | 2 components; complement an open annulus, 1 component | 2; simple connectivity needed | agree |
| §3.2 distance | `(0,0)`, `(2,3)` in the tiling; corner of `[0,1]³` | 2 + 3 separating lines; 3 pairwise crossing hyperplanes | `d = 5`; 3 edges span the cube | agree |
| §5.1 convexity | staircase `(0,0)→(2,2)`; empty subcomplex | 5 vertices, hull 9; convex, not simply connected | not convex; nonemptiness needed | agree |
| §5.1 metric comparison | punctured plane (previous R02) | not complete, midpoint of `(±1,0)` missing | excluded: §9.4 gives completeness in finite dimension | repaired |
| §5.3 local isometries | loop `a` in the torus; 4-cycle in a square | germs `a`, `ā` nonadjacent in `C₄`; `ℤ → ℤ²`, `n ↦ (n,0)`; `ℤ → 1` | injective; not a local isometry | agree |
| §6.1 wall count | `{x,y,z}`, wall `({x,z},{y,z})` | `#(x,y) = 1`, `#(x,z) = #(z,y) = 0` | 1 > 0: triangle inequality only for partitions | agree |
| §6.2 dimension | `{x}` with wall `(∅, X)`; `{u,v}` with wall `(X, X)` | one 0-cube, no nonvacuous wall; two adjacent 0-cubes, one nonvacuous wall | dimension 0; dimension 1 | agree (previous R01 repaired) |
| §7.3 kernel | two adjacent vertices; ℤ on the line | `‖f_g − f_h‖² = |σ Δ σ′| = 2`; `ψ(m,n) = |m − n|` | `2 d = 2` | agree |
| §7.4 cuts properly | star × line under `ℤ² × ℤ`, `h = {ℓ₀} × ℤ` | leaf orbit: both parts unbounded; centre orbit misses h; stabilizer `0 × ℤ`, quotient `ℤ²` | `e = 1`: one vertex does not suffice | agree |
| §7.6 essential core | `ℤ/2 × ℤ` on the strip | flip-invariant convex subcomplexes: empty or the strip; core a line, C an edge | no embedded invariant line; `Y = Z × C` | agree |
| §7.6 rank rigidity, second statement | ℤ on the line; any X | line irreducible, translation skewers all; `X = X × point` always | intended: second alternative; written: first alternative trivially | R01 |
| §8.1 H-walls | `D∞`, `s : k ↦ 1 − k`, wall `{k ≥ 1}`, `{k ≤ 0}` | s swaps the sides, `Ḧ = 1`, sides not `⟨s⟩`-finite | `e(D∞, ⟨s⟩) = 1`, `e(D∞, 1) = 2` | agree |
| §8.3 packing without a metric | cosets `gH`, `g′H`, ball B | `d(gh, g′h′) < D ⟺ g⁻¹g′ ∈ h B h′⁻¹ ⊆ HBH` | the README's reformulation | agree |
| §8.3 HW09 §2 | `ℤ × 0 ≤ ℤ²`; `⟨a⟩ ≤ BS(1,2)` | cosets ↔ ℤ, pairwise D-close family ≤ D + 1; `⟨a⟩ ≤ ℤ[1/2]` normal, subnormal | bounded; bounded (HW09, Example 2.16) | agree |
| §9.1 cocompactness | ℤ, wall `{ℕ, ℤ ∖ ℕ}` | translates nested, largest transverse family 1 | dual a line, one edge orbit | agree |
| §9.2 walls at infinity | ℤ, same wall; `Z = {0}` in ℝ | `ΛU = {+∞}`, `ΛV = {−∞}`, `ΛH = ∅`; `U ∩ V = {0}` | union `∂G`, intersection `⊆ ΛH`; H-finite | agree |
| §9.4 stabilizers | `D∞` at 1/2; normal closure of `a` in `F₂` | halfspace stabilizers 1, hyperplane stabilizer `⟨s⟩`; quotient graph has ℤ-many edge orbits | `e = 2` against `e = 1`; no cocompact convex subtree | agree |
| §10.4 surfaces | genus g, `4g`-gon cut into `4g` squares | links of lengths `4g`, 4, `4g` | flag iff length ≥ 4: `g ≥ 1` | agree |
| §10.5 Davis complex | Γ an edge; the 4-cycle; the 5-cycle | `(ℤ/2)²`, one coset `W_T` with `|T| = 2`; link `C₄`; link `C₅` | square; tiling; flag, dimension 2 | agree |
| `IsMedianGraph.isConvexSet_halfspace` | `Q₂`, edge `00–10` | `W = {00, 01}`, `I(00,01) = {00,01}` | contained in W | agree |
| `IsMedianGraph.dist_eq_ncard_halfspaces` | `Q₂`, `00` and `11`; `Q₃` antipodes | sets `{x₁=0}`, `{x₂=0}`; three sets | 2; 3 | agree |
| `IsMedianGraph.helly` | empty family; `C₆` paths `{0,1,2}`, `{2,3,4}`, `{4,5,0}` | intersection the whole nonempty vertex set; pairwise `{2},{4},{0}`, total empty | holds; `C₆` not median | agree |
| `IsMedianGraph.exists_separating_halfspace` | `Q₂`, `{00}` and `{11}`; `∅` and everything | `W(00,10) = {00,01}`, `W(10,00) = {10,11}`; no `W(v,u)` contains u | separated; nonemptiness needed | agree |
| `IsCAT0.isMedianGraph_vertexGraph` | one square | triple `00, 01, 11`: intersection `{01}` | one median | agree |
| `IsCAT0.contractibleSpace` | point; infinite star | constant; radial contraction | contractible | agree |
| `IsCAT0.exists_dist_le_of_mem_graphHull` | `Q₃`, `Y = {0, e₁, e₂, e₃}`, `R = 1`; infinite cube | hull `Q₃`, farthest vertex at 2; `e₁+⋯+e_n` at `n − 1` | `2 ≤ 3`; unbounded without D | agree |
| `IsMedianGraph.exists_isCAT0` | one edge; `Q₂` | an edge; a square with vertex graph `Q₂` | 2 and 4 vertices | agree |
| `Wallspace.isMedianGraph_dualGraph` | no walls; two copies of the partition `({u},{v})` | one 0-cube; two 0-cubes differing on 2 walls, no edge | median; excluded by `eq_of_partition` | agree |
| `IsCAT0.exists_fixedPoint_of_bounded` | `ℤ/2` flipping an edge; ℤ on the line | orbit `{0,1}`, `r = 1`, fixed `1/2`; `d(0, n) = |n|` | fixed point; hypothesis fails | agree |
| `IsCAT0.hasHaagerupProperty` | ℤ on the line; any G on a point | `{g | d ≤ r}` has `2r + 1` elements; all of G | proper; proper only for finite G | agree |
| `IsCodimensionOne.exists_cubicalAction` | `H = 1 ≤ ℤ`, `A = ℕ`; finite G | `|A g Δ A| = |g|`, A and complement infinite; every set H-finite | line, no fixed point; no such H | agree |
| `IsCAT0.exists_isCodimensionOne_of_unbounded` | ℤ on the line; `⊕ℤ` on its Bass–Serre ray tree | `H = 1`, `e = 2`; unbounded orbit, `H = ⊕_{n≥1} ℤ` has quotient ℤ | codimension one exists in both | agree |
| `hasBoundedPacking_of_nilpotent_finiteIndex` | `ℤ²`, `H = ℤ × 0`, F the ball of radius D | cosets `(0,n) + H`, condition `|n − m| ≤ D` | `M = D + 1` | agree |
| `IsQuasiconvex.hasBoundedPacking` | `2ℤ ≤ ℤ` | 2 cosets | `M = 2` | agree |
| `bergeronWise` | ℤ with `{ℕ, ℤ ∖ ℕ}`; finite G | `+∞ ∈ ΛU ∖ ΛV`, `−∞ ∈ ΛV ∖ ΛU`; hypothesis vacuous | line; a point, proper as G is finite | agree |
| `exists_isQuasiconvex_iff_exists_cocompact_convex` | ℤ on the line, `H = 2ℤ`; `H = 1` | `S = ℤ`, `F = {0,1}`; `S = {0}`, `F = {0}` | both sides true | agree |
| `IsQuasiconvex.exists_superconvex_core` | ℤ on the line, `H = 1`; `H = ℤ` | `S = {0}`: the line is at unbounded distance, condition vacuous; `S = ℤ` | holds | agree |
| `hasHaagerupProperty_of_coxeterSystem` | `S₃`; `D∞` | 3 pairwise transverse walls, 8 orientations, a 3-cube; `#(1,w) = ℓ(w)` | finite group; proper on the line | agree |

Every `*Needs:*` citation of another roadmap, read at main or at the open head of the roadmap that adds it:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | PolyhedralAndCubicalComplexesDictionary §3.3 | yes | yes | CW structure, compression into the 2-skeleton |
| 0.1 | PolyhedralAndCubicalComplexesDictionary §3.4 | yes | yes | flag and full subcomplexes |
| 0.1 | PolyhedralAndCubicalComplexesDictionary §4.1 | yes | yes | cube complexes, strictness, squares as polygonal complexes |
| 0.2 | PolyhedralAndCubicalComplexesDictionary §5.2 | yes | yes | corners, germs, vertex links |
| 0.2 | PolyhedralAndCubicalComplexesDictionary §6.3 | yes | yes | combinatorial maps, coverings, lifted structures |
| 0.2 | PolyhedralAndCubicalComplexesDictionary §7.4 | yes | yes | cubical actions |
| 0.3 | PolyhedralAndCubicalComplexesDictionary §7.1 | yes | yes | simplicity, products, NPC under local isometries |
| 0.3 | PolyhedralAndCubicalComplexesDictionary §7.2 | yes | yes | CAT(0) universal cover with deck action |
| 0.4 | PolyhedralAndCubicalComplexesDictionary §8.1 | yes | yes | midcube complex, walls, carriers |
| 0.4 | PolyhedralAndCubicalComplexesDictionary §8.2 | yes | yes | pathologies in oriented-wall form |
| 0.5 | PolyhedralAndCubicalComplexesDictionary §7.2 | yes | yes | universal cover |
| 0.5 | PolyhedralAndCubicalComplexesDictionary §9.2 | yes | yes | Salvetti complex, link, fundamental group |
| 0.5 | PolyhedralAndCubicalComplexesDictionary §9.3 | yes | yes | special, A-special |
| 0.6 | GromovHyperbolicGroups §1.2 | yes | yes | Švarc–Milnor |
| 0.6 | GromovHyperbolicGroups §1.3 | yes | yes | Cayley realization `X_P` |
| 0.6 | GromovHyperbolicGroups §3.2 | yes | yes | Morse lemma for segments, rays and lines |
| 0.6 | GromovHyperbolicGroups §8.1 | yes | yes | word and `X_P` quasiconvexity agree |
| 0.6 | CoarseGeometryOfGroupsDictionary §§1.2, 1.3, 1.4, 2.2, 3.1, 4.2 | yes (six sections) | yes | definitions only |
| 0.7 | GromovHyperbolicGroups §4.1 | yes | yes | ray model |
| 0.7 | GromovHyperbolicGroups §4.3 | yes | yes | boundary extension, `∂G ≃ ∂X` |
| 0.7 | GromovHyperbolicGroups §4.4 | yes | yes | boundary of a hyperbolic group |
| 0.7 | GromovHyperbolicGroups §6.1 | yes | yes | `g^{±∞}` fixed; two-point boundaries |
| 0.7 | GromovHyperbolicGroups §7.1 | yes | yes | cocompact on distinct triples |
| 0.7 | GromovHyperbolicGroups §7.2 | yes | yes | torsion subgroups are finite |
| 0.7 | GromovHyperbolicGroups §7.3 | yes | yes | limit sets of subgroups |
| 0.7 | GromovHyperbolicGroups §8.1 | yes | yes | quasiconvex iff finitely generated and undistorted |
| 0.7 | GromovHyperbolicGroups §8.2 | yes | yes | intersections; lines with ends in `ΛH` stay near H |
| 0.7 | GromovHyperbolicGroups §9.1 | yes | yes | height, left-coset convention |
| 0.7 | GromovHyperbolicGroups §9.2 | yes | yes | finite height |
| 0.7 | CoarseGeometryOfGroupsDictionary §§3.2, 4.1, 4.2, 4.3, 5.1 | yes (five sections) | yes | boundary, bordification, convergence actions |
| 5.1 | CATZeroSpacesPartII §7.1 | yes | yes | complete connected NPC length spaces, convex image |
| 5.1 | CATZeroSpacesPartII §9.4 | yes | yes | completeness without infinite chains of cubes; metric local isometries in finite dimension |
| 7.1 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | geometric actions |
| 7.2 | ClassifyingSpaces Layer 2 | yes | yes | CW `K(G,1)` |
| 7.2 | FinitenessAndDualityOfGroups §5.1 | yes | yes | geometric dimension |
| 7.2 | FinitenessAndDualityOfGroups §5.2 | yes | yes | `cd ≤ gd` |
| 7.6 | CATZeroSpacesPartII §9.4 | yes | yes | `d₂` complete CAT(0) in finite dimension |
| 7.6 | CATZeroSpacesPartII §10.1 | yes | yes | classification of isometries |
| 7.6 | CATZeroSpacesPartII §10.2 | yes | yes | axes |
| 7.6 | CATZeroSpacesPartII §12.1 | yes | yes | visual boundary by rays |
| 7.6 | CATZeroSpaces §3.3 | yes | yes | nearest-point projections |
| 8.1 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | Cayley graph |
| 9.1 | CoarseGeometryOfGroupsDictionary §4.2 | yes | yes | quasiconvex subgroups |
| 9.2 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | bordification |
| 10.1 | FreeGroupsAndLimitGroups §4.6 | yes | yes | actions on trees |
| 10.1 | FreeGroupsAndLimitGroups §4.7 | yes | yes | Bass–Serre tree |

- Source locators read against the text this round: 46 in four sources. HW09: Definition 2.1, Lemmas 2.2–2.4, Proposition 2.5, Corollary 2.6, Proposition 2.7, Lemma 2.8, Corollaries 2.9 and 2.15, Theorem 2.12 with its proof, Theorem 3.2, Lemmas 4.2 and 4.5, Theorem 4.8. HW: §§2.1–2.2, Remark 2.3, Lemma 2.4, Definitions 2.5, 2.10, 2.11, Remark 2.12, Remark 3.12, Corollary 3.13, Proposition 3.14, Definition 3.26, Theorems 3.30–3.32, 5.2, 5.5, 5.7, 7.1, Lemmas 7.2–7.3, Definition 9.1. CS11: §1.1, Theorem A, the Flipping and Double Skewering Lemmas, Propositions 3.2 and 3.5, Theorems 4.1 and 6.3. Roller: Theorems 2.7, 2.8, 10.3 with (i)–(vi), §11 (i)–(iii), Example 11.2, Theorems 11.5, 11.6, 11.9. Locators confirmed present, statements read in the previous round: NR97 Technical Lemma; AGM Lemma 5.13 and Theorem 6.2; Agol Definition 2.3 and §6; HW08 Lemma 2.11.
- Sample: all 15 seeded sections covered; §§5.1, 9.2 and 10.5 are "proved here" and were checked by their derivations and by the instances in the table.
- Library: all 17 Tau Ceti declarations named in Layer 0 and in §§2.1, 4.3, 7.3 found at the pin (for example `TauCeti/AlgebraicTopology/FundamentalGroup/TwoCellAttachment.lean`, `TauCeti/Topology/CWComplex/Classical/Trans.lean`, `TauCeti/Analysis/PositiveDefinite/Kernel/Schoenberg.lean`, `TauCeti/GroupTheory/HaagerupProperty/Basic.lean`); no median graph, wallspace, bounded packing or codimension-one declaration exists in the pinned Mathlib or Tau Ceti.
- Elaboration: `Suggested.lean` elaborates with 19 `sorry` warnings and nothing else. Since the previous review only two docstrings changed, so the 65 elaborated signatures are those compared then; no section binder is lost.
- Padding probe: each of the 19 theorems tried with `rfl`, `simp`, `infer_instance`, `trivial` on a scratch copy; none closes.
- Automatic checks: all passed. Dependency check: `depcheck: 66 roadmaps, 235 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1089c0262fd1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, the citations of PolyhedralAndCubicalComplexesDictionary and GromovHyperbolicGroups being read at their open heads. The machine reading of every `*Needs:*` and Dependencies line was listed and gives no misread own id.
- The pull request: adds the folder only (README.md, Suggested.lean, metadata.toml), nothing outside it; title and description agree with the head, including the nonvacuous walls, the completeness clause and the Layer 0 suppliers.
- Filed text: none found.

Headline theorems (from the opening of the README): hyperplane theorems and specialness; median graphs and contractibility; convexity, local isometries and bounded hulls; Sageev's dual; fixed points, Haagerup, codimension one, properness and finite dimension; cocompactness, the boundary criterion and convex cores. Those statable at the pins are stated (19 theorems); the module docstring names the hyperplane theorems, local isometries, and the theorems about the constructed dual complex as not statable, each with the missing carrier (no hyperplane, local isometry or universal cover of a `CubeComplex` is declared by the supplier's Lean file, and a term of `CubeComplex` for the dual is itself the theorem of §4.1).

Downstream use: Sageev's cubulation of a wallspace with a group action (README opening; CubicalHierarchiesAndCombination), 5 clauses: wallspace with conditions (0)–(3) → §6.1, `Wallspace`; 0-cubes → §6.2, `Wallspace.IsDualVertex`; median graph → `Wallspace.isMedianGraph_dualGraph`; CAT(0) completion → §4.1, `IsMedianGraph.exists_isCAT0`; induced action and hyperplanes as nonvacuous walls → §6.2.

Downstream use: the boundary criterion (CubulatedHyperbolicGroupsAreVirtuallySpecial; SurfaceSubgroupsOfHyperbolicThreeManifolds), 6 clauses: hyperbolic group with finite generating family → `IsHyperbolicWithGenerators`, CoarseGeometryOfGroupsDictionary §4.1; quasiconvex H → `IsQuasiconvex`, its §4.2; H-wall → §8.1, `IsHWall`; limit sets of halfspaces → §0.7, `setLimitSet`; cocompactness and finite dimension → §9.1; properness → §§8.2, 7.1 and GromovHyperbolicGroups §7.2. `bergeronWise` elaborates with exactly these hypotheses.

Downstream use: superconvex cores (CubulatedHyperbolicGroupsAreVirtuallySpecial), 5 clauses: proper cocompact cubical action → Conventions, §7.1; quasiconvex H → as above; invariant cocompact convex vertex set → §§5.4, 9.4; every nearby bi-infinite combinatorial geodesic contained → §9.4, with the bound quantified after the geodesic in `IsQuasiconvex.exists_superconvex_core`; local isometry of quotients for a free action → §5.3.

Overlap check: read RightAngledArtinGroupsAndSpecialCubeComplexes, CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial, PolyhedralAndCubicalComplexesDictionary, RelativelyHyperbolicGroupsAndDehnFilling, CoarseGeometryOfGroupsDictionary, GraphsOfSpaces, FreeGroupsAndLimitGroups. Cube complexes, links, NPC, hyperplanes as definitions, Salvetti complexes: PolyhedralAndCubicalComplexesDictionary, cited in Layer 0. Median graphs, the combinatorial hyperplane theorems, the dual cube complex, cubical actions, bounded packing, convex cores, the Davis complex as a cube complex: this roadmap; RightAngledArtinGroupsAndSpecialCubeComplexes restates several of them in its own Layer 0 and says there that they belong to this roadmap (its §§0.5, 0.6, 0.8), so the owner is single. Relative bounded packing and the convex core property: RelativelyHyperbolicGroupsAndDehnFilling. Coarse vocabulary: CoarseGeometryOfGroupsDictionary. Bass–Serre trees: FreeGroupsAndLimitGroups. No second copy, no dropped id, no conflicting revision.

Source independence: 46 locators and 6 further passages (the route of HW09 Theorem 2.12 in §8.3, the wallspace definition of §6.1, the H-wall definition of §8.1, the route of §3.3, the rank rigidity item of §7.6, the docstring of `HasBoundedPacking`) compared with 4 sources; no passage reproduced beyond what the statements force (the route of §8.3 follows the five steps of the source's proof in compressed form, as a proof must; the Theorem 6.3 clause of §7.6 shares its statement's wording and is rewritten by R01). Largest share HW, about 33 of about 150 named citations in the layers; contents compared with HW: independent (HW §§2–3 feed Layer 6, HW §2.6 feeds §8.1, HW §5 feeds §§8.2–8.3, HW §3.5 feeds §8.3, HW §7.1 feeds §9.1; Layers 1–5, 7 and 10 have no counterpart; the order 6 → 8 → 9 is forced by the `*Needs:*` lines of §§8.1 and 9.1).

Research link: Sageev's construction and superconvex cores are inputs to the proofs of virtual specialness of cubulated hyperbolic groups (Agol 2013; Agol–Groves–Manning 2016, Lemma 5.13), and the boundary criterion is Bergeron–Wise 2012, Theorem 1.4; this rests on the README's consumers section and on AGM and Agol as read.

Scope: mainstream mathematics — geometric group theory; Hruska–Wise, Compos. Math. 150 (2014) and Geom. Topol. 13 (2009); Bergeron–Wise, Amer. J. Math. 134 (2012); Caprace–Sageev, GAFA 21 (2011); Nica, AGT 4 (2004); Niblo–Reeves, Geom. Topol. 1 (1997); venues as verified in the previous round from mastheads and publisher records, not fetched again.

Scope evidence: field, group actions on cube complexes and median graphs, mathematics; every headline has a refereed source above (Roller's 1998 text and Haglund's preprint are used beside them); none of the cited authors is the pull request's author `kim-em`, and no notion is the author's own; the lowest layer stands on pinned simple graphs, CW complexes, fundamental groups and Tau Ceti's polygonal complexes.

## Not verifiable

- Sageev 1995 and 1997, Chepoi 2000, Bandelt–Chepoi 2008, Lyndon–Schupp, Wise's CBMS volume, Haglund 2008 (graph products), Sageev–Wise 2015, Niblo–Reeves 2003, Bożejko–Januszkiewicz–Spatzier 1988: not in the readable texts; the README marks each "not consulted" and cites it through a text that was read (Roller §10, HW, AGM) or beside a route written out in the README.
- Haglund, *Isometries of CAT(0) cube complexes are semi-simple*, and Bergeron–Wise: not among the texts read this round; §§7.5 and 9.3 were checked by their written routes and the instances above, and their locators were read in the previous round.

## Source issues

- **Misprint** in CS11 at Theorem 6.3, printed p. 31: the source says the complex is a product of two cube subcomplexes or every hyperplane is skewered by a contracting isometry; it should say a product of two unbounded (nontrivial) subcomplexes, as its proof assumes irreducibility; affects a stated result.
- **Error** in CS11 at Proposition 3.5, printed p. 14: the source says the essential core embeds as an invariant convex subcomplex; it should keep the bounded product factor, since `ℤ/2 × ℤ` on a strip has no invariant line; affects nothing.
- **Error** in Roller at §11, condition (i) before Proposition 11.1, printed p. 85: the source says proper cutting for one point implies it for all points; it should ask it for every point, as the star-times-line example shows; affects nothing.
- **Error** in HW09 at Theorem 3.2(1), printed p. 13: the source says local finiteness gives bounded packing of hyperplane stabilizers; it should ask uniform local finiteness; affects nothing; corrected in print at HW, before Theorem 3.32.
- **Error** in HW at Theorem 5.5, last sentence, printed p. 31: the source says finite dimension makes the whole group act with torsion stabilizers, from a hypothesis on one element; it should conclude only that the cut element fixes no 0-cube; affects nothing.

## For the human reviewers

- none
