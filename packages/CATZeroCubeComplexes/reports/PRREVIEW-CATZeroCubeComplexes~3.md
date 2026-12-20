# Review of CATZeroCubeComplexes (pull request #7208 at e50dbb3)
**Verdict:** needs changes

**Summary.** Changes are needed. This head repairs all six findings of the previous review, but three statements that the previous review did not flag are wrong. §9.4 says the stabilizer of an essential hyperplane has codimension one, which the roadmap's own Check in §8.1 refutes (`D∞` on the line). §7.4 says a halfspace cuts properly "for some (equivalently every)" vertex; the two are not equivalent, and with "some" the stabilizer of an essential halfspace need not have codimension one. §5.2 calls the projection onto a convex subcomplex a combinatorial retraction, which it is not in the sense the Conventions fix. There are also one small correction, one format note and one question. Nothing is left for a human to decide.

## R01 (P1) — §9.4 says the stabilizer of an essential hyperplane has codimension one; it is the stabilizer of a halfspace that does, and the Check of §8.1 is a counterexample

The third item of §9.4 (lines 1199–1200) reads "hyperplane stabilizers are quasiconvex … and, for an essential hyperplane, of codimension one (§7.4)". An implementer cannot prove this, and a consumer who takes hyperplane stabilizers as codimension-one subgroups gets a false input.

Take `G = D∞ = ⟨s, t | s², t²⟩`, which is hyperbolic, acting on the line with vertices `ℤ`, `s` acting by `k ↦ 1 − k` and `t` by `k ↦ −1 − k` (left multiplication on the Cayley graph, as in the Check of §8.1). The action is proper and cocompact. The hyperplane at `1/2` has halfspaces `{k ≥ 1}` and `{k ≤ 0}`. Both contain orbit points arbitrarily far from it and its orbit is infinite, so it is essential in the sense of §7.4 and of §7.6. Its stabilizer is `⟨s⟩`, which exchanges the two halfspaces. The Check of §8.1 (lines 996–1001) computes that `⟨s⟩` does not have codimension one: the coset graph `⟨s⟩\ℤ` is a ray, with one end. The stabilizer of the halfspace is trivial and has codimension one, as §7.4 says.

The smallest repair: "the stabilizer of each halfspace of an essential hyperplane has codimension one (§7.4), and so does the hyperplane stabilizer when none of its elements exchanges the two halfspaces". It would help to say there which sense of "essential" is meant, since §7.4 and §7.6 define two.

## R02 (P1) — In §7.4, "cuts properly for some (equivalently every) vertex x" is not an equivalence, and with "some" the stabilizer of an essential halfspace need not have codimension one

The definition (lines 807–810) lets an implementer take either quantifier. They give different notions, and the first item of the section ("the stabilizer of an essential halfspace has codimension one", line 816) is false for one of them.

Let `S` be the star with centre `c` and leaves `ℓ_q`, `q ∈ ℤ²`, and `X = S × ℝ` with the line cubulated at the integers. Let `G = ℤ² × ℤ` act by `(q, n) · (ℓ_p, m) = (ℓ_{p+q}, m + n)` and `(q, n) · (c, m) = (c, m + n)`. Let `h = {(ℓ_0, m) | m ∈ ℤ}`, a halfspace with infinite orbit.

- For `x = (ℓ_0, 0)`: `h ∩ G x = {(ℓ_0, m)}` and `G x ∖ h = {(ℓ_p, m) | p ≠ 0}` are both unbounded.
- For `x′ = (c, 0)`: `h ∩ G x′ = ∅`.
- The stabilizer of `h` is `K = 0 × ℤ`, which is normal with `G/K = ℤ²`, so `e(G, K) = e(ℤ²) = 1`. `K` does not have codimension one.

So `h` is essential if "some" is read and not if "every" is read, and only the second reading makes the theorem true. The sentence comes from Roller, §11, definition (i) before Proposition 11.1 ("for some x, and then for all x"; Roller line 2882), which has the same slip. Roller's own proofs use the notion for every x: the proof of Proposition 11.18 (Roller lines 3217–3219) concludes that H does not cut properly from one point whose orbit misses `H*`.

