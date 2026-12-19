# Review of RightAngledArtinGroupsAndSpecialCubeComplexes (pull request #7239 at 8b257ff)
**Verdict:** needs changes

**Summary.** Changes are needed for six findings, all P2. First, the opening item of 6.3 is stated without the compactness its route needs. Second, the overview claims that every right-angled Artin group is virtually RFRS, which fails for graphs with more than 2^ℵ₀ vertices. Third, the double-coset route of 6.1 gives the wrong double coset as the preimage. Fourth, a Check of 4.3 gets the A-typing of the torus cover of the Klein-bottle square wrong. Fifth, Haglund's graph-product headline can be stated at the pins but is missing from `Suggested.lean`. Sixth, `Suggested.lean` declares `Subgroup.IsSeparable` under its owner's fully qualified name. There are also five small corrections and two format notes, and nothing is left for a human to decide.

## R01 (P2) — The first item of 6.3 is stated for every nonpositively curved virtually special complex, but its route only works for compact ones

An implementer of the non-compact case has no route. The item reads "if `X` is NPC and virtually special, there is a finite fully clean based cover `(X', v')` with a cellular retraction" (6.3, line 936). Its route takes "a finite fully special cover with simplicial 1-skeleton (4.2)". But 4.2 gives a finite A-special and C-special cover only when `X` has finitely many walls. Its simplicial 1-skeleton comes from HW08 Remark 6.8, which assumes `X` compact with residually finite `π₁`. HW08 Lemma 9.6 (p. 35) is stated with the same generality, and its proof calls Remark 6.8. The only uses of this item are the second item of 6.3 and 7.3, both for compact `X`.

Smallest change: read "if `X` is compact, connected, NPC and virtually special".

## R02 (P2) — The overview says every right-angled Artin group is virtually RFRS, which is false for large graphs

The overview states its headline theorems with their real hypotheses. Its first bullet sets the convention "For every graph Γ", so the RFRS bullet (line 49) reads as unconditional: "Hence right-angled Artin groups, surface groups, every virtually compact special group and every finitely generated virtually special group are virtually RFRS."

That claim fails. Let `K` be RFRS, with finite-index normal subgroups `Gᵢ` and `⋂ Gᵢ = 1`. Then `K` injects into `∏ K/Gᵢ`, a countable product of finite sets, so `|K| ≤ 2^ℵ₀`. A finite-index subgroup of `A_Γ` has cardinality `|V|`. So `A_Γ` is not virtually RFRS when `|V| > 2^ℵ₀`. Section 8.3 and `isVirtuallyRFRS_rightAngledArtinGroup` both assume `V` finite.

Smallest change: write "right-angled Artin groups on finite graphs".

## R03 (P2) — The double-coset route of 6.1 names `ρ(G) K` as the preimage, but the preimage is `K ρ(G)`

An implementer who follows the route proves a false identity. The text (6.1, line 867) says that "`ρ(G) K` is the preimage of that subgroup under the continuous map `g ↦ g⁻¹ ḡ`".

For `g = k r` with `k ∈ K` and `r ∈ ρ(G)`, we get `g⁻¹ḡ = r⁻¹ k⁻¹ k̄ r̄ = r⁻¹ r̄ ∈ ⟨ρ(G), ρ̄(G)⟩`. So the preimage is `K ρ(G)`.

Here is a witness that `ρ(G) K` is not the preimage. Take `G = F(a, b)`, `ρ` killing `b`, and `K = ⟨b⟩`, so that `ρ(K) ⊆ K`. Then `D = F(a, ā, b)`, and `g = ab` lies in `ρ(G) K`. But `g⁻¹ḡ = b⁻¹a⁻¹āb` is reduced and not in the free factor `⟨a, ā⟩`. HW08 Lemma 9.3 (p. 35) identifies the preimage as `KH` and then passes to its inverse `HK`.

Smallest change: "`K ρ(G)` is the preimage of that subgroup under `g ↦ g⁻¹ ḡ`, so it is closed, and so is its image `ρ(G) K` under inversion, a homeomorphism".

## R04 (P2) — A Check of 4.3 gives the wrong A-typing for the torus cover of the Klein-bottle square

A Check that misidentifies `Γ_B` misleads anyone using it to test the typing map. The Check (4.3, lines 629–630) says the "two-sheeted torus cover has one, and it is the identity of the one-square torus up to the covering."

