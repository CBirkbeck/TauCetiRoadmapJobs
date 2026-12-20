# Review of RightAngledArtinGroupsAndSpecialCubeComplexes (pull request #7239 at cb313b7)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding (P2), and it is not about the mathematics: about 130 `*Needs:*` citations point at five roadmaps that are not on main, so the needs of the sections cannot be resolved until those roadmaps merge or the statements used are given here. The six findings of the previous review are all repaired, and I found no false statement in the README or in `Suggested.lean`. There are three small corrections and one format note, none blocking, and one question for the human reviewers (whether a roadmap waiting only on its open suppliers should be held by a finding).

## R01 (P2) — The needs of almost every section cite five roadmaps that are not on main, so they cannot be resolved

The project schedules work from the `*Needs:*` lines, section by section, and a cited section must exist in a roadmap on main. Here 88 citations, from 1.1 (line 206) to 8.3 (lines 1437–1438), name RightAngledArtinGroups (15), PolyhedralAndCubicalComplexesDictionary (33), ResidualFinitenessAndSubgroupSeparability (26) and GromovHyperbolicGroups (14), and the content repository's section check answers each with "no roadmap has that name". The roughly 40 citations of CATZeroCubeComplexes are in the same position; the check does not list them only because it does not recognise that name. All five are open pull requests.

Nothing is wrong with the citations themselves: every cited section exists at the head of its pull request and states what is used (table under "Verified sound"). So there are two ways to settle this, and the first needs no edit:

- wait until the five suppliers are on main, as the description's dependency list already says; the 88 lines then clear by themselves;
- or, to make the roadmap mergeable before them, state what is used in sections of this roadmap (each with a sentence saying in which roadmap and layer it belongs) and point the `*Needs:*` lines at those sections. With this many citations that is a large change, and I would not choose it unless a supplier is expected to stay open for long.

## C01 — The route of the third item of 7.1 produces one hyperplane of large radius, not all of them

The item states that "every hyperplane over `H` has radius greater than `n`", and its route ends "a finite-index subgroup containing `Λ` and no `bᵢ` gives the cover" (line 1091). In the cover belonging to that subgroup `Γ'`, only the hyperplane through the base lift is controlled: for another lift `g H̃` the bad elements are `g Λ bᵢ Λ g⁻¹`, which `Γ'` need not avoid. HW08 proves Lemma 8.8 by first reducing to one hyperplane, "by taking a regular finite covering if necessary", with Remark 8.6(2). For the normal core `N` of `Γ'`, `N ∩ g Λ bᵢ Λ g⁻¹ = g (N ∩ Λ bᵢ Λ) g⁻¹ = ∅`. Adding "and its normal core gives the cover, the radius not decreasing under coverings" makes the route prove the statement.

## C02 — `metadata.toml` does not say that the roadmap is core

The file holds only `topic = "math.GR"`. The roadmap is group theory and topology, and its neighbours on main (FreeGroupsAndLimitGroups, CoarseGeometryOfGroupsDictionary) carry `core = true`. Without the key, workers that choose a roadmap for themselves pass it over. Add `core = true` after the topic.

## C03 — The needs of 2.2 and 6.5 omit 4.4, which their named theorems use

2.2 ends with `isVirtuallyConvexInRAAG_rightAngledCoxeterGroup` and 6.5 with `isVirtuallyConvexInRAAG_graphProduct`. Both are proved by exhibiting a compact special complex (`X_Γ`, `K \ D`) and then need the equivalence of 4.4 to reach a convex subgroup of a right-angled Artin group, which is what `IsVirtuallyConvexInRAAG` says. The `*Needs:*` lines (369–370 and 1061–1063) list 4.3 at most. Adding 4.4 to both creates no cycle: 4.4 needs 1.1, 1.4 and 4.3, and none of these needs 2.2 or 6.5.

## N01 — A singular in 7.3

Line 1150 reads "its hyperplane subgroups and hyperplane double coset are separable"; "double cosets".

## Verified sound