The smallest repair is to write "if for every vertex x both `h ∩ G x` and its complement in `G x` are unbounded", and to drop "equivalently". The route's sentence "conversely, `A = {g | g x ∈ h}` for a vertex x" then stands as written.

## R03 (P2) — The projection of §5.2 is not a combinatorial map in the sense the Conventions fix, so "combinatorial retraction" misstates the first item

The Conventions take combinatorial maps from PolyhedralAndCubicalComplexesDictionary §6.3, where each cube goes by an isometry onto a face of the same dimension (`IsCombinatorialMap` in `Suggested.lean` asks for `unitCube (X.dim i) ≃ᵢ cubeFace G`). The first item of §5.2 (lines 521–523) says the projection "extends to a combinatorial retraction `X → Y`", and its own parenthesis says cubes are collapsed. For X an edge and Y one of its ends, the retraction sends a 1-cube to a 0-cube. Stated with the roadmap's predicate, the item is false.

The smallest repair: "extends to a cellular retraction `X → Y` that maps each cube onto a cube of Y by the orthogonal projection onto a face, collapsing the directions of the hyperplanes not meeting Y". The 1-Lipschitz claim is unaffected.

## C01 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.GR"`. The roadmap is geometric group theory and topology, which the repository's filing rules count as core, and CoarseGeometryOfGroupsDictionary on main carries the key. Add the line `core = true` after the topic.

## N01 — A stray space in "Lyndon– Schupp" (§2.2, line 274).

## Questions for the author

- §9.4 states superconvexity for bi-infinite combinatorial geodesics. AGM, Definition 5.12, says only "geodesic", and the proof of AGM, Lemma 5.15, differentiates a coordinate of a locally geodesic path (AGM lines 1113–1118), which suggests geodesics of the Euclidean metric. Is the combinatorial form the one CubulatedHyperbolicGroupsAreVirtuallySpecial §2.5 needs? I did not check that section's use, so I do not know whether both forms should be stated.

## Earlier findings

- R01 (the converse in §8.1): repaired. Lines 984–987 now conclude that `Ḧ` has codimension one, "and so does H when no element of H exchanges U and V", and the `D∞` example is a Check.
- R02 (Θ as a transitive closure): repaired. Line 174 reads "the equivalence relation generated by".
- R03 (missing headlines and docstring): repaired. `IsMedianGraph.exists_separating_halfspace`, `CubeComplex.IsCAT0.exists_isCodimensionOne_of_unbounded` and `exists_isQuasiconvex_iff_exists_cocompact_convex` are stated, and the docstring has a section on what is not statable.
- R04 (nonempty): repaired, in the Summary (line 42), in §5.1 (line 488) and by a new Check.
- R05 (cohomological dimension): repaired. §7.2 cites FinitenessAndDualityOfGroups §§5.1–5.2, which state `gd G` and `cd_R G ≤ gd G`.
- R06 (Bass–Serre tree of the rose): repaired. Line 1249 reads "it is the Cayley tree".
- C01–C08 and N01–N04: all taken up. The Haagerup route cites Niblo–Reeves §3, Technical Lemma, part 1, which is where the kernel is. The copies of supplier definitions are again identical to the suppliers' heads. Bounded packing is stated without a metric for countable groups.

## Verified sound

