# Review of CubulatedHyperbolicGroupsAreVirtuallySpecial (pull request #7250 at db4ab63)
**Verdict:** needs changes

**Summary.** One finding: a Check in 2.5 says that the hull of a flat strip is superconvex, and this fails whenever the strip lies inside a wider one. The fix is one clause. In the fifteen sampled sections the statements match their locators in AGM, Agol, Groves–Manning and Bergeron–Wise. The README's corrections of AGM Theorems 2.11 and 2.12, of Agol §§4–6 and of AGM Proposition 4.4 are right. Every supplier citation resolves to a section that states what is used, and `Suggested.lean` elaborates with no theorem closing in one tactic. There are also six small corrections and five format notes, none blocking. Nothing is left for a human to decide.

## R01 (P2) — The Check of 2.5 says that the hull of a flat strip `[0, 1] × ℝ` is superconvex, which is false when the strip lies inside a wider flat strip

A reader who tests AGM's notion of superconvexity against this Check gets a non-example presented as an example. The Check ends with "the hull of the whole strip is superconvex" (2.5, line 325), with no condition on the strip.

Counterexample. Let `X = R × I`, where `R` is the rose on `a, b` and `I` is a segment of two edges. Then `X` is a compact NPC cube complex with `π₁X = F(a, b)` hyperbolic, and `X̃ = T × [0, 2]`. Let `L` be the axis of `a`. The group `⟨a⟩` acts cocompactly on the convex subcomplex `L × [0, 1]`, which is its own hull. The bi-infinite geodesic `L × {2}` lies at distance `1` from it but not in it, so by AGM, Definition 5.12 the hull is not superconvex.

The smallest repair is "the hull of the maximal flat strip containing it (the union of the lines parallel to it, of bounded width since `X̃` is hyperbolic) is superconvex".

## C01 — VirtualFibering does not consume this roadmap, although the README and the description say it does

The Downstream consumers bullet (line 1490) says that VirtualFibering consumes the virtual RFRS conclusion of 12.2 and 14.1. The description says "VirtualPropertiesOfThreeManifoldGroups and VirtualFibering consume its results for cocompact Kleinian groups".

At its head, VirtualFibering's README cites this roadmap nowhere. It takes "virtually compact special implies virtually RFRS" from RightAngledArtinGroupsAndSpecialCubeComplexes §8.3. The consumer is VirtualPropertiesOfThreeManifoldGroups, which cites §§4.1 and 14.1. Either drop the VirtualFibering bullet or reword it: VirtualPropertiesOfThreeManifoldGroups combines 14.1 with VirtualFibering §§5.4 and 6.1. In the description, read "VirtualPropertiesOfThreeManifoldGroups consumes its results for cocompact Kleinian groups (14.1) and Hruska's undistortion theorem (4.1)."

## C02 — In 13.1 the sentence that GM18's constants "fail" reads as an error in GM18, but those constants are right for GM18's graph

Lines 1257–1259: "GM18's proof of Theorem 3.26 takes `m = 2` and `c = 1`, which fail, as `Y(w_i)` and `Y(w_{i+2})` can share a point".

In GM18's graph the edges come in pairs through central vertices, and each pair maps onto a single edge of the subdivision (GM18, §3, after Convention 3.10). So `Ψ` halves distances, and `d(Y(w_i), Y(w_j)) ≥ 2(|i − j| − 1)`, which is GM18's condition with `m = 2`, `c = 1`. Those constants fail only for the graph defined here, whose edges map onto whole edges. A wording that says this: "For the graph here, GM18's constants `m = 2`, `c = 1`, which hold for their graph (whose edges map onto half-edges), fail, as …".

## C03 — "Wise's class" names a class without hyperbolicity after Wise, though Wise's QVH consists of hyperbolic groups

The 6.5 Check (line 756) says "`ℤ² = ℤ ∗_ℤ` is in Wise's class". The `IsQVH` docstring in `Suggested.lean` (lines 487–488) names "Wise's class (`IsWiseQVH`)" and `isQVH_iff_isWiseQVH`.

