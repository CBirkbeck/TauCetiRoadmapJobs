# Review of CubicalHierarchiesAndCombination (pull request #7241 at a1cb8e4)
**Verdict:** needs changes

**Summary.** Changes are needed for three findings. Both findings and all nine small corrections of the previous review are repaired, and the three added Lean statements (5.3, 6.7, 10.1) are sound. Two sentences still assert something false: the route of 5.3 says every member of the induced peripheral family equals a terminal group, which fails for finite members, and the Summary states the free-group amalgam theorem without finite generation of the factors. The third finding is that ninety *Needs:* citations go to roadmaps that are not on main, so the sections cannot be scheduled. There are also three small corrections and one format note. For the human reviewers, the Haglund–Wise, Hsu–Wise and Wise texts could still not be read.

## R01 (P2) — The route of 5.3 says every member of `P'` is conjugate into a terminal group "and equals it", which is false for finite members of `P'`

A reader takes from this sentence that the terminal groups of the induced hierarchy are exactly the members of `P'` up to conjugacy, and an implementer may try to prove it. The last clause of the route of 5.3 (lines 648–649) reads "conversely every member of `P'` is elliptic at every level, so is conjugate into a terminal group, and equals it".

Take `G = ℤ`, `P = (ℤ, 1)` and the leaf hierarchy. `(G, P)` is relatively hyperbolic in the form 5.3 uses (both members quasiconvex, the collection almost malnormal), and RelativelyHyperbolicGroupsAndDehnFilling §2.1 allows finite members. The hierarchy is fully `P`-elliptic and terminates in `P`. For any finite-index `G'`, the family `P'` contains the trivial group, which lies in the only terminal group `G'` and is not equal to it. The argument for equality (an infinite intersection of two conjugates of members forces the conjugates to coincide) needs the member to be infinite.

The stated theorem and `IsVirtuallyConvexInRAAG.exists_isFullyElliptic_induced` claim only that the induced hierarchy terminates in `P'`, which is true, so the clause is not needed. Either drop "and conversely … equals it", or write "every infinite member of `P'`".

## R02 (P2) — The Summary states Hsu–Wise's Corollary B for "amalgams of free groups", without the finite generation of the factors that 10.1 assumes

The overview is where a reader takes the headline from, and as written it is false. The Applications bullet (lines 58–60) says "Amalgams of free groups along finitely generated malnormal subgroups … act properly and cocompactly on CAT(0) cube complexes". Take two free groups of infinite rank amalgamated along the trivial subgroup, which is finitely generated and malnormal: the result is not finitely generated, and a group acting properly and cocompactly on a CAT(0) cube complex is. Section 10.1 and `Splitting.exists_cubeComplex_and_isVirtuallyConvexInRAAG_of_free` both assume finitely generated free factors.

Write "Amalgams of finitely generated free groups along finitely generated malnormal subgroups".

## R03 (P2) — Ninety *Needs:* citations go to roadmaps that are not on main, so the sections of Layers 4 to 10 cannot be scheduled from their needs

The project schedules work section by section from the *Needs:* lines, resolving each cited roadmap against the roadmaps in the repository. Eight roadmaps this README cites are not on main: GromovHyperbolicGroups, ResidualFinitenessAndSubgroupSeparability, RightAngledArtinGroupsAndSpecialCubeComplexes, RelativelyHyperbolicGroupsAndDehnFilling, PolyhedralAndCubicalComplexesDictionary, CATZeroCubeComplexes, CATZeroSpacesPartII and RightAngledArtinGroups. Each is a new roadmap in an open pull request. The check of the *Needs:* lines reports ninety citations of the first five as naming no roadmap, from 4.1 (line 465) to 10.2 (line 1970). Every cited section exists at the head of its pull request, and the dependency check finds no upward or cyclic edge, so the direction of supply is right. What fails is that none of these needs can be resolved until all eight suppliers have merged.

The rule for a supplier that is still a pull request is to state what is used here: a section of this roadmap for each group of statements taken from one of the eight (for instance a layer before Layer 1), each with a sentence naming the roadmap and layer it belongs to, with the *Needs:* lines pointing at those sections. Section 6.6 already does this for Martínez-Pedroza's theorem. The alternative is for this pull request to wait until the eight are on main, when the citations resolve as written; the description's merge order already places it after them.