| target | instance | README side | other side (source or computation) | result |
|---|---|---|---|---|
| 1.2 Θ and halfspaces | tree; `Q₃` antipodes | Θ equality; d = 3 | no 4-cycle, generated relation is equality; `σ_x Δ σ_y` has 6 elements; Roller Thm 2.7 at line 613 | sound |
| 1.3 separation | `∅` and V; C₆ paths | not separated; Helly fails off median | `v ∉ W(u,v)`; meets `{2},{4},{0}`, total ∅; Roller 2.2, 2.8 at lines 540, 628 | sound |
| 2.3 dual curves | m×n rectangle | m+n arcs | m vertical, n horizontal midlines, each pair crossing at most once | sound; Sageev §4 and Wise not readable |
| 3.2 distance | (0,0),(2,3) | 5 | 2 vertical and 3 horizontal lines; Roller §10 (ii)–(v) at lines 2793–2813 | sound |
| 3.3 median, special | one-square torus | indirect self-osculation, not CAT(0) | germs a, ā opposite in the link 4-cycle; Dictionary §8.2 Check; Roller Thm 10.3 and (vi) | sound |
| 4.1 cube completion | `Q₃` plus antipodal edge | not median, so no stray `Q_k` | `{100,111}` and `{110,101,000}` form `K_{2,3}`; Roller Props 10.1–10.2 at lines 2735–2737 | sound |
| 4.3 contractible | fan; torus | contractible; aspherical | compact-cells lemma, Whitehead equivalence and `IsAspherical` exist in Tau Ceti at the pin | sound |
| 5.1 convex subcomplexes | empty set; staircase | not CAT(0); hull `[0,2]²` | `SimplyConnectedSpace` needs nonempty; `I((0,0),(2,2))` is the 3×3 grid | sound |
| 5.2 projection | edge onto an end | combinatorial retraction | 1-cube to 0-cube; `IsCombinatorialMap` needs equal dimension | R03 |
| 5.3 local isometries | loop a in torus; ∂ square | local isometry; not | a, ā not adjacent, `ℤ → ℤ²` injective; image not full, `ℤ → 1` | sound; Haglund–Wise not readable |
| 5.4 bounded hull | infinite cube, `Y = {0} ∪ {eᵢ}`; D = 0 | distance n − 1 | distances n, n−1, n+1; chain of length ≥ n/D, m ≤ R, so n ≤ DR; D = 0 is a point | sound |
| 8.1 H-walls | `D∞`, `H = ⟨s⟩` | `Ḧ = 1` codimension one, H not | `e(D∞, 1) = 2`; `⟨s⟩\ℤ` a ray, one end; HW Def 2.10, Rem 2.12 at lines 609, 652 | sound |
| 8.1 wall stabilizer | `{G, G}` for infinite-index H | commensurable with H | excluded: `U ∩ V = G` is not H-finite; HW line 618 | sound |
| 9.2 limit sets | `ℤ`, `H = 1`; `ℤ` on `ℝ`, `Z = {0}` | `{+∞}`, `{−∞}`, `∅`; wall `{ℕ, −ℕ}` | `ΛU ∩ ΛV = ∅ ⊆ ΛH`; `U ∩ V = {0}`; `ΛH ⊆ ΛU` uses nonvacuous | sound |
| 9.3 Bergeron–Wise | G finite; `ℤ`; cut condition | point; line; g cut by W | `∂G = ∅`, k = 0; `g^k ∈ U ∖ V` for large k, so `g^k ∈ U ∩ gⁿU`; BW 1.3, 1.4 at lines 59, 78; HW Thm 5.5 at line 1369 | sound |
| 9.4 hyperplane stabilizers | `D∞` on the line, hyperplane at 1/2 | stabilizer codimension one | stabilizer `⟨s⟩`, `e = 1`; halfspace stabilizer 1, `e = 2` | R01 |
| 9.4 convex cores | normal closure of a in `F₂` | no cocompact convex subtree | quotient graph infinite, `F₂/N ≅ ℤ`; AGM 5.12–5.13 at lines 1074–1089 | sound |
| 10.3 Coxeter groups | `D∞`; `S₃` | line; 3-cube | walls at edge midpoints; 3 pairwise transverse walls, 8 orientations, 6 group elements; `#(1,w) = ℓ(w)` by left inversions | sound; Niblo–Reeves 2003 not readable |
| 7.4 cuts properly | star over `ℤ²` times line, `G = ℤ² × ℤ` | some ⇔ every | x on a leaf: both unbounded; x on the centre: `h ∩ Gx = ∅`; stabilizer has `e = 1` | R02 |
| 7.2 Roller fixed point | flip of an edge | fixes midpoint, no vertex | invariant finite cube is the edge; Roller Thm 11.9 at line 3050 | sound |
| 7.3 Haagerup | `f_g = 1_{σ_gx} − 1_{σ_x}` | `‖f_g − f_h‖² = 2 d(gx, hx)` | `|σ Δ σ′| = 2d` by 1.2; NR97 Technical Lemma at line 202 | sound |
| 7.6 double skewering | `d ⊆ h` | two flips | `g h* ⊆ g d* ⊊ d`; flip of `g h*` gives k with `k g h ⊊ g h* ⊊ d` | sound |
| 7.6 essential core | `ℤ/2 × ℤ` on the strip | core a line, not embedded | vertical hyperplane: both sides at distance 1/2, trivial; flip swaps boundary lines; CS11 Prop 3.5 at line 637 | sound |
| 10.1 trees | `⊕ℤ` as a ray of groups | no edge group codimension one | `ℤⁿ` normal, quotient `⊕ℤ ≅ ℤ × ⊕ℤ`, one end | sound |
| 10.4 surfaces | genus g, 4g squares | links 4g, 4, 4g | centre 4g squares; side midpoint 2 + 2; corner 4g; g = 1 gives 4, 4, 4 | sound |
| `HasBoundedPacking` | F finite, a ≠ b | `x⁻¹y ∈ F` for representatives | same as `gᵢ⁻¹gⱼ ∈ HFH`; a finite F lies in a ball | sound |
| `isMedianGraph_dualGraph` | no walls; two copies of `({x,z},{y,z})` | median | one 0-cube; four 0-cubes forming a square | sound |
| `bergeronWise` | G finite | proper cocompact X | boundary empty, hypothesis vacuous, X a point | sound |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | AlgebraicTopology §1.7 | at the head of the dictionary's pull request | yes | named in the description |
| 2.1 | PolyhedralAndCubicalComplexesDictionary §§3.3, 4.1 | yes | yes | |
| 2.2 | PolyhedralAndCubicalComplexesDictionary §§4.1, 6.3 | yes | yes | |
| 2.3 | PolyhedralAndCubicalComplexesDictionary §§7.1, 8.1 | yes | yes | |
| 3.1 | PolyhedralAndCubicalComplexesDictionary §§7.2, 8.1, 8.2 | yes | yes | |
| 3.3 | PolyhedralAndCubicalComplexesDictionary §§4.1, 9.3 | yes | yes: special excludes direct self-osculation only | |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §§4.1, 5.2, 7.1, 7.2 | yes | yes | |
| 4.2 | PolyhedralAndCubicalComplexesDictionary §§4.1, 6.3, 7.2 | yes | yes | |
| 4.3 | PolyhedralAndCubicalComplexesDictionary §§3.3, 7.2 | yes | yes | |
| 5.1 | PolyhedralAndCubicalComplexesDictionary §§6.3, 8.1 | yes | yes | |
| 5.1 | CATZeroSpacesPartII §§7.1, 9.4 | yes | yes, in finite dimension | |
| 5.3 | PolyhedralAndCubicalComplexesDictionary §§6.3, 7.1, 7.2 | yes | yes | |
| 5.5 | PolyhedralAndCubicalComplexesDictionary §§3.4, 4.1, 5.2, 6.3, 7.1, 8.1 | yes | yes: local isometries between simple complexes | |
| 7.1 | PolyhedralAndCubicalComplexesDictionary §§6.3, 7.2, 7.4 | yes | yes | |
| 7.1 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | |
| 7.1 | GromovHyperbolicGroups §1.2 | yes | yes | |
| 7.2 | ClassifyingSpaces Layer 2 | yes | yes: homology of a CW `K(G, 1)` | |
| 7.2 | FinitenessAndDualityOfGroups §§5.1–5.2 | yes | yes: `gd G`, `cd_R G ≤ gd G` | |
| 7.2 | PolyhedralAndCubicalComplexesDictionary §3.3 | yes | yes | |
| 7.6 | CATZeroSpacesPartII §§9.4, 10.1, 10.2, 12.1 | yes | yes | |
| 7.6 | CATZeroSpaces §3.3 | yes | yes | |
| 8.1 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | |
| 9.1 | GromovHyperbolicGroups §§2.3, 8.1, 8.2, 9.2 | yes | yes | |
| 9.1 | CoarseGeometryOfGroupsDictionary §4.2 | yes | yes | |
| 9.2 | GromovHyperbolicGroups §§1.3, 3.2, 4.1, 4.3, 7.3 | yes | yes | |
| 9.2 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | |
| 9.3 | GromovHyperbolicGroups §§4.4, 6.1, 7.1, 7.2, 7.3 | yes | yes: infinite subgroups contain a loxodromic | |
| 9.4 | GromovHyperbolicGroups §§1.2, 3.2, 8.1, 8.2 | yes | yes: lines with ends in `ΛH` stay near H | |
| 10.1 | FreeGroupsAndLimitGroups §§4.6, 4.7 | yes | yes | |
| 10.4 | PolyhedralAndCubicalComplexesDictionary §§5.2, 7.1, 9.2 | yes | yes | |
| 10.5 | PolyhedralAndCubicalComplexesDictionary §5.2 | yes | yes | |

