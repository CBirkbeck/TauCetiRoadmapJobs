# Review of GraphsOfSpaces (pull request #3773 at 85306ba)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: §2.4 asks for a proof that the collapse map to `|Γ|` is surjective, which is false when an edge space is empty. Everything else computed sound, including the twisted isomorphism of basings that replaces the false statement of the previous round, and the four earlier findings are repaired (the van Kampen locator only as far as a paywalled text allows). There are four small corrections and three format notes, none blocking. One point is left to the human reviewers: the general van Kampen statement rests on locators in Geoghegan's book, which could not be read.

## R01 (P2) — The last item of §2.4 is false when an edge space is empty: the collapse map to `|Γ|` is then not surjective

§2.4 (line 379) asks to prove that "the collapse map to `|Γ|` is surjective with path-connected fibres over the vertices when the vertex spaces are path connected". An implementer cannot prove it. Take the segment with one-point vertex spaces and empty edge space: the total space is two points, `|Γ|` is the interval `I` (§2.2's Check), and the collapse map hits only the two end points. The vertex spaces are path connected, so the stated hypothesis holds. The first item of the same section already carries the needed hypothesis ("every edge space is nonempty").

Smallest repair: "the collapse map to `|Γ|` is surjective when every vertex space and every edge space is nonempty, and its fibre over a vertex `v` is `X_v`, path connected when `X_v` is".

## C01 — §2.6 restricts homotopy invariance to finite graphs, but the same inputs prove it for every graph

§2.6 (lines 413–423) states both items "over a finite graph" and proves them by induction on the geometric edges. For an orientation `O`, the total space is the single pushout of `Σ_v X_v ← Σ_{e ∈ O} X_[e] × {0, 1} → Σ_{e ∈ O} X_[e] × I`, and the right-hand map is a closed cofibration (a disjoint union of the cofibrations already cited). So the gluing comparison of AlgebraicTopology §4.5 applies once, with no induction and no finiteness. As written, a graph of spaces with infinitely many edges (the trees of spaces of §5.3 are such) has no homotopy invariance. Would the author state both items for an arbitrary graph, attaching all cylinders at once?

## C02 — The amalgam formula of §6.2 does not need the closed half-collars it assumes

§6.2 (lines 776–787) and `exists_fundamentalGroupGlueAlongEquiv` assume that `c_M '' (univ ×ˢ [0, 1/2])` and `c_P '' (univ ×ˢ [0, 1/2])` are closed. The route through §6.1 uses this, but the second proof the section names does not. The sets `M ∪ c_P(B × [0, 1))` and `P ∪ c_M(B × [0, 1))` are open in `glueAlong i j`. They deformation retract onto `M` and `P` by `c(x, s) ↦ c(x, (1 − t)s)`, which is continuous on the quotient because `I` is locally compact. They meet in a copy of `B × (−1, 1)`. `TauCeti.vanKampenQuotientEquiv` then gives the pushout from `TauCeti.IsCollar` alone. The self-gluing is the same. Every consumer of §6.2 would otherwise have to prove closedness for nothing. Would the author drop the two hypotheses from the `π₁` statements (README and Lean) and keep them only for "the seam is bicollared with the closedness hypothesis of §6.1"?

## C03 — The corollaries of §6.1 do not say that `M` is path connected

"Corollaries, with any basing: `π₁(M)` is isomorphic to `π₁Tree` of the based dual graph of groups (§3.3)" (line 752). §3.3 needs a connected graph and a spanning tree, and the dual graph is connected exactly when `M` is path connected; §6.1 never says so. The case list then reads "separating (two vertices)". Let `M = M₁ ⊔ M₂` with `N` connected and nonseparating in `M₁`. The dual graph has two vertices and a loop, and `π₁(M, x)` is the generalized HNN group of `M₁ \ N`, not the amalgam. Add "let `M` be path connected" before the corollaries; the overview (lines 34–38) has the same omission.

## C04 — Twelve targets still carry no locator, and two of them have one in a source already cited

§§1.3, 1.5, 2.2–2.6, 3.4, 3.5, 5.2, 6.1 and 6.4 cite nothing. Leary–Stancu (arXiv:math/0701892v1), Proposition 21 and its proof, states that every connected covering of the total space of a graph of classifying spaces is again the total space of a graph of spaces. That is §5.2 for those pieces. Their §6.1 defines the fundamental group of a graph of groups through the graph of classifying spaces, which is §4.2's construction (there with injective edge maps). For the point-set and homotopy-invariance items a standard text, or a sentence saying that the statement is elementary and proved here, would tell a reader which it is.

## N01 — In §3.3's Checks (line 526) Hatcher's Example 1B.10 is attached to the graph of points over the two-petal rose. The example is a star with trivial central group and arbitrary outer groups, so it belongs with the next clause (two circles joined through a point).

## N02 — §2.4's last item uses "the open sets of §2.5" while §2.5 needs §2.4, so that item would sit better in §2.5. In §2.5 (line 393) `N_v ∩ C_[e]` is the union of the open collars `X_[e] × (0, 1/3)`, not of "the collars" `[0, 1/3)` just defined. In §5.1 (line 622) "every `π₁Tree.of T v` is injective" should say that `T` is a spanning tree (for `T` all darts of a loop it fails).

## N03 — In `Suggested.lean`, `continuous_cast_congrArg` is a proved helper with no docstring. The three point-set statements of Layer 2 (`isClosedEmbedding_vertexIncl`, `t2Space_totalSpace`, `pathConnectedSpace_totalSpace`) are API, not headline theorems; they would be at home in the README alone, if the author agrees.

## Questions for the author

- Does Geoghegan's Proposition 6.2.2 identify `π₁` of the total complex with `π₁(𝔸, T)` for a maximal tree, and does the Appendix to Section 6.2 (Theorem 6.2.11) drop injectivity of the edge maps, as the References say? The book is behind a paywall and was not read, so §3.3's locators for the general statement are unchecked.

## Verified sound

| Statement | Instances tried | Values computed (README side / our side) | Result |
|---|---|---|---|
| 1.1 pre-graphs, twisted morphisms | composite, inverse of `(φ, γ)` | composite twist `ψ(γ_e) γ'_e`; inverse twist `φ⁻¹(γ_e)⁻¹`: both satisfy the twisted law | sound |
| 1.2 `π₁Tree`, twisted map | relator `e ω(c) e⁻¹ = α(c)`; tree dart; composition | image: `k_s of(γ_r) E of(ω'φc) E⁻¹ of(γ_r)⁻¹ k_s⁻¹ = k_s of(φ α c) k_s⁻¹`; tree dart ↦ 1; `k'' = Ψ(k) k'` | sound |
| 1.2 Checks | `ℤ ← ℤ² → ℤ` | projections `a`, `b`: trivial; both `a`: `ℤ`; matches `S³`, `S¹ × S²` of §6.2 | sound |
| 1.3 degenerate cases | rose `n`, `T = ∅`; trivial vertex groups | rank `n` on an orientation; relator `e·1·e⁻¹ = 1` is empty | sound |
| 1.4 (1)–(3); Hatcher Ex. 1B.13 p. 93 | `ψ = −1`; BS(1, 2); HNN | `e ↦ inr(ofAdd(−1))`: `e⁻¹ c e = ψ c` ✓; `e⁻¹a²e = a⁴`; `e = t⁻¹` agrees with Tau Ceti's `equivHNNExtension` | sound |
| 2.1 graphs of spaces | segment, dart `false` | Lean `ω false = g`, `α false = f`; Tau Ceti `segment_α_false` agrees | sound |
| 2.3 point-set | closed `A ⊆ X_v`; loop at `v`; rose `ℕ` | saturation `A ∪ α⁻¹A×{0} ∪ ω⁻¹A×{1}` closed; `[0,1/3)` and `(2/3,1]` thickenings disjoint; one point per piece closed discrete | sound |
| 2.4 connectivity | empty edge space on the segment | total space two points, `|Γ| = I`: collapse not surjective | R01 |
| 2.4 local properties | vertex point, cylinder point | thickening of `A` retracts to `A`, loops die in `X_v`; `U × (a, b)` in the cylinder | sound |
| 2.6 homotopy invariance | infinite graph; solid tori | one pushout along `Σ X_e × {0,1} ⊆ Σ X_e × I`; `π₁ = ℤ` vs `1` for id vs swap | sound; C01 |
| 3.1 twisted isomorphism of basings | general `δ`, `λ`; loop on `S¹ ∨ S¹` with `β' = y` | path `g⁻¹ · ω'#(φc) · g = δ⁻¹ β ω(c) β⁻¹ δ = φ(ω# c)`; twist `[y]`, components identity | sound |
| 3.1 compatibility with §3.3 | loop graph, `T = ∅` | `of v₀ g`: both sides `incl(δ⁻¹ g δ)`; `edge e`: `δ⁻¹ P_e⁻¹ δ` using `ω(λ) ẽ'⁻¹ α(λ)⁻¹ ≃ ẽ⁻¹` | sound |
| 3.2 crossing paths | `P_{rev e}`; relation | `= P_e⁻¹`; path `h_e⁻¹ φ(ωc) h_e = τ_s P ω# P⁻¹ τ_s⁻¹ = τ_s α# τ_s⁻¹` | sound |
| 3.3 `exists_vanKampenEquiv` | circle, BS(1,2), torus, Klein, `S⁰` edge | `ℤ`; `e a² e⁻¹ = a`; `ℤ²`; `t a t⁻¹ = a⁻¹`; `S¹` vs trivial `π₁Tree` | sound; locator unread |
| 3.4 naturality | tree change | forward use of §4.2 stated in the text, no cycle | sound |
| 3.5 splitting | `S⁰` edge | split graph: two parallel edges, `π₁ = ℤ`; hypotheses of the earlier round present | sound |
| 4.2 `exists_classifyingRealizationEquiv` | `ℤ ← 1 → ℤ` | `B1` contractible, `π₁ = F₂`; naturality lemma present at the pin | sound |
| 5.1 injectivity; Hatcher 1B.11 p. 92; Leary–Stancu Cor. 24 | solid tori | `ℤ → π₁(S³) = 1` not injective; sources: CW / classifying pieces, as the README says | sound |
| 5.2 coverings | pullback of the quotient map along `p` | quotient maps pull back along local homeomorphisms; pieces split by local path connectedness | sound; C04 |
| 5.3 universal cover; Kwon Thm 2.4; Hatcher p. 95 | torus; `S¹ ∨ S¹` | line; bipartite tree of infinite degree; `smul_mk` prepends `g⁻¹` at the pin | sound |
| 5.4 `isAspherical_totalSpace`; Leary–Stancu Thm 22, Rem. 23 | `S³`; `S² ∨ S¹` | `π₃ = ℤ` without injectivity; `π₂ ≠ 0` without asphericity | sound |
| 6.1 bicollar | circle in `ℝ²`; torus meridian; `M₁ ⊔ M₂` | `1 ∗_ℤ ℤ = 1`; `ℤ²`; `F ∘ G = id_M`; two vertices and a loop | sound; C03 |
| 6.2 gluing | two-open cover from collars; annulus self-glued | `U ≃ M`, `V ≃ P`, `U ∩ V ≅ B × (−1, 1)` without closedness; `t = [η]` gives `t f(c) t⁻¹ = g(c)`; `ℤ²` | sound; C02 |
| 6.3 mapping tori; Hatcher Ex. 1B.13, §1.2 Ex. 11 | `A = [[2,1],[1,1]]`, `A = −1` | `mk x (−1) = incl (φ x)` from `mk_apply_add_one`; `ℓ⁻¹ g ℓ = η⁻¹ φ(g) η`; `H₁ = ℤ`, `ℤ ⊕ (ℤ/2)²` | sound |
| 6.4 presentations | trefoil, genus two | `⟨x, y | x² = y³⟩`; `⟨a,b,c,d | [a,b][c,d]⟩` | sound |

- Source locators checked against the text: 12 (Hatcher Section 1.B pp. 91–95, Theorem 1B.11, Examples 1B.10, 1B.12, 1B.13, 1B.14, the paragraph on p. 95, Section 1.2 Exercise 11; Leary–Stancu §6.1, Theorem 22, Remark 23, Corollary 24; Kwon Theorem 2.4).
- Library declarations opened at the pins: 77 by `#check` (73 resolved; the other four read in source: `Topology/Homotopy/Extension/Prod.lean`, `AlgebraicTopology/Singular/Homotopy/WeakHomotopyEquivalence.lean`, `AlgebraicTopology/Homotopy/Hurewicz/Absolute.lean` (spaces in `Type`), `AlgebraicTopology/FundamentalGroup/VanKampen/Presentation/Basic.lean`); `IsCollar`, `IsBicollar` (open embedding with value at 0), `IsIncompressible`, `IsAspherical`, `SerreGraph.Connected` printed.
- Cross-roadmap citations resolved on main: FreeGroupsAndLimitGroups §§4.1–4.7 with its proposed names, AlgebraicTopology Layer 1 and §§1.4, 3.4, 4.5, 8.3, ClassifyingSpaces Conventions, GeometricTopology §1.3; consumer sections at their heads (GraphManifolds §4.5, SurfaceBundlesAndMappingClassGroupsOfSpheres §6.1).
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: 13 `sorry` warnings and nothing else; no sorry'd data, no `set_option`. The four binder leads are topology instances that `GlueRel`, `glueAlong`, `SelfGlueRel` and `selfGlue` do not mention: no change.
- One-tactic probe (`rfl`, `infer_instance`, `simp`, `constructor <;> simp`, `trivial`) on the 13 statements: none closes.
- Findings of the previous round, by their ids there: R01 (sorry'd data) repaired; R02 (basings) repaired by the twisted isomorphism, recomputed above; R03 (splitting hypotheses) repaired; R04 (van Kampen locator) partly, Geoghegan cited but unread; C01, C02, C04, C05, C06 and N01–N04 repaired; C03 (missing locators) partly, raised again as C04 here.
- Downstream use: `exists_vanKampenEquiv` (§3.3; GraphManifolds §4.5), 9 clauses: graph → `TauCeti.SerreGraph`; connected → `SerreGraph.Connected`; 𝕏 → §2.1; path-connected pieces → Mathlib; basing → §3.1; `π₁Graph` → §3.1; `π₁Tree` → §1.2 with `SpanningTree.darts`; total space and base point → §2.2; target → Mathlib `FundamentalGroup`.
- Downstream use: `exists_fundamentalGroupGlueAlongEquiv` (§6.2; TanglesLongKnotsAndSatellites, FourDimensionalTorusSurgery), 7 clauses: path-connected `B`, `M`, `P` → Mathlib; `i`, `j` → `C(·,·)`; collars → `TauCeti.IsCollar`; closed half-collars → Mathlib (not needed, C02); glued space → §6.2; amalgam → `Monoid.PushoutI` with `glueMaps`; induced maps → `FundamentalGroup.map`.
- Downstream use: `exists_mappingTorusFundamentalGroupEquiv` (§6.3; SurfaceBundlesAndMappingClassGroupsOfSpheres), 5 clauses: `φ` → Mathlib `≃ₜ`; mapping torus, `incl` → `TauCeti.MappingTorus`; `η` → Mathlib `Path`; monodromy → §6.3 `monodromyAut`; semidirect product → Mathlib.

Overlap check: read GraphManifolds, SurfaceBundlesAndMappingClassGroupsOfSpheres, TanglesLongKnotsAndSatellites, FreeGroupsAndLimitGroups, ClassifyingSpaces, FinitenessAndDualityOfGroups; graphs of groups with injective maps, `π₁(𝔸, T)` and the Bass–Serre tree: FreeGroupsAndLimitGroups Layer 4 and Tau Ceti (cited here); graphs of spaces, their van Kampen theorem, gluing along collars and `π₁` of mapping tori: this roadmap (the open consumers defer to it).

Source independence: 12 passages compared with 3 sources (Hatcher 7, Leary–Stancu 4, Kwon 1), none shared; largest share Hatcher, 15 of 26 locators; contents compared with Hatcher Section 1.B: independent (its five pages have no point-set, presentation, splitting or covering part). Geoghegan and Scott–Wall could not be read.

Research link: Layers 3 and 5 are the topological side of Bass–Serre theory (Scott–Wall 1979; Serre 1980). Leary–Stancu 2007 use the graph of classifying spaces and its asphericity (Theorem 22) to realise fusion systems; Hatcher (p. 93) derives that knot complements are `K(G, 1)`s. Rests on the README and the two texts read.

## Not verifiable

- Geoghegan, *Topological Methods in Group Theory* (2008), Proposition 6.2.2, the Appendix to Section 6.2 with Theorem 6.2.11, and p. 156: the publisher's page is behind a paywall; no legal copy found.
- Scott–Wall (1979): only the publisher's landing page; cited by page range in the Summary only.
- Serre, *Trees*, Chapter I, §5.3, Theorem 12: no legal copy; read only through Kwon's restatement (Theorem 2.4).

## Source issues

- **Misprint** in Kwon (arXiv:1807.01572v1) at §2, the definition of an isomorphism of graphs of groups before Theorem 2.4: the source says "isomomorphism" twice; it should be "isomorphism"; affects nothing.

## For the human reviewers

- **Not tested.** The general van Kampen statement of §3.3, the first headline, is located only in Geoghegan (Proposition 6.2.2, Appendix to Section 6.2), which is paywalled and was not read; Hatcher covers one-edge cases only.