Previous findings, each checked at this head:

- R01 (compactness in 6.3): repaired. Line 949 reads "if `X` is compact, connected, NPC and virtually special".
- R02 (overview, RFRS): repaired. Line 50 reads "right-angled Artin groups on finite graphs".
- R03 (preimage in 6.1): repaired. Lines 878–880 read "`K ρ(G)` is the preimage … and so is its image `ρ(G) K` under inversion"; recomputed below.
- R04 (torus cover in 4.3): repaired. Lines 634–640 give three hyperplanes and `Γ_B` the path `b₀ – a – b₁`; recomputed below.
- R05 (graph products in Lean): repaired. `graphProduct`, `isVirtuallyConvexInRAAG_graphProduct` and `isSeparable_of_isQuasiconvex_graphProduct` are declared and elaborate.
- R06 (`Subgroup.IsSeparable`): repaired. The root declaration is gone; statements use `IsSeparable (H : Set G)`.
- C01–C05, N01, N02: all applied (inter-osculate in 2.2; the 7.5 Check reworded; the docstring lists the unstated headlines with their missing carriers; the description names seven suppliers; the 16 July 2007 preprint; no pull-request numbers; Lean names at their README items).

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 Salvetti cover and Cayley graph | Γ one edge; two isolated vertices; empty | grid ℤ² = square tiling; 4-valent tree = Cayley graph of F₂; trivial group, point | holds | none |
| 1.3 `centralizer_of`, `center_eq` | path a–b–c; one vertex; V empty | C(a)=⟨a,b⟩, centre ⟨b⟩; one vertex: Z={v}, centre ℤ; empty: ⊥=⊤ | holds | none |
| 1.4 convex subgroups | ⟨ab⟩ ≤ ℤ²; trivial subgroup; normal closure of a in F₂ | every orbit of ⟨ab⟩ has hull the grid, infinite index; E={1}; not f.g. so not convex | holds | none |
| 2.1 RACG: abelianization, W′, linearity | D∞; one edge; m=1, 2, ∞ | W′=⟨(s₁s₂)²⟩ index 4; W′=1; Gram entries 2·(1, 0, −1) = 2, 0, −2; s₁s₂ unipotent ≠ I | holds | none |
| 2.2 real moment-angle complex | 5-cycle; two isolated vertices | 32, 80, 40 cells, χ=−8, genus 5; 4-cycle, hyperplanes of v, w osculate but do not cross | holds | none |
| 2.3 graph products | edgeless; complete; all ℤ; all ZMod 2 | free product; direct product; A_Γ; W_Γ generator to generator | holds | none |
| 3.1 Magnus map: injectivity route | syllable word, aᵢ≥2 and aᵢ=0 cases | aᵢ≥2: u first letter of the tail, syllables merge; aᵢ=0: induction gives a_k=2, between-syllables adjacent to u, merge | holds | none |
| 3.1 `I² ≠ I_2` for infinite V | Σ X_v X_{σv}, n disjoint pairs {v, σv} | restricted form Σ cᵢ x_{vᵢ}x_{σvᵢ}, cᵢ∈{1,2}, rank 2n; a sum of k products has rank ≤ 2k | holds | none |
| 3.1/8.1 Heisenberg Check | finite-index K ∋ xᵐ, yᵐ | z^{m²}=[xᵐ,yᵐ]∈[K,K]; every Gᵢ ⊇ ⟨z⟩ by induction | holds | none |
| 3.2 bi-order | positive cone, g, h in different or equal strata | lower stratum decides; equal strata: sum of positives positive; conjugation trivial on N_{n−1}/N_n | holds | none |
| 4.1 stability | HW08 Lemmas 3.5, 3.7, Cor 3.6, 3.8, 3.9 | six product properties; five pullback cases with the same side conditions | matches source | none |
| 4.2 parity covers | indirect self-osculation at v in the cover | loop = carrier-boundary path + one dual edge crosses the wall once; other crossings would be self-intersections of W | holds | none |
| 4.3 Check, torus cover of Klein-bottle square | squares a₀b₀a₁b₀⁻¹, a₁b₁a₀b₁⁻¹ | hyperplanes {a₀,a₁}, {b₀}, {b₁}; Γ_B path; composite a₀↦a, a₁↦a⁻¹, bᵢ↦b sends squares to aba⁻¹b⁻¹, a⁻¹bab⁻¹ | holds | none (R04 repaired) |
| 4.4 compact special = convex in A_Γ | H=1; H=A_Γ; ⟨a⟩ ≤ ℤ² | point; S_Γ; circle | holds | none |
| 5.1 clean and special maps | HW08 Defs 6.1, 6.2, Lemma 6.3, Rem 6.4, Lemma 8.2, Rem 8.3, Lemma 8.4 | oriented walls for clean, walls for fully clean; Y×I iff two-sided; NPC neighbourhood | matches source | none |
| 5.2 canonical completion | HW08 Prop 6.5, Rem 6.6(1), Cor 6.7; A a vertex | vertex set A⁰×B⁰ gives degree \|A⁰\|; b·v=v for all b, C=B | matches source | none |
| 6.1 double coset route | g=kr; converse via the doubled retraction P | g⁻¹ḡ=r⁻¹r̄; P(g⁻¹ḡ)=g⁻¹ḡ gives gρ(g)⁻¹ ∈ G∩Ḡ=K | holds | none (R03 repaired) |
| 6.2 quasiconvex subgroups | HW08 Thms 1.3, 7.3, Cor 7.4, Lemma 7.5, Cor 7.9; (R+D) estimate | d(hhⱼṽ, hṽ)=d(hⱼṽ, ṽ)≤D; ⟨ab⟩≤ℤ²: aⁿ at distance n for {a,b} | holds | none |
| 6.4 largeness | ℤ, finite groups; Agol 2013 Cor 1.2 | excluded by `¬ IsVirtuallyCyclic` (Mathlib: a cyclic subgroup of finite index); rank 1+[F:F′]≥2 | holds | none |
| 6.5 graph products | one vertex ZMod 3; two vertices ZMod 3; up–up, down–down, up–down germs | tripod, K=1; index 9, χ=−3, rank 4; each pair spans a square; φ_v separates downward v-edges | holds (Hag08 unread) | C03 (needs) |
| 6.5 word-quasiconvex in Lean | distance in C against word length | path g → gG_v → ga has length 2 per letter; family `Σ v, G v` includes 1, never used by a geodesic | agrees with README | none |
| 7.1 self-interaction radius | one-square torus; 2×2 torus; non-regular cover | carriers [k,k+1]×ℝ at distance 0; [2k,2k+1]×ℝ at distance 1; other lifts need gΛbᵢΛg⁻¹ avoided | statement holds; route one step short | C01 |
| 7.2 converse (HW08 Thm 8.13, 1.4) | one-square Möbius band | walls {e, ē} with different origins: no direct self-osculation, one-sided; two-square annulus special | holds | none |
| 7.3 double coset criterion | HW08 Defs 9.8, 9.11, Lemmas 9.12, 9.16, 9.17, Thm 9.19, Cor 9.20; ℤ² on the tiling | three conditions as in the source; stabilizers cyclic factors, double coset ℤ² | matches source | N01 |
| 7.4 iff (Lean) | ZMod 2 on a point; ℤ on the line; K<0 in `IsQuasiconvex` | ⊥ of finite index ≅ ⊥ ≤ A_∅; circle; empty word forces K≥0 | holds | none |
| 7.5 Minasyan | Lemma 2.3 estimate; A=2ℤ, B=3ℤ; F₂ | \|aa₁x⁻¹\| < \|a\|−C₀+ε+\|x\| < \|a\|; A′=B′=6ℤ admissible; ba ∉ A⟨a²,b²⟩B | holds | none |
| 8.1 free products | invariant; φᵢ; axis of a hyperbolic x | stabilizer of dcG meets ker φᵢ in dcGᵢ₊₁(dc)⁻¹; target abelian, torsion-free factors; no backtracking unless gⱼ∈Gᵢ | holds | none |
| 8.1 `isRFRS_freeGroup` | Gᵢ₊₁=Gᵢ²[Gᵢ,Gᵢ]; finite 2-group P | free abelianization so (Gᵢ)_r=[Gᵢ,Gᵢ]; Frattini series of P reaches 1 | holds | none |
| 8.2 Agol for RACGs | D∞ tower | \|Eᵢ\|=2ⁱ; K_{E₁}=⟨s₂, s₁s₂s₁⟩ ∋ (s₂s₁)²; G₁=W′, G₂ index 2 | holds | none |
| 8.3 virtually RFRS | Klein bottle group; nonorientable genus g | G_r=⟨a⟩ ≤ G₁=⟨a,b²⟩; χ=2−g doubles to 2−2(g−1) | holds | none |
| R01, section needs | 88 citations of four roadmaps, about 40 of a fifth | none of the five is on main; every cited id is a heading at the supplier's open head | unresolved on main | R01 |