AGM, Definition 10.1 and Agol, Definition 2.6 both take the definition from Wise, Definition 11.5, and both define QVH as "the smallest class of hyperbolic groups". So `ℤ²` is not in Wise's class. The two Lean names exist in no file; the supplier's current names are `IsWeakQVH` and `isQVH_iff_isWeakQVH`, and its docstring has changed. The section of `Suggested.lean` still calls this docstring "copied verbatim". The repair is to write "`ℤ²` is in weak QVH (CubicalHierarchiesAndCombination §6.4) and is not hyperbolic", and to copy the supplier's current docstring.

## C04 — The Check of 11.1 shows that the route needs acylindricity, not that the theorem does

The Check says "Acylindricity is needed" (lines 1082–1084). Its example is two parallel curves `Y₁`, `Y₂` glued to one orbicomplex, and it shows that `G′` contains `ℤ²`, so the route's hyperbolicity fails. The conclusion of the theorem still holds in this example. `Y₁` and `Y₂` are freely homotopic, so in any finite regular cover the components over each have group `⟨γ^m⟩`, with the same image `mnℤ` in `H = ℤ`. The repair is to begin "The route needs acylindricity: …" and to note that here the conclusion itself holds.

## C05 — `_root_.Subgroup.IsSeparable` reuses a fully qualified name that two other `Suggested.lean` files declare

`Suggested.lean` line 283 declares `Subgroup.IsSeparable` at the root. The `Suggested.lean` files of ResidualFinitenessAndSubgroupSeparability, which owns it, and of RightAngledArtinGroupsAndSpecialCubeComplexes declare the same name, so no module can import two of these files. Either drop `_root_` so that the copy lives in this file's namespace, or write the two separability clauses (lines 659 and 714) as `IsSeparable (H : Set G)` and delete the copy.

## C06 — Scope and ownership does not list the general results that this roadmap proves because no supplier states them

These results are:

- Hruska's Theorem 10.5 (4.1), which VirtualPropertiesOfThreeManifoldGroups already cites from 4.1;
- the height and the induced structure of a finite family of subgroups (13.2: GM18, Proposition 3.29 and Lemma 6.4);
- the family forms of Agol's Lemma A.30 and Theorems A.31 and A.40 (13.3);
- quasiconvexity of the centraliser of an element of finite order (14.2).

"Owned here" (lines 1497–1502) names none of them, so a reader who is deciding scope cannot tell that they are owned here. Add them to that list, each with the supplier layer whose subject it is (RelativelyHyperbolicGroupsAndDehnFilling Layers 6, 7 and 10; GromovHyperbolicGroups Layers 6 and 9).

## N01 — `Suggested.lean` imports another roadmap's module

Line 7 imports `TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.Suggested` to get `IsHyperbolicWith`. Copy that two-line definition instead, as GromovHyperbolicGroups and CubicalHierarchiesAndCombination do, and drop the import.

## N02 — The Lean docstrings cite pull-request numbers

Lines 22–28, 63, 87–88, 263, 291, 325, 384 and 407 cite pull-request numbers; naming the roadmaps is enough.

## N03 — `exists_msqt` uses `letI` inside a hypothesis

Line 521 uses `letI` inside a hypothesis. An instance binder `[∀ i, ((N i).subgroupOf (P i)).Normal]` on the quantifier over `N` would avoid it.

## N04 — "Stand-in" reads as a weakened substitute

README line 88 and `Suggested.lean` line 31 call `IsVirtuallyConvexInRAAG` a "stand-in". It is an equivalent form (RightAngledArtinGroupsAndSpecialCubeComplexes §4.4), and "the equivalent form" would say so.

## N05 — The reference list does not match the citations

