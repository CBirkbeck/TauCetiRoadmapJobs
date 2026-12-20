# Review of CubulatedHyperbolicGroupsAreVirtuallySpecial (pull request #7250 at 64478c1)
**Verdict:** needs changes

**Summary.** One finding: the route of Agol's quotient lemma (8.3) applies GromovHyperbolicGroups §10.2 to hyperplane stabilisers that may have torsion, and that section is stated for torsion-free subgroups only and says its conclusion can fail otherwise; passing to torsion-free finite-index subgroups and enlarging the finite set `E_i` repairs it. The previous review's finding and its small corrections and format notes are all repaired, the fifteen sampled sections match their sources, and `Suggested.lean` elaborates with no theorem closing in one tactic. There are also three small corrections and two format notes, none blocking. Nothing is left for a human to decide.

## R01 (P2) — 8.3 takes from GromovHyperbolicGroups §10.2 a free-product statement for subgroups with torsion, which that section does not make

Agol's Lemma 4.1 is the step that produces the quotient complex of Layers 8 to 11, so Theorem 1.1 (12.1) rests on it, and an implementer who follows the route is stuck at its first step. The route says that §10.2, applied to `G⁺_{W_i}` and the `G_{W_j}`, "gives a quasiconvex `H_i` containing `G⁺_{W_i}` and conjugates of the `G_{W_j}`, disjoint from `E_i`, and splitting as a tree of groups with finite edge groups" (8.3, lines 892–896).

At its head, GromovHyperbolicGroups §10.2 proves `exists_conj_free_product` for torsion-free quasiconvex subgroups `H₀, …, Hₘ` of infinite index only (its `Suggested.lean` has the hypothesis `IsMulTorsionFree (H i)`), and concludes a free product, not a tree of groups with finite edge groups. Its last two Checks show that with torsion the conclusion fails for every choice of conjugators, and its scope section says that a roadmap needing §10.2 for subgroups with torsion applies it to torsion-free finite-index subgroups, "which it has to supply". Hyperplane stabilisers do have torsion here: for `G = F(a, b) × ℤ/2` acting on the Cayley tree of `F(a, b)` through the first factor, `G` is non-elementary, every hyperplane stabiliser is the central `ℤ/2`, of infinite index, and no reduction of 8.1 applies.

The smallest repair keeps the statement of 8.3 and changes its route. Each `G_{W_j}` is virtually compact special, so has a torsion-free finite-index subgroup `L_j` (RightAngledArtinGroupsAndSpecialCubeComplexes §4.6); take `L_i ≤ G⁺_{W_i}`. Let `T_i` be left coset representatives of `L_i` in `G_{W_i}`, with `1` for the trivial coset, and `E_i = {t⁻¹g : t ∈ T_i, g a representative of a double coset in A_i} ∪ (T_i ∖ {1})`, a finite subset of `G ∖ L_i`. Apply §10.2 to `H₀ = L_i` and the `L_j`, `j ≠ i`, with `F = E_i`: `H_i` is a quasiconvex free product of virtually compact special groups, so virtually compact special by CubicalHierarchiesAndCombination §9.1. With `φ_i` from 7.1: `φ_i(G_{W_j})` is finite, since it contains a conjugate of the finite `φ_i(g_jL_jg_j⁻¹)` with finite index; if `g = t l k` with `l ∈ L_i`, `k ∈ K`, then `φ_i(t⁻¹g) ∈ φ_i(H_i)`, against the choice of `E_i`, so `gK ∉ G_{W_i}K`; and if `t l ∈ K` with `t ≠ 1` then `φ_i(t) ∈ φ_i(H_i)`, so `K ∩ G_{W_i} ≤ L_i ≤ G⁺_{W_i}`. Add RightAngledArtinGroupsAndSpecialCubeComplexes §4.6 to the needs line of 8.3.

## C01 — In the second Check of 1.1 the `1`-neighbourhoods of two adjacent lines meet in a strip, not in a line

The Check says that the elevations are "parallel lines at distance `1`, whose `1`-neighbourhoods meet in a line" (line 158). For the lines `y = 0` and `y = 1` the closed `1`-neighbourhoods are `−1 ≤ y ≤ 1` and `0 ≤ y ≤ 2`, which meet in the strip `0 ≤ y ≤ 1`; it is the `1/2`-neighbourhoods that meet in the line `y = 1/2`. Either set has infinite diameter, so the conclusion stands. Write "whose `1`-neighbourhoods meet in a strip" or "whose `1/2`-neighbourhoods meet in a line".

## C02 — The section "Copied from GromovHyperbolicGroups" of `Suggested.lean` is no longer a verbatim copy of the section it names

The section comment (lines 277–282) says its definitions "are copied verbatim from the section of the same name in the `Suggested.lean` of CubicalHierarchiesAndCombination". At that roadmap's head the body of `IsHyperbolicWithGenerators` is `IsHyperbolicWith (WordMetric P) δ`, as in GromovHyperbolicGroups, while this file has `letI := P.normedGroup; IsHyperbolicWith G δ`, the body that RelativelyHyperbolicGroupsAndDehnFilling and RightAngledArtinGroupsAndSpecialCubeComplexes still carry. The two say the same, but the comment names the wrong file. Name one of those two files as the source, or say only that the body puts the word metric on `G` itself. The other 49 copied declarations agree with their owners' bodies.

## C03 — `metadata.toml` does not say that the roadmap is core

The file has only `topic = "math.GR"`. Geometric group theory is in the core areas, and the neighbouring roadmaps on main (FreeGroupsAndLimitGroups, CoarseGeometryOfGroupsDictionary) carry `core = true`. Without the line, workers that choose among core roadmaps pass this one over. Add `core = true` after the topic.

## N01 — Two docstrings of `Suggested.lean` point at the wrong place in the README

