# Review of UniformInfinitePlanarTriangulation (pull request #5342 at 74ee8f9)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, unsupported or unowned. Every numerical Check was recomputed and agrees, the 50 locators into Budzinski, Bertoin–Curien–Kortchemski, Krikun, Curien–Le Gall, Angel–Schramm, Angel and Curien–Kortchemski were read at their place (one is off by a page), and the PlanarMaps sections cited exist and state what is used. There are two small corrections and three format notes, none blocking. Curien's Saint-Flour book, the source cited most, could not be read, and the import of another roadmap's `Suggested.lean` is a policy point: both are left to the human reviewers.

## C01 — The peeling construction and its transition probabilities are on p. 8 of Budzinski, and the source does not call the chain an `h`-transform

A reader sent to "Budzinski, proof of Prop. 5, p. 7" for the construction by peeling (5.1, the route of `infiniteTriangulationLaw_spec`, line 835) and for the path probabilities of the perimeter chain (4.3, line 774) finds on p. 7 only the uniqueness half: relation (12) and the generating functions (13)–(14). The existence half, where the identity `λ C_{p+1}/C_p + 2 Σ Z_{i+1} C_{p−i}/C_p = 1` is read as the transition probabilities of a peeling process and the triangulation is built, is on p. 8 of arXiv:1604.06622v2, after (14) and before (15). That passage gives the transition probabilities; the words "Doob's `h`-transform" and the function `h` are the roadmap's (and Curien's, in the remark cited beside it).

Writing "pp. 7–8" in both places, and "the transition probabilities of Budzinski, proof of Prop. 5, p. 8" in 4.3, would make the two pointers exact.

## C02 — The step classification of the Summary is stated in the README only, and the module docstring does not say what it lacks

The third headline of the Summary ends with the dichotomy of one peeling step: a new third vertex, or a finite pocket of perimeter `k + 1` and a hole of perimeter `p − k` with `0 ≤ k ≤ p − 1`. In `Suggested.lean` the step appears only through `existsUnique_peelingStep`, which says that the step is determined and says nothing about perimeters; the docstring lists "the shapes of a step" among the targets stated in the README only, without a reason. An implementer cannot tell whether the classification was judged not statable or was left out.

Its pocket clause does need a carrier the file lacks (the root face with one triangle, before the pocket is filled). Its perimeter clause is statable with the file's own definitions: for `IsPeelingStep e i e'`, either `e'` has perimeter `p + 1` and one more vertex, or its perimeter is `p − k` for some `k ≤ p − 1`. Either state that clause, or add a sentence to the docstring saying which carrier the full classification lacks.

## N01 — `Suggested.lean` imports `TauCetiRoadmap.PlanarMaps.Suggested`

The acceptance file is meant to import Mathlib and Tau Ceti modules only. Here the import is the only way to state anything: `CombinatorialMap`, `RootedClass`, `IsPlanar`, `IsSimpleBoundaryTriangulation` and `krikun` exist in PlanarMaps' `Suggested.lean` and nowhere in Tau Ceti at the pin, and the docstring says so. One consequence a reader should know is already disclosed: the three proved theorems `triangulationCount_eq`, `LocalMap.ball_ofRootedMap` and `LocalMap.ball_loopInsert` rest on admitted statements. Whether the import stands is for the human reviewers (below); nothing is asked of the author.

## N02 — Five definitions take their value by choice

`RootedMap.loopInsert` (two uses of `choose`), `RootedMap.ball`, `fillingOf` and `limitBall` pick a witness whose uniqueness is a target, and for `RootedMap.loopInsert` that target (loop insertions are unique up to isomorphism, 2.3) is stated in the README only. `exploredCode` is an arbitrary enumeration, and the README says why the exploration does not depend on it on one-ended maps. A sentence in the docstring of `RootedMap.loopInsert` naming the uniqueness statement it relies on would tell an implementer where well-definedness comes from.

## N03 — Process remarks and uncheckable names in the README