- Source locators checked against the text this round: about 75 in 10 sources (Roller, HW, HW09, BW, Nica, NR97, CS11, AGM, Agol, Haglund 2007).
- Library declarations opened at the pin: Mathlib `CoxeterSystem.IsReflection`, `IsLeftInversion`, `leftInvSeq` (GroupTheory/Coxeter/Inversion.lean), `SimpleGraph.boxProd`, `Group.Generators`, `gromovProduct`; Tau Ceti `finite_setOf_nonempty_inter_openCell_of_isCompact`, `HasHaagerupProperty`, `Matrix.condNegSemidef_sq_norm_sub`, `not_hasHaagerupProperty_semidirectProduct_slTwo`, `PolygonalComplex.facePresentationEquivQuotient`, `SerreGraph.IsBetween`, and the Boundary and SurfaceModel files. All exist.
- Cross-roadmap citations resolved: about 50 section ids in 11 roadmaps, on main or at the open heads. The 26 ids of this README that other open roadmaps cite all exist.
- The 17 definitions copied from PolyhedralAndCubicalComplexesDictionary and the 11 copied from GromovHyperbolicGroups are identical to those roadmaps' heads, declaration by declaration.
- Elaboration: `lake env lean` on `Suggested.lean` gives 19 `sorry` warnings and no error. The elaborated types of the 19 theorems match their README statements, with no binder lost.
- One-tactic probe: none of the 19 theorems closes by `simp`, `rfl`, `infer_instance`, `trivial`, `decide`, `aesop` or `exact?`.
- Dependency check: `depcheck: 53 roadmaps, 182 edges, 0 problem(s)`; no upward or cyclic edge.
- Section check: 59 unresolved citations, all of sections of roadmaps that are open pull requests (see below); no cycle, no held need, no section without needs.

