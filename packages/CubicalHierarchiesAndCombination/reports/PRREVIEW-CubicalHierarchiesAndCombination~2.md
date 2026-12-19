# Review of CubicalHierarchiesAndCombination (pull request #7241 at 6dc230b)
**Verdict:** needs changes

**Summary.** Changes are needed for two findings: the Summary states the virtual-malnormality headline in a form that is false for subgroups with torsion (the README's own Check in 4.3 is a counterexample), and `Suggested.lean` leaves out three headline theorems that can be stated at the pins (the Bigdely–Wise criterion, AGM Theorem 3.33 and Hsu–Wise Corollary B), while its docstring does not say that the lattice theorem cannot be stated. There are also nine small corrections, chief among them that the README's sources give Wise's class QVH as a class of hyperbolic groups, and two format notes. For the human reviewers, the Hsu–Wise, Haglund–Wise and Wise texts could not be read, so their locators and the comparison with the contents of Hsu–Wise are untested.

## R01 (P2) — The Summary says a separable quasiconvex subgroup of a virtually torsion-free hyperbolic group is malnormal in a finite-index subgroup containing it, which is false when the subgroup has torsion

The overview is where a reader takes the headline from. What 4.3 proves (AGM Proposition 3.27) and what `exists_finiteIndex_isTISubgroup_subgroupOf` states is weaker: some finite-index subgroup G₀ has H ∩ G₀ malnormal in G₀. G₀ need not contain H. The Summary (lines 22–24) says instead that H is "almost malnormal in a finite-index subgroup containing it (Haglund–Wise), and malnormal in one if the group is virtually torsion-free".

The README's own first Check of 4.3 refutes this. Take G = ℤ/2 × F₂, which is hyperbolic and virtually torsion-free, and H = ℤ/2 × ⟨a⟩, which is quasiconvex and separable. Any finite-index K ⊇ H contains the central ℤ/2 ≤ H. Since [G : H] = ∞, K also contains some k ∉ H, and then H ∩ kHk⁻¹ ⊇ ℤ/2 ≠ 1. So H is malnormal in no finite-index subgroup containing it, although H ∩ F₂ = ⟨a⟩ is malnormal in F₂.

The fix is to replace the clause with "and, if the group is virtually torsion-free, virtually malnormal: its intersection with some finite-index subgroup is malnormal there".

## R02 (P2) — Three headline theorems that can be stated at the pins are missing from `Suggested.lean`, and the docstring does not name the one that cannot

The Summary lists the following as headlines:
- the Bigdely–Wise quasiconvexity criterion (6.6);
- the relative form of virtual malnormality, AGM Theorem 3.33 (5.3), which the Summary gives as "the same holds for fully `P`-elliptic hierarchies relative to a peripheral structure";
- under Applications, Hsu–Wise Corollary B (10.1) and the lattice theorem (10.2).

None of these is in `Suggested.lean`. The module docstring explains only why Layer 7 and Layer 1 are missing. The first three can be stated with what the file already has.

I wrote scratch statements against the built module, and all three elaborate with only the `sorry` warning:
- **6.6.** A `Splitting G ⊤` with `IsUndistorted` edge groups and the darts-with-common-target finiteness hypothesis already used in `Splitting.exists_cubeComplex`. The tamely generated subgroup `H` is given by a convex (`TauCeti.SerreGraph.IsConvex`) `H`-invariant set of vertices with finitely many `H`-orbits of vertices and darts, whose `H`-stabilizers are `IsUndistorted` in the vertex stabilizers. The conclusion is `IsUndistorted H`.
- **5.3.** It needs one recursive six-line definition of fully `P`-elliptic, through `TauCeti.GTree.IsEllipticSubgroup`. Relative hyperbolicity of a hyperbolic `G` can be written as RelativelyHyperbolicGroupsAndDehnFilling §5.2 characterises it: a finite almost malnormal family of undistorted subgroups. Alternatively, copy that roadmap's real-bodied `IsRelHypFamily`.
- **10.1.** A splitting with two quotient vertices and one geometric edge, free vertex groups of finite rank, a finitely generated edge group that is malnormal in both vertex groups, and the conclusion `IsVirtuallyConvexInRAAG G`, with the cube complex action as well if wanted.

The lattice theorem (10.2) needs `Isom(ℍⁿ)`, which neither pinned library has, so the docstring should say that.

The fix is to add the three statements and one docstring sentence naming 10.2 and the missing carrier.

## C01 — The README's own sources give Wise's Definition 11.5 as a class of hyperbolic groups, so "Wise's class without hyperbolicity" is not Wise's class as cited

Several places say that `IsWiseQVH` is Wise's Definition 11.5 with the hyperbolicity requirement dropped: 6.4 (line 764), its Check "ℤ² is in Wise's class and not in Agol's" (lines 793–795), the Summary's "the hyperbolic members of Wise's class" (line 47), and the docstrings at lines 471–472 and 485–486 of `Suggested.lean`. But Agol 2013, Definition 2.6, and AGM, Definition 10.1, both cite Wise's Definition 11.5 for "the smallest class of hyperbolic groups" closed under the four operations.

The theorem `isQVH_iff_isWiseQVH` is true about the class this file defines. Only the name and the attribution mislead. Either cite the place where Wise drops hyperbolicity, or present `IsWiseQVH` as this roadmap's variant ("QVH without the hyperbolicity requirement") and reword the Check, the Summary and the docstrings to match.

## C02 — In 3.2, "whose groups at level i are the groups gKg⁻¹ ∩ G₀" is false if read as an equality of sets

A hierarchy has one group at level 1 for each quotient vertex. Take G₀ = G and F₂ = ⟨a⟩ ∗ ⟨b⟩: the level-1 groups are ⟨a⟩ and ⟨b⟩, while the groups g⟨a⟩g⁻¹ ∩ G₀ are infinitely many. AGM Corollary 3.19 says that each group is of that form, and so does the Lean (`Hierarchy.exists_induced` gives only that inclusion). Write "each group at level i is gKg⁻¹ ∩ G₀ for some K at level i and g ∈ G" (line 410), and the same in the Summary (lines 19–20) if wanted. The Lean also drops "of the same length". That is harmless, but the docstring could say so.

## C03 — Two hypotheses are implied by others or not needed

- **8.8–8.9 and `Splitting.exists_cubeComplex`.** Almost malnormality of each edge group in G (README line 1623; `hmal`, `Suggested.lean` line 618) follows from the collection hypothesis (`hcoll`). An infinite subgroup fixing two distinct edges of the Bass–Serre tree fixes two distinct darts with a common target on the path between them, so `Stab(e) ∩ Stab(ge)` is finite whenever `ge ≠ e`. Drop it, or say it is implied.
- **2.3.** In "free products and amalgams A ∗_C B of groups with such hierarchies, when C has one" (lines 335–336), the clause about C is not used. The terminal groups of the concatenated hierarchy are those of A and B.

## C04 — Agol's 2013 paper and theorem are credited to Agol, Groves and Manning, and its statement numbers are those of arXiv v1

- **Authorship.** The reference (line 2169) lists *The virtual Haken conjecture* as by Agol, Groves and Manning. It is by Agol, with an appendix by Agol, Groves and Manning.
- **The theorem.** The Summary (lines 12–14) says Agol, Groves and Manning prove that hyperbolic cubulated groups are virtually special. That is Agol's 2013 theorem. AGM 2016 give alternate proofs of the malnormal special quotient theorem and of Wise's quasiconvex hierarchy theorem (their abstract and §10).
- **Numbering.** Definition 2.6, Theorem 2.7, Lemma 2.8 and Theorem A.42 match arXiv v1. AGM, citing the Documenta paper, call v1's Theorem 2.7 "Theorem 2.9" and v1's Theorem A.40 "Theorem A.47", so the published numbering is shifted. Say "numbering of arXiv v1", as the reference entry already does for Haglund–Wise.

## C05 — Three pointers miss their target

- **4.1.** The Check at line 465 says "the hierarchy of ℤ² in the next check", but that is the previous Check.
- **8.1.** Line 1189 cites "Haglund–Wise's Lemma 7.3" in CATZeroCubeComplexes §9.1. There "HW" is Hruska–Wise, *Finiteness properties of cubulated groups*, whose Lemma 7.3 is the statement used.
- **6.6.** Line 837 places Bigdely–Wise's citation of Martínez-Pedroza–Wise "after their Definition 2.1". It is in the paragraph before it.

## C06 — 6.6 cites "the MP12 Theorem 1.1 item" of RelativelyHyperbolicGroupsAndDehnFilling §6.3, but that section has Theorem 1.1 only as a step of its proof route

The third item of 6.6 needs MP12 Theorem 1.1 for the structures ∅ ⊆ P (lines 869–870). RelativelyHyperbolicGroupsAndDehnFilling §6.3 states its items as the absolute case and MP12 Corollary 1.9, and mentions Theorem 1.1 only after "Route for the general case: prove …". An implementer who proves §6.3 another way does not provide it. Either state the ∅ ⊆ P case here, in its own section, with MP12 as source, or cite it as the route step it is.

## C07 — Of the consumers named in Downstream consumers, only CubulatedHyperbolicGroupsAreVirtuallySpecial cites this roadmap

At their current heads, VirtualFibering, VirtualPropertiesOfThreeManifoldGroups and SurfaceSubgroupsOfHyperbolicThreeManifolds do not cite CubicalHierarchiesAndCombination anywhere (lines 1954–1958). Drop those two bullets, or say that the use is planned.

## C08 — `_root_.Subgroup.IsSeparable` gives this file a fully qualified name that four other roadmaps' `Suggested.lean` files also declare

At line 283, ResidualFinitenessAndSubgroupSeparability, RightAngledArtinGroupsAndSpecialCubeComplexes, CubulatedHyperbolicGroupsAreVirtuallySpecial and VirtualPropertiesOfThreeManifoldGroups each also declare `Subgroup.IsSeparable` at the root. Every other copied definition here lives in this file's namespace. A local name, with `IsSeparable (K : Set G)` written at the uses, removes the clash.

## C09 — The description lists the suppliers and consumers incompletely

- **Suppliers.** "It consumes GraphsOfSpaces, …, RelativelyHyperbolicGroupsAndDehnFilling" leaves out FreeGroupsAndLimitGroups, CoarseGeometryOfGroupsDictionary, PolyhedralAndCubicalComplexesDictionary, CATZeroSpacesPartII, RightAngledArtinGroups and GeometricTopology, which the README cites.
- **Consumers.** "is consumed by CubulatedHyperbolicGroupsAreVirtuallySpecial, VirtualFibering and SurfaceSubgroupsOfHyperbolicThreeManifolds" should name only the first (C07).
- **Graphs of spaces.** "builds graphs of spaces" should read "uses GraphsOfSpaces' graphs of spaces to build graph of spaces structures".

## N01 — The `Suggested.lean` module docstring and section comments cite other roadmaps by pull-request number

Lines 25–38, 62, 87–88, 263, 291 and 331 contain "TauCetiRoadmap PR #6806" and similar. Name the roadmaps only.

## N02 — `Group.Generators` is in `Mathlib/GroupTheory/Generators.lean`, not `Mathlib/Geometry/Group/WordMetric.lean`

This is the supplier list at line 2028.

## Questions for the author

- Does Wise's manuscript, in the version of October 29, 2012, define QVH without requiring hyperbolicity (C01)? The text could not be read here. Both AGM and Agol quote it with the requirement.
- 8.6 and 8.8 say that Hsu–Wise assume each edge group almost malnormal in G and that their proof needs the collection form. Do they instead assume that the collection of edge groups is almost malnormal in G? By the argument of C03 that implies the vertex collections. The paper could not be read here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Summary, 4.3 headline | G = ℤ/2×F₂, H = ℤ/2×⟨a⟩ | every finite-index K ⊇ H has k ∉ H with H∩kHk⁻¹ ⊇ ℤ/2; H∩F₂ = ⟨a⟩ malnormal in F₂ | Summary false; 4.3 and Lean true | R01 |
| 4.3 HW Lemma 9.1, Lean | H = ⟨a, bab⁻¹⟩ ≤ F₂; H of finite index | K = ker(F₂→ℤ/2) = ⟨a, bab⁻¹, b²⟩, H a free factor, malnormal; K = H works | holds | none |
| 4.3 AGM Prop 3.27, Lean | H finite; H of finite index in infinite G | torsion-free G₀: H∩G₀ = 1; malnormal of finite index forces G₀ ≤ H | holds | none |
| 3.2 AGM Cor 3.19, Lean | G₀ = G, F₂ = ⟨a⟩∗⟨b⟩ | level 1 = {⟨a⟩,⟨b⟩}; conjugates g⟨a⟩g⁻¹ infinitely many | set equality false; inclusion (Lean, AGM) true | C02 |
| 3.2 Checks | surface group, G₀ ⊇ A of index 2; S₃, A = ⟨(12)⟩, g = (13) | G₀\G/A has 2 elements: A, tAt⁻¹; gAg⁻¹∩A = 1 vs A | holds | none |
| 1.3 AGM Def 3.14, Rem 3.17 | length 0; all degenerate | levels all {X}, terminal X; matches AGM p. 8 | holds | none |
| 1.4 cutting | Möbius band core; boundary-parallel circle | no bicollar; annulus and Möbius band | holds | none |
| 2.2 AGM Defs 3.4–3.5 | leaf; degenerate splitting below a vertex | edges ∅, terminal {H}; same edge and terminal sets | holds | none |
| 2.3 AGM Def 3.7, examples | genus g; finite F | free vertex group rank 2(g−1)+1 = 2g−1; F fixes a vertex of every tree, so F is terminal | holds; one clause unused | C03 |
| 4.1 Check, local malnormality | G = A∗_{⟨x⟩}, txt⁻¹ = y | G free on x,z,w,t; ⟨x⟩ malnormal; D∩tDt⁻¹ ∋ y infinite | holds; pointer wrong | C05 |
| 4.2 Checks | BS(1,2) | ⟨a⟩ distorted; ℤ[1/2]⋊ℤ = HNN of ℤ[1/2] by ×2, vertex group not finitely generated | holds | none |
| 4.4 Lean | ℤ/2×F₂ over ℤ/2; edge group of finite index | G₀ = F₂, edge∩G₀ = 1; finite-index malnormal in infinite G′ forces G′ ≤ K | holds | none |
| 5.2 route | P″ infinite, P″∩G₀ fixes v and w | P″∩E ⊇ P″∩G₀ infinite, so P″ ≤ E ≤ Stab v | holds | none |
| 6.1 HW §6 cut/glue | one-square torus; several preimages in C | annulus, ℤ∗_ℤ = ℤ²; cones on full subcomplexes with non-adjacent apices keep links flag | holds | none |
| 6.2 AGM Ex 3.15 | rose of F₂; square torus | F₂ = ℤ∗_1, ℤ = 1∗_1; ℤ² = ℤ∗_ℤ; matches AGM p. 8 | holds | none |
| 6.3 Lean | ℤ² = ℤ∗_ℤ; HNN separation | normal infinite edge excluded; C∩a(tCt⁻¹)a⁻¹ finite as at ∉ C | holds | none |
| 6.4 IsQVH, of_surjective, iff | finite F; ℤ² | F: of_le from ⊥, relIndex = card F; ℤ² ∈ IsWiseQVH, not IsQVH; AGM Def 10.1, Agol Def 2.6 hyperbolic | defined objects fine; attribution not | C01 |
| 6.5 AGM Lemma 10.6, Lean | ℤ/2∗ℤ/3; Mathlib `IsMulTorsionFree` | virtually free; `isMulTorsionFree_iff_not_isOfFinOrder` gives torsion-free for groups | holds | none |
| 6.6 BW Thm 4.12 | (ℤ/2×ℤ)∗_{ℤ/2}(ℤ/2×ℤ), H = ℤ/2; H∩gKg⁻¹ | H fixes all vertices, tame with T′ = {v}; H_{gv} ≤ H_u by equivariant projection | holds; route cites a route step | C06, R02 |
| 7.7 HW Thms 8.2, 1.2, 8.3 | genus 2, separating curve | ⟨[a,b]⟩ maximal cyclic hence malnormal; Bass–Serre path argument for amalgams | holds (text unread) | none |
| 7.8 HW Thm 8.5 | D∞ on ℝ, P̃ = ½ | H = 1; translates all half-integers; components vertices with stabilizer ℤ/2; G₀ = 2ℤ, circle of two edges, special | holds | none |
| 7.9 HW Thm 9.2 | square torus; torsion-free π₁ | conclusion holds though excluded; almost malnormal in torsion-free group is malnormal | holds | none |
| 8.5 Hsu–Wise §5, Lemma 5.2 route | reflection of N(D′) fixing p | unique projection q′ fixed, so q′ ∈ D′; convexity gives q = q′ | holds (text unread) | none |
| 8.8 Hsu–Wise Thm 8.1, Lean | A∗_C B∗_C D; collection | C malnormal in G but darts at B share C; collection forces infinite subgroups to fix ≤ 1 edge | holds; hmal redundant | C03 |
| 8.9 Checks | 2ℤ ≤ ℤ on ℝ, co-induced (a,b) ↦ (b,a+1) | t²: +(1,1), quotient a cylinder, not compact; walls {t^j : j ≥ m}, dual a line | holds | none |
| 8.10 | A∗B | X_e a point; D_e crosses no hyperplane, so it is the midpoint of one edge | holds | none |
| 9.1, 9.2 Lean | ℤ/2×F₂ over ℤ/2; leaf hierarchy | finite edge: almost malnormal, not malnormal; virtually free; leaf: tautology | holds | none |
| 9.3 MQH, Lean | ℤ/2∗ℤ/3; finite terminal groups | hyperbolic, virtually free; trivial group convex in RAAG on `Fin 0` | holds | none |
| 10.1 Hsu–Wise Cors B, C | w = [a,b] ↦ [c,d]; M = ⟨a²⟩ | genus-2 group; ⟨a²⟩ ∩ a⟨a²⟩a⁻¹ = ⟨a²⟩, so not malnormal | holds; absent from Lean | R02 |
| 10.2 HW Thm 10.1 | pentagon group; one simple geodesic on a surface | tiles: every D-segment meets a wall; disjoint geodesic's ℤ fixes a tree vertex, not proper | holds; ℍⁿ not at pin | R02 |
| Summary credit, Agol 2013 | AGM abstract, Agol v1 title page | AGM: alternate proofs of MSQT and QVH theorem; Agol: main theorem, AGM appendix | misattributed | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphsOfSpaces §§2.1, 2.2, 2.6 | yes (main) | yes | §2.6 gives both replacements |
| 1.2 | GraphsOfSpaces §§3.1, 3.3, 3.4, 4.2, 5.1 | yes | yes | |
| 1.4 | GraphsOfSpaces §§6.1, 6.2 | yes | yes | closedness hypothesis is §6.1's |
| 2.1 | FreeGroupsAndLimitGroups §§4.7, 4.8 | yes (main) | yes | |
| 2.3 | FreeGroupsAndLimitGroups §§4.5, 4.11 | yes | yes | |
| 2.4 | FreeGroupsAndLimitGroups §4.12 | yes | yes | |
| 3.1 | FreeGroupsAndLimitGroups §4.10 | yes | yes | `GraphOfGroups.inducedSplitting` |
| 4.1 | GromovHyperbolicGroups §§1.5, 9.1 | yes (#7168) | yes | §9.1 states finite-index case; subgroup case immediate |
| 4.2 | GromovHyperbolicGroups §§1.5, 11.1; FreeGroupsAndLimitGroups §§4.3, 4.5 | yes | yes | §11.1 "no hyperbolicity is used" |
| 4.3 | GromovHyperbolicGroups §§8.1, 9.1, 9.2 | yes | yes | double coset bound GMRS 1.2 |
| 4.3 | ResidualFinitenessAndSubgroupSeparability §1.2 | yes (#7164) | yes | overgroup form |
| 4.3, 4.4 | RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 6.2 | yes (#7239) | yes | |
| 4.4 | GromovHyperbolicGroups §9.1 | yes | yes | AGM Lemma 3.24 |
| 5.3 | RelativelyHyperbolicGroupsAndDehnFilling §§2.1, 5.2 | yes (#7204) | yes | |
| 6.1 | PolyhedralAndCubicalComplexesDictionary §§6.3, 7.1, 7.2, 8.1, 8.2 | yes (#6414) | yes | |
| 6.1 | CATZeroSpacesPartII §§9.4, 13.3 | yes (#7160) | yes | tube gluing |
| 6.1 | CATZeroCubeComplexes §§5.1, 5.3 | yes (#7208) | yes | |
| 6.2 | PolyhedralAndCubicalComplexesDictionary §§9.3, 9.4; CATZeroCubeComplexes §9.4; RightAngledArtinGroupsAndSpecialCubeComplexes §4.1 | yes | yes | |
| 6.3 | GromovHyperbolicGroups §§8.1, 11.5 | yes | yes | §11.5 has Kapovich's almost malnormal form and the HNN separation |
| 6.4 | GromovHyperbolicGroups §§5.5, 8.1 | yes | yes | |
| 6.5 | ResidualFinitenessAndSubgroupSeparability §9.1 | yes | yes | |
| 6.6 | RelativelyHyperbolicGroupsAndDehnFilling §§2.1, 5.2, 6.1 | yes | yes | §6.1 Check: P = ∅ |
| 6.6 | RelativelyHyperbolicGroupsAndDehnFilling §6.3 | yes | partly | MP12 Thm 1.1 only in route |
| 6.6 | CoarseGeometryOfGroupsDictionary §§6.1, 6.2; GromovHyperbolicGroups §§8.1, 8.2 | yes | yes | |
| 7.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §§5.1, 5.2; CATZeroCubeComplexes §§1.3, 5.1, 5.4 | yes | yes | Helly in §5.2 too |
| 7.2 | CATZeroCubeComplexes §5.4; GromovHyperbolicGroups §§3.2, 3.4 | yes | yes | |
| 7.6 | RightAngledArtinGroupsAndSpecialCubeComplexes §§6.2, 7.5; CATZeroCubeComplexes §9.4 | yes | yes | Minasyan products |
| 7.7 | RightAngledArtinGroupsAndSpecialCubeComplexes §7.2; GromovHyperbolicGroups §§8.1, 11.5; CATZeroCubeComplexes §§5.1, 9.4 | yes | yes | |
| 7.8 | ResidualFinitenessAndSubgroupSeparability §9.1; CATZeroCubeComplexes §7.1 | yes | yes | |
| 7.9 | RightAngledArtinGroupsAndSpecialCubeComplexes §4.2 | yes | yes | needs embedded hyperplanes first, as the route has |
| 8.1 | CATZeroCubeComplexes §§6.1, 6.2, 8.2, 9.1; GromovHyperbolicGroups §§1.2, 8.1 | yes | yes | §9.1's lemma is Hruska–Wise's |
| 8.2 | GromovHyperbolicGroups §§2.1, 2.2 | yes | yes | |
| 8.3, 8.4 | CATZeroCubeComplexes §§5.1, 5.3, 7.1; ResidualFinitenessAndSubgroupSeparability §1.2; PolyhedralAndCubicalComplexesDictionary §§8.1, 8.2; CATZeroSpacesPartII §13.3 | yes | yes | |
| 8.5 | CATZeroCubeComplexes §§1.3, 5.1, 5.2, 7.1; CATZeroSpacesPartII §§2.1, 6.3, 13.3; GromovHyperbolicGroups §§1.2, 2.1, 3.2, 3.3, 8.1 | yes | yes | simple local gluing |
| 8.6 | CATZeroCubeComplexes §§6.2, 7.1, 7.5, 8.2; GromovHyperbolicGroups §§7.2, 8.1 | yes | yes | §7.5 axes in subdivision |
| 8.7 | CATZeroCubeComplexes §§5.4, 8.1, 9.4; RightAngledArtinGroupsAndSpecialCubeComplexes §§4.2, 5.2, 6.2; ResidualFinitenessAndSubgroupSeparability §1.2 | yes | yes | preimages, Minasyan Lemma 2.4 |
| 8.8 | CATZeroCubeComplexes §§6.2, 7.1, 7.2, 8.1, 8.2, 9.1, 9.4; GromovHyperbolicGroups §§1.2, 5.5, 8.1; ResidualFinitenessAndSubgroupSeparability §1.3 | yes | yes | |
| 8.9 | CATZeroCubeComplexes §§7.1, 8.1, 8.2, 9.1, 9.4; RightAngledArtinGroupsAndSpecialCubeComplexes §4.4 | yes | yes | |
| 8.10 | CATZeroCubeComplexes §§5.1, 6.2, 7.1 | yes | yes | |
| 9.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §§4.4, 4.6, 6.2, 7.2; CATZeroCubeComplexes §7.1; ResidualFinitenessAndSubgroupSeparability §2.2 | yes | yes | |
| 9.3 | RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 6.2, 6.4 | yes | yes | |
| 10.1 | GromovHyperbolicGroups §§6.1, 8.1, 11.5, 11.6; ResidualFinitenessAndSubgroupSeparability §§7.2, 9.4 | yes | yes | |
| 10.2 | CATZeroCubeComplexes §§8.2, 9.1, 9.2; GromovHyperbolicGroups §7.2; ResidualFinitenessAndSubgroupSeparability §§1.2, 3.2, 3.3 | yes | yes | |

- Downstream use: `Hierarchy.isVirtuallyConvexInRAAG` (9.2; used by CubulatedHyperbolicGroupsAreVirtuallySpecial 4.2, 5.2, 6.4), 6 clauses: hyperbolic → copied `IsHyperbolicGroup`; hierarchy → `Hierarchy` (2.2); quasiconvex → `Hierarchy.IsQuasiconvex` (4.1), `IsUndistorted` (GromovHyperbolicGroups §1.5); local almost malnormality → `Hierarchy.IsLocallyAlmostMalnormal`, `IsAlmostMalnormal` (§9.1 there); terminal groups → `Hierarchy.terminalSubgroups`; virtually compact special → `IsVirtuallyConvexInRAAG` (RightAngledArtinGroupsAndSpecialCubeComplexes §4.4).
- Downstream use: `Hierarchy.exists_isTISubgroup_induced` with `Hierarchy.exists_induced` (4.4, 3.2; used by CubulatedHyperbolicGroupsAreVirtuallySpecial 3.2, 6.4), 7 clauses: hyperbolic → `IsHyperbolicGroup`; virtually torsion-free → `IsVirtuallyTorsionFree` (Mathlib `IsMulTorsionFree`); quasiconvex → 4.1; separable edge groups → `Subgroup.IsSeparable` (ResidualFinitenessAndSubgroupSeparability §1.2); normal finite-index G₀ → Mathlib `Subgroup.Normal`, `Subgroup.FiniteIndex`; malnormal conjugate intersections → `TauCeti.IsTISubgroup`, `Subgroup.subgroupOf`; induced hierarchy → `Hierarchy.exists_induced` (inclusion suffices).
- Downstream use: `IsQVH` with `IsQVH.of_surjective` (6.4; used by CubulatedHyperbolicGroupsAreVirtuallySpecial 6.5), 3 clauses: QVH → `IsQVH G ⊤` (`Splitting`, `IsUndistorted`, Mathlib `Subgroup.relIndex`); finite extension → Mathlib `MonoidHom.ker`, `Function.Surjective`; agreement with Agol's absolute class → 6.4 prose target.
- Locators checked against the text: 37 in AGM 2016 (arXiv v2), 4 in Agol 2013 (arXiv v1), 7 in Bigdely–Wise (arXiv v1), 3 in Hruska–Wise 2014 (arXiv v3).
- Library declarations opened at the pins: `TauCeti.IsTISubgroup` (GroupTheory/TrivialIntersection.lean); `TauCeti.GTree`, `GTree.quotient`, `GTree.quotientMap`, `GTree.point` (GroupTheory/GTree/Basic.lean); `GTree.comap`, `stabilizer_comap_vertex`, `stabilizer_comap_dart` (GTree/Restrict.lean); `GTree.Lifting.graphOfGroups`, `π₁TreeEquiv` (GTree/QuotientGraphOfGroups.lean); `GTree.collapse` (GTree/Collapse.lean); `GTree.isEllipticSubgroup_of_finite` (GTree/FixedPoint.lean); `GraphOfGroups.exists_vertexHom_eq_of_isOfFinOrder` (GraphOfGroups/BassSerre/Torsion.lean); Mathlib `IsMulTorsionFree` (Algebra/Group/Monoid.lean), `isMulTorsionFree_iff_not_isOfFinOrder` (GroupTheory/OrderOfElement.lean), `Group.Generators.wordLength` (Geometry/Group/WordMetric.lean).
- Cross-roadmap citations resolved: 45 *Needs:* groups to 12 roadmaps (GraphsOfSpaces, FreeGroupsAndLimitGroups, GeometricTopology and CoarseGeometryOfGroupsDictionary on main; the others at their open heads); all sections exist. The supplier names in the contracts (`GraphOfSpaces.exists_vanKampenEquiv`, `PreGraphOfGroups.classifyingGraph`, …) appear in the GraphsOfSpaces README and `Suggested.lean`.
- Dependency check: `depcheck: 46 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 17 `sorry` warnings and nothing else. The one-tactic probe (`rfl | simp | infer_instance | aesop`) closed 0 of the 17 theorems. Running `#check @` on `Splitting.exists_cubeComplex`, `Hierarchy.exists_induced` and `IsQVH.of_surjective` gave the expected binders, and no binder has been lost in the 67 elaborated signatures. Scratch statements of 6.6, 5.3 (with a six-line definition) and 10.1 elaborate against the built module.
- Overlap check: read CubulatedHyperbolicGroupsAreVirtuallySpecial, CATZeroCubeComplexes, RelativelyHyperbolicGroupsAndDehnFilling, RightAngledArtinGroupsAndSpecialCubeComplexes, GromovHyperbolicGroups, VirtualPropertiesOfThreeManifoldGroups, GraphsOfSpaces, CoarseGeometryOfGroupsDictionary and FreeGroupsAndLimitGroups. The hyperbolic case of Hruska–Wise 2009 Theorem 9.3 is stated here (4.3), and its relative form is owned by RelativelyHyperbolicGroupsAndDehnFilling §7.3. Both READMEs record that split, so there is one owner for each form. Hierarchies, QVH, MQH and the Haglund–Wise and Hsu–Wise theorems are owned here and only cited by the others. Nothing else is shared.

Source independence: 12 passages compared with 3 sources (AGM, Agol 2013, Bigdely–Wise), none reproduced. Two definitional sentences (1.3, 6.2) share runs of 6–9 words with AGM Definition 3.14 and Example 3.15, wording the formulas force. The largest share of locators is Hsu–Wise 2015, about 55 of about 170, whose text is unread. Contents compared with AGM §3: Layers 1–5 parallel §§3.2, 3.1, 3.3, 3.4 and 3.5. The order of Layers 2–5 is forced by the *Needs:* lines (3.2 needs 2.2; 4.2 and 4.4 need 3.2; 5.2 and 5.3 need 3.2 and 4.4), and each layer adds material AGM lacks (2.4, 4.2, HW Lemma 9.1): independent. By its own locators, Layer 8 follows Hsu–Wise §§2–8, in an order the *Needs:* lines force (8.3→8.4→8.5→8.8, 8.6→8.7→8.8); this was not checked against the text.

Research link: Layers 3–6 and 9 state the hierarchy results (AGM Theorems 3.30, 3.33, 6.1 and 6.2, Definition 10.1, Lemma 10.6) on which Agol–Groves–Manning (2016) build their proofs of Wise's malnormal special quotient and quasiconvex hierarchy theorems, the inputs of Agol's virtual Haken theorem (2013). This rests on AGM's introduction and §§3, 6 and 10, read here.

Scope: mainstream mathematics — geometric group theory; headline targets stated in Agol–Groves–Manning, Forum Math. Pi 4 (2016); Haglund–Wise, Ann. of Math. 176 (2012); Hsu–Wise, Invent. Math. 199 (2015); Agol, Doc. Math. 18 (2013); Bigdely–Wise, Michigan Math. J. 62 (2013). Middle three venues verified in AGM's bibliography; none by the author.

## Not verifiable

- Haglund–Wise 2012 (sampled 4.3 Lemma 9.1, 6.1, 7.7, 7.9). The Annals landing page is on a host the sources service does not class, and the authors' page links only to a Google Drive file, which the service refuses as not shown to be an author's page.
- Hsu–Wise 2015 (sampled 8.5, 8.8, 8.10, 10.1). Invent. Math. is paywalled (recorded uncertified), and the author's page link is a Google Drive file.
- Wise, *The structure of groups with a quasiconvex hierarchy*, 2012 manuscript (6.2, 6.4, 9.1–9.3). Same author's-page Google Drive link; no other legal copy found.
- Agol 2013, published numbering. The EMS Press page is not classed; arXiv v1 was read instead (C04).
- Hruska–Wise 2009, Kapovich 2001, Martínez-Pedroza–Wise 2011, Sageev–Wise 2015 and Bass 1993 are not in the sample and were not fetched.

Automatic checks set aside as false positives: the process-word scanner's hits on "so far" in 1.4 and 6.2, where "the pieces obtained so far" describes an iterated cut and is mathematics, not narrative, and on "stand-in" in the Conventions, which names another roadmap's equivalent characterization of virtual compact specialness.

## Source issues

- **Misprint** in AGM14 at Theorem 3.30, proof (p. 10): the source says the edge groups are virtually malnormal by "Proposition 3.29"; it should be Corollary 3.29; affects nothing.
- **Misprint** in AGM14 at Theorem 3.30, proof (p. 10): the source speaks of "the finitely many edge groups" of the hierarchy; it should say finitely many conjugacy classes of edge groups, since every conjugate is a dart stabilizer; affects nothing.
- **Gap** in BW12 at Theorem 4.12, proof, Steps 2–3 (p. 14): the source treats the H-stabilizer of every vertex of the Bass–Serre tree as relatively quasiconvex, though tame generation gives this only on the finite subgraph; it should pass to the nearest vertex of the tame subtree, or justify the intersection; affects the proof.

## For the human reviewers

- Not tested: Hsu–Wise 2015 has the largest share of locators (about 55 of about 170). Its text and table of contents could not be read legally (Invent. Math. paywalled; the author's link is a Google Drive file), so the wording and contents comparisons against it were not made. The same holds for Haglund–Wise 2012 and Wise's QCH manuscript.