The torus double cover belongs to `⟨a, b²⟩`. It is the torus `ℝ²/(ℤ × 2ℤ)`, made of two squares. Its hyperplanes are `x = ½` (dual to both lifts of `a`) and the two disjoint circles `y = ½` and `y = 3⁄2`. That makes three hyperplanes, so `Γ_B` is the path `b₀ – a – b₁`. The A-typing therefore maps onto the Salvetti complex of that path, two tori glued along a circle, and not onto the one-square torus. Composing it with the map that sends `b₀, b₁ ↦ b` gives the covering.

Smallest change: "its two-sheeted torus cover has one, onto the Salvetti complex of the path with three vertices; composed with the map identifying the two end vertices, it is the covering of the one-square torus."

## R05 (P2) — Haglund's graph-product headline can be stated at the pins but is missing from `Suggested.lean`

`Suggested.lean` is the acceptance test, and the overview lists "Graph products of finite groups (Haglund)" among the headline theorems (line 44). Neither the theorem nor its reason for being absent appears in the file.

I added two declarations to a scratch copy of the file and it elaborated, with only the `sorry` warning:

- the definition `graphProduct Γ G := Monoid.CoprodI G ⧸ Subgroup.normalClosure {x | ∃ v w (a : G v) (b : G w), Γ.Adj v w ∧ x = ⁅of a, of b⁆}`, with its `Group` instance;
- the theorem `isVirtuallyConvexInRAAG_graphProduct [Finite V] (Γ) (G) [∀ v, Finite (G v)] : IsVirtuallyConvexInRAAG (graphProduct Γ G)`.

Smallest change: add this definition and theorem as the second item of 6.5. Then either state the separability of word-quasiconvex subgroups, or name it in the module docstring as not statable because Haglund's Cayley graph `C` is missing.

## R06 (P2) — `Suggested.lean` declares `Subgroup.IsSeparable` under the fully qualified name of its owner's declaration

`def _root_.Subgroup.IsSeparable` (`Suggested.lean`, line 289) declares the same fully qualified name as ResidualFinitenessAndSubgroupSeparability's `Suggested.lean` (line 46). CubulatedHyperbolicGroupsAreVirtuallySpecial and VirtualPropertiesOfThreeManifoldGroups declare it as well. One name therefore has four declarations, and no Lean environment can hold two of them. Every other copied definition here lives in this roadmap's namespace.

Smallest change: drop `_root_.`, so the copy lives in the roadmap namespace, and write `Subgroup.IsSeparable H` in the statements. Alternatively, state those conclusions as `IsSeparable (H : Set _)`.

## C01 — In 2.2, "no two hyperplanes osculate" should be "no two hyperplanes inter-osculate"

Take Γ with two non-adjacent vertices. Then `X_Γ` is the 4-cycle, and its hyperplanes of directions `v` and `w` osculate at every vertex. What the argument at line 351 shows is that crossing hyperplanes do not osculate. Write "so no two hyperplanes inter-osculate".

## C02 — The first Check of 7.5 cannot fail, and its last clause is unclear

With `A = 2ℤ` and `B = 3ℤ` we have `A B = ℤ`, so the conclusion of the second item holds for every `N`. The clause "the second item needs `N₁ ≥ 2` before it applies" (line 1223) does not say what is being tested. If the point is that the hypothesis on `A'` rules out `A' = A` once `N₁ ≥ 2`, because `2 ∈ A ∖ (A ∩ B)`, saying exactly that would make the Check informative. The `F₂` Check already exercises the conclusion.

## C03 — The module docstring does not name the headline theorems it leaves unstated

The docstring (lines 31–33) says that the theorems of Layers 4 to 8 about special complexes "are therefore stated through two group-theoretic stand-ins". In fact several headline theorems are not stated at all:

- the Salvetti characterization (4.3);
- the A- and C-special covers and the Davis embedding (4.2, 4.5);
- canonical completion (5.2);
- hyperplane subgroups and double cosets (6.3);
- 7.2 and 7.3 in their cube-complex form;
- separability of word-quasiconvex subgroups (6.5).

List them, each with its missing carrier: hyperplanes, coverings of cube complexes, or Haglund's Cayley graph.

## C04 — The description omits three suppliers and misnames Haglund's result