Downstream use: the vertex graph of a CAT(0) cube complex is median (3.3, `IsCAT0.isMedianGraph_vertexGraph`), 5 clauses: cube complex → PolyhedralAndCubicalComplexesDictionary §4.1 (`CubeComplex`, copied); CAT(0) → Dictionary §7.2 (`IsCAT0`); vertex graph → Conventions (`vertexGraph`); interval and median → 1.1 (`interval`, `IsMedianGraph`); distance → Mathlib `SimpleGraph.dist`.

Downstream use: the Bergeron–Wise criterion in wall form (9.3, `bergeronWise`), 7 clauses: hyperbolic G with finite P → GromovHyperbolicGroups (`IsHyperbolicWithGenerators`, copied); `∂G` → CoarseGeometryOfGroupsDictionary §3.2 and GromovHyperbolicGroups §4.4 (`WordBoundary`); quasiconvex H → CoarseGeometryOfGroupsDictionary §4.2 (`IsQuasiconvex`); H-wall → 8.1 (`IsHWall`); limit sets of subsets → Conventions (`setLimitSet`); dual complex → 6.2 and 8.1 (in Lean existence only, as the docstring says); proper and cocompact → Conventions.

Downstream use: superconvex cores (9.4, `IsQuasiconvex.exists_superconvex_core`), 6 clauses: proper cocompact action → Conventions; quasiconvex H → CoarseGeometryOfGroupsDictionary §4.2; convex H-invariant vertex set → Conventions (`IsConvexSet`); H-cocompact → finitely many H-orbits, by local finiteness (7.1); bi-infinite combinatorial geodesic → `ℤ → X⁰` with `d(γ i, γ j) = |i − j|`; bounded neighbourhood → `vertexGraph.dist`. The kind of geodesic is the question above.