The module docstring (lines 37–38) says that Layer 10 is not stated, and the file states the integer lemma of 10.3 (`exists_nat_solution`); "10.1, 10.2" would be right. The docstring of `Splitting.isVirtuallyTorsionFree_of_isUndistorted` (line 558) says "README 6.5, second consequence"; virtual torsion-freeness is in the first consequence.

## N02 — Mathlib pull-request numbers remain in the text

The Mathlib contracts of the README (lines 1558–1560) and three docstrings of `Suggested.lean` (lines 287, 292, 299) cite Mathlib pull requests by number. The owners' current docstrings say "the body proposed for Mathlib's `Group.Generators.IsHyperbolicWith`" with no number, which reads the same a year from now.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `f`-separation, Checks | rose, `B = a`; torus, lines `y = 0`, `y = 1` | tree: intersection of `D`-neighbourhoods has diameter `≤ 2D`; torus: `1`-neighbourhoods meet in strip `0 ≤ y ≤ 1` | theorem sound; Check wording off | C01 |
| 1.2 combination theorem (AGM Thm 4.5) | `A = ∅`; square torus, meridian and longitude | `Θ ⊆ B` convex elevations; wedge has `π₁ = F₂`, not injective into `ℤ²`; AGM: `ε_B > 50δ`, `ε_A > 2 max{f(ε_B + 2δ) + δ + ε_B, 2ε_B}` | sound | none |
| 1.3 accidental loops (AGM Def. 4.6) | `Ξ` parallel to `B`, disjoint; `Ξ = B` | `Ξ ∩ B = ∅`: no power homotopic in `Ξ` into `B`, accidental; `Ξ = B`: none | sound | none |
| 2.1 augmented complex (AGM §5.1, Def. 5.1) | one-edge circle, `Z` a point | `C_Φ` = circle plus one edge; `W` = loop midpoint, `W ∩ Z = ∅`, `A(W) = W` | sound | none |
| 2.3 terminal spaces (AGM Lemma 5.5, Cor. 5.6) | circle of two edges, `Z = ∅`; two-petal rose | generator `↦ (1,1)`: double cover, 4 edges, cut into 4 arcs; rose: index 4, 4 vertices, 8 edges, 4 stars | sound | none |
| 2.4 `R`-embedded intersections (AGM 5.7–5.11) | unit torus, slope `(1, n)` | length `√(1 + n²)`, area `1`, spacing `1/√(1 + n²)`; injectivity radius `1/2` | sound | none |
| 2.5 superconvexity, repaired Check | `T × [0, 2]`, axis `L` of `a` | hull of strip `L × [0,1]` misses `L × {2}` at distance 1; parallel set `L × [0,2]` contains every line parallel to `L` | sound, earlier finding repaired | none |
| 3.1 Checks | genus 2, separating `γ`, `ℤ/2` cover dual to `β`; square on a loop | arcs `β ∩ T_k` nonseparating in one-holed tori, both lifts of `T_k` connected, each lift of `γ` nonseparating; midline splits `ℤ = ℤ ∗ 1` | sound | none |
| 4.1 filled hierarchy, Hruska Thm 10.5 | trivial filling; `A ∗ B` rel `(A, B)`; full `H` | `𝓗̄ = 𝓗`; `A/N_A ∗ B/N_B`; peripheral intersections of finite index, distortion linear | sound | none |
| 4.2 almost malnormal filled hierarchy | `ℤ/2 × F₂` over `ℤ/2` | edge group finite: height 0; central: `E ∩ gEg⁻¹ = E ≠ 1`; AGM proof line: "malnormal" from height `≤ 1` | README's form right | none |
| 5.2 `exists_msqt` | `ι` empty; `P = (G)`; `F₂` rel `⟨[a,b]⟩`, `n = 1, 2` | `G` itself; `G/N` tautological; `n = 1`: `ℤ²` excluded as `n₀ ≥ 2`; `n ≥ 2`: `χ = −(1 − 1/n) < 0` | sound | none |
| 5.3 fully quasiconvex fillings | `F₂`, `H = ⟨a, bab⁻¹⟩` | `H ∩ bHb⁻¹ ⊇ ⟨bab⁻¹⟩`, `D = (⟨a⟩, ⟨bab⁻¹⟩)`, `P = (⟨a⟩)`; image `ℤ/n ∗ ℤ/n`; `g⁻¹g′ ∈ P_i` | sound | none |
| 6.2 filling a one-edge splitting | `F₂ = ⟨a⟩ ∗ ⟨b⟩`; `N_i ≤ I_i ∩ J_{P_i}` | `H = 1`, height 0, `P = ∅`, identity; `P_i` residually finite gives `N_i` | sound | none |
| 6.5 `isVirtuallyConvexInRAAG_iff_isQVH` | `G` finite; `ℤ²` | `⊥` of finite index, both sides hold; `ℤ²` in weak QVH, not hyperbolic, excluded | sound | none |
| 7.1 `exists_hyperbolic_quotient_finite_image` | `H = G`; `⟨a⟩ ≤ F₂`, `E = {b}`; `H` finite | finite `Q` injective on `F`; `b̄ ∉ ⟨ā⟩` in `ℤ/n ∗ ℤ`; identity | sound | none |
| 8.3 Agol Lemma 4.1, route | `F₂ × ℤ/2` on the tree of `F₂` | stabilisers `ℤ/2`, infinite index, central `z` in every conjugate: supplier's hypothesis fails; with `L_j`, `E_i` enlarged: `K ∩ G_{W_i} ≤ L_i` | statement sound, route's citation not | R01 |
| 8.4 quotient complex, wall graph | `x′, kx′ ∈ N_R(W)`; tree | `d(kW, W) ≤ 2R`, double coset in `A_i` against `k′ ∈ G_{W_i}K`; Agol defines `A_i` with `R`, proof uses `2R` | sound | none |
| 9.1 `exists_invariant_colouring_measure` | path, `k = 2`; `K_{k+1}`; no edges, `k = 0`; `V` empty | two alternating colourings, mass `1/2`; `(k+1)!` bijections; any measure; Dirac on the unique map | sound | none |
| 10.1 boundary patterns (Agol Defs 6.1–6.4) | square torus, two classes | one square, two strata of opposite sides, refined to 4 facets, link a 4-cycle | sound | none |
| 10.3 `exists_nat_solution` | `x₁ − x₂ = 0`; `x₁ + x₂ = 0`; `n = 0` | `(1/2,1/2) → (1,1)`; no nonzero nonnegative solution; `x ≠ 0` impossible | sound | none |
| 11.1 Check, acylindricity | two parallel curves, cover with deck group `Q` | `γ₁ ~ γ₂` conjugate, same order `m` in `Q`, same length, both groups `mnℤ ⊴ H` | sound, earlier correction repaired | none |
| 11.3 inductive construction (Agol, proof of Thm 1.1) | properties (1)–(4); cylinder between `Y₀`, `Y_q` | walls within `R`, adjacent, colours differ, while colourings along the cylinder give both colour `j` | sound | none |
| 12.1 `isVirtuallyConvexInRAAG_of_isProperCubicalAction` | `X` a point; `ℤ` on a line; cocompact + proper | `G` finite; `ℤ` covered by 8.1; compact set meets finitely many cubes, finite stabilisers: locally finite | sound | none |
| 12.2 consequences | `G` finite; `ℤ`; Agol Cor. 1.2 | virtually cyclic, largeness clause vacuous; source assumes non-elementary, states linear, large, separable | sound | none |
| 13.1 constants for GM18 Thm A.3 | this graph; GM18's graph | here `d(x,y) ≥ d(w_i,w_j) − 2`, so `m = 1`, `c = 2`; GM18 line: `m = 2`, `c = 1`, pairs of edges onto one 1-cell | sound, earlier correction repaired | none |
| 13.4 GM18 Thm D, point stabilisers | `x` in open `k`-cube; barycentre | `Stab x ≤ Stab σ` of index `≤ 2^k k!`; barycentre: equal | sound | none |
| 14.1 BW Thm 5.3, cocompact Kleinian | `PSL(2, ℤ[i])`; Coxeter tetrahedron | parabolics, `ℤ²`, excluded; torsion handled by Selberg; `IsCofiniteKleinian` has discreteness as a field | sound | none |
| 14.2 Coxeter groups | `S = ∅`; `Ã₂`; frontier of the wall of `t` | trivial `W`; `Ã₂` virtually `ℤ²`, excluded; `{w : wsw⁻¹ = t} = w₀C(s)`, `C(t) = w₀C(s)w₀⁻¹` transitive | sound | none |