"(checked with `#print axioms`)" in *How to read the build* (line 73) and "in progress", "no public revision" under *Prior work* (lines 1246–1248) describe the state of work rather than mathematics. The names in code font from the formalization without a public revision (lines 1249–1266) can be checked by no reader, as the text itself says; describing those declarations in words would lose nothing. Four lines of `Suggested.lean` exceed 100 characters, and line 799 of the README runs two sentences together on one long line.

## Questions for the author

- Does §2.1.2 of the Saint-Flour book define `[m]_r` as the Conventions do, by the edges with an endpoint at distance `< r`? The earlier Peccot version of the notes on Curien's page (§1.2, p. 4) defines it by the vertices at distance less than `r` and the edges linking them, which read literally keeps no non-loop edge at `r = 1`. If the book's wording is that one, "Curien, §2.1.2, pp. 31–32" should be cited for the coherent-ball topology and the edge convention called this roadmap's. The book could not be read, so this stays a question.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `IsSimpleFace`, `boundaryDist` | loop on `Fin 2`; line `ℤ` | loop: 2 faces of degree 1; line: `faceDegree = 0`, `0 < p` fails; vertex −1 at boundary distance 0 (forward iterates give 1) | agree | none |
| 1.2 `existsUnique_isBall`, `ball_ball`, `ball_zero` | `r = 0`; triangle at `r = 1`; single edge | `ballDarts ρ 0 = ∅` → `none`; triangle: 2 edges kept, one face of degree 4; `[[m]_R]_r` distances agree for `r ≤ R` | agree | none |
| 1.3 `polishSpace`, `tendsto_probabilityMeasure_iff`, `tendsto_of_le_liminf`, `ext_of_ball` | paths `Pₙ`, stars `Sₙ`; cylinder intersections | `[Pₙ]_r = P_r` for `n ≥ r`; `[Sₙ]_1 = Sₙ`, masses → 0; two cylinders meet in a cylinder or ∅; radius 0 cylinder is the whole space | agree | none |
| 1.4 `exists_isRealization`, `IsOneEnded` | vertex map; one- and two-sided line | vertex map: `ρ ∈ ballDarts ρ 1` contradicts ball `none`, so no realization; lines: 1 and 2 ends | agree | none |
| 2.1 `triangulationCount_eq` | `(n,p)` = (1,1), (0,2), (0,3), (1,2), (2,2), (2,1), (3,1), (4,1), (5,1), (6,1), (3,2), (4,2), (0,4) | 1, 1, 1, 3, 24, 4, 32, 336, 4096, 54912, 256, 3168, 2; (0,1) gives `4a = 2`, excluded | agree | none |
| 2.1 `isEquivalent_triangulationCount`, `tendsto_countRatio` | `p = 1` by Stirling; `p = 0`; `(p₀,p,m) = (1,2,2)` | `a(n,1) ~ (12√3)ⁿ n^(−5/2)/(6√(2π))`, `C(1) = 1/(6√(2π))`; `p = 0`: both 0; ratios 0.75, 0.75, 0.762, 0.773 → `18/(12√3) = 0.866` | agree | none |
| 2.2 `criticalDiskPartition_one`, `_of_two_le`, generating function | `p = 1, 2, 3, 4`; series coefficients; `x = 1/12` | `Z` = 0.0670, 1.299, 2.598, 11.69; partial sums 0.0638, 1.245; coefficients of the closed form 0.0670, 1.299, 2.598; sums `(3−√3)/6`, `√3/6` | agree | none |
| 2.3 `IsLoopInsertion`, `bijOn_loopInsert` | rotation at both root ends; `N = 2, 3`; root loop | root vertex: `jρ → ℓ → ρ' → e → j(σρ)`; +2 edges, +2 faces; `N = 3`: 4 ↔ `a(2,1) = 4`; `N = 2`: 0 vs 1 | agree | none |
| 3.1 `IsGluing`, `exists_isGluing`, `IsGluing.exists_equiv` | triangle into 3-cycle; single edge into 2-cycle; two single edges | `V,E,F = 3,3,2`; wrong orientation `1,3,2` (torus); digon: seam darts paired, `αη ≠ αφ⁻¹η`; two edges: no dart survives, excluded by genuineness | agree | none |
| 3.2 `ncard_contains`, `existsUnique_isInitial` | loop plus one triangle, `n = 0, 1`; `p₀ = 1, 2` | vertices `m + n`, inner `n + m − p₀`; counts `a(0,2) = 1`, `a(1,2) = 3` of `a(2,1) = 4`; initial map: Euler forces 0 triangles | agree | none |
| 3.3 `IsElementary`, `existsUnique_peelingStep`, separation | perimeters 1 and 2; triangle `p = 3`; hexagon | 3 and 5 shapes; triangle: `j = 2`, perimeters 2 and 2; pocket `k + 1 = j` or `p + 1 − j`; hexagon passes `IsElementary`, fails `IsExplored` | agree | none |
| 3.4 one step of a finite disk | `(n,p)` = (1,1), (2,1), (0,3); `Z` recursion at `p = 1, 2` | 1 = 1 + 0; 4 = 3 + 1; 1 from `j = 2` alone; 0.0670 = 0.0625 + 0.0045; 1.299 = 1 + 0.125 + 0.174 | agree | none |
| 4.1 `perimeterStepLaw_spec` | mass, mean, first values | mass `0.577 + 0.423 = 1`; mean `0.577 − 0.577 = 0`; `ν(0), ν(−1), ν(−2), ν(−3)` = 0.134, 0.217, 0.036, 0.0135 | agree | none |
| 4.2 `markovConstant_eq`, `harmonicFunction_harmonic` | `p = 0, 1, 2, 3` | `h` = 0, 1, 3/2, 15/8; `C_p` = 0, 12√3, 216√3, 3240√3; harmonic sums 1 and 1.5; `C_1 = 18 + 2.785` | agree | none |
| 4.3 `perimeterKernel_one`, `perimeterKernel_isMarkovKernel` | rows `p = 1, 2` | `K(1,·)` = 0.134, 0.866; `K(2,·)` = 0.144, 0.134, 0.722; both rows sum to 1 | agree | none |
| 5.1 `peelingKernel_isMarkovKernel`, `explorationLaw_eval`, `infiniteTriangulationLaw_spec` | step weights; `n = 0`; progress bound; `p₀ = 0` | `r_c C_{p+1}/C_p = ν(1)h(p+1)/h(p)`; initial weight 1; `h(p−1)/h(p) = (2p−2)/(2p−1) ≥ 2/3`; `p₀ = 0`: no explored map | agree | none |
| 5.2 `IsHull`, `existsUnique_hull`, `ball_eq_of_contains`, `eq_infiniteTriangulationLaw` | loop plus triangle at `r = 1`; hole distances in `t` and in `T`; `r = 0` | hole meets root vertex, not a hull; hole vertices at distance `r` in both; root distance `< r` implies inner in `t`; radius 0: both masses 1 | agree | none |
| 5.3 `tendsto_uniformDisk` | `(n,p) = (0,1)`; `r = 0`; hull count | `uniformDisk 0 1 = 0`; radius 0: mass 1 for `n ≥ 1`; `(n+p₀−m)a(n+p₀−m,p)/(n a(n,p₀))` as in Curien–Le Gall (12) | agree | none |
| 5.4 `infiniteTriangulationLaw_contains` | initial map; loop plus triangle; loop with two loops and one inner vertex | 1; `√3/2`; `r_c = (K(1,1)/2)·r_c/Z(1)`; `p₀ = 1`: `C_p r_c^m` | agree | none |
| 5.5 `infiniteTriangulationLaw_markov`, `map_perimeter_exploration` | unreached `e`; second step after a new vertex | both sides 0; `K(2,3) = 5/(4√3) = 0.722`; weights by perimeter change sum to `K(p,p')` | agree | none |
| 5.6 `existsUnique_isUIPT`, `uipt_ae` | `N ≤ 2`; root loop; ball comparison | `sphereSet N = ∅`; loop probability `2Z(1) = 0.134` (1 of 4 at `N = 3`); `[m]_r ⊆ B_r(m) ⊆ [m]_{r+1}` | agree | none |
| C01: Budzinski, proof of Prop. 5 | p. 7 against p. 8 of the arXiv text | p. 7: (12)–(14); p. 8: transition probabilities and the construction, then (15) | off by a page | C01 |
| C02: step classification | Summary against `Suggested.lean` | README: perimeters `k + 1`, `p − k`; Lean: `existsUnique_peelingStep` only | absent clause | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PlanarMaps 1.1 | yes | yes | `CombinatorialMap`, `facePerm`, `faceDegree` |
| 1.1 | PlanarMaps 1.5 | yes | yes | `IsSimpleBoundaryTriangulation` |
| 1.1 | PlanarMaps 1.6 | yes | yes | `graph`, `dist`, `isConnected_iff_graph_connected` |
| 1.2 | PlanarMaps 1.1 | yes | yes | `vertexCount` |
| 1.2 | PlanarMaps 1.2 | yes | yes | `IsConnected`, `IsPlanar` |
| 1.2 | PlanarMaps 1.3 | yes | yes | `RootedClass`, `relabel`, rooted maps have no symmetry |
| 1.2 | PlanarMaps 1.6 | yes | yes | `isEdgeCut_singleton_iff_dual_isLoopAt`, planar hypothesis |
| 1.3 | BienaymeGaltonWatsonTrees 1.4 | yes | yes | pattern only; `LocallyFiniteTree.polishSpace` |
| 1.4 | PlanarMaps 1.3 | yes | yes | rigidity |
| 2.1 | PlanarMaps 1.3 | yes | yes | `RootedClass` |
| 2.1 | PlanarMaps 1.4 | yes | yes | `mirror`, `mirror_spec` |
| 2.1 | PlanarMaps 1.5 | yes | yes | edge count `2m + 3p − 3`, a README clause there |
| 2.1 | PlanarMaps 3.4 | yes | yes | `krikun`, `m ≥ 1`, `(m,p) ≠ (1,0)` |
| 2.3 | PlanarMaps 1.2 | yes | yes | `IsPlanar` |
| 3.1 | PlanarMaps 1.2 | yes | yes | `eulerChar` |
| 3.2 | PlanarMaps 1.2 | yes | yes | `IsPlanar` |
| 3.2 | PlanarMaps 1.3 | yes | yes | `RootedClass` |
| 3.3 | PlanarMaps 1.2 | yes | yes | `IsConnected.eulerChar_le_two` |
| 3.3 | PlanarMaps 1.4 | yes | yes | `mirror_spec` |
| 5.2 | PlanarMaps 1.4 | yes | yes | `mirror_spec` |