The References list Groves–Manning, *Specializing cubulated relatively hyperbolic groups*, which is cited nowhere. They lack Groves–Manning, *Quasiconvexity and Dehn filling* (Amer. J. Math. 143 (2021)), which line 1489 cites.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `f`-separation (AGM Prop. 4.4) | rose, `B = a`; square torus, meridian | tree: lines `g⟨a⟩` at distance `d ≥ 1`, `N_D ∩ N_D` of diameter `≤ 2D − d`, so `f = 2D + 1`; torus: 1-neighbourhoods meet in a line | sound; added compactness is what AGM's proof uses | none |
| 1.3 accidental loops (AGM Def. 4.6) | `Ξ` parallel to `B`, disjoint; `Ξ = B` | `Ξ ∩ B = ∅`, so no power is homotopic in `Ξ` into `B`: accidental; `Ξ = B`: none | sound | none |
| 2.2 double-dot cover (AGM Def. 5.2, Lemma 5.4) | two-petal rose; circle of two edges | `a ↦ (1,0)`, `b ↦ (0,1)`, index 4: 4 vertices, 8 edges; generator `↦ (1,1)`, double cover, 4 arcs | sound | none |
| 2.5 Check: hull of strip superconvex | `R × I`, `⟨a⟩`, strip `L × [0,1]` | hull `L × [0,1]`; `L × {2}` at distance 1, not contained | false as stated | R01 |
| 3.2 terminating hierarchy | `P = ∅` | AGM Def. 3.7: no hierarchy terminates in `∅`; trivial-or-peripheral form gives the hyperplane hierarchy | README right, AGM slip | none |
| 4.2 almost malnormal filled hierarchy | `ℤ/2 × F₂` splitting over `ℤ/2` | edge group finite: height 0; central: `E ∩ gEg⁻¹ = E ≠ 1` | README's form right | none |
| 5.1 equivariant kernels (AGM Def. 9.1) | `G′ = G`, infinite `P_i` | `gP_jg⁻¹ ≤ P_i` infinite gives `i = j`, `g ∈ P_i`, `gN_ig⁻¹ = N_i` | sound | none |
| 5.2 `exists_msqt` | `ι` empty; `P = (G)`; `P = (⊥)`; `F₂` rel `⟨[a,b]⟩` | `G(N) = G`; `G/N` tautological; `N = ⊥`; `⟨a,b ∣ [a,b]ⁿ⟩` has `χ = −(1 − 1/n) < 0` | sound | none |
| 5.3 fully QC VS fillings | `F₂`, `H = ⟨a, bab⁻¹⟩`, `P = (⟨a⟩)` | killing `aⁿ`: `H ↦ ℤ/n ∗ ℤ/n` (Kurosh); coset `gP_i` unique by almost malnormality | sound | none |
| 6.3 virtual torsion-freeness (AGM Prop. 10.7) | `ℤ/2 ∗ ℤ/3`; `F ∋ 1` and torsion representatives | torsion `x ∈ ker φ` is conjugate to `f ∈ F` with `φ f = φ 1`, so `x = 1` | sound | none |
| 6.4 one-edge theorem (Agol A.41) | `ℤ/2 × F₂`; double of a surface | finite edge group almost malnormal; `⟨c⟩` malnormal in both factors, height 1 | sound | none |
| 6.5 `isVirtuallyConvexInRAAG_iff_isQVH` | `G` finite; `ℤ²` | `⊥ ≤ G` of finite index, both sides hold; `ℤ²` not hyperbolic, excluded | sound | C03 |
| 7.1 `exists_hyperbolic_quotient_finite_image` | `H = G`, `E = ∅`; `⟨a⟩ ≤ F₂`, `E = {b}` | finite `Q`, injective on `F` (residual finiteness); `b̄ ∉ ⟨ā⟩` in `ℤ/n ∗ ℤ` | sound | none |
| 8.2 walls at bounded distance | `F₂` on its tree; `ℤ²` on the plane | trivial stabilisers, any `R`; parallel lines share `ℤ` at every distance | sound | none |
| 8.3 Agol Lemma 4.1 via 7.1 | `g = wk`, `w ∈ s_i G⁺` | `φ_i(s_i⁻¹g) ∈ φ_i(H_i)` contradicts `s_i⁻¹g ∈ E_i`; `G_{W_j} ∩ K` of finite index | sound | none |
| 9.1 `exists_invariant_colouring_measure` | path, `k = 2`; `K_{k+1}`; no edges; measurability | alternating pair, mass `1/2`; `(k+1)!` bijections; `c ↦ c ∘ (q⁻¹ •)` measurable, so `map` is not `0` | sound | none |
| 10.1 boundary patterns | square torus, two classes | splitting gives the 2×2 polyhedron; strata are opposite sides, refined to 4 facets | sound | none |
| 10.3 `exists_nat_solution` | `x₁ − x₂ = 0`; `x₁ + x₂ = 0`; `n = 0` | `(1/2, 1/2) → (1, 1)`; no nonzero nonnegative solution; `x ≠ 0` impossible | sound | none |
| 11.1 Check: acylindricity | two parallel curves | `G′ ⊇ ℤ²`; regular covers give both groups `⟨γ^m⟩ ↦ mnℤ`: conclusion holds | Check tests the route | C04 |
| 11.4 finite cover | `G` free on a tree; crossing walls | finite cover of the graph; a cycle injecting into a 4-cycle link is all of it | sound | none |
| 12.1 `isVirtuallyConvexInRAAG_of_isProperCubicalAction` | `dim 0`; `ℤ` on a line; Burger–Mozes | `G` finite; `ℤ` VS; simple, not hyperbolic, excluded | sound | none |
| 12.2 consequences and equivalence | `G` finite; `ℤ`; universe of `X` | regular representation in `GL(|G|, ℤ)`, `⊥` RFRS; `ℤ` virtually cyclic; dual of `G`-indexed walls in `Type u` | sound | none |
| 13.1 GM18 constants | GM18's graph vs this graph | GM18: half-edges, distance `≥ 2(|i−j|−1)`, `m = 2`, `c = 1` hold; here `m = 1`, `c = 2` | sentence misleading | C02 |
| 13.2 family height (GM18 Def. 3.28, Prop. 3.29) | `(⟨a⟩, ⟨b⟩)` in `F₂`; one subgroup | pairs of distinct cosets meet trivially, singletons infinite: height 1; agrees with GromovHyperbolicGroups §9.1 | sound | none |
| 13.4 GM18 Thm D, point stabilisers in Lean | `x` in open `k`-cube; `X` tree; `X` point | `Stab x ≤ Stab σ` of index `≤ 2^k k!`, so equivalent to cell hypothesis; point: `G` | sound | none |
| 14.1 BW Thm 5.3, cocompact Kleinian | `PSL(2, ℤ[i])`; Coxeter tetrahedron | parabolic `ℤ²` excluded; torsion via Selberg; `IsCofiniteKleinian` includes discreteness | sound | none |
| 14.2 Coxeter groups | `S = ∅`; `Ã₂`; `Δ(p,q,r)` | trivial `W`; `Ã₂` virtually `ℤ²`, excluded; `ws = tw ⟺ w ∈ w₀C(s)` | sound | none |
| hierarchy QH theorem in Lean | empty tree; leaf | Tau Ceti trees have a vertex, so terminal set nonempty; leaf: hypothesis = conclusion | sound | none |