The sentence "it consumes PolyhedralAndCubicalComplexesDictionary, CATZeroCubeComplexes, ResidualFinitenessAndSubgroupSeparability and GromovHyperbolicGroups" leaves out three suppliers on main: CoarseGeometryOfGroupsDictionary (§§3.1, 4.1, 4.2), FreeGroupsAndLimitGroups (§4.11) and ClassifyingSpaces (Layer 2). Also, "Haglund's graph-product lemma" is a theorem (Hag08 Theorem B with Corollary 4.24). Suggested wording: "it consumes PolyhedralAndCubicalComplexesDictionary, CATZeroCubeComplexes, ResidualFinitenessAndSubgroupSeparability, GromovHyperbolicGroups, CoarseGeometryOfGroupsDictionary, FreeGroupsAndLimitGroups and ClassifyingSpaces", and "Haglund's theorem on graph products of finite groups".

## C05 — The HW08 version cited may not be the one a reader can find

The Conventions (line 163) cite HW08 "in the numbering of the authors' preprint of 24 May 2007". The author copy a reader can obtain, on Haglund's own page, is dated 16 July 2007, and its numbering agrees with every HW08 locator checked in this review. Naming that version, or both, would let a reader find the text.

## N01 — Pull-request numbers appear in the README and in `Suggested.lean`

They are at README line 1502 ("TauCetiRoadmap PR #6806") and in the `Suggested.lean` docstrings at lines 17–24, 52, 93–94, 269 and 303, plus mathlib4#43723 and #44339 at lines 309, 320 and 327. Cite roadmaps by name.

## N02 — None of the 33 theorem names in `Suggested.lean` appears in the README