- Source locators checked against the text: 50 (Budzinski 13, Bertoin–Curien–Kortchemski 14, Krikun 5, Curien–Le Gall 12, Angel–Schramm 4, Angel 1, Curien–Kortchemski 1); 49 exact, one off by a page (C01).
- Library declarations opened at the pin: 21 of Mathlib (among them `Measure.map_of_not_aemeasurable_of_ne_zero` in `Mathlib/MeasureTheory/Measure/Map.lean`, `comap_undef` in `Measure/Comap.lean`, `MeasurableEmbedding.isProbabilityMeasure_comap`, `Kernel.trajMeasure`, `SimpleGraph.end`), 1 of Tau Ceti (`eq_one_of_mem_automorphismGroup_of_apply_eq`), 25 of PlanarMaps' `Suggested.lean`.
- Cross-roadmap citations resolved on main: 20, all found.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: the targeted build succeeds, `sorry` the only warning beside the repository-wide module warning; 46 admitted theorems.
- One-tactic probe on a scratch copy (`rfl`, `simp`, `infer_instance` on each of the 46 targets): none closes.
- Signatures: the only `variable` block is `{D : Type} (M : LocallyFiniteMap D)`, which every declaration under it mentions; types of four headline targets printed and compared with the README, no hypothesis lost.
- Downstream use: the UIPT as the unique local limit (README, Downstream consumers), 4 clauses: uniform sphere law → `uniformSphere`; ball convergence → `IsUIPT`, 5.6; uniqueness → `existsUnique_isUIPT`; weak form → 1.3 `tendsto_probabilityMeasure_iff`.
- Downstream use: the Markov property on the UIPT, 3 clauses: containment → 3.2 `Contains`; weight → 5.4 `infiniteTriangulationLaw_contains`; transfer to the sphere rooting → 5.6 `uipt.map LocalMap.loopInsert`. A scratch statement `uipt {T | Contains t (LocalMap.loopInsert T)} = markovWeight t` elaborates and follows from these with measurability of the surgery (2.3).
- Downstream use: the spatial Markov property, 3 clauses: explored state → 3.3 `exploration`; filling → 3.2 `fillingOf`, `measurable_fillingOf`; law of the filling → 5.5 `infiniteTriangulationLaw_markov`.