- Source locators checked against the text: about 75, in AGM (arXiv v2), Agol (arXiv v1), GM18 (arXiv v5), BW (arXiv v3) and Hruska (Theorem 10.5), covering all 15 sampled sections and every headline.
- Library declarations opened at the pins: Mathlib `Prokhorov.lean` (`CompactSpace (ProbabilityMeasure E)`), `Coxeter/Inversion.lean` (`IsReflection`), `SpecificGroups/VirtuallyCyclic.lean`, `GroupTheory/Generators.lean`; Tau Ceti `GTree/Basic.lean`, `Serre/Tree.lean` (a tree has a vertex), `TrivialIntersection.lean`, `Kleinian/Covolume.lean`, `Kleinian/Basic.lean`, `ProjectiveSpecialLinearGroup/FinTwo.lean`.
- Cross-roadmap citations: 165 `*Needs:*` items, citing 80 distinct sections of 15 roadmaps, all found and stating what is used (table below). The 24 supplier Lean names in the README resolve to the suppliers' `Suggested.lean`. All 49 copied declarations match their suppliers' bodies except the documented `Subgroup.IsSeparable` namespace.
- Dependency check: `depcheck: 47 roadmaps, 156 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with only the 17 `sorry` warnings. `#check @` of all 17 theorems matches the README, with every binder (for example `[Finite ι]`) present. One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`): none of the 17 closes.
- Downstream use: Agol's theorem (12.1), 7 clauses: hyperbolic → `IsHyperbolicGroup` (GromovHyperbolicGroups); CAT(0) cube complex → `CubeComplex`, `IsCAT0` (PolyhedralAndCubicalComplexesDictionary §§4.1, 7.2); action, proper, cocompact → `IsCubicalAction`, `IsProperCubicalAction`, `IsCocompactCubicalAction` (CATZeroCubeComplexes Conventions); VS → `IsVirtuallyConvexInRAAG` (RightAngledArtinGroupsAndSpecialCubeComplexes §4.4).
- Downstream use: MSQT (5.2), 7 clauses: `G` hyperbolic VS → as above; `(G, P)` relatively hyperbolic → undistorted almost malnormal family (RelativelyHyperbolicGroupsAndDehnFilling §5.2); `Ṗ_i ⊴˙ P_i` → Mathlib `subgroupOf`, `Normal`, `FiniteIndex`; kernels → `IsFillingKernels` (§1.3 there); `P_i/N_i` → quotient group; filling → `G ⧸ fillingKernel N`.
- Downstream use: cocompact Kleinian groups (14.1, consumed by VirtualPropertiesOfThreeManifoldGroups §3.1), 8 clauses: `Γ ≤ PSL(2, ℂ)` → Mathlib; lattice → Tau Ceti `Subgroup.IsCofiniteKleinian`; no parabolics → Tau Ceti `IsParabolic`; hyperbolic, VS, linear, large, virtually RFRS → copied carriers and Mathlib `GeneralLinearGroup`; quasiconvex subgroups separable → `IsUndistorted`, `Subgroup.IsSeparable`, with geometrically finite = quasiconvex from GeometricallyFiniteKleinianGroups §5.2.