Each docstring names its README section, so the matching can be done. Naming each declaration at its README item would let a reader go directly from the prose to the Lean.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 Salvetti cover and Cayley graph | Γ one edge; two isolated vertices; empty | grid ℤ² vs square tiling; 4-valent tree vs Cayley graph of F₂; trivial group vs point | holds | none |
| 1.3 centralizer and centre (`centralizer_of`, `center_eq`) | path a–b–c; edgeless on 1, 2 vertices; V empty | C(a)=⟨a,b⟩≅ℤ², centre ⟨b⟩; edgeless: Z=∅, centre 1; one vertex ℤ; V=∅: ⊥=⊤; Charney §2.3 agrees | holds | none |
| 2.1 abelianization, W′, linearity | D∞; one edge; Gram matrix [[2,−2],[−2,2]] | (s₁s₂)^k↦(k,k), W′=⟨(s₁s₂)²⟩ index 4; s₁s₂=[[3,−2],[2,−1]], trace 2, det 1, ≠I; Tau Ceti reflection formula matches columns | holds | none |
| 2.2 real moment-angle complex | 5-cycle; two isolated vertices; one edge | 32, 80, 40 cells, χ=−8=32·(−1/4), genus 5; 4-cycle with π₁=ℤ; square | holds; "osculate" wording wrong | C01 |
| 3.1 RTFN; Heisenberg Check | H₃(ℤ), finite-index K | z^{m²}=[x^m,y^m]∈[K,K]; every Gᵢ⊇⟨z⟩ by induction | holds | none |
| 3.2 bi-orderability (Lean) | ℤ² lexicographic; ZMod 2 | lex order bi-invariant; x>1 gives 1=x²>x>1, contradiction | holds | none |
| 3.3 DJ Check | Γ two isolated vertices v, w | edges (v,t)–(w,f), (w,f)–(v,f), (v,f)–(w,t); no (v,t)–(w,t): path on 4 vertices | holds | none |
| 4.2 parity covers; Klein-bottle Check | Klein-bottle square | ℓ_a=(1,0), ℓ_b=(0,1); kernel ⟨a²,b²⟩ index 4, χ=0, orientable: 2×2 torus, C-special | holds | none |
| 4.3 typing maps and characterization | HW08 Def 3.14, Lemma 3.15, Cor 3.16, Lemma 4.1, Thm 4.2, Lemma 2.5, Rem 2.10; ∂[0,1]³ | statements match; triangle link maps onto a full subgraph of the octahedron's 1-skeleton, not a full subcomplex | holds | none |
| 4.3 Check: torus cover of Klein-bottle square | ℝ²/(ℤ×2ℤ), subgroup ⟨a,b²⟩ | 3 hyperplanes (x=½; y=½, y=3⁄2 disjoint), Γ_B is a 3-vertex path; Check says one-square torus | false | R04 |
| 4.6 algebraic consequences | HW08 Thms 1.1, 1.5, 4.4, Lemma 4.5; Klein bottle group | statements match; bab⁻¹=a⁻¹ makes a>1 force a⁻¹>1, contradiction | holds | none |
| 5.1 clean and special maps | HW08 Defs 6.1, 6.2, Lemma 6.3, Rem 6.4, Lemma 8.2, Rem 8.3, Lemma 8.4; S_Γ | definitions match; loop's two germs lie in distinct oriented walls: clean, not fully clean | holds | none |
| 5.2 canonical completion | HW08 Prop 6.5, Rem 6.6, Cor 6.7; A a vertex; A=B | degree \|A⁰\|; A a vertex: b·v=v, C=B; A=B: \|B⁰\| sheets | holds | none |
| 6.1 double-coset route | F(a,b), ρ kills b, K=⟨b⟩, g=ab | ab∈ρ(G)K; g⁻¹ḡ=b⁻¹a⁻¹āb∉⟨a,ā⟩ in F(a,ā,b); HW08 Lemma 9.3 gives KH | false sentence | R03 |
| 6.1 convex subgroups separable (Lean) | ⟨a⟩≤ℤ²; diagonal of F₂×F₂ | ⟨a⟩ is a retract; (w,1)∈I((1,1),(w,w)) at distance \|w\| from the diagonal | holds | none |
| 6.2 quasiconvex separability | HW08 Thm 7.3, Cor 7.4, Lemma 7.5, Cor 7.9; ⟨ab⟩≤ℤ² | family {a,b}: aⁿ at distance n; family {a,b,ab}: (ab)ⁿ the unique geodesic; README supplies the combinatorial Lemma 7.5 | holds | none |
| 6.3 first item | HW08 Lemma 9.6 proof, Rem 6.8, Prop 3.10 | README: any NPC virtually special X; route needs finitely many walls and compact X | unsupported | R01 |
| 6.3 Check | one-square torus | K_{v,a}=⟨b⟩, K_{v,b}=⟨a⟩, product ℤ² | holds | none |
| 6.4 largeness (Lean `isLarge`) | ℤ, finite groups; Agol 2013 Cor 1.2 | both excluded by ¬virtually cyclic; F′ has rank 1+[F:F′]≥2; Agol states it for non-elementary cubulated groups | holds | none |
| 6.5 graph products | one vertex, ZMod 3; two vertices, ZMod 3; all ZMod 2 | tripod, K=1; subdivided trivalent tree, index 9, χ=9(−1/3)=−3, rank 4; subdivided Σ_Γ | holds (Hag08 unread) | R05 (Lean) |
| 6.5 graph-product Lean probe | scratch file with `graphProduct` | statement elaborates, `sorry` the only warning | statable, absent | R05 |
| 7.2 converse; Möbius Check | HW08 Thm 8.13, Lemmas 8.8–8.11; one-square Möbius band | π₁=ℤ, core hyperplane one-sided; 2-square annulus: hyperplanes embedded and 2-sided, links paths | holds | none |
| 7.3 double-coset criterion | HW08 Defs 9.8, 9.11, Lemmas 9.12, 9.16, 9.17, Thm 9.19, Cor 9.20; ℤ² on tiling | stabilizers are the cyclic factors, double coset ℤ² | holds | none |
| 7.4 iff (Lean) | ZMod 2 on a point; ℤ on a line | trivial finite-index subgroup ≅⊥≤A_∅, every subgroup separable; circle | holds | none |
| 7.5 Minasyan | Lemmas 2.3–2.6, Cor 2.7; F₂, A=⟨a⟩, B=⟨b⟩, k=2, g=ba | ba=aⁱwbʲ forces w=a⁻ⁱbab⁻ʲ, which has syllable b¹ and so is not in ⟨a²,b²⟩ | holds | none |
| 7.5 first Check | A=2ℤ, B=3ℤ | AB=ℤ, so the conclusion is automatic for every N | tests nothing | C02 |
| 8.1 RFRS, cofinal criterion (`IsRFRS`) | trivial group; Agol Def 2.1 | constant ⊤=⊥ is a sequence; Agol's strict chain excludes it; core argument matches Agol p. 3 | holds | none |
| 8.2 Agol for RACGs | D∞ tower | Eᵢ intervals of 2ⁱ vertices; K_{Eᵢ} translations 2^{i+1}ℤ; Gᵢ index 2^{i−1} in W′=4ℤ; Agol takes G′=[G,G] | holds | none |
| 8.3 virtually RFRS; Klein bottle | ⟨a,b\|bab⁻¹=a⁻¹⟩ | G_r=⟨a⟩; Gᵢ=⟨a^{2^{i−1}},b^{2^i}⟩ normal, ≅ℤ², ⋂=1 | holds | none |
| Overview RFRS bullet | Γ with \|V\|>2^ℵ₀ | RFRS K embeds in ∏K/Gᵢ, so \|K\|≤2^ℵ₀; finite-index subgroups of A_Γ have size \|V\| | false as stated | R02 |
| `Subgroup.IsSeparable` (Lean) | `Suggested.lean` files of open roadmaps | same root name in ResidualFinitenessAndSubgroupSeparability, here, and two others | duplicate | R06 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | RightAngledArtinGroups Conventions, §§1.1, 1.2, 2.2, 3.1 | yes | yes | `coxeterMatrix`, `davisJanuszkiewicz` copied verbatim |
| Conventions | CATZeroCubeComplexes Conventions, §§1.3, 5.1, 10.5 | yes | yes | `interval`, `IsConvexSet` identical |
| Conventions | PolyhedralAndCubicalComplexesDictionary §§4.1, 5.2, 6.3, 7.1, 7.2, 8.1–8.2, 9.1–9.4 | yes | yes | A-, HW- and C-special as in §9.3 |
| Conventions | ResidualFinitenessAndSubgroupSeparability §§1.1–1.3, 6.1, 11.1 | yes | yes | copies identical apart from the namespace (R06) |
| Conventions | GromovHyperbolicGroups §§1.3, 8.1 | yes | yes | |
| Conventions | CoarseGeometryOfGroupsDictionary §§3.1, 4.1–4.2 | yes | yes | Lean bodies identical to main |
| 1.1 | RightAngledArtinGroups §§1.1, 2.2 | yes | yes | |
| 1.1 | PolyhedralAndCubicalComplexesDictionary §9.2 | yes | yes | π₁ ≅ A_Γ, free action on universal cover |
| 1.1 | CATZeroCubeComplexes §§3.3, 5.1, 7.2 | yes | yes | strict complex; K(G,1) |
| 1.1 | ClassifyingSpaces Layer 2 | yes | yes | homology of a CW K(G,1) |
| 1.2 | RightAngledArtinGroups §§1.2, 2.2 | yes | yes | retractions; geodesic iff reduced |
| 1.3 | RightAngledArtinGroups §§1.1, 1.2 | yes | yes | injectivity on induced subgraphs |
| 1.4 | CATZeroCubeComplexes Conventions, §5.1 | yes | yes | |
| 2.1 | CATZeroCubeComplexes §§7.2, 10.5 | yes | yes | fixed points; cube stabilizers |
| 2.1 | RightAngledArtinGroups §3.1 | yes | yes | DJ embedding |
| 2.2 | CATZeroCubeComplexes §§7.1, 10.5 | yes | yes | quotient by a free action |
| 2.2 | PolyhedralAndCubicalComplexesDictionary §§4.1, 5.2, 8.2, 9.3, 9.4 | yes | yes | |
| 2.3 | RightAngledArtinGroups §§1.1, 1.3 | yes | yes | |
| 3.1 | RightAngledArtinGroups §§1.1, 2.2 | yes | yes | |
| 3.2 | RightAngledArtinGroups §2.3 | yes | yes | torsion-free |
| 3.3 | ResidualFinitenessAndSubgroupSeparability §3.2; RightAngledArtinGroups §1.2 | yes | yes | Malcev; retractions |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §§6.3, 7.1, 8.1, 8.2, 9.3 | yes | yes | |
| 4.1 | CATZeroCubeComplexes §3.3 | yes | yes | CAT(0) complexes are special |
| 4.2 | PolyhedralAndCubicalComplexesDictionary §§6.3, 8.1, 8.2, 9.3; ResidualFinitenessAndSubgroupSeparability §1.3 | yes | yes | |
| 4.3 | PolyhedralAndCubicalComplexesDictionary §§5.2, 6.3, 7.1, 8.2, 9.2, 9.3, 9.4 | yes | yes | §9.4 universe lemma |
| 4.3 | CATZeroCubeComplexes §§4.1, 5.3 | yes | yes | lifts are convex embeddings |
| 4.4 | CATZeroCubeComplexes §§5.1, 5.3, 7.1; PolyhedralAndCubicalComplexesDictionary §9.4 | yes | yes | |
| 4.5 | CATZeroCubeComplexes §§1.3, 5.3, 5.4, 10.5 | yes | yes | bounded hull in finite dimension |
| 4.6 | ResidualFinitenessAndSubgroupSeparability §§2.2, 3.2 | yes | yes | |
| 5.1 | PolyhedralAndCubicalComplexesDictionary §§6.3, 8.1, 8.2, 9.3 | yes | yes | |
| 5.2 | CATZeroCubeComplexes §4.1; PolyhedralAndCubicalComplexesDictionary §§6.3, 7.1 | yes | yes | |
| 5.3 | ResidualFinitenessAndSubgroupSeparability §§6.1, 7.1; CATZeroCubeComplexes §5.3 | yes | yes | virtual retracts separable; M. Hall |
| 6.1 | ResidualFinitenessAndSubgroupSeparability §§1.2, 1.3, 2.2, 6.1, 9.3, 11.3 | yes | yes | Haglund separation; amalgams over finite groups |
| 6.1 | CATZeroCubeComplexes §§1.3, 5.1, 7.1 | yes | yes | |
| 6.2 | CATZeroCubeComplexes §§5.4, 9.4 | yes | yes | |
| 6.2 | GromovHyperbolicGroups §§1.3, 8.1 | yes | yes | finite-index passage |
| 6.2 | ResidualFinitenessAndSubgroupSeparability §§2.2, 6.1, 11.3 | yes | yes | |
| 6.4 | GromovHyperbolicGroups §§6.4, 8.1; PolyhedralAndCubicalComplexesDictionary §9.4 | yes | yes | quasiconvex free subgroup |
| 6.5 | PolyhedralAndCubicalComplexesDictionary §§4.1, 7.1, 8.2, 9.3; CATZeroCubeComplexes §§5.4, 7.1, 9.4 | yes | yes | |
| 6.5 | ResidualFinitenessAndSubgroupSeparability §2.2 | yes | yes | |
| 7.1 | ResidualFinitenessAndSubgroupSeparability §§1.2, 10.2; CATZeroCubeComplexes §§5.1, 7.1 | yes | yes | Scott's criterion |
| 7.2 | CATZeroCubeComplexes §§5.2, 5.4, 9.4, 10.4 | yes | yes | |
| 7.2 | GromovHyperbolicGroups §§3.2, 8.1, 8.2; ResidualFinitenessAndSubgroupSeparability §12.5 | yes | yes | surface groups are LERF (Check) |
| 7.3 | ResidualFinitenessAndSubgroupSeparability §§1.2, 2.2; CATZeroCubeComplexes §§3.1, 7.1 | yes | yes | |
| 7.4 | GromovHyperbolicGroups §§5.5, 8.1; CATZeroCubeComplexes §7.1; ResidualFinitenessAndSubgroupSeparability §§1.3, 2.2 | yes | yes | finitely many classes of finite subgroups |
| 7.5 | GromovHyperbolicGroups §§1.3, 3.2, 3.4, 8.1, 8.2 | yes | yes | Morse lemma; local to global; intersections |
| 7.5 | CATZeroCubeComplexes §5.1; ResidualFinitenessAndSubgroupSeparability §1.2 | yes | yes | |
| 8.1 | FreeGroupsAndLimitGroups §4.11 | yes | yes | Kurosh |
| 8.2 | ResidualFinitenessAndSubgroupSeparability §§11.1, 11.2, 11.3 | yes | yes | folding action |
| 8.2 | CATZeroCubeComplexes §§1.2, 1.3, 3.1, 10.5 | yes | yes | |
| 8.3 | RightAngledArtinGroups §§1.2, 3.1; ResidualFinitenessAndSubgroupSeparability §12.5 | yes | yes | index 2^\|V\|; S⁺(g) ≤ W₅ |