Overlap check: read PlanarMaps, BienaymeGaltonWatsonTrees, SurfaceTopology; nothing shared (PlanarMaps lists local limits and peeling as not treated; BienaymeGaltonWatsonTrees owns the local topology of trees only).

Source independence: 22 passages compared with 7 sources, none shared; largest share Curien's Saint-Flour book, about 15 of 56 locators, whose text and contents could not be read; contents compared with the earlier Peccot notes by the same author and with Budzinski and Bertoin–Curien–Kortchemski: independent (Layer 2 and the hulls of 5.2–5.3 have no counterpart chapter; the order 2.1 → 2.2 → 4.1 → 4.2 → 5.1 and 1 → 3 → 5 is forced by the Needs lines).

Research link: Layer 5 states the type I UIPT and the infinite triangulations of the `p`-gon of Curien–Le Gall (2019) and Budzinski (2018, Prop. 5), after Angel–Schramm (2003); they are used by Curien–Kortchemski (2015) and Bertoin–Curien–Kortchemski (2018). Rests on the README's consumers section and the sources read.

## Not verifiable

- Curien, *Peeling Random Planar Maps* (§2.1.2 pp. 31–33, Prop. 2.3, Rem. 2.5, Props. 6.2, 6.5, 7.3, 7.4, (6.6), (7.2), Rem. 7.5, pp. 88–100): the Springer DOI is paywalled and no author's version was found at the author's page; the earlier Peccot notes there carry another numbering. They do confirm the coherent-ball space, its Polishness with the compactness criterion, the ball-probability criterion with its tightness caveat, and the line with two infinite faces.
- The declaration names quoted from random-trees-lean and from the formalization without a public revision (Prior work): not opened.