## C01 — The route of 6.7 joins the vertex graphs by edges at "the vertices … fixed by `G_e`", but a finite edge group need not fix a vertex of a `(G_v; E_v)`-graph

In the second item of 6.7 (lines 885–888) the tree of graphs has, for each edge `e` of `T`, one edge joining the vertices of the two end graphs fixed by `G_e`. The third item applies this with "finite members omitted" from `E_v` (line 905), and CoarseGeometryOfGroupsDictionary §6.2 makes the peripheral family exactly the infinite vertex stabilisers. In the section's own Check, `G_v = ℤ/2 × ℤ` with edge group `ℤ/2`: the Cayley graph of `G_v` is a `(G_v; ∅)`-graph, and `ℤ/2` acts freely on its vertices, so there is no fixed vertex to attach to.

The repair is one sentence in the route: for each finite member of `E_v`, first add to `K_v` an orbit of new vertices `G_v / G_e`, each joined by one edge to a vertex of `K_v`. The graph stays fine and hyperbolic, with finitely many orbits of edges, finite edge stabilisers and the same infinite vertex stabilisers. The stated theorem is not affected.

## C02 — `IsHyperbolicWithGenerators` is no longer a verbatim copy of its owner's definition

The section comment at lines 291–296 of `Suggested.lean` says the definitions are "copied verbatim from the `Suggested.lean` of GromovHyperbolicGroups". At that roadmap's current head the body is `IsHyperbolicWith (WordMetric P) δ`, with a type synonym `WordMetric` declared there; here it is still `letI := P.normedGroup; IsHyperbolicWith G δ` (lines 307–310). The two say the same thing, and the other 33 copied definitions agree with their owners word for word. Copy the owner's current form, or say "copied, in an equivalent form".

## C03 — `metadata.toml` has the topic `math.GR` and no `core = true`

The roadmap is geometric group theory, so it is core, and a core roadmap without the key is passed over by workers that choose a roadmap for themselves. Add the line `core = true` after the topic.

## N01 — Three copied docstrings name Mathlib pull requests by number

Lines 301, 306 and 313 of `Suggested.lean` have "mathlib4#43723" and "mathlib4#44339". The owner's docstrings now say "proposed for Mathlib" without a number.

## Questions for the author

- 8.6 (lines 1561–1563) says Hsu–Wise assume each edge group almost malnormal in `G` and that their proof uses the collection form at each vertex. Is that their hypothesis, or do they assume that the collection of edge groups is almost malnormal? The paper could not be read here, so the attribution is untested; the statement of 8.8 is true either way (it follows from 9.1).

## Earlier findings