- **Source locators checked against the text:** about 60 in HW08 (definitions 2.2–9.11, lemmas 2.5–13.17, theorems 1.1–9.19, corollaries 3.6–9.20), plus Agol 2008 Definition 2.1, Theorem 2.2 and Corollary 2.3; Agol 2013 Corollary 1.2; AGM Remark 2.2 and Theorem 3.28; Minasyan Lemmas 2.3–2.6, Corollary 2.7 and Theorem 1.1; Charney §2.3 and Theorem 2.2.
- **Library declarations opened at the pin:**
  - Tau Ceti `GroupTheory/Coxeter/Geometric/Integral.lean`: `integralGramMatrix`, `algebraMap_integralGramMatrix_eq_two_mul_geometricForm_of_le_three`, `reflectionRepresentation`, `reflectionRepresentation_injective`.
  - Tau Ceti `GroupTheory/FreeGroup/ResiduallyP.lean` (two declarations), `GroupTheory/ResiduallyFinite.lean`, `AlgebraicTopology/EilenbergMacLane/Basic.lean` and `GroupTheory/Coxeter/Artin.lean`.
  - Mathlib `Combinatorics/SimpleGraph/Cayley.lean` (`mulCayley`), `GroupTheory/HNNExtension.lean` (`ReducedWord.toList_eq_nil_of_mem_of_range`), `GroupTheory/Schreier.lean`, `GroupTheory/SpecificGroups/VirtuallyCyclic.lean`, `Order/Defs/Unbundled.lean` and `GroupTheory/Torsion.lean`.