Automatic checks set aside as false positives: three names in code font reported as undeclared (`CombinatorialMap.IsConnected.eulerChar_le_two`, its short form, `isConnected_iff_graph_connected`) are PlanarMaps declarations that the README cites as such, not names of this roadmap.

## Source issues

- **Misprint** in BCK at (12), p. 15: the source names the limit of the swallowing probabilities with a negative index, which at index one collides with the new-vertex limit; it should be the positive index used in (13); affects nothing.
- **Misprint** in Budzinski at Definition 8, p. 9: the source sums over radii a maximum of one and the distance between balls, so a space is at positive distance from itself; it should be the minimum; affects nothing.

## For the human reviewers

- **Policy.** `TauCetiRoadmap/UniformInfinitePlanarTriangulation/Suggested.lean` line 2 imports PlanarMaps' `Suggested.lean`; its carriers are not in Tau Ceti at the pin, so nothing is statable without it.
- **Not tested.** Curien's Saint-Flour book has the largest share of locators (about 15 of 56) and could not be read: wording and arrangement were compared only with the earlier Peccot notes.
- **Licence.** The README's link for Curien–Kortchemski (line 1305) is the publisher-typeset article on an author's page.
- **Licence.** Prior work (README lines 1231–1273) names the author's own formalizations, one public under Apache-2.0 and one with no public revision; `Suggested.lean` was not compared with either.
