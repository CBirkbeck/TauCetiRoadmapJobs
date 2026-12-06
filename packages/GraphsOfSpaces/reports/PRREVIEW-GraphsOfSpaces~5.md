# Review of GraphsOfSpaces (pull request #3773 at 8e6f2ae)

**Verdict:** needs changes

**Summary.** Changes are needed for four findings. Two are mathematical. First, §3.1 claims that any two basings give isomorphic pre-graphs of groups, which is false for the strict isomorphisms of §1.1. Second, the component-splitting statements of §3.5 lack the hypotheses that make them true. The other two: the headline van Kampen theorem of §3.3 cites no source that states it, and `Suggested.lean` gives eleven definitions the body `sorry`, among them the bicollar dual graph that three §6.1 statements are about. There are also six small corrections and four format notes. Nothing is left for the human reviewers to decide.

## R01 (P1) — Eleven declarations of `Suggested.lean` are data whose body is `sorry`, so the bicollar statements of §6.1 are about an unspecified graph

A `def` whose body is `sorry` fixes no object. `bicollarDualGraph hb : SerreGraph := sorry` (line 389) and `bicollarGraphOfSpaces` (line 395) can be any graph and any graph of spaces. That leaves `bicollarHomotopyEquiv` and `bicollarFundamentalGroupEquiv` (lines 401, 408) with nothing to test about the bicollar construction. The other sorry'd definitions are the `≃*`-valued `π₁TreeEquivOfGraphOfGroups`, `segmentEquivPushoutI`, `vanKampenEquiv`, `classifyingRealizationEquiv`, `mappingTorusFundamentalGroupEquiv`, `fundamentalGroupGlueAlongEquiv` and `fundamentalGroupSelfGlueEquiv` (lines 118, 142, 255, 294, 372, 452, 477). They are data too, and `vanKampenEquiv_of` (line 263) is a statement about one of them.

Smallest repair:

- **The equivalences.** State each `≃*` as a theorem, either `Nonempty (A ≃* B)` or an existential that carries the normalisation. For example, `∃ φ : b.π₁Graph.π₁Tree T.darts ≃* FundamentalGroup 𝕏.TotalSpace (𝕏.vertexIncl a₀ (b.vertexPoint a₀)), ∀ g, φ (PreGraphOfGroups.π₁Tree.of b.π₁Graph T.darts a₀ g) = FundamentalGroup.map (𝕏.vertexIncl a₀) (b.vertexPoint a₀) g` elaborates at the pins with the file's binders and absorbs `vanKampenEquiv_of`.
- **`π₁TreeEquivOfGraphOfGroups`.** It takes the real body `MulEquiv.refl _`, which elaborates because the two presentations are the same quotient.
- **§6.1.** An existential form would be vacuous: the graph with one vertex `M` and no edges already satisfies it. So either give `bicollarDualGraph` and `bicollarGraphOfSpaces` real bodies (vertices the path components of `M \ range f`, darts the components of `N` times `Bool`, endpoints read off from `b (x, ±1)` at a chosen point `x` of the component), or remove the four bicollar declarations and say in the module docstring that §6.1 is not stated and why.

## R02 (P1) — §3.1's `Basing.π₁GraphIso` is false: two basings of the same graph of spaces need not give isomorphic pre-graphs of groups

The README states that "two basings give isomorphic pre-graphs of groups, by base-point changes along paths between the chosen points, when all pieces are path connected" (§3.1, line 421). §1.1 defines `PreGraphOfGroups.Hom` and `Iso` strictly, with `φ_{tgt e} ∘ ω_e = ω'_e ∘ φ_e` for every dart.

A counterexample: take the loop graph with `X_v = S¹ ∨ S¹` (with `π₁ = F(a, b)`), `X_e = S¹`, and both edge maps the inclusion of the `a`-circle. Keep the same points in two basings. Let both connecting paths be constant in the first; in the second, let `β'_e` be the loop `b`. The first basing gives `α = ω = (c ↦ a)`. The second gives `α = (c ↦ a)` and `ω = (c ↦ b^{∓1} a b^{±1})`. An isomorphism `(φ_v, φ_e)` with `φ_e(c) = c^ε` would need `φ_v(a) = a^ε` (from the dart `rev e`) and `φ_v(a) = b^{∓1} a^ε b^{±1}` (from `e`). So `b` would commute with `a^ε` in `F₂`, which is false. The second clause, compatibility of "the isomorphism it induces" with §3.3, rests on the first.