- **Cross-roadmap citations:** about 95 section citations into 10 roadmaps (table above), all found and all stating what is used.
- **Copied definitions:** 24 compared token for token with their owners' `Suggested.lean`. All are identical, except that `Subgroup.IsSeparable` changes the namespace of the `IsSeparable` it refers to, which the file discloses.
- **Automatic checks:** one form hit, the pull-request number in the README (N01). The dependency check output was `depcheck: 47 roadmaps, 155 edges, 0 problem(s)`: no UPWARD or CYCLE line.
- **Elaboration:** `lake env lean` on `Suggested.lean` exits 0 with 33 `sorry` warnings and nothing else. The one-tactic probe (`rfl | simp | infer_instance | decide | trivial`) closes none of the 33 theorems. The graph-product probe elaborates.
- **Signatures:** the 76 elaborated types were compared with their README statements. No section binder is lost, and the README's generality matches the Lean's for every theorem.
- **Downstream use: "virtually compact special groups are virtually RFRS"** (VirtualFibering, VirtualPropertiesOfThreeManifoldGroups), 4 clauses:
  - virtually compact special → `IsVirtuallyConvexInRAAG` (Conventions, 4.4, PolyhedralAndCubicalComplexesDictionary §9.4);
  - convex subgroup → `IsConvexSubgroup` (1.4, CATZeroCubeComplexes Conventions);
  - RFRS → `IsRFRS` and `rationalDerivedSubgroup` (8.1; Mathlib `CommGroup.torsion`, `Group.Abelianization`);
  - route → 4.4, 8.1, 8.2, RightAngledArtinGroups §3.1.