Overlap check: read PolyhedralAndCubicalComplexesDictionary, CubicalHierarchiesAndCombination, RightAngledArtinGroupsAndSpecialCubeComplexes, CubulatedHyperbolicGroupsAreVirtuallySpecial, RelativelyHyperbolicGroupsAndDehnFilling (open), CoarseGeometryOfGroupsDictionary and GraphsOfSpaces (main). Cube complexes, links, hyperplanes as definitions: the Dictionary, consumed here. Median graphs, wallspaces, H-walls, the dual complex, bounded packing, the Davis complex as a cube complex: this roadmap; the other four cite it by section. Superconvex pairs and relative cubulation: the consumers. Nothing has two owners.

Source independence: 20 passages compared with 10 sources, none shared beyond what a definition forces (the closest is the definition of "cuts properly", about seven words in common with Roller §11); largest share HW, 34 of about 140 locators in the layers; contents compared with HW's sections 2, 3, 5 and 7: independent, since Layers 6, 8 and 9.1 draw on them in another order and scope and Layers 1–5, 7 and 10 have no counterpart there.

Research link: Layers 6–9 (Sageev's dual complex, the Hruska–Wise criteria, the Bergeron–Wise criterion, superconvex cores) are the cubulation inputs of Agol's virtual Haken theorem (Agol 2013) and of Agol–Groves–Manning (2016), which uses Lemma 5.13 and the cubical subdivision. This rests on the README's downstream consumers and on those texts, read.

Scope: mainstream mathematics — headlines in Sageev (Proc. London Math. Soc. 71, 1995), Nica (Algebr. Geom. Topol. 4, 2004), Niblo–Reeves (Geom. Topol. 1, 1997), Hruska–Wise (Compos. Math. 150, 2014), Bergeron–Wise (Amer. J. Math. 134, 2012), Caprace–Sageev (GAFA 21, 2011); Nica's and Niblo–Reeves' venues read from the texts' running heads, the others as the README gives them.

## Not verifiable

- Sageev 1995, §4 and Theorems 4.10 and 4.13: paywalled; checked as stated in Roller §10.
- Chepoi 2000; Bandelt–Chepoi, §2; Haglund–Wise, *Special cube complexes*; Sageev–Wise 2015; Niblo–Reeves 2003; Bożejko–Januszkiewicz–Spatzier: no legal copy read. The README marks each "not consulted", and the statements they are cited for were checked by computation or against Roller.
- Lyndon–Schupp, Chapter V §1; Wise, *From riches to raags*, §2: books with no open copy.
- Haglund 2008, Theorems H and 2.28: checked only as cited in AGM.
- Munro 2025, Theorem 2.1: checked only as cited in PolyhedralAndCubicalComplexesDictionary §8.1.

Automatic checks set aside as false positives: the check that every cited section exists reports 59 citations as unresolved. All are sections of PolyhedralAndCubicalComplexesDictionary, GromovHyperbolicGroups and CATZeroSpacesPartII, or AlgebraicTopology §1.7. Each exists at the head of the open pull request that the description names as a dependency, and the check reads main only.

## Source issues

- **Error** in Roller at §11, definition (i) before Proposition 11.1, p. 85: the source says a halfspace cuts properly if both parts of some orbit are unbounded, and that this then holds for all orbits; it should require it for every point, since orbits of different points can differ; affects a stated result.
- **Error** in CS11 at Proposition 3.5, last sentence, p. 14: the source says the essential core embeds as an invariant convex subcomplex; it should say an invariant convex subcomplex splits as the core times a bounded factor (`ℤ/2 × ℤ` on a strip); affects a stated result.
- **Gap** in AGM at Lemma 5.13, p. 27: the source states the lemma for the fundamental group of any nonpositively curved cube complex; it should assume a proper cocompact action, which the proof uses through a compact set K; affects the proof.
- **Error** in Agol at §6: the source says the union of all hyperplanes is a locally convex subcomplex of the cubical subdivision; it should say each embedded hyperplane is, the union failing where two hyperplanes cross; affects the proof.
- **Misprint** in HW at Remarks 2.2–2.3, pp. 7–8: the source says duplicate vacuous walls are allowed, yet condition (3) of Remark 2.3 excludes duplicates of every partition; it should exempt the vacuous wall; affects nothing.

## For the human reviewers

- none