Overlap check: read CubicalHierarchiesAndCombination, RelativelyHyperbolicGroupsAndDehnFilling, VirtualPropertiesOfThreeManifoldGroups, CATZeroCubeComplexes, RightAngledArtinGroupsAndSpecialCubeComplexes, CoarseGeometryOfGroupsDictionary, FreeGroupsAndLimitGroups and GeometricTopology; nothing is shared. Each of the five open ones assigns the malnormal special quotient theorem, the quasiconvex hierarchy theorem, Agol's Theorems 1.1, A.1, A.41 and A.42, GM18 Theorem D and BW Theorem 5.3 to this roadmap. GeometricTopology §7.4 states only Agol's 3-manifold Theorems 9.1 and 9.2. The general results of C06 are owned here because none of the suppliers, all still open pull requests, states them.

Source independence: 16 passages compared with 5 sources (AGM Defs. 4.1–4.3, 4.6, 9.1, Lemma 5.17 and Prop. 10.7 proofs; Agol Thm. 5.2 proof, Def. 6.5, §7, Thm. 3.1 and Lemma 4.1 proofs; GM18 Def. 3.28, Thm. D proof and Rmk. 1.1, Thm. 3.26 proof; BW Thm. 5.3; Hruska Thm. 10.5), none shared beyond phrases the mathematics forces. Largest share AGM, about 54 of 121 locators. Contents compared with AGM and Agol: Layers 1–6 follow AGM §§4, 5, 8, 9, 10 and Layers 7–12 follow Agol's appendix and §§4–8. That order is forced by the needs lines 1.2→2.5→3.2→5.2→5.3→6.1→6.5 and 5.3→7.1→8.3→8.4→10.2→10.3→11.3→11.4→12.1. The roadmap departs from the sources where its needs require (Agol §3 moved to 11.1, Appendix A.1 placed before §4, new 5.3, Layers 13–14 from GM18 and BW). Independent.

Research link: Agol's Theorem 1.1 and the malnormal special quotient theorem (Agol 2013; Agol–Groves–Manning 2016) are the cubulation inputs of Agol's virtual Haken and virtual fibering theorems (Agol 2013, Theorems 9.1 and 9.2, with Bergeron–Wise 2012, Theorem 5.3), which VirtualPropertiesOfThreeManifoldGroups consumes. Groves–Manning 2023 extend them to improper actions. Rests on the README and on Agol §9.