- **Downstream use: 7.4** (CubulatedHyperbolicGroupsAreVirtuallySpecial), 6 clauses:
  - hyperbolic → `IsHyperbolicGroup` (GromovHyperbolicGroups Conventions);
  - CAT(0) cube complex → `CubeComplex`, `IsCAT0` (PolyhedralAndCubicalComplexesDictionary §§4.1, 7.2);
  - proper cocompact cubical action → CATZeroCubeComplexes Conventions;
  - virtually compact special → 4.4;
  - quasiconvex → `IsQuasiconvex` (CoarseGeometryOfGroupsDictionary §4.2);
  - separable → ResidualFinitenessAndSubgroupSeparability §1.2.
- **Downstream use: 6.2 group form** (CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial), 4 clauses:
  - hyperbolic → GromovHyperbolicGroups Conventions;
  - virtually compact special → 4.4;
  - quasiconvex for a finite family → CoarseGeometryOfGroupsDictionary §4.2, independent of the family by GromovHyperbolicGroups §8.1;
  - separable → ResidualFinitenessAndSubgroupSeparability §1.2; route through 4.2, 5.3 and CATZeroCubeComplexes §9.4.

**Overlap check.** Roadmaps whose scope I read:

- open: CubicalHierarchiesAndCombination, CATZeroCubeComplexes, CubulatedHyperbolicGroupsAreVirtuallySpecial, VirtualPropertiesOfThreeManifoldGroups, PolyhedralAndCubicalComplexesDictionary, ResidualFinitenessAndSubgroupSeparability, RightAngledArtinGroups, VirtualFibering;
- on main: FreeGroupsAndLimitGroups, CoarseGeometryOfGroupsDictionary, FinitenessAndDualityOfGroups.

Shared objects and their owners:

- special complexes and special groups: PolyhedralAndCubicalComplexesDictionary §§9.3–9.4;
- the Davis complex: CATZeroCubeComplexes §10.5, which hands `W_Γ` as a group to this roadmap;
- `A_Γ` and the DJ embedding: RightAngledArtinGroups, which excludes linearity, residual finiteness and the cubical geometry;
- RFRS and `IsVirtuallyConvexInRAAG`: this roadmap, and the consumers copy them;
- separability: ResidualFinitenessAndSubgroupSeparability §1.2, whose Lean name is duplicated (R06).

Ownership was checked against the open roadmaps above at their heads.

Source independence: 16 passages compared with 6 sources (HW08, Agol 2008, Agol 2013, AGM, Minasyan, Charney), and no sentence is shared. The 7.5 sketch of Minasyan Lemma 2.3 follows his steps in its own words, sharing only formulas. The largest share is HW08, about 73 of 112 locators. Contents compared with HW08: Layers 4–7 meet HW08 §§3–4, 6, 7 and 8–9 in the order the Needs lines force (5.2 needs 4.3; 6.1–6.3 need 5.2; 7.3 needs 6.3), and each layer combines several HW08 sections with other sources. Result: independent.

Research link: Layers 4–7 are Haglund–Wise's theory of special cube complexes (2008) and Layer 8 is Agol's RFRS input (2008). These are the group theory behind Agol's virtual Haken theorem (Agol 2013, Corollary 1.2) and Agol–Groves–Manning (2016, Remark 2.2, Theorem 3.28). This rests on the README's overview and on Agol 2013 and AGM as read.

Scope: mainstream mathematics — headline targets are stated in Haglund–Wise, Geom. Funct. Anal. 17 (2008) (Springer DOI); Agol, J. Topol. 1 (2008) (DOI on the arXiv page); Minasyan, J. Algebra 304 (2006) (arXiv journal reference); Agol–Groves–Manning, Forum Math. Pi (arXiv comment); Haglund, Geom. Dedicata 135 (2008) (author's publication list).

## Not verifiable

- Hag08 (Geom. Dedicata 135, 2008). Springer is paywalled; Haglund's research page lists the paper without a file; I found no arXiv version. Its Theorem B, Lemmas 4.23 and 4.25, Corollary 4.24, §§1.6 and 4.4, Theorem H (= Theorem 2.28), Definition 2.24 and Theorem 4.27 are unchecked. The mathematics of 6.5 was checked by hand.
- The HW08 preprint of 24 May 2007 was not found. I checked the 16 July 2007 version on Haglund's own page instead.
- Duchamp–Krob, Servatius, Davis–Januszkiewicz, Droms and Wise (CBMS) are cited without locators, or through other sources, and were not opened.

## Source issues

- **Misprint** in HW08 at Corollary 6.7, p. 23: the source says the embedding goes from A to B and the cellular map from B to A; it should be j : A → C(A, B) and r : C(A, B) → A; affects nothing.
- **Misprint** in HW08 at proof of Proposition 6.5, p. 20: the source says the retraction composed with p is the identity on A; it should be r composed with j; affects nothing.
- **Gap** in HW08 at Lemma 9.6, p. 35: the source states it for any nonpositively curved virtually special complex, but the proof uses Remark 6.8 (compact, residually finite) and Proposition 3.10 (finitely many walls); it should assume X compact; affects a stated result.
- **Gap** in HW08 at Corollary 7.9, p. 27: the source reduces to the C-special case by Lemma 7.5, which concerns quasiconvex subgroups of hyperbolic groups; it should use a combinatorial analogue of Lemma 7.5 without hyperbolicity; affects the proof.
- **Misprint** in Agol 2008 at Definition 2.1, p. 2: the source writes the chain with strict inclusions, which excludes the trivial group, while the proof of Theorem 2.2 allows equal terms; it should use non-strict inclusions; affects the proof.
- **Gap** in Agol 2008 at proof of Corollary 2.3, p. 4: the source asserts that the free-product subgroups GH_i are normal in G∗H without argument; it should invoke the cofinal criterion after Definition 2.1, which needs no normality; affects the proof.
- **Gap** in AGM at Remark 2.2, p. 3: the source cites HW08 Theorems 1.3 and 1.4, which concern fundamental groups of compact complexes, for groups that may have torsion; it should first pass to a torsion-free finite-index subgroup; affects the proof.
- **Misprint** in Agol 2013 at Corollary 1.2, p. 1: the source says "The G is"; it should be "Then G is"; affects nothing.

## For the human reviewers

- none