Supplier citations (every section is new; each cited id was matched to a heading at the supplier's head, and the sections marked "read" were read for what is used):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | RightAngledArtinGroups Conventions, §§1.1, 1.2, 2.2, 3.1 | yes | yes | copies compared |
| Conventions | CATZeroCubeComplexes Conventions, §§1.3, 10.5 | yes | yes | §10.5 read: finite Γ, hands `W_Γ` as a group to this roadmap |
| Conventions | PolyhedralAndCubicalComplexesDictionary §§4.1, 5.2, 6.3, 7.1, 7.2, 8.1–8.2, 9.1–9.4 | yes | yes | §§9.1–9.4 read |
| Conventions | ResidualFinitenessAndSubgroupSeparability §§1.1–1.3, 6.1, 11.1 | yes | yes | §§6.1, 11.1 read |
| Conventions | GromovHyperbolicGroups §§1.3, 8.1; CoarseGeometryOfGroupsDictionary §§4.1–4.2 | yes | yes | on main for the second |
| 1.1 | RightAngledArtinGroups §§1.1, 2.2; PolyhedralAndCubicalComplexesDictionary §9.2 | yes | yes | §9.2 read: π₁ ≅ A_Γ |
| 1.1 | CATZeroCubeComplexes §§3.3, 5.1, 7.2; ClassifyingSpaces Layer 2 | yes | yes | §7.2 read: K(G,1) |
| 1.2, 1.3 | RightAngledArtinGroups §§1.1, 1.2, 2.2 | yes | yes | |
| 1.4 | CATZeroCubeComplexes Conventions, §5.1 | yes | yes | |
| 2.1 | CATZeroCubeComplexes §§7.2, 10.5; RightAngledArtinGroups §3.1 | yes | yes | all three read |
| 2.2 | CATZeroCubeComplexes §§7.1, 10.5; PolyhedralAndCubicalComplexesDictionary §§4.1, 5.2, 8.2, 9.3, 9.4 | yes | yes | |
| 2.3 | RightAngledArtinGroups §§1.1, 1.3 | yes | yes | |
| 3.1, 3.2 | RightAngledArtinGroups §§1.1, 2.2, 2.3 | yes | yes | |
| 3.3 | ResidualFinitenessAndSubgroupSeparability §3.2; RightAngledArtinGroups §1.2 | yes | yes | |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §§6.3, 7.1, 8.1, 8.2, 9.3; CATZeroCubeComplexes §3.3 | yes | yes | §9.3 Checks read: the cover for ⟨a², b⟩ |
| 4.2 | PolyhedralAndCubicalComplexesDictionary §§6.3, 8.1, 8.2, 9.3; ResidualFinitenessAndSubgroupSeparability §1.3 | yes | yes | |
| 4.3 | PolyhedralAndCubicalComplexesDictionary §§5.2, 6.3, 7.1, 8.2, 9.2, 9.3; CATZeroCubeComplexes §§4.1, 5.3 | yes | yes | §5.3 read |
| 4.4 | CATZeroCubeComplexes §§5.1, 5.3, 7.1; PolyhedralAndCubicalComplexesDictionary §9.4 | yes | yes | universe lemma read |
| 4.5 | CATZeroCubeComplexes §§1.3, 5.3, 5.4, 10.5 | yes | yes | §5.4 read: finite dimension |
| 4.6 | ResidualFinitenessAndSubgroupSeparability §§2.2, 3.2 | yes | yes | |
| 5.1, 5.2 | PolyhedralAndCubicalComplexesDictionary §§6.3, 7.1, 8.1, 8.2, 9.3; CATZeroCubeComplexes §4.1 | yes | yes | |
| 5.3 | ResidualFinitenessAndSubgroupSeparability §6.1; CATZeroCubeComplexes §5.3 | yes | yes | |
| 6.1 | ResidualFinitenessAndSubgroupSeparability §§1.2, 1.3, 2.2, 6.1, 9.3, 11.3 | yes | yes | §§9.3, 11.3 read: `1 ∈ E`, `H\E` finite, virtual retract |
| 6.1 | CATZeroCubeComplexes §§1.3, 5.1, 7.1 | yes | yes | |
| 6.2 | CATZeroCubeComplexes §§5.4, 9.4; GromovHyperbolicGroups §§1.3, 8.1; ResidualFinitenessAndSubgroupSeparability §§2.2, 6.1, 11.3 | yes | yes | §9.4 read |
| 6.4 | GromovHyperbolicGroups §§6.4, 8.1; PolyhedralAndCubicalComplexesDictionary §9.4 | yes | yes | §6.4 read: quasiconvex free subgroup |
| 6.5 | PolyhedralAndCubicalComplexesDictionary §§4.1, 7.1, 8.2, 9.3; CATZeroCubeComplexes §§5.4, 7.1; ResidualFinitenessAndSubgroupSeparability §2.2; CoarseGeometryOfGroupsDictionary §4.2 | yes | yes | |
| 7.1 | ResidualFinitenessAndSubgroupSeparability §§1.2, 10.2; CATZeroCubeComplexes §§5.1, 7.1 | yes | yes | §10.2 read |
| 7.2 | CATZeroCubeComplexes §§5.2, 5.4, 9.4; GromovHyperbolicGroups §§3.2, 8.1, 8.2 | yes | yes | |
| 7.3 | ResidualFinitenessAndSubgroupSeparability §§1.2, 2.2; CATZeroCubeComplexes §§3.1, 7.1 | yes | yes | |
| 7.4 | GromovHyperbolicGroups §§5.5, 8.1; CATZeroCubeComplexes §7.1; ResidualFinitenessAndSubgroupSeparability §§1.3, 2.2 | yes | yes | §5.5 read |
| 7.5 | GromovHyperbolicGroups §§1.3, 3.2, 3.4, 8.1, 8.2; CATZeroCubeComplexes §5.1; ResidualFinitenessAndSubgroupSeparability §1.2 | yes | yes | |
| 8.1 | FreeGroupsAndLimitGroups §4.11 | yes | yes | on main |
| 8.2 | ResidualFinitenessAndSubgroupSeparability §§11.1, 11.2, 11.3; CATZeroCubeComplexes §§1.2, 1.3, 3.1, 10.5 | yes | yes | §11.2 read: used with `H = 1` |
| 8.3 | RightAngledArtinGroups §§1.2, 3.1; ResidualFinitenessAndSubgroupSeparability §12.5 | yes | yes | §12.5 read: index 8 in W₅, genus g−1 |

- **Source locators checked against the text (this round):** 38 in HW08 (Theorems 1.3–1.5, 7.3, 8.13, 9.19; Lemmas 3.5, 3.7, 6.3, 7.5, 7.7, 8.1, 8.2, 8.4, 8.8, 9.6, 9.9, 9.12, 9.16, 9.17; Propositions 3.10, 6.5, 9.7; Corollaries 3.6, 3.8, 3.9, 3.16, 6.7, 7.4, 7.8, 7.9, 8.9, 9.20; Definitions 6.1, 6.2, 8.5, 9.8, 9.11; Remarks 6.4, 6.6, 6.8, 7.11, 8.3, 8.6, 9.10), Agol 2013 Corollary 1.2, AGM Remark 2.2 and Theorem 3.28, Agol 2008 Theorem 2.2 and the proof of Corollary 2.3, Minasyan Lemmas 2.3, 2.5 and Corollary 2.7. All support the statements as written.
- **Library declarations opened at the pins:** Tau Ceti `FreeGroup.exists_normal_isPGroup_quotient_notMem` and `FreeGroup.instResiduallyFinite` (`GroupTheory/FreeGroup/ResiduallyP.lean`), `CoxeterSystem.reflectionRepresentation_injective` and `CoxeterMatrix.algebraMap_integralGramMatrix_eq_two_mul_geometricForm_of_le_three` (`GroupTheory/Coxeter/Geometric/Integral.lean`), `Group.ResiduallyFinite.injective_of_surjective`, `TauCeti.IsAspherical`; Mathlib `Group.Generators` (fields `val`, `closure_eq_top`), `Group.IsVirtuallyCyclic`, `SimpleGraph.mulCayley`, `HNNExtension.ReducedWord.toList_eq_nil_of_mem_of_range`, `Subgroup.fg_of_index_ne_zero`, `IsStrictTotalOrder`, `Subgroup.normalCore`. Neither library has RFRS, graph products or special cube complexes.
- **Cross-roadmap citations:** about 130 section citations into 9 roadmaps; every id is a heading at the supplier's head (5 open, 4 on main).
- **Automatic checks:** the dependency check prints `depcheck: 53 roadmaps, 181 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The section check prints 88 UNRESOLVED lines and nothing else (R01): no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- **Elaboration:** `lake env lean` on `Suggested.lean` exits 0 with 35 `sorry` warnings and nothing else. The one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) closes none of the 35 theorems.
- **Signatures:** the 78 elaborated types were compared with the README statements; no binder is lost and the generality agrees (`[Finite V]` where the README says finite Γ, any `V` elsewhere).
- **Description and other changes:** the title and description agree with the head (a new roadmap, seven suppliers named, RightAngledArtinGroups consumed); nothing outside the folder changes.
- Downstream use: "virtually compact special groups are virtually RFRS" (VirtualFibering, VirtualPropertiesOfThreeManifoldGroups), 4 clauses: virtually compact special → `IsVirtuallyConvexInRAAG` (4.4); convex subgroup → `IsConvexSubgroup` (1.4); RFRS → `IsRFRS`, `rationalDerivedSubgroup` (8.1, copied verbatim by VirtualFibering); route → 4.4, 8.1, 8.2, RightAngledArtinGroups §3.1.
- Downstream use: 7.4 (CubulatedHyperbolicGroupsAreVirtuallySpecial), 5 clauses: hyperbolic → `IsHyperbolicGroup` (CoarseGeometryOfGroupsDictionary §4.1); CAT(0) cube complex → `CubeComplex`, `IsCAT0` (PolyhedralAndCubicalComplexesDictionary §§4.1, 7.2); proper cocompact cubical action → CATZeroCubeComplexes Conventions; quasiconvex → `IsQuasiconvex` (CoarseGeometryOfGroupsDictionary §4.2); separable → ResidualFinitenessAndSubgroupSeparability §1.2.
- Downstream use: 6.2 in group form (CubicalHierarchiesAndCombination), 4 clauses: hyperbolic → as above; virtually compact special → 4.4; quasiconvex for any finite family → GromovHyperbolicGroups §8.1; separable → ResidualFinitenessAndSubgroupSeparability §1.2.

Overlap check: read CubicalHierarchiesAndCombination, CATZeroCubeComplexes, CubulatedHyperbolicGroupsAreVirtuallySpecial, VirtualPropertiesOfThreeManifoldGroups, PolyhedralAndCubicalComplexesDictionary, ResidualFinitenessAndSubgroupSeparability, RightAngledArtinGroups, VirtualFibering (open) and FreeGroupsAndLimitGroups, CoarseGeometryOfGroupsDictionary, FinitenessAndDualityOfGroups (main). Shared objects: `A_Γ` and the Davis–Januszkiewicz embedding, owner RightAngledArtinGroups; special complexes and groups, owner PolyhedralAndCubicalComplexesDictionary §§9.3–9.4; the Davis complex, owner CATZeroCubeComplexes §10.5, which leaves `W_Γ` as a group to this roadmap; RFRS and the two stand-ins, owner this roadmap (VirtualFibering copies and cites them); separability, owner ResidualFinitenessAndSubgroupSeparability §1.2. No object has two owners.

Source independence: 12 passages compared with 4 sources (HW08, Agol 2013, AGM, Minasyan), none shared beyond formulas and lists of hypotheses; largest share HW08, 45 of 88 source mentions; contents compared with HW08: Layers 4–7 meet its §§3–4, 6, 7, 8–9 in the order the needs force (5.2 needs 4.3; 6.2 and 6.3 need 5.2 and 5.3; 7.3 needs 6.3), each layer mixing in Hag08, Minasyan or AGM: independent. Hag08 could not be read.

Research link: Layers 4–7 are Haglund–Wise's special cube complexes (2008) and Layer 8 Agol's RFRS criterion input (2008), the group theory behind Agol's virtual Haken theorem (2013, Corollary 1.2) and Agol–Groves–Manning (2016, Remark 2.2); rests on the README overview and on those texts as read.

Scope: mainstream mathematics — Haglund–Wise, Geom. Funct. Anal. 17 (2008); Agol, J. Topol. 1 (2008); Agol, Doc. Math. 18 (2013); Minasyan, J. Algebra 304 (2006); Agol–Groves–Manning, Forum Math. Pi 4 (2016); Haglund, Geom. Dedicata 135 (2008). Venues as on the arXiv records and publisher pages checked in the previous round; texts read from arXiv and Haglund's page.

## Not verifiable

- Hag08 (Geom. Dedicata 135): paywalled, no author or arXiv copy found. Theorem B, Lemmas 4.23 and 4.25, Corollary 4.24 and §§1.6, 4.4 are unchecked; the mathematics of 6.5 was checked by hand.
- Duchamp–Krob (Semigroup Forum 45), cited in 3.1 for the Magnus map and its injectivity without a locator: not read; the route of 3.1 was checked by hand.
- Servatius, Droms, Davis–Januszkiewicz and Wise (CBMS) are cited through other texts and were not opened.

## Source issues

- **Misprint** in HW08 at Corollary 6.7, p. 23: the source says the embedding goes from A to B and the cellular map from B to A; it should be j from A to C(A, B) and r from C(A, B) to A; affects nothing.
- **Gap** in HW08 at Lemma 9.6, p. 35: the source states it for any nonpositively curved virtually special complex, but its proof uses Remark 6.8, which assumes compactness; it should assume X compact; affects a stated result.
- **Gap** in HW08 at Corollary 7.9, p. 27: the source reduces to the C-special case by Lemma 7.5, which is about quasiconvex subgroups of hyperbolic groups; it should use a combinatorial analogue without hyperbolicity; affects the proof.
- **Gap** in AGM at Remark 2.2, p. 3: the source cites HW08 Theorems 1.3 and 1.4, stated for fundamental groups of compact complexes, for groups that may have torsion; it should first pass to a torsion-free finite-index subgroup; affects the proof.
- **Misprint** in Agol 2013 at Corollary 1.2, p. 1: the source says "The G is"; it should be "Then G is"; affects nothing.

## For the human reviewers

- R01 is the only finding and asks for no change to the mathematics: the five suppliers are open pull requests. Decide whether such a roadmap is held by a review finding or by its dependency list alone.