- Source locators checked against the text this round: about 60, in AGM (arXiv v2), Agol (arXiv v1), GM18, BW, Hruska (Theorems 1.4, 10.5), MP12 (Theorem 1.1, Corollary 1.9) and Groves–Manning, *Quasiconvexity and Dehn filling* (Theorem A), covering the 15 sampled sections and every headline.
- Library declarations opened at the pins: Mathlib `MeasureTheory/Measure/Prokhorov.lean` (`CompactSpace (ProbabilityMeasure E)`), `GroupTheory/SpecificGroups/VirtuallyCyclic.lean`, `Topology/MetricSpace/GromovProduct.lean`; Tau Ceti `GroupTheory/GTree/Basic.lean`, `GroupTheory/TrivialIntersection.lean`, `Kleinian/Covolume.lean` (`IsCofiniteKleinian`), `Kleinian/Basic.lean`, `ProjectiveSpecialLinearGroup/FinTwo.lean` (`IsParabolic`). No pinned declaration states a target of this roadmap.
- Cross-roadmap citations: 165 `*Needs:*` items citing 80 distinct sections of 15 roadmaps, all found at main or at the open heads; 164 state what is used and one does not (R01; table below). The 17 supplier theorem names in the README are declared in the suppliers' `Suggested.lean`. 49 of the 50 copied declarations agree with their owners' bodies (C02).
- Dependency check: `depcheck: 53 roadmaps, 182 edges, 0 problem(s)`.
- Section check: 127 lines, all `UNRESOLVED … no roadmap has that name`, for citations of the eight suppliers that are still open pull requests (see the line on checks set aside); no `CYCLE`, `HELD`, `NO-NEEDS` or `UNSECTIONED` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with the 17 `sorry` warnings and nothing else. The elaborated types of the 17 theorems match the README, with every binder present (`[Finite ι]`, the instance binder on `N` in `exists_msqt`). One-tactic probe (`rfl`, `simp`, `simp_all`, `infer_instance`, `trivial`): none of the 17 closes.
- Downstream use: Agol's theorem (12.1), 7 clauses: hyperbolic → `IsHyperbolicGroup` (GromovHyperbolicGroups Conventions); CAT(0) cube complex → `CubeComplex`, `IsCAT0` (PolyhedralAndCubicalComplexesDictionary §§4.1, 7.2); action, proper, cocompact → `IsCubicalAction`, `IsProperCubicalAction`, `IsCocompactCubicalAction` (CATZeroCubeComplexes Conventions); virtually compact special → `IsVirtuallyConvexInRAAG` (RightAngledArtinGroupsAndSpecialCubeComplexes §4.4).
- Downstream use: cocompact Kleinian groups (14.1, cited by VirtualPropertiesOfThreeManifoldGroups as §14.1, with §4.1 for Hruska's theorem), 8 clauses: `Γ ≤ PSL(2, ℂ)` → Mathlib; lattice → Tau Ceti `Subgroup.IsCofiniteKleinian`; no parabolics → Tau Ceti `IsParabolic`; hyperbolic, virtually compact special, linear, large, virtually RFRS → copied carriers and Mathlib `Matrix.GeneralLinearGroup`; quasiconvex subgroups separable → `IsUndistorted`, `IsSeparable`, with geometrically finite = quasiconvex from GeometricallyFiniteKleinianGroups §5.2. Downstream use: the malnormal special quotient theorem (5.2), 7 clauses: hyperbolic, virtually compact special → as above; relatively hyperbolic → almost malnormal family of undistorted subgroups (RelativelyHyperbolicGroupsAndDehnFilling §5.2); `Ṗ_i ⊴˙ P_i` → Mathlib `subgroupOf`, `Normal`, `FiniteIndex`; kernels → `IsFillingKernels`; `P_i/N_i` → quotient group; filling → `G ⧸ fillingKernel N`.

### The previous review's findings

- R01 (the hull of a flat strip is superconvex): repaired. The Check of 2.5 now takes "the hull of the union of all the geodesics parallel to it" and gives the strip inside a wider one as the non-example.
- C01 (VirtualFibering as a consumer): repaired in the README and in the description. C02 (GM18's constants): repaired, "which hold for their graph". C03 ("Wise's class"): repaired, "weak QVH", and the supplier's names `IsWeakQVH`, `isQVH_iff_isWeakQVH` exist at its head. C04 (acylindricity Check): repaired, "The route needs acylindricity". C05 (`_root_.Subgroup.IsSeparable`): repaired, the clauses read `IsSeparable (H : Set G)`. C06 (results owned because no supplier states them): repaired, the paragraph "Also owned here".
- N01 (import of another roadmap's module): repaired, `IsHyperbolicWith` is copied. N02 (roadmap pull-request numbers): repaired for the roadmaps; Mathlib's remain (N02 above). N03 (`letI` in a hypothesis): repaired. N04 ("stand-in"): repaired in the README and the module docstring. N05 (reference list): repaired.

Overlap check: read CubicalHierarchiesAndCombination, RelativelyHyperbolicGroupsAndDehnFilling, VirtualPropertiesOfThreeManifoldGroups, CATZeroCubeComplexes, RightAngledArtinGroupsAndSpecialCubeComplexes, CoarseGeometryOfGroupsDictionary, GeometricTopology and FreeGroupsAndLimitGroups; nothing shared. The five open ones assign the malnormal special quotient theorem, the quasiconvex hierarchy theorem, Agol's Theorems 1.1, A.1, A.41 and A.42, GM18 Theorem D, BW Theorem 5.3 and the fully relatively quasiconvex case of Hruska's Theorem 10.5 to this roadmap. RelativelyHyperbolicGroupsAndDehnFilling owns Agol's Theorems A.31 and A.40 for one subgroup, and this roadmap the forms for a finite family (13.3), which no supplier states.

Source independence: 14 passages compared with 6 sources (AGM Thm 4.5, Defs 4.6, 5.1, 5.12, Lemmas 8.2, 8.3; Agol §4, proof of Lemma 4.1, Defs 6.2–6.4, §8 properties (1)–(4), Thm A.16; GM18 Thm D and Convention 3.10; BW Thm 5.3; Hruska Thm 10.5; MP12 Cor. 1.9), none shared beyond what the mathematics forces (the second clause of AGM Definition 4.6). Largest share AGM, about 51 of 127 locators. Contents compared with AGM and Agol: Layers 1–6 run with AGM §§4, 5, 8, 9, 10 and Layers 7–12 with Agol's appendix and §§4–8, an order the needs lines 1.2→2.5→3.2→5.2→5.3→6.2→6.5 and 5.3→7.1→8.3→8.4→10.2→10.3→11.3→11.4→12.1 force; the roadmap departs where its needs require (Agol §3 at 11.1, the appendix before §4, 5.3 new, Layers 13–14 from GM18 and BW). Independent.

Research link: Agol's Theorem 1.1 and the malnormal special quotient theorem (Agol 2013; Agol–Groves–Manning 2016) are the cubulation inputs of Agol's virtual Haken and virtual fibering theorems (Agol 2013, Theorems 9.1 and 9.2, with Bergeron–Wise 2012, Theorem 5.3), which VirtualPropertiesOfThreeManifoldGroups consumes; Groves–Manning 2023 extend them to improper actions. Rests on the README and on Agol §9.

Scope: mainstream mathematics — AGM, Forum Math. Pi 4 (2016) (arXiv abstract page); Agol, Doc. Math. 18 (2013) (AGM's reference list); Bergeron–Wise, Amer. J. Math. 134 (2012) 843–859 (Crossref); Groves–Manning, Geom. Topol. 27 (2023) 3387–3460 (arXiv journal reference). Geometric group theory; no author matches kim-em.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GromovHyperbolicGroups §1.2 | yes | yes | Švarc–Milnor |
| 1.1 | GromovHyperbolicGroups §1.3 | yes | yes | Cayley graph geodesic space |
| 1.1 | GromovHyperbolicGroups §9.1 | yes | yes | height, almost malnormal collections |
| 1.1 | RelativelyHyperbolicGroupsAndDehnFilling §5.2 | yes | yes | Bowditch–Osin; hyperbolic peripherals ⇒ G hyperbolic |
| 1.1 | CATZeroSpacesPartII §6.3 | yes | yes | Cartan–Hadamard, universal cover CAT(0) |
| 1.2 | CATZeroSpacesPartII §6.3 | yes | yes | Cartan–Hadamard, universal cover CAT(0) |
| 1.2 | CATZeroSpacesPartII §7.1 | yes | yes | local isometries π₁-injective, convex lifts |
| 1.2 | GromovHyperbolicGroups §2.1 | yes | yes | thin triangles, Gromov products |
| 1.2 | GromovHyperbolicGroups §2.3 | yes | yes | quasiconvex subsets |
| 1.2 | GromovHyperbolicGroups §3.4 | yes | yes | local geodesics |
| 1.3 | CATZeroSpacesPartII §7.1 | yes | yes | local isometries π₁-injective, convex lifts |
| 2.1 | CubicalHierarchiesAndCombination §6.1 | yes | yes | cutting/gluing NPC complexes |
| 2.1 | PolyhedralAndCubicalComplexesDictionary §6.3 | yes | yes | combinatorial maps, local isometries |
| 2.1 | PolyhedralAndCubicalComplexesDictionary §7.1 | yes | yes | NPC cube complexes |
| 2.2 | CubicalHierarchiesAndCombination §1.3 | yes | yes | hierarchies of spaces |
| 2.3 | CATZeroCubeComplexes §5.5 | yes | yes | subdivision; embedded hyperplane locally convex; splitting into P(v); union of crossing walls not locally convex |
| 2.4 | CATZeroSpacesPartII §6.4 | yes | yes | unique local geodesic per homotopy class (bigons) |
| 2.5 | CATZeroCubeComplexes §9.4 | yes | yes | QC ⟺ cocompact on convex subcomplex; superconvex cores; hyperplane stabilisers QC |
| 2.5 | GromovHyperbolicGroups §3.2 | yes | yes | Morse lemma (lines) |
| 2.5 | GromovHyperbolicGroups §8.2 | yes | yes | intersections QC; lines with ends in ΛH near H |
| 3.1 | CubicalHierarchiesAndCombination §6.1 | yes | yes | cutting/gluing NPC complexes |
| 3.1 | CATZeroCubeComplexes §9.4 | yes | yes | QC ⟺ cocompact on convex subcomplex; superconvex cores; hyperplane stabilisers QC |
| 3.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §6.2 | yes | yes | QC subgroups separable |
| 3.2 | CubicalHierarchiesAndCombination §2.3 | yes | yes | `TerminatesIn`; free groups terminate in 1 |
| 3.2 | CubicalHierarchiesAndCombination §3.2 | yes | yes | induced hierarchy on G₀ ⊴˙ G |
| 3.2 | CubicalHierarchiesAndCombination §4.4 | yes | yes | both `exists_isTISubgroup_induced` forms |
| 3.2 | CubicalHierarchiesAndCombination §5.2 | yes | yes | full ellipticity passes to G₀ |
| 3.2 | FreeGroupsAndLimitGroups §4.11 | yes | yes | Kurosh |
| 3.2 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.6 | yes | yes | linear, residually finite, virtually torsion-free |
| 3.2 | RightAngledArtinGroupsAndSpecialCubeComplexes §6.2 | yes | yes | QC subgroups separable |
| 3.2 | ResidualFinitenessAndSubgroupSeparability §10.2 | yes | yes | Scott criterion |
| 3.2 | RelativelyHyperbolicGroupsAndDehnFilling §5.2 | yes | yes | Bowditch–Osin; hyperbolic peripherals ⇒ G hyperbolic |
| 4.1 | CubicalHierarchiesAndCombination §4.2 | yes | yes | all groups of a QC hierarchy undistorted |
| 4.1 | CubicalHierarchiesAndCombination §5.1 | yes | yes | (fully) P-elliptic hierarchies |
| 4.1 | CubicalHierarchiesAndCombination §5.2 | yes | yes | full ellipticity passes to G₀ |
| 4.1 | RelativelyHyperbolicGroupsAndDehnFilling §1.3 | yes | yes | fillings, H-fillings, induced fillings |
| 4.1 | RelativelyHyperbolicGroupsAndDehnFilling §6.2 | yes | yes | induced structure on rel. QC subgroup |
| 4.1 | RelativelyHyperbolicGroupsAndDehnFilling §6.3 | yes | yes | QC ⇒ rel. QC; malnormal core structure, full, with torsion |
| 4.1 | GraphsOfSpaces §1.1 | yes | yes | pre-graphs of groups |
| 4.2 | RelativelyHyperbolicGroupsAndDehnFilling §5.2 | yes | yes | Bowditch–Osin; hyperbolic peripherals ⇒ G hyperbolic |
| 4.2 | RelativelyHyperbolicGroupsAndDehnFilling §8.1 | yes | yes | Dehn filling theorem, injective on F, hyperbolic quotient |
| 4.2 | RelativelyHyperbolicGroupsAndDehnFilling §9.2 | yes | yes | image = induced filling, full rel. QC |
| 4.2 | RelativelyHyperbolicGroupsAndDehnFilling §10.1 | yes | yes | height does not increase |
| 4.2 | GromovHyperbolicGroups §8.1 | yes | yes | QC ⟺ f.g. undistorted; QC hyperbolic |
| 4.2 | GromovHyperbolicGroups §9.1 | yes | yes | height, almost malnormal collections |
| 4.2 | CubicalHierarchiesAndCombination §4.2 | yes | yes | all groups of a QC hierarchy undistorted |
| 5.1 | RelativelyHyperbolicGroupsAndDehnFilling §1.3 | yes | yes | fillings, H-fillings, induced fillings |
| 5.1 | CubicalHierarchiesAndCombination §5.2 | yes | yes | full ellipticity passes to G₀ |
| 5.2 | CubicalHierarchiesAndCombination §9.2 | yes | yes | locally almost malnormal QC hierarchy ⇒ VS |
| 5.2 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.6 | yes | yes | linear, residually finite, virtually torsion-free |
| 5.2 | RelativelyHyperbolicGroupsAndDehnFilling §5.2 | yes | yes | Bowditch–Osin; hyperbolic peripherals ⇒ G hyperbolic |
| 5.2 | RelativelyHyperbolicGroupsAndDehnFilling §8.1 | yes | yes | Dehn filling theorem, injective on F, hyperbolic quotient |
| 5.3 | RelativelyHyperbolicGroupsAndDehnFilling §5.1 | yes | yes | peripherals almost malnormal, QC |
| 5.3 | RelativelyHyperbolicGroupsAndDehnFilling §6.2 | yes | yes | induced structure on rel. QC subgroup |
| 5.3 | RelativelyHyperbolicGroupsAndDehnFilling §6.3 | yes | yes | QC ⇒ rel. QC; malnormal core structure, full, with torsion |
| 5.3 | RelativelyHyperbolicGroupsAndDehnFilling §9.2 | yes | yes | image = induced filling, full rel. QC |
| 6.1 | GromovHyperbolicGroups §8.1 | yes | yes | QC ⟺ f.g. undistorted; QC hyperbolic |
| 6.1 | GromovHyperbolicGroups §8.2 | yes | yes | intersections QC; lines with ends in ΛH near H |
| 6.1 | GromovHyperbolicGroups §9.1 | yes | yes | height, almost malnormal collections |
| 6.1 | GromovHyperbolicGroups §9.4 | yes | yes | malnormal core, induced structure |
| 6.1 | RelativelyHyperbolicGroupsAndDehnFilling §6.2 | yes | yes | induced structure on rel. QC subgroup |
| 6.1 | RelativelyHyperbolicGroupsAndDehnFilling §6.3 | yes | yes | QC ⇒ rel. QC; malnormal core structure, full, with torsion |
| 6.1 | CubicalHierarchiesAndCombination §2.1 | yes | yes | splittings, vertex/edge groups |
| 6.1 | CubicalHierarchiesAndCombination §4.2 | yes | yes | all groups of a QC hierarchy undistorted |
| 6.1 | CATZeroCubeComplexes §9.4 | yes | yes | QC ⟺ cocompact on convex subcomplex; superconvex cores; hyperplane stabilisers QC |
| 6.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.1 | yes | yes | pullback of specialness by local isometry |
| 6.2 | RelativelyHyperbolicGroupsAndDehnFilling §8.1 | yes | yes | Dehn filling theorem, injective on F, hyperbolic quotient |
| 6.2 | RelativelyHyperbolicGroupsAndDehnFilling §9.2 | yes | yes | image = induced filling, full rel. QC |
| 6.2 | RelativelyHyperbolicGroupsAndDehnFilling §9.3 | yes | yes | φ(F) ∩ φ(H) = φ(F ∩ H); A.37, A.38 |
| 6.2 | RelativelyHyperbolicGroupsAndDehnFilling §10.2 | yes | yes | Agol A.40, A.16 |
| 6.2 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.6 | yes | yes | linear, residually finite, virtually torsion-free |
| 6.3 | CubicalHierarchiesAndCombination §6.5 | yes | yes | `Splitting.isVirtuallyTorsionFree` (finite edge groups) |
| 6.3 | GromovHyperbolicGroups §5.5 | yes | yes | finitely many conj. classes of finite subgroups |
| 6.3 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.6 | yes | yes | linear, residually finite, virtually torsion-free |
| 6.4 | CubicalHierarchiesAndCombination §4.4 | yes | yes | both `exists_isTISubgroup_induced` forms |
| 6.4 | CubicalHierarchiesAndCombination §9.1 | yes | yes | specializing a cubulation; `Splitting.isVirtuallyConvexInRAAG` |
| 6.4 | CubicalHierarchiesAndCombination §9.2 | yes | yes | locally almost malnormal QC hierarchy ⇒ VS |
| 6.4 | RightAngledArtinGroupsAndSpecialCubeComplexes §6.2 | yes | yes | QC subgroups separable |
| 6.5 | CubicalHierarchiesAndCombination §2.4 | yes | yes | collapse to one-edge splittings |
| 6.5 | CubicalHierarchiesAndCombination §4.2 | yes | yes | all groups of a QC hierarchy undistorted |
| 6.5 | CubicalHierarchiesAndCombination §6.4 | yes | yes | QVH, `IsQVH.of_surjective`, VS ⇒ QVH |
| 6.5 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.6 | yes | yes | linear, residually finite, virtually torsion-free |
| 7.1 | GromovHyperbolicGroups §9.4 | yes | yes | malnormal core, induced structure |
| 7.1 | RelativelyHyperbolicGroupsAndDehnFilling §6.3 | yes | yes | QC ⇒ rel. QC; malnormal core structure, full, with torsion |
| 7.1 | RelativelyHyperbolicGroupsAndDehnFilling §8.1 | yes | yes | Dehn filling theorem, injective on F, hyperbolic quotient |
| 7.1 | RelativelyHyperbolicGroupsAndDehnFilling §9.3 | yes | yes | φ(F) ∩ φ(H) = φ(F ∩ H); A.37, A.38 |
| 7.1 | RelativelyHyperbolicGroupsAndDehnFilling §10.2 | yes | yes | Agol A.40, A.16 |
| 7.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.1 | yes | yes | pullback of specialness by local isometry |
| 7.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.6 | yes | yes | linear, residually finite, virtually torsion-free |
| 7.1 | CATZeroCubeComplexes §9.4 | yes | yes | QC ⟺ cocompact on convex subcomplex; superconvex cores; hyperplane stabilisers QC |
| 8.1 | CATZeroCubeComplexes §7.1 | yes | yes | finite dim, finitely many orbits; free quotient NPC with π₁ G |
| 8.1 | CATZeroCubeComplexes §9.4 | yes | yes | QC ⟺ cocompact on convex subcomplex; superconvex cores; hyperplane stabilisers QC |
| 8.1 | GromovHyperbolicGroups §8.1 | yes | yes | QC ⟺ f.g. undistorted; QC hyperbolic |
| 8.2 | CATZeroSpaces §3.3 | yes | yes | nearest-point projection, 1-Lipschitz remark |
| 8.2 | CATZeroSpacesPartII §10.2 | yes | yes | axes exist, parallel, `exists_axis` |
| 8.2 | CATZeroSpacesPartII §10.3 | yes | yes | infinite-order elements hyperbolic (proper cocompact) |
| 8.2 | GromovHyperbolicGroups §1.2 | yes | yes | Švarc–Milnor |
| 8.2 | GromovHyperbolicGroups §3.2 | yes | yes | Morse lemma (lines) |
| 8.2 | GromovHyperbolicGroups §3.3 | yes | yes | QI invariance of hyperbolicity |
| 8.2 | GromovHyperbolicGroups §7.2 | yes | yes | infinite subgroup has infinite-order element |
| 8.3 | GromovHyperbolicGroups §5.5 | yes | yes | finitely many conj. classes of finite subgroups |
| 8.3 | GromovHyperbolicGroups §10.2 | yes | no | stated for torsion-free subgroups only; 8.3 applies it to hyperplane stabilisers with torsion (R01) |
| 8.3 | CubicalHierarchiesAndCombination §9.1 | yes | yes | specializing a cubulation; `Splitting.isVirtuallyConvexInRAAG` |
| 8.4 | CATZeroCubeComplexes §5.5 | yes | yes | subdivision; embedded hyperplane locally convex; splitting into P(v); union of crossing walls not locally convex |
| 8.4 | CATZeroCubeComplexes §7.1 | yes | yes | finite dim, finitely many orbits; free quotient NPC with π₁ G |
| 10.1 | CATZeroCubeComplexes §5.5 | yes | yes | subdivision; embedded hyperplane locally convex; splitting into P(v); union of crossing walls not locally convex |
| 11.1 | CATZeroSpacesPartII §13.5 | yes | yes | mapping-cylinder orbicomplex, proper cocompact G′ |
| 11.1 | GromovHyperbolicGroups §11.5 | yes | yes | acylindrical graph of groups hyperbolic |
| 11.1 | GromovHyperbolicGroups §11.6 | yes | yes | vertex/edge groups QC |
| 11.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.1 | yes | yes | pullback of specialness by local isometry |
| 11.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §6.2 | yes | yes | QC subgroups separable |
| 11.1 | ResidualFinitenessAndSubgroupSeparability §1.2 | yes | yes | separability equivalences |
| 11.3 | CATZeroCubeComplexes §5.3 | yes | yes | lift of local isometry is iso onto convex subcomplex |
| 11.3 | CATZeroCubeComplexes §9.4 | yes | yes | QC ⟺ cocompact on convex subcomplex; superconvex cores; hyperplane stabilisers QC |
| 11.3 | CubicalHierarchiesAndCombination §6.4 | yes | yes | QVH, `IsQVH.of_surjective`, VS ⇒ QVH |
| 11.4 | CATZeroCubeComplexes §5.3 | yes | yes | lift of local isometry is iso onto convex subcomplex |
| 11.4 | CubicalHierarchiesAndCombination §6.4 | yes | yes | QVH, `IsQVH.of_surjective`, VS ⇒ QVH |
| 12.1 | CubicalHierarchiesAndCombination §9.1 | yes | yes | specializing a cubulation; `Splitting.isVirtuallyConvexInRAAG` |
| 12.2 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.6 | yes | yes | linear, residually finite, virtually torsion-free |
| 12.2 | RightAngledArtinGroupsAndSpecialCubeComplexes §6.2 | yes | yes | QC subgroups separable |
| 12.2 | RightAngledArtinGroupsAndSpecialCubeComplexes §6.4 | yes | yes | largeness unless virtually cyclic |
| 12.2 | RightAngledArtinGroupsAndSpecialCubeComplexes §8.3 | yes | yes | VS ⇒ virtually RFRS |
| 12.2 | CATZeroCubeComplexes §8.1 | yes | yes | H-walls and wallspace on G |
| 12.2 | CATZeroCubeComplexes §8.2 | yes | yes | properness from #(1,g) → ∞ |
| 12.2 | CATZeroCubeComplexes §9.1 | yes | yes | cocompact dual for quasiconvex wall subgroups |
| 12.2 | CATZeroCubeComplexes §9.4 | yes | yes | QC ⟺ cocompact on convex subcomplex; superconvex cores; hyperplane stabilisers QC |
| 13.1 | GromovHyperbolicGroups §1.2 | yes | yes | Švarc–Milnor |
| 13.1 | GromovHyperbolicGroups §1.3 | yes | yes | Cayley graph geodesic space |
| 13.1 | GromovHyperbolicGroups §2.3 | yes | yes | quasiconvex subsets |
| 13.1 | GromovHyperbolicGroups §8.1 | yes | yes | QC ⟺ f.g. undistorted; QC hyperbolic |
| 13.1 | GromovHyperbolicGroups §8.2 | yes | yes | intersections QC; lines with ends in ΛH near H |
| 13.1 | CATZeroCubeComplexes §5.3 | yes | yes | lift of local isometry is iso onto convex subcomplex |
| 13.1 | CATZeroCubeComplexes §5.5 | yes | yes | subdivision; embedded hyperplane locally convex; splitting into P(v); union of crossing walls not locally convex |
| 13.1 | CATZeroCubeComplexes §7.1 | yes | yes | finite dim, finitely many orbits; free quotient NPC with π₁ G |
| 13.2 | GromovHyperbolicGroups §8.2 | yes | yes | intersections QC; lines with ends in ΛH near H |
| 13.2 | GromovHyperbolicGroups §8.3 | yes | yes | infinite QC has finite index in commensurator |
| 13.2 | GromovHyperbolicGroups §9.1 | yes | yes | height, almost malnormal collections |
| 13.2 | GromovHyperbolicGroups §9.2 | yes | yes | finite height, double coset bound |
| 13.2 | GromovHyperbolicGroups §9.3 | yes | yes | finitely many classes of intersections |
| 13.2 | RelativelyHyperbolicGroupsAndDehnFilling §5.2 | yes | yes | Bowditch–Osin; hyperbolic peripherals ⇒ G hyperbolic |
| 13.2 | RelativelyHyperbolicGroupsAndDehnFilling §6.2 | yes | yes | induced structure on rel. QC subgroup |
| 13.2 | RelativelyHyperbolicGroupsAndDehnFilling §6.3 | yes | yes | QC ⇒ rel. QC; malnormal core structure, full, with torsion |
| 13.3 | RelativelyHyperbolicGroupsAndDehnFilling §6.3 | yes | yes | QC ⇒ rel. QC; malnormal core structure, full, with torsion |
| 13.3 | RelativelyHyperbolicGroupsAndDehnFilling §7.4 | yes | yes | Agol A.30, A.31 for one subgroup |
| 13.3 | RelativelyHyperbolicGroupsAndDehnFilling §8.1 | yes | yes | Dehn filling theorem, injective on F, hyperbolic quotient |
| 13.3 | RelativelyHyperbolicGroupsAndDehnFilling §9.2 | yes | yes | image = induced filling, full rel. QC |
| 13.3 | RelativelyHyperbolicGroupsAndDehnFilling §9.3 | yes | yes | φ(F) ∩ φ(H) = φ(F ∩ H); A.37, A.38 |
| 13.3 | RelativelyHyperbolicGroupsAndDehnFilling §10.1 | yes | yes | height does not increase |
| 13.3 | RelativelyHyperbolicGroupsAndDehnFilling §10.2 | yes | yes | Agol A.40, A.16 |
| 13.3 | RelativelyHyperbolicGroupsAndDehnFilling §12.5 | yes | yes | K\X CAT(0) for long Q-fillings |
| 13.3 | CATZeroSpaces §4.2 | yes | yes | bounded orbit has fixed point |
| 13.3 | CATZeroCubeComplexes §7.1 | yes | yes | finite dim, finitely many orbits; free quotient NPC with π₁ G |
| 13.4 | CubicalHierarchiesAndCombination §6.4 | yes | yes | QVH, `IsQVH.of_surjective`, VS ⇒ QVH |
| 14.1 | GeometricallyFiniteKleinianGroups §4.4 | yes | yes | compact ⟺ finite covolume, no parabolics |
| 14.1 | GeometricallyFiniteKleinianGroups §5.2 | yes | yes | Γ hyperbolic, ∂Γ ≅ Ĉ, GF = QC |
| 14.1 | GeometricTopology §7.1 | yes | yes | closed hyperbolic manifold = ℍⁿ/Γ, Γ torsion-free |
| 14.1 | SurfaceSubgroupsOfHyperbolicThreeManifolds §7.3 | yes | yes | walls separating u, v (with its §7.2) |
| 14.1 | CATZeroCubeComplexes §9.3 | yes | yes | BW criterion with H-walls separating boundary points |
| 14.1 | ResidualFinitenessAndSubgroupSeparability §3.3 | yes | yes | Selberg for PSL(2, ℂ) |
| 14.2 | GromovHyperbolicGroups §2.2 | yes | yes | thin polygons, fellow travelling |
| 14.2 | GromovHyperbolicGroups §3.2 | yes | yes | Morse lemma (lines) |
| 14.2 | GromovHyperbolicGroups §6.2 | yes | yes | centralisers of infinite-order elements |
| 14.2 | CATZeroCubeComplexes §8.1 | yes | yes | H-walls and wallspace on G |
| 14.2 | CATZeroCubeComplexes §9.1 | yes | yes | cocompact dual for quasiconvex wall subgroups |
| 14.2 | CATZeroCubeComplexes §10.3 | yes | yes | reflection walls, proper action (Niblo–Reeves) |

## Not verifiable

- Bridson–Haefliger, Propositions II.6.2(4) and III.Γ.3.9(1) (8.2, 14.2): a Springer monograph with no legal open copy; the route of 14.2 for centralisers of elements of finite order was checked by computation instead.
- AGM09, Proposition 3.12 (7.1, 13.2): not fetched; cited for a fact that RelativelyHyperbolicGroupsAndDehnFilling §6.3 owns and proves through MP12, which was read.
- Wise, *The structure of groups with a quasiconvex hierarchy* (Princeton, 2021): paywalled, and the README cites it only through AGM and Agol.
- AGM's published numbering (Forum Math. Pi) was not compared with arXiv v2, which was read. The README fixes Agol's numbering to arXiv v1, which was read.

Automatic checks set aside as false positives: the check that every section cited on a needs line exists reported 127 citations as naming no roadmap. All 127 cite the eight suppliers that are still open pull requests (GromovHyperbolicGroups, RelativelyHyperbolicGroupsAndDehnFilling, CubicalHierarchiesAndCombination, RightAngledArtinGroupsAndSpecialCubeComplexes, ResidualFinitenessAndSubgroupSeparability, GeometricallyFiniteKleinianGroups, PolyhedralAndCubicalComplexesDictionary, SurfaceSubgroupsOfHyperbolicThreeManifolds), which the check does not see in this branch's tree; each cited section was found at its supplier's open head, and the description's dependency list names all eight. The six Lean names reported as found nowhere are supplier declarations of CubicalHierarchiesAndCombination and RightAngledArtinGroupsAndSpecialCubeComplexes, declared in their `Suggested.lean` at their heads, and `Hierarchy.IsQuasiconvex`, which this file declares.

## Source issues

- **Gap** in Agol at the proof of Lemma 4.1 (arXiv v1, p. 6): the source says that conjugates of the hyperplane stabilisers generate their free product by ping-pong; it should take torsion-free finite-index subgroups, since stabilisers sharing a central finite subgroup never form a free product; affects the proof.
- **Misprint** in Agol at §4, definition of `A_i` (arXiv v1, p. 6): the source bounds `d(g(W_i), W_i)` by `R`; it should be `2R`, as the first line of the proof of Lemma 4.1 has it and the embedding of `N_R(W_i)` needs; affects the proof.
- **Error** in AGM at Theorem 2.11 (pp. 5, 21): the source says the hierarchy terminates in `P′`, so that every terminal group is conjugate to a member of `P′`; it should allow trivial terminal groups, since with `P = ∅` no hierarchy terminates; affects a stated result.
- **Gap** in AGM at the proof of Theorem 2.12 (p. 36): the source says Lemma 8.3(4) makes the filled edge groups malnormal; it should conclude height at most one, so only almost malnormal when the quotient has torsion; affects a stated result.

The other source issues of the previous review (AGM Proposition 4.4 and §10.2; Agol, proof of Theorem 5.2, §6, Theorems A.40 and A.42) stand as reported there.

## For the human reviewers

- none