Scope: mainstream mathematics — AGM, Forum Math. Pi 4 (2016) (arXiv abstract page: to appear there); Agol, Doc. Math. 18 (2013) (AGM's reference list); Bergeron–Wise, Amer. J. Math. 134 (2012) 843–859 (Crossref); Groves–Manning, Geom. Topol. 27 (2023) 3387–3460 (arXiv journal reference). Geometric group theory; no author matches kim-em.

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
| 8.3 | GromovHyperbolicGroups §10.2 | yes | yes | `exists_conj_free_product`, hypotheses met in 8.3 |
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

- Bridson–Haefliger, Propositions II.6.2(4) and III.Γ.3.9(1) (8.2, 14.2): Springer monograph, no legal open copy; 14.2's route for finite-order centralisers was checked by computation instead.
- AGM09, Proposition 3.12 and MP12, Theorem 1.1 and Corollary 1.9 (7.1, 13.2): cited for facts that RelativelyHyperbolicGroupsAndDehnFilling §6.3 owns; not fetched.
- Wise, *The structure of groups with a quasiconvex hierarchy* (Princeton, 2021): paywalled, and the README cites it only through AGM and Agol.
- AGM's published numbering (Forum Math. Pi) was not compared with arXiv v2, which was read. The README fixes Agol's numbering to arXiv v1, which was read.

Automatic checks set aside as false positives: the check that flags backticked names presented as this roadmap's own declarations reported six names, and the citation resolver reported eleven names as found nowhere. All are supplier declarations named beside their supplier citations, declared in the `Suggested.lean` of CubicalHierarchiesAndCombination or RightAngledArtinGroupsAndSpecialCubeComplexes, except `Hierarchy.IsQuasiconvex`, which this file declares.

## Source issues

- **Error** in AGM at Theorem 2.11 (pp. 5, 21): the source says the hierarchy terminates in `P′`, which by its Definition 3.7 means every terminal group is conjugate to a member of `P′`; it should allow trivial terminal groups, since with `P = ∅` no hierarchy terminates; affects a stated result.
- **Gap** in AGM at the proof of Theorem 2.12 (p. 36): the source says Lemma 8.3(4) makes the filled edge groups malnormal; it should conclude height at most one, so only almost malnormal when the quotient has torsion; affects a stated result.
- **Gap** in AGM at Proposition 4.4 (p. 12): the source says `Y` is any space and the `B_H` are any path-connected subspaces; it should assume them compact, as its quasi-isometries and bounded Hausdorff distances need; affects the proof.
- **Misprint** in AGM at §10.2 and Observation 10.4 (p. 38): the source says maximal subtrees with infinite stabilizer; it should say infinite pointwise stabilizer, since the whole tree has setwise stabilizer `G`; affects nothing.
- **Error** in Agol at the proof of Theorem 5.2 (arXiv v1, p. 7): the source says `p_n(c)(u) = p_n(c)(v)` forces `c(u) = c(v)` for any two vertices; it should say adjacent vertices, since a recoloured vertex and a non-adjacent vertex of colour 1 break it; affects the proof.
- **Error** in Agol at §6 (arXiv v1, p. 8): the source says the union of all hyperplanes is a locally convex subcomplex of the subdivision; it should say so only when no two hyperplanes cross, since two crossing midlines of a square give a non-full link; affects nothing.
- **Misprint** in Agol at §4, definition of `A_i` (arXiv v1, p. 6): the source bounds `d(g(W_i), W_i)` by `R`; it should be `2R`, as the proof of Lemma 4.1 uses and as the embedding of `N_R(W_i)` needs; affects the proof.
- **Gap** in Agol at Theorem A.40 (arXiv v1, p. 28): the source says long peripherally finite `H`-fillings lower the height strictly; it should assume `H` infinite, since for finite `H` the filling is trivial and height 0 cannot drop; affects a stated result.
- **Misprint** in Agol at Theorem A.42 (arXiv v1, p. 30): the source states only that hyperbolic groups in QVH are virtually special; it should state the equivalence announced in §2 (p. 4); affects nothing.

## For the human reviewers

- none