Repair, choosing one:

- restrict the statement to basings related by moving the points along chosen paths `δ_v`, `λ_e` with `β'_e = δ_{tgt e}⁻¹ · β_e · ω_e(λ_e)`, where the strict isomorphism exists;
- conclude only an isomorphism of the groups `π₁Tree`, compatible with the van Kampen isomorphisms;
- use morphisms with twisting elements, as FreeGroupsAndLimitGroups §4.1's `GraphOfGroups.Hom` does.

## R03 (P2) — The splitting statements of §3.5 lack their hypotheses: `splitEdges` is false without locally path-connected edge spaces

`splitEdges` claims a homeomorphic total space "for a graph of spaces with arbitrary edge spaces" (line 504). Take the segment with point vertex spaces and edge space `ℚ`:

- **Unsplit.** The total space is the unreduced suspension of `ℚ`, with the quotient topology. By §2.3 its open cylinder embeds openly, so the midpoints form a copy of `ℚ`.
- **Split.** There are `ℚ`-many point edges. The midpoints form a closed discrete set (the argument of §2.3's Check), and every non-vertex point has an interval neighbourhood, which no midpoint of the unsplit space has.

So the two total spaces are not homeomorphic.

`splitVertices` (line 507) also needs path-connected edge spaces. If `X_e = S⁰` is mapped into two different path components of `X_v`, the dart has no target vertex in the split graph.

Repair: add "when every edge space is locally path connected" to `splitEdges` (path components are then clopen, so `X_e` is the disjoint union of its components). Add "when every edge space is path connected (for instance after `splitEdges`)" to `splitVertices`.

## R04 (P2) — The van Kampen theorem of §3.3, the first headline, cites no source that states it

The theorem is attributed as "(`vanKampenEquiv`; for injective edge maps, Hatcher, Theorem 1B.11 and its proof, and Scott–Wall)" (line 446). Hatcher's Theorem 1B.11 (p. 92) asserts only two things: the space built from `K(G_v, 1)` CW complexes and mapping cylinders is a `K(G, 1)`, and the vertex inclusions are injective on `π₁`. Its proof constructs the universal cover. Neither identifies `π₁` with a presentation.

Hatcher instead names `π₁` of that space the "graph product" by definition (after Example 1B.10, p. 92). He computes it only in the one-edge cases: Example 1B.12 by van Kampen, and Example 1B.13, which leaves the relations to the exercises. Scott–Wall is cited by its page range only, with no theorem or section. As written, the roadmap's main theorem has no locator a reader can check.

Repair: give the theorem or section of Scott–Wall (or of another text) that states the identification. Keep Hatcher for what it states: Examples 1B.12–1B.13 for the one-edge cases, and Theorem 1B.11 for §§5.1 and 5.4 (but see C02).

## C01 — §1.4's Check on BS(1, 2) is phrased so that it reads as a false statement about a presentation

"The relation `e⁻¹ a² e = a` would instead force `a³ = 1`" (line 236). Read as the presentation `⟨a, e | e⁻¹ a² e = a⟩`, this is false: that group is again BS(1, 2) with `t = e`, and `a` has infinite order. What is true, and what §3.3's Check uses, concerns the group just presented: there `e⁻¹ a² e = a⁴`. So the element `e⁻¹`, the forward crossing loop, cannot satisfy the dart's relation without forcing `a³ = 1`. Suggested wording: "In this group `e⁻¹ a² e = a⁴`, so also imposing `e⁻¹ a² e = a` would force `a³ = 1`."

## C02 — Hatcher's Theorem 1B.11 is cited for §§5.1 and 5.4 at a generality it does not have

Hatcher proves the theorem for his space `KΓ`. In his "graphs of groups" each oriented edge carries a homomorphism between vertex groups, and there are no edge groups. The space is built from `K(G_v, 1)` CW complexes and mapping cylinders, and the proof uses CW homotopy extension (Corollary 0.20, Example 0.15). §5.4 states asphericity for arbitrary `T₁`, locally path-connected, semilocally simply connected pieces by a different route (Mayer–Vietoris and Hurewicz). §5.1 drops asphericity entirely. Both statements are true, but they are the roadmap's own. Say "Hatcher, Theorem 1B.11, proves the case of CW `K(G, 1)` pieces", in §§5.1 and 5.4 and in the overview (line 24).

## C03 — Most targets carry no locator

There is no source at all for §§1.3, 1.5, 2.2–2.6, 3.4, 4.2, 5.2, the identification with the Bass–Serre tree in §5.3, §6.1 and §6.4, and Scott–Wall is cited without a section anywhere. Hatcher's paragraph after the proof of Theorem 1B.11 (p. 95) describes the tree of the universal cover of `KΓ`, with its deck action and quotient `Γ`, and would serve §5.3 in the CW case. For the rest, a standard text or Scott–Wall's section numbers would let a reader check the statements.

## C04 — Downstream consumers cites sections that exist only in open revisions which themselves wait on this roadmap

"FourManifolds §3.10" and "GeometricTopology §9.1.2" (lines 806, 808) exist only at the heads of the pending revisions of those roadmaps, so citing them makes those revisions prerequisites of this one. GeometricTopology's revision in turn lists GraphsOfSpaces §6.1 in its Layer 9.1.2 *Needs:* line, so the two wait for each other. FourManifolds' revision names this roadmap only in its own consumer notes, so citing its §3.10 ties this roadmap to that revision for no use. Name the consumers without the revision-only section numbers (for example "GeometricTopology's handlebody section"). "Extension" for a pending revision is also process wording.

## C05 — `π₁TreeEquivOfGraphOfGroups` asks nothing of an implementer

`MulEquiv.refl _` elaborates as its body at the pins, because `ofGraphOfGroups` keeps the groups and `ω`, and `π₁TreeRels` and `α` are defined exactly as in Tau Ceti. It is the transport definition the README describes, not a target: give it that body (R01). The README's statement "It is the identity on the common presentation" already records the fact.

## C06 — §1.2's Check points to the wrong section for the two solid tori

"(§6.4)" (line 183): the two solid tori glued along their boundary tori appear in the Checks of §2.6 and §6.2. §6.4's Check is about the genus-two surface and the gluing along an annulus.

## N01 — The imports of `Suggested.lean` name four Mathlib submodules (lines 11–14) instead of `public import Mathlib`, which the other roadmaps' module files use.

## N02 — The module docstring calls the file "suggested signatures … not an exhaustive checklist"; the house form is "<title>: target signatures", saying that README.md is the roadmap and the file states its headline theorems.

## N03 — About a dozen names of this roadmap in code font (`Basing.π₁Graph_α`, `TotalSpace.mk_eq_mk_iff`, `vanKampenEquiv_naturality`, `PreGraphOfGroups.toGraphOfGroups`, …) are declared nowhere; write proposed names in prose, or declare them.

## N04 — The overview writes `X_{v₀}` in TeX outside a code span (line 17).

## Verified sound

| Statement | Instances tried | Values computed (README side / our side) | Result |
|---|---|---|---|
| 1.3 degenerate cases | rose `n`, trivial groups, `T = ∅` | free on `n` darts of `O` / both darts would give rank `2n` | sound |
| 1.4 (1)–(3), Hatcher Ex. 1B.13 p. 93 | `ψ = −1` on `ℤ`; BS(1,2) | `e ↦ inr(ofAdd(−1))`: `e⁻¹ c e = inl(ψ c)` ✓; in BS(1,2) `e⁻¹a²e = a⁴` | sound; C01 |
| 1.5 presentations | `ℤ ←2 ℤ →3 ℤ` | `⟨x,y | x² = y³⟩` / relation multiplicative in `c`, generators suffice | sound |
| 2.1 graph of spaces, segment | dart `false` | `α = f`, `ω = g`; Lean `tgt false = true` by `rfl` | sound |
| 2.3 point-set | closed `A ⊆ X_v`; rose ℕ | saturation `A ∪ α⁻¹A×{0} ∪ ω⁻¹A×{1}` closed, no hypothesis; midpoints closed discrete | sound |
| 2.4 local properties | quotient of LPC sum | LPC passes to quotients; thickening of `A` retracts to `A` | sound |
| 2.6 homotopy invariance | solid tori, id vs swap | `π₁ = ℤ` vs `1`; `X×∂I ⊆ X×I` closed cofibration for every `X` | sound |
| 3.2 crossing paths | `P_{rev e}` | `= P_e⁻¹`; `h_e φ(ω c) h_e⁻¹ = φ(α c)` from `P⁻¹·α#·P ≃ ω#` | sound |
| 3.5 splitting | `X_e = ℚ`; `X_e = S⁰` into two components | split midpoints discrete / unsplit midpoints ≅ ℚ; no target vertex | R03 |
| 4.1 classifying realization | Lean body | `classifyingGraph`, `classifyingBasing` real bodies, elaborate | sound |
| 4.2 realization | `ℤ ← 1 → ℤ` | `B1` contractible, total ≃ `S¹∨S¹`, `π₁ = F₂` | sound |
| 5.3 universal cover; Kwon Thm 2.4 p. 4 | torus loop; `S¹∨S¹` | `Γ̃` = line / bipartite, degree `ℵ₀` (FreeGroups §4.7 Check agrees); Kwon: covering graph is a tree | sound; C03 |
| 5.4 asphericity; Hatcher 1B.11 p. 92 | solid tori → `S³`; `S²∨S¹` | `π₃ = ℤ` without injectivity; `π₂ ≠ 0` without asphericity; source CW only | sound; C02 |
| 6.3 mapping tori | `A=[[2,1],[1,1]]`, `A=−1` | `det(A−1) = −1`, `H₁ = ℤ`; `ℤ⊕(ℤ/2)²`; `mk φ x (−1) = incl (φ x)` | sound |
| 6.4 presentations | trefoil, genus two | `⟨x,y|x²=y³⟩`; `⟨a,b,c,d|[a,b][c,d]⟩` ≅ amalgam | sound |
| 3.3 `vanKampenEquiv` | BS(1,2), torus, Klein, `S⁰` edge | `⟨a,e|ea²e⁻¹=a⟩`; `ℤ²`; `eae⁻¹=a⁻¹`; `S¹` vs trivial `π₁Tree` | true; R04 locator |
| 5.1 injectivity | solid tori | `ℤ² → ℤ` projections, `ℤ → π₁(S³)=1` not injective: hypothesis needed | sound |
| 6.1 bicollar | radial bicollar of `S¹ ⊂ ℝ²`; meridian of torus | `1 ∗_ℤ ℤ = 1`; `ℤ ⋊_id ℤ = ℤ²`; `F∘g = id_M` computed | true; R01 |
| 6.2 gluing | `S¹×[0,1]` self-glued | HNN `ℤ ∗_ℤ` with id = `ℤ²` | sound |
| 3.1 `Basing.π₁GraphIso` | loop on `S¹∨S¹`, `β'_e = b` | `φ_v(a) = a^ε` and `= b^∓a^εb^±`: contradiction in `F₂` | R02 |

- Source locators checked against the text: 8 distinct (Hatcher Theorem 1B.11 in its three uses, Examples 1B.10, 1B.12, 1B.13, 1B.14, Section 1.B pp. 91–95, Section 1.2 Exercise 11; Kwon §2, Theorem 2.4), plus Hatcher Proposition 0.18 read for §2.6.
- Library declarations opened or elaborated at the pins: about 85 names, by `#check` and in source, including Tau Ceti `GroupTheory/GraphOfGroups/Presentation.lean` (the same relators as §1.2), `Topology/MappingTorus/Basic.lean` (`mk_apply_add_one`), `AlgebraicTopology/UniversalCover/Action.lean` (`smul_mk`), `AlgebraicTopology/FundamentalGroupoid/Glue.lean`, `Geometry/Manifold/LocallyFlat/Bicollar.lean` (`IsBicollar`: open embedding with `b (x, 0) = f x`), `IsCollar`, `IsIncompressible`, the classifying-space instances, `Singular/MayerVietoris/Basic.lean`, `Homotopy/Hurewicz/Absolute.lean`.
- Cross-roadmap citations resolved on main: FreeGroupsAndLimitGroups §§4.1–4.7 (proposed `π₁`, `π₁Equiv`, `vertexHom`, `GTree`, `bassSerreTree` present), AlgebraicTopology Layer 1 and §§1.4, 3.4, 4.5 (gluing comparison), 8.3 (`hurewicz_bijective` in every universe), ClassifyingSpaces Conventions, GeometricTopology §1.3 (seam bicollar, solid-tori Check). Consumer sections at their heads: GraphManifolds §4.5, SurfaceBundlesAndMappingClassGroupsOfSpheres §6.1, FourManifolds §3.10, GeometricTopology §9.1.2.
- Automatic checks: every flagged item is real (R01, N01, N03, N04). Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 19 `sorry` warnings and nothing else. The elaborated signatures compared with the README match. The four dropped-binder leads are topology instances that the types of `GlueRel`, `glueAlong`, `SelfGlueRel` and `selfGlue` do not need: no change.
- One-tactic probe: `π₁TreeEquivOfGraphOfGroups` closes with `MulEquiv.refl _`. The repaired van Kampen existential of R01 elaborates.
- Library near-matches: `segment`, `TotalSpace` and `cylinder` hit unrelated Mathlib objects (a convex segment, the bundle total space, a cylinder set). Tau Ceti has no graph of spaces, no non-injective graph of groups and no `π₁` of a mapping torus.
- Downstream use: `vanKampenEquiv` (§3.3; GraphManifolds §4.5, SurfaceBundles §6.1), 9 clauses: graph → `TauCeti.SerreGraph`; connected → `SerreGraph.Connected`; 𝕏 → §2.1; path-connected pieces → Mathlib; basing → §3.1; `π₁Graph` → §3.1; `π₁Tree` → §1.2 with `SpanningTree.darts`; total space, base point → §2.2; target group → Mathlib `FundamentalGroup`.
- Downstream use: `fundamentalGroupGlueAlongEquiv` (§6.2; TanglesLongKnotsAndSatellites, FourDimensionalTorusSurgery), 7 clauses: path-connected `B`, `M`, `P` → Mathlib; `i`, `j` → Mathlib `C(·,·)`; collars → `TauCeti.IsCollar`; closed half-collars → Mathlib; glued space → §6.2 `glueAlong`; amalgam → `Monoid.PushoutI` with §6.2 `glueMaps`; induced maps → `FundamentalGroup.map`.
- Downstream use: `isAspherical_totalSpace` (§5.4; SurfaceBundles §6.1), 6 clauses: `T₁`/LPC → Mathlib; SLSC → `TauCeti.SemilocallySimplyConnectedSpace`; aspherical → `TauCeti.IsAspherical`; injectivity → `FundamentalGroup.map`; total space → §2.2; all-universe Hurewicz → AlgebraicTopology §8.3.

Overlap check: I read GraphManifolds, SurfaceBundlesAndMappingClassGroupsOfSpheres, TanglesLongKnotsAndSatellites, AlgebraicTopology, FreeGroupsAndLimitGroups, ClassifyingSpaces and FinitenessAndDualityOfGroups. The shared objects and their owners:

- Serre graphs of groups, `π₁(𝔸, T)` and the Bass–Serre tree: FreeGroupsAndLimitGroups Layer 4 and Tau Ceti (cited here).
- The two-open van Kampen pushout: AlgebraicTopology §1.4 (cited).
- Graphs of spaces, van Kampen for graphs of spaces, gluing along collars and the `π₁` of mapping tori: this roadmap. The three open consumers defer to it.

Source independence: 12 passages compared with 2 sources (Hatcher 10, Kwon 2), none shared beyond formula-forced phrases; largest share Hatcher, 12 of 16 in-text locators; contents compared with Hatcher Section 1.B (pp. 87–96): independent, since the six layers have no counterpart in its five-page subsection (no point-set, presentation, splitting or covering layer).

Research link: Layers 3 and 5 are the topological side of Bass–Serre theory (Scott–Wall 1979; Serre 1980). They are used in 3-manifold topology for splittings along incompressible surfaces and graph manifolds (README, Downstream consumers). Hatcher, Section 1.B, p. 93, notes that knot complements are `K(G, 1)`s by Theorem 1B.11. This rests on the README and Hatcher.

## Not verifiable

- Scott–Wall, *Topological methods in group theory* (1979): only the publisher's landing page is reachable; it is cited without a theorem or section.
- Serre, *Trees*, Chapter I, §5.3, Theorem 12: no legal copy; checked only through Kwon's restatement (Theorem 2.4).

## Source issues

- **Misprint** in Kwon (arXiv:1807.01572v1) at §2, p. 3: the source writes "isomomorphism" twice in the definition of an isomorphism of graphs of groups; it should be "isomorphism"; affects nothing.

## For the human reviewers

- none