- R01 (Summary, virtual malnormality): repaired. Lines 26–27 now read "if the group is virtually torsion-free, virtually malnormal: its intersection with some finite-index subgroup is malnormal there".
- R02 (three absent headline statements, docstring silent on 10.2): repaired. `Splitting.IsTamelyGenerated.isUndistorted`, `IsVirtuallyConvexInRAAG.exists_isFullyElliptic_induced` and `Splitting.exists_cubeComplex_and_isVirtuallyConvexInRAAG_of_free` are stated, with `Splitting.exists_cubeComplex_of_isCyclic` as well, and the docstring names the lattice theorem and its missing carrier (lines 52–54).
- C01 (Wise's class): repaired. `IsWiseQVH` is now `IsWeakQVH`, "this roadmap's *weak QVH*" (line 779).
- C02 (3.2 as an equality of sets): repaired. "each of whose groups at level `i` is `gKg⁻¹ ∩ G₀` for some `K`" (line 418); the docstring says the length is not recorded.
- C03 (redundant hypotheses): repaired. `hmal` is gone from `Splitting.exists_cubeComplex`, 8.8 derives almost malnormality from the collection hypothesis (lines 1678–1681), and 2.3 no longer asks `C` for a hierarchy.
- C04 (Agol 2013 credit and numbering): repaired. Lines 12–15 and the reference entry (lines 2223–2226).
- C05 (three pointers): repaired. "the previous check" (line 474), "Hruska–Wise's Lemma 7.3 there" (line 1234), "before their Definition 2.1" (line 879).
- C06 (Martínez-Pedroza's theorem cited from a route): repaired. It is stated in 6.6, with a sentence placing it in RelativelyHyperbolicGroupsAndDehnFilling Layer 6.
- C07 (consumers): repaired. Only CubulatedHyperbolicGroupsAreVirtuallySpecial is listed.
- C08 (`_root_.Subgroup.IsSeparable`): repaired. The statements use `IsSeparable (H : Set G)`.
- C09 (description): repaired. The description lists the thirteen suppliers and the one consumer.
- N01 (roadmap pull-request numbers in the Lean file): repaired for the roadmaps; the Mathlib numbers remain (N01 above).
- N02 (`Group.Generators` file): repaired (line 2078).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.3 AGM Def 3.14, Rem 3.17 | length 0; all structures degenerate | every level `{X}`, terminal `X`; AGM16 lines 325–334 allow degenerate structures | holds | none |
| 1.4 cutting | Möbius band core; boundary-parallel circle | no bicollar; pieces an annulus and a Möbius band | holds | none |
| 3.2 AGM Cor 3.19, Lean | surface HNN, `G₀ = ker(t ↦ 1)`; `S₃`, `A = ⟨(12)⟩`, `g = (13)` | `G₀\G/A` has 2 classes: `A`, `tAt⁻¹`; `gAg⁻¹ ∩ A = 1` against `A` | holds; AGM16 lines 378–386 | none |
| 4.1 AGM Def 3.9, Rem 3.10 | `G` free on `x,z,w,t`, `D = ⟨x,y⟩`, `y = txt⁻¹` | `⟨x⟩` malnormal in `G`; `D` malnormal in `A`; `D ∩ tDt⁻¹ ∋ y`, `t ∉ D` | holds | none |
| 4.3 HW Lemma 9.1, AGM Prop 3.27, Lean | `ℤ/2 × F₂`, `H = ℤ/2 × ⟨a⟩`; `H = ⟨a, bab⁻¹⟩` | `H ∩ F₂ = ⟨a⟩` malnormal; `K = H ∗ ⟨b²⟩` of index 2, `H` a free factor | holds | none |
| 4.4 Lean | edge group of finite index: `A ∗_C C`, `[A : C] < ∞` | malnormal of finite index in infinite `G'` forces `G' ≤ gCg⁻¹`; `G₀` = core of `C` works | holds | none |
| 5.1 AGM Def 3.31 | `P = ∅`; `ℤ² = ℤ ∗_ℤ`, `P = (ℤ²)` | vacuous; `ℤ²` fixes no vertex of the line | holds; AGM16 lines 441–452 | none |
| 5.2 route | `P''` infinite, `P'' ∩ G₀` fixes `v ≠ w` | `P'' ∩ E ⊇ P'' ∩ G₀` infinite, so `P'' ≤ E ≤ Stab v` | holds | none |
| 5.3 AGM Thm 3.33, Lean | leaf, `P = (G)`; `G = ℤ`, `P = (ℤ, 1)` | leaf: terminal `⊤ = G ∩ G'`; second: member `1 ≠ G'`, the terminal group | theorem holds; route clause false | R01 |
| 6.4 `isQVH_iff_isWeakQVH`, `of_surjective` | finite `F`; `ℤ²`; `H` not finitely generated | `F`: `of_le` from `⊥`; `ℤ²` weak only; `IsUndistorted` forces finite generation | holds | none |
| 6.5 Lean | `ℤ/2 ∗ ℤ/3`; pinned `IsMulTorsionFree` | virtually free; the class asks unique roots of commuting pairs only, so it is torsion-freeness | holds | none |
| 6.6 MP12 Thm 1.1 (2) | `H₁ = ∅`, `H₂ = (F₂)`, `Q = [F₂, F₂]` | `Q ∩ F₂ = Q` not finitely generated, hypothesis fails, conclusion fails | holds; MP12 lines 30–35 | none |
| 6.7 BW Thm 4.12, Lean | `K` finite; `K = G`; `K = G_v`; darts `ae_d`, `be_{d'}` at `v` | `T' = {w}`, `K_w = K`; `T' = T`; stabilisers `aH_da⁻¹ ∩ bH_{d'}b⁻¹` finite iff collection condition | holds; BW13 lines 541–546 | none |
| 6.7 route, tree of graphs | `G_v = ℤ/2 × ℤ`, `G_e = ℤ/2`, Cayley graph | `ℤ/2` acts freely on vertices: no fixed vertex | route gap for finite edge groups | C01 |
| 7.1 definitions | not computed: text unread | — | not verifiable | none |
| 7.2 Check | one-square torus, `a`- and `b`-circles | wedge has `π₁ = F₂`, which does not embed in `ℤ²` | Check holds; locators unread | none |
| 7.3 Check | 2-fold cover of the rose, both letters swapping `u, v` | the two elevations are circles through `u` and `v`: two common points | Check holds; locators unread | none |
| 7.5 Check | `P` contractible | sides simply connected, every cover trivial on them | Check holds; locators unread | none |
| 7.6 Check | genus 2, separating curve | `⟨[a,b]⟩` maximal cyclic, so malnormal in a torsion-free hyperbolic group | Check holds; locators unread | none |
| 8.1 transverse walls meet | `W ∩ W' = ∅` | `W' ⊆ ←W − W`, then `→W ⊆` one open halfspace of `W'`, so `→W ∩ →W'` or `→W ∩ ←W'` is empty | holds | none |
| 8.1 Checks | `ℤ` on `ℝ`; `ℤ²` on `ℝ²` with vertical walls | `#(a,b) ≥ d − 1`; `#((0,0),(0,n)) = 0` | hold | none |
| 8.2 divergence lemma | `ℝ`, `σ₁ = [0,a]`, `λ₁ = [a,0]`; inductive form | `|γ| = 0 < a`; `|λ| ≥ 2(6L+6δ)` gives `|λ| − (6L+6δ) ≥ |λ|/2` | consistent; locators unread | none |
| 8.8, 8.9 Lean | `A ∗_C C`; one-edge HNN; collection ⇒ almost malnormal | star tree: collection says `C` almost malnormal in `A`; `at ∉ C`; path between `e`, `ge` has two darts with a common target | holds (follows from 9.1) | none |
| 8.10 | `A ∗ B` | `X_e` a point, `D_e` the midpoint of one edge | holds | none |
| 9.1 Lean | finite edge group; ascending HNN `C = A` | finite: almost malnormal; `C ∩ tCt⁻¹ ≅ C` finite forces `A` finite | holds | none |
| 9.2 Wise Thm 11.2, AGM Thm 6.1 | leaf; `ℤ²` | tautology; excluded twice (not hyperbolic, edge group normal) | holds; AGM16 lines 1250–1252, 1307–1309 | none |
| 9.3 Lean | finite terminal groups | finite group: `G₀ = ⊥` is convex in the RAAG on `Fin 0` | holds | none |
| 10.1 Cor B, Lean | `M = F₁`; `M = 1`; rank 0; infinite rank | `⊤` malnormal; free product; trivial; `F_∞ ∗ F_∞` not finitely generated | Lean and 10.1 hold; Summary false | R02 |
| 10.1 Cor C, Lean | HNN, `C ≅ ℤ` malnormal in `G` | collection `{C, tCt⁻¹}`: `C ∩ a tCt⁻¹ a⁻¹ = 1` as `at ∉ C` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphsOfSpaces §§2.1, 2.2, 2.6 | yes (main) | yes | |
| 1.2 | GraphsOfSpaces §§3.1, 3.3, 3.4, 4.2, 5.1 | yes (main) | yes | |
| 1.4 | GraphsOfSpaces §§6.1, 6.2 | yes (main) | yes | |
| 2.1 | FreeGroupsAndLimitGroups §§4.7, 4.8 | yes (main) | yes | |
| 2.3 | FreeGroupsAndLimitGroups §§4.5, 4.11 | yes (main) | yes | |
| 2.4 | FreeGroupsAndLimitGroups §4.12 | yes (main) | yes | |
| 3.1 | FreeGroupsAndLimitGroups §4.10 | yes (main) | yes | |
| 4.1 | GromovHyperbolicGroups §§1.5, 9.1 | yes (open head) | yes | §9.1 re-read: AGM Lemma 3.24 with the almost malnormal form |
| 4.2 | GromovHyperbolicGroups §§1.5, 11.1 | yes (open head) | yes | §11.1 re-read: finite generation of vertex groups included |
| 4.2 | FreeGroupsAndLimitGroups §§4.3, 4.5 | yes (main) | yes | |
| 4.3 | GromovHyperbolicGroups §§8.1, 9.1, 9.2 | yes (open head) | yes | §9.2 re-read: double coset bound |
| 4.3 | ResidualFinitenessAndSubgroupSeparability §1.2 | yes (open head) | yes | re-read: overgroup form |
| 4.3, 4.4 | RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 6.2 | yes (open head) | yes | re-read |
| 4.4 | GromovHyperbolicGroups §9.1 | yes (open head) | yes | |
| 5.3 | RelativelyHyperbolicGroupsAndDehnFilling §§2.1, 5.2 | yes (open head) | yes | re-read; §2.1 allows finite members (R01) |
| 6.1 | PolyhedralAndCubicalComplexesDictionary §§6.3, 7.1, 7.2, 8.1, 8.2 | yes (open head) | yes | |
| 6.1 | CATZeroSpacesPartII §§9.4, 13.3 | yes (open head) | yes | |
| 6.1 | CATZeroCubeComplexes §§5.1, 5.3 | yes (open head) | yes | |
| 6.2 | PolyhedralAndCubicalComplexesDictionary §§9.3, 9.4 | yes (open head) | yes | |
| 6.2 | CATZeroCubeComplexes §9.4 | yes (open head) | yes | re-read |
| 6.2 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.1 | yes (open head) | yes | |
| 6.3 | GromovHyperbolicGroups §§8.1, 11.5 | yes (open head) | yes | §11.5 re-read: Kapovich's almost malnormal form, the HNN separation |
| 6.4 | GromovHyperbolicGroups §§5.5, 8.1 | yes (open head) | yes | |
| 6.5 | ResidualFinitenessAndSubgroupSeparability §9.1 | yes (open head) | yes | re-read |
| 6.6 | RelativelyHyperbolicGroupsAndDehnFilling §§2.1, 5.2, 6.1 | yes (open head) | yes | re-read; §6.1 Checks give `P = ∅` and `(G)` |
| 6.6 | CoarseGeometryOfGroupsDictionary §4.2 | yes (main) | yes | re-read |
| 6.7 | RelativelyHyperbolicGroupsAndDehnFilling §§2.1, 5.2, 6.1, 6.3 | yes (open head) | yes | §6.3 first item re-read |
| 6.7 | CoarseGeometryOfGroupsDictionary §§6.1, 6.2 | yes (main) | yes | §6.2: peripheral family is the infinite vertex stabilisers (C01) |
| 6.7 | GromovHyperbolicGroups §§8.1, 8.2 | yes (open head) | yes | |
| 7.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §§5.1, 5.2 | yes (open head) | yes | |
| 7.1 | CATZeroCubeComplexes §§1.3, 5.1, 5.4 | yes (open head) | yes | |
| 7.2 | CATZeroCubeComplexes §5.4 | yes (open head) | yes | |
| 7.2 | GromovHyperbolicGroups §§3.2, 3.4 | yes (open head) | yes | |
| 7.6 | RightAngledArtinGroupsAndSpecialCubeComplexes §§6.2, 7.5 | yes (open head) | yes | §7.5 re-read: Minasyan products |
| 7.6 | CATZeroCubeComplexes §9.4 | yes (open head) | yes | |
| 7.7 | RightAngledArtinGroupsAndSpecialCubeComplexes §7.2 | yes (open head) | yes | re-read |
| 7.7 | GromovHyperbolicGroups §§8.1, 11.5 | yes (open head) | yes | |
| 7.7 | CATZeroCubeComplexes §§5.1, 9.4 | yes (open head) | yes | |
| 7.8 | ResidualFinitenessAndSubgroupSeparability §9.1 | yes (open head) | yes | |
| 7.8 | CATZeroCubeComplexes §7.1 | yes (open head) | yes | |
| 7.9 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.2 | yes (open head) | yes | |
| 8.1 | CATZeroCubeComplexes §§6.1, 6.2, 8.2, 9.1 | yes (open head) | yes | §9.1 re-read |
| 8.1 | GromovHyperbolicGroups §§1.2, 8.1 | yes (open head) | yes | |
| 8.2 | GromovHyperbolicGroups §§2.1, 2.2 | yes (open head) | yes | |
| 8.3 | CATZeroCubeComplexes §§5.1, 5.3 | yes (open head) | yes | |
| 8.3 | ResidualFinitenessAndSubgroupSeparability §1.2 | yes (open head) | yes | |
| 8.3 | PolyhedralAndCubicalComplexesDictionary §§8.1, 8.2 | yes (open head) | yes | |
| 8.4 | CATZeroCubeComplexes §§5.1, 5.3, 7.1 | yes (open head) | yes | |
| 8.4 | CATZeroSpacesPartII §13.3 | yes (open head) | yes | |
| 8.4 | ResidualFinitenessAndSubgroupSeparability §1.2 | yes (open head) | yes | |
| 8.5 | CATZeroCubeComplexes §§1.3, 5.1, 5.2, 7.1 | yes (open head) | yes | |
| 8.5 | CATZeroSpacesPartII §§2.1, 6.3, 13.3 | yes (open head) | yes | |
| 8.5 | GromovHyperbolicGroups §§1.2, 2.1, 3.2, 3.3, 8.1 | yes (open head) | yes | §3.3 used for quasi-isometry invariance only |
| 8.6 | CATZeroCubeComplexes §§6.2, 7.1, 7.5, 8.2 | yes (open head) | yes | |
| 8.6 | GromovHyperbolicGroups §§7.2, 8.1 | yes (open head) | yes | |
| 8.7 | CATZeroCubeComplexes §§5.4, 8.1, 9.4 | yes (open head) | yes | §8.1 re-read: `H`-walls |
| 8.7 | RightAngledArtinGroupsAndSpecialCubeComplexes §§4.2, 5.2, 6.2 | yes (open head) | yes | |
| 8.7 | ResidualFinitenessAndSubgroupSeparability §1.2 | yes (open head) | yes | |
| 8.8 | CATZeroCubeComplexes §§6.2, 7.1, 7.2, 8.1, 8.2, 9.1, 9.4 | yes (open head) | yes | |
| 8.8 | GromovHyperbolicGroups §§1.2, 5.5, 8.1 | yes (open head) | yes | |
| 8.8 | ResidualFinitenessAndSubgroupSeparability §1.3 | yes (open head) | yes | |
| 8.9 | CATZeroCubeComplexes §§7.1, 8.1, 8.2, 9.1, 9.4 | yes (open head) | yes | |
| 8.9 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.4 | yes (open head) | yes | re-read |
| 8.10 | CATZeroCubeComplexes §§5.1, 6.2, 7.1 | yes (open head) | yes | |
| 9.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §§4.4, 4.6, 6.2, 7.2 | yes (open head) | yes | re-read |
| 9.1 | CATZeroCubeComplexes §7.1 | yes (open head) | yes | |
| 9.1 | ResidualFinitenessAndSubgroupSeparability §2.2 | yes (open head) | yes | re-read |
| 9.3 | RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 6.2, 6.4 | yes (open head) | yes | |
| 10.1 | GromovHyperbolicGroups §§6.1, 8.1, 11.5, 11.6 | yes (open head) | yes | |
| 10.1 | ResidualFinitenessAndSubgroupSeparability §§7.2, 9.4 | yes (open head) | yes | |
| 10.2 | CATZeroCubeComplexes §§8.2, 9.1, 9.2 | yes (open head) | yes | |
| 10.2 | GromovHyperbolicGroups §7.2 | yes (open head) | yes | |
| 10.2 | ResidualFinitenessAndSubgroupSeparability §§1.2, 3.2, 3.3 | yes (open head) | yes | |

Rows without a note were resolved by heading at the current heads this round (all 123 distinct section and layer citations exist), and their content was read at the previous head.

- Downstream use: `Hierarchy.isVirtuallyConvexInRAAG` (9.2; CubulatedHyperbolicGroupsAreVirtuallySpecial 5.2, 6.4), 6 clauses: hyperbolic → copied `IsHyperbolicGroup`; hierarchy → `Hierarchy` (2.2); quasiconvex → `Hierarchy.IsQuasiconvex`, `IsUndistorted` (GromovHyperbolicGroups §1.5); local almost malnormality → `Hierarchy.IsLocallyAlmostMalnormal` (4.1); terminal groups → `Hierarchy.terminalSubgroups`; virtually compact special → `IsVirtuallyConvexInRAAG` (RightAngledArtinGroupsAndSpecialCubeComplexes §4.4).
- Downstream use: `Hierarchy.exists_isTISubgroup_induced` with `Hierarchy.exists_induced` (4.4, 3.2; consumer 3.2, 6.4), 7 clauses: hyperbolic → `IsHyperbolicGroup`; virtually torsion-free → `IsVirtuallyTorsionFree` (Mathlib `IsMulTorsionFree`); quasiconvex → 4.1; separable edge groups → `IsSeparable` (ResidualFinitenessAndSubgroupSeparability §1.2); normal finite-index `G₀` → Mathlib `Subgroup.Normal`, `Subgroup.FiniteIndex`; malnormal intersections → `TauCeti.IsTISubgroup`, `Subgroup.subgroupOf`; induced hierarchy → `Hierarchy.exists_induced`.
- Downstream use: `IsQVH` with `IsQVH.of_surjective` (6.4; consumer 6.5), 3 clauses: QVH → `IsQVH G ⊤` (`Splitting`, `IsUndistorted`, Mathlib `Subgroup.relIndex`); finite extension → Mathlib `MonoidHom.ker`, `Function.Surjective`; agreement with Agol's class → 6.4 prose target. The consumer's copies of `Splitting`, `Hierarchy`, `IsQVH` and `IsVirtuallyTorsionFree` agree with this file word for word.
- Locators checked against the text this round: 24 in AGM (arXiv v2: Definitions 3.3–3.14, Remarks 3.8–3.17, Examples 3.15–3.16, Proposition 3.18 to Theorem 3.33, Theorems 6.1, 6.2, Remark 6.4), 7 in Bigdely–Wise (arXiv v1: Definitions 0.1, 2.1, Corollary 1.6, Theorems 2.6, 4.7, 4.12, 4.13), 2 in Martínez-Pedroza (arXiv v4: Theorem 1.1, Corollary 1.9).
- Library declarations opened at the pins: `TauCeti.IsTISubgroup` (`TauCeti/GroupTheory/TrivialIntersection.lean`), `TauCeti.GTree.IsEllipticSubgroup` (`GTree/Basic.lean`), `TauCeti.SerreGraph.IsConvex` (`Combinatorics/Graph/Serre/Convex/Basic.lean`), `TauCeti.GTree.collapse`, `isEllipticSubgroup_of_finite`, `Lifting.π₁TreeEquiv`; Mathlib `IsMulTorsionFree` (`Algebra/Group/Monoid.lean`), `Group.Generators` (`GroupTheory/Generators.lean`), `IsCyclic` (`Algebra/Group/DivInvMonoid.lean`), `MulAut.conj`, `Subgroup.relIndex`, `SimpleGraph.mulCayley`, `HNNExtension`, `Monoid.PushoutI`.
- Copied definitions compared with their owners' current Lean files: 34 compared, 33 identical, 1 differing in form (C02).
- Dependency check: `depcheck: 52 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 90 finding(s)`, every line of the form `UNRESOLVED: … <roadmap> §x.y: no roadmap has that name` (GromovHyperbolicGroups 37, RightAngledArtinGroupsAndSpecialCubeComplexes 22, ResidualFinitenessAndSubgroupSeparability 13, PolyhedralAndCubicalComplexesDictionary 9, RelativelyHyperbolicGroupsAndDehnFilling 9); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line (R03).
- Elaboration: `lake env lean` on `Suggested.lean` gives 21 `sorry` warnings and nothing else. The one-tactic probe (`rfl`, `trivial`, `simp_all`, `infer_instance`) closed none of the 21 theorems. The elaborated signatures show no lost binder. No cube-complex hyperplane and no hyperbolic `n`-space is declared in the pinned libraries or in any roadmap's Lean file, so the docstring's two reasons stand.
- The pull request changes nothing outside the folder. Title and description agree with the head: thirteen suppliers, one consumer, the two headline theorems not stated, section 6.6.

Overlap check: read CubulatedHyperbolicGroupsAreVirtuallySpecial, CATZeroCubeComplexes, RelativelyHyperbolicGroupsAndDehnFilling, RightAngledArtinGroupsAndSpecialCubeComplexes, GromovHyperbolicGroups, VirtualPropertiesOfThreeManifoldGroups, GraphsOfSpaces, CoarseGeometryOfGroupsDictionary and FreeGroupsAndLimitGroups. The hyperbolic case of Hruska–Wise 2009, Theorem 9.3 is stated here (4.3) and its relative form is RelativelyHyperbolicGroupsAndDehnFilling §7.3's; the case `∅ ⊆ P` of Martínez-Pedroza's Theorem 1.1 is stated here (6.6) and RelativelyHyperbolicGroupsAndDehnFilling §6.3 uses the theorem in a route without stating it. Both READMEs record these splits, so each form has one owner. Hierarchies, QVH, MQH and the Haglund–Wise and Hsu–Wise theorems are owned here and cited by the others. Nothing else is shared.

Source independence: 13 passages compared with 3 sources (AGM, Bigdely–Wise, Martínez-Pedroza), none reproduced; two definitional sentences (1.3, 6.2) share runs of at most 9 words with AGM Definition 3.14 and Example 3.15, wording the definitions force. Largest share Hsu–Wise 2015, about 88 of about 270 locators, whose text and contents could not be read. Contents compared with AGM §3: Layers 2–5 parallel §§3.1, 3.3, 3.4, 3.5 in an order the *Needs:* lines force (3.2 needs 2.2; 4.4 needs 3.2; 5.2 needs 3.2), each with material AGM lacks (2.4, the finite generation of 4.2, Haglund–Wise's Lemma 9.1): independent.

Research link: Layers 3–6 and 9 state the hierarchy results (AGM Theorems 3.30, 3.33, 6.1, 6.2, Definition 10.1, Lemma 10.6) on which Agol–Groves–Manning (2016) build their proofs of Wise's malnormal special quotient and quasiconvex hierarchy theorems, inputs of Agol's virtual Haken theorem (2013). Rests on AGM §§3, 6 and 10, read here.

Scope: mainstream mathematics — geometric group theory; headlines stated in Agol–Groves–Manning, Forum Math. Pi 4 (2016); Haglund–Wise, Ann. of Math. 176 (2012); Hsu–Wise, Invent. Math. 199 (2015); Agol, Doc. Math. 18 (2013); Bigdely–Wise, Michigan Math. J. 62 (2013). The middle three venues verified in AGM's bibliography; none by the pull request's author.

## Not verifiable

- Haglund–Wise 2012 (sampled 7.1, 7.2, 7.3, 7.5, 7.6; also 4.3 Lemma 9.1, 6.1, 7.7–7.9, 10.2): the Annals page and its PDF are on a host the sources service does not class; no author-page copy was found.
- Hsu–Wise 2015 (sampled 8.1, 8.2, 8.10; also 8.3–8.8, 10.1): Invent. Math. is paywalled, and the citation resolves to nothing else.
- Wise's manuscript of 2012 (sampled 9.2, Theorem 11.2; also 4.1, 6.3, 8.7, 9.1, 9.3): no legal copy found. Theorem 11.2 is confirmed only through AGM's citation of it for their Theorem 6.1.
- Agol 2013 in the published numbering: arXiv v1 was read at the previous round; the README cites that numbering.
- Hruska–Wise 2009 and 2014, Kapovich 2001, Martínez-Pedroza–Wise 2011, Sageev–Wise 2015 and Bass 1993 are outside the sample and were not fetched.

Automatic checks set aside as false positives: none.

## Source issues

- **Gap** in AGM16 at Theorem 3.33, proof (p. 11): the source says every element of the induced peripheral family appears as a conjugate of a terminal group; it should say every infinite element, since a finite member lies in a terminal group without being one; affects nothing.
- **Gap** in BW13 at Theorem 4.12, proof, Steps 2–3 (p. 14): the source treats the stabiliser in the subgroup of every vertex of the Bass–Serre tree as relatively quasiconvex, though tame generation gives this only on the finite subgraph; it should pass to the nearest vertex of the tame subtree; affects the proof.

## For the human reviewers

- Not tested: Hsu–Wise 2015 has the largest share of locators (about 88 of 270). Its text and contents could not be read legally, so no comparison was made; likewise Haglund–Wise 2012 and Wise's manuscript.
- R03 rests on eight suppliers that are open pull requests (#7168, #7164, #7239, #7204, #6414, #7208, #7160, #6806). Whether this pull request restates what it uses or waits for them to merge is a decision on the order of the chain.
