# Review of GraphsOfSpaces (pull request #3773 at 7d81aed)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous round (surjectivity of the collapse map in §2.4) is repaired, and every statement recomputed here came out sound, including the new closedness-free route to the amalgam formula of §6.2 and the all-graphs form of homotopy invariance in §2.6. There is one small correction and one format note, neither blocking. One point is left to the human reviewers: the locators for the general van Kampen statement are in Geoghegan's book, which could not be read.

## C01 — The consumer lines for GeometricTopology and FourManifolds describe citations those roadmaps do not make

The Summary (lines 48–50) says the applications "are consumed by GeometricTopology (for its smooth gluings and Heegaard splittings)", and *Downstream consumers* (lines 903–908) says that FourManifolds "cites §6.2" and that GeometricTopology "consumes §6.1 for the fundamental group of a handlebody cut along a disc system … and §6.2 for the fundamental groups of its smooth gluings along the boundary (its §1.3)". A reader who follows these pointers finds nothing: on main neither `TauCetiRoadmap/GeometricTopology/README.md` nor `TauCetiRoadmap/FourManifolds/README.md` mentions GraphsOfSpaces. The open revision of GeometricTopology names §6.1 once, as the owner of bicollared splittings in general, and says it proves the disc-system case directly from Tau Ceti's van Kampen theorems; it does not cite §6.2 from its §1.3. Only the open revision of FourManifolds cites §6.2.

Smallest repair: state what these sections offer rather than what the other roadmaps do, for instance "§6.2 computes the fundamental groups of the quotients underlying GeometricTopology §1.3's smooth gluings, and §6.1 covers a handlebody cut along a disc system", and the same in the Summary ("are available to GeometricTopology").

## N01 — Three sentences are harder to read than they need to be. In §2.2 (lines 333–335) "gluing the free end of the cylinder of `f` along its base" presumably means gluing the free end of `TauCeti.MappingCylinder g` into `A` along `f`. In §2.6 (lines 436–437) "compatibly with reversal" constrains nothing, since `ω_e` is independent data for each dart. In §5.3 (line 691) `p` is both the covering map and the coset representative in "the vertex over `p A_v`".

## Verified sound

| Statement | Instances tried | Values computed (README side / our side) | Result |
|---|---|---|---|
| Conventions: products and base-point change | Mathlib `Aut` product; `fundamentalGroupMulEquivOfPath p` | `p * q` = `q` then `p`; `γ ↦ p⁻¹·γ·p`; both as written | sound |
| 1.1 twisted morphisms | composite, inverse | `ψφ(ωc) = ψ(γ)γ' ω''(ψφc) (ψ(γ)γ')⁻¹`; inverse twist `φ⁻¹(γ)⁻¹` satisfies the law | sound |
| 1.2 twisted map on `π₁Tree` | relator, `rev`, tree dart | image of `e ω(c) e⁻¹`: `k_s of(φ α c) k_s⁻¹`; `E'_{rev e} = E'_e⁻¹`; tree dart ↦ 1 | sound |
| 1.2 Checks | `ℤ ← ℤ² → ℤ` | projections `a`, `b`: `x = 1`, `y = 1`, trivial; both `a`: `x = y`, `ℤ` | sound |
| 1.3 degenerate cases | one vertex no darts; trivial vertex groups; rose `n` | `A_v`; free on `O \ T`; rank `n`, not `2n` | sound |
| 1.4 (1)–(3); Hatcher Ex. 1B.13 p. 93 | nonempty `T`; HNN; `ψ = −1` | both darts die; `e g(c) e⁻¹ = f(c)` vs `t f(c) t⁻¹ = g(c)`: `e = t⁻¹`; `inr(−1) inl(ψc) inr(1) = inl c` | sound |
| 1.5 presentations | `ℤ ← ℤ → ℤ` by 2, 3 | `⟨x, y | x² = y³⟩` after killing tree darts | sound |
| 2.2 total space; Leary–Stancu §6.1 | graph of points; loop `S¹` | `I`, wedge of circles; torus, Klein bottle; source glues `X_e × I` at 0 and 1 | sound |
| 2.3 point-set | closed `A ⊆ X_v`; loop at `v`; rose `ℕ` | each cylinder end meets one vertex point: `vertexIncl` injective, saturation closed; `[0,1/3)` and `(2/3,1]` disjoint; closed discrete midpoints | sound |
| 2.4 connectivity, collapse map | empty edge space on the segment; empty vertex space | two points onto end points of `I`: not surjective; surjective ⇔ all pieces nonempty, both directions | sound (previous R01 repaired) |
| 2.5 standard neighbourhoods | dart `v → w`; loop | `N_v ∩ N_w = ∅`; two open collars in `N_v ∩ C_[e]` for a loop; triple intersections empty | sound |
| 2.6 homotopy invariance | infinite graph; solid tori | single pushout along `Σ X_e × {0,1} ⊆ Σ X_e × I`; AlgebraicTopology §4.5 states the comparison; `ℤ` vs `1` | sound |
| 3.1 basings, twisted isomorphism | general `δ`, `λ`; `S¹ ∨ S¹` loop with `β' = y` | `g⁻¹·ω'#(φc)·g = δ⁻¹βω(c)β⁻¹δ = φ(ω#c)`; `g` null when `β' = δ⁻¹βω(λ)` | sound |
| 3.2 crossing paths | cylinder relation | `P⁻¹α#(c)P = β ẽ⁻¹α(c)ẽ β⁻¹ ≃ ω#(c)`; path `h⁻¹·φ(ωc)·h = τ_s α# τ_s⁻¹` | sound |
| 3.3 `exists_vanKampenEquiv` | one vertex; circle; BS(1,2); `S⁰` edge | `π₁(X_v)`; `ℤ`; `e a² e⁻¹ = a`; `S¹` vs trivial `π₁Tree` (hypothesis needed) | sound; Geoghegan locator unread |
| 3.5 splitting | `S⁰` edge | two parallel edges, `π₁ = ℤ` | sound |
| 4.1–4.2 `exists_classifyingRealizationEquiv` | `ℤ ← 1 → ℤ` | `F₂`; constant connecting paths; `mapOfEq` naturality at the pin | sound |
| 5.1 injectivity; Hatcher 1B.11 p. 92; Leary–Stancu Cor. 24 | solid tori; section `t` | `ℤ → 1` not injective; section `t` is `vertexIncl ∘ ω_e` up to base-point change; `IsIncompressible` = embedding ∧ injective | sound |
| 5.2 coverings; Leary–Stancu, proof of Prop. 21 | pullback over evenly covered sets | quotient map pulls back to a quotient map; coverings of `X × I` are products | sound |
| 5.3 universal cover; Kwon Thm 2.4; Hatcher p. 95 | torus; `S¹ ∨ S¹` | line; bipartite tree of infinite degree; `g • mk x q = mk x (g⁻¹·q)` | sound |
| 5.4 `isAspherical_totalSpace`; Leary–Stancu Thm 22, Rem. 23 | `S³`; `S² ∨ S¹`; graph of points | `π₃ = ℤ`; `π₂ ≠ 0`; points satisfy all hypotheses; covers of `T₁` pieces are `T₁`; finite subtrees cofinal | sound |
| 6.1 bicollar | circle in `ℝ²`; torus meridian; torus ⊔ point | `range f` closed; `1 ∗_ℤ ℤ = 1`; `ℤ²`; two vertices and a loop, not connected | sound (previous C03 repaired) |
| 6.2 `exists_fundamentalGroupGlueAlongEquiv` | `M = P = [0,1)`, `B` a point; non-Hausdorff collar | `U`, `V` open and saturated; `ρ : U → M` continuous left inverse of `glueInl`; `U ∩ V ≅ B × (−1,1)`; trivial pushout | sound without closedness |
| 6.2 `exists_fundamentalGroupSelfGlueEquiv` | `[0,1]` with ends glued; annulus | two closed sets cover `W`, pasting agrees at `s = 1/2`; `ℤ`; `ℤ²`; `ω# = η⁻¹ i₁(c) η` matches Lean | sound |
| 6.3 mapping tori; Hatcher Ex. 1B.13, §1.2 Ex. 11 | `A = [[2,1],[1,1]]`, `A = −1` | `mk φ x (−1) = incl (φ x)`; `ω# = monodromyAut`; `inr(1)` = forward loop `ℓ_η`; `ℤ`, `ℤ ⊕ (ℤ/2)²` | sound |
| 6.4 presentations; Leary–Stancu §6.2 | trefoil, genus two | `⟨x, y | x² = y³⟩`; `⟨a,b,c,d | [a,b][c,d]⟩`; source treats roses and stars | sound |

- Source locators checked against the text: 16 (Hatcher Section 1.B pp. 91–95, Examples 1B.10, 1B.12, 1B.13, 1B.14, Theorem 1B.11 both assertions, its proof, the paragraph on p. 95, Section 1.2 Exercise 11; Leary–Stancu §6.1, §6.2, proof of Proposition 21, Theorem 22, Remark 23, Corollary 24; Kwon Theorem 2.4).
- Library declarations opened at the pins: 71 by `#check` (53 resolved in the file's import closure; the other 18 read in source, among them `Geometry/Manifold/Boundary/Collar/Global.lean` `IsCollar`, `Geometry/Manifold/LocallyFlat/Bicollar.lean` `IsBicollar`, `AlgebraicTopology/FundamentalGroup/VanKampen/Presentation/Basic.lean`, `Topology/Homotopy/Extension/Prod.lean`, `AlgebraicTopology/Singular/DirectedUnion.lean`, `AlgebraicTopology/Homotopy/Hurewicz/Absolute.lean`, `AlgebraicTopology/FundamentalGroup/Incompressible.lean`, `AlgebraicTopology/UniversalCover/Action.lean`).
- Cross-roadmap citations resolved on main: FreeGroupsAndLimitGroups §§4.1–4.7 with its proposed names, AlgebraicTopology Layer 1 and §§1.4, 3.4, 4.5, 8.3, ClassifyingSpaces Conventions; consumer sections at their open heads (GraphManifolds §4.5, SurfaceBundlesAndMappingClassGroupsOfSpheres §6.1, TanglesLongKnotsAndSatellites, FourDimensionalTorusSurgery); GeometricTopology and FourManifolds as in C01.
- Automatic checks: all passed. Dependency check: `depcheck: 47 roadmaps, 208 edges, 0 problem(s)`. No change outside the folder.
- Elaboration of `Suggested.lean`: 10 `sorry` warnings and nothing else; no sorry'd data, no `set_option`. The four binder leads are topology instances that `GlueRel`, `glueAlong`, `SelfGlueRel` and `selfGlue` do not mention: no change.
- One-tactic probe (`rfl`, `infer_instance`, `simp`, `trivial`, `constructor <;> simp`) on the 10 statements: none closes.
- Findings of the previous round, by their ids there: R01 repaired ("surjective exactly when every vertex space and every edge space is nonempty", with a Check); C01 repaired ("for every graph `Γ` (no finiteness), by one application of the gluing comparison"); C02 repaired (README and Lean drop closedness from the amalgam formula); C03 repaired ("for path-connected `M`", with a Check); C04 repaired (Conventions "Locators", Leary–Stancu at §§4.2, 5.2, 6.4); N01–N03 repaired.
- Downstream use: `exists_vanKampenEquiv` (§3.3; GraphManifolds §4.5, SurfaceBundlesAndMappingClassGroupsOfSpheres §6.1), 9 clauses: graph → `TauCeti.SerreGraph`; connected → `SerreGraph.Connected`; 𝕏 → §2.1; path-connected pieces → Mathlib; basing → §3.1; `π₁Graph` → §3.1; `π₁Tree` → §1.2 with `SpanningTree.darts`; total space and base point → §2.2; target → Mathlib `FundamentalGroup`.
- Downstream use: `exists_fundamentalGroupGlueAlongEquiv` (§6.2; TanglesLongKnotsAndSatellites, FourDimensionalTorusSurgery), 6 clauses: path-connected `B`, `M`, `P` → Mathlib; `i`, `j` → `C(·,·)`; collars → `TauCeti.IsCollar`; glued space → §6.2; amalgam → `Monoid.PushoutI` with `glueMaps`; induced maps → `FundamentalGroup.map`.
- Downstream use: `exists_mappingTorusFundamentalGroupEquiv` (§6.3; SurfaceBundlesAndMappingClassGroupsOfSpheres), 5 clauses: `φ` → Mathlib `≃ₜ`; mapping torus, `incl` → `TauCeti.MappingTorus`; `η` → Mathlib `Path`; monodromy → §6.3 `monodromyAut`; semidirect product → Mathlib.

Overlap check: read GraphManifolds, SurfaceBundlesAndMappingClassGroupsOfSpheres, TanglesLongKnotsAndSatellites, FreeGroupsAndLimitGroups, ClassifyingSpaces, FinitenessAndDualityOfGroups; graphs of groups with injective maps, `π₁(𝔸, T)` and the Bass–Serre tree: FreeGroupsAndLimitGroups Layer 4 and Tau Ceti (cited here); graphs of spaces, their van Kampen theorem, gluing along collars and `π₁` of mapping tori: this roadmap (the open consumers defer to it; no other roadmap or `Suggested.lean` read declares them).

Source independence: 16 passages compared with 3 sources (Hatcher 9, Leary–Stancu 6, Kwon 1), none shared; largest share Hatcher, 10 of 24 citations; contents compared with Hatcher Section 1.B: independent (its five pages have no point-set, presentation, splitting or covering part). Geoghegan and Scott–Wall could not be read.

Research link: Layers 3 and 5 are the topological side of Bass–Serre theory (Scott–Wall 1979; Serre 1980). Leary–Stancu 2007 use the graph of classifying spaces and its asphericity (Theorem 22) to realise fusion systems; Hatcher (p. 93) derives that knot complements are `K(G, 1)`s. Rests on the README and the two texts read.

## Not verifiable

- Geoghegan, *Topological Methods in Group Theory* (2008), Proposition 6.2.2, the Appendix to Section 6.2 with Theorem 6.2.11, and p. 156: behind a paywall, recorded as uncertified; cited by locator only.
- Scott–Wall (1979): no legal copy; cited by page range in the Summary only.
- Serre, *Trees*, Chapter I, §5.3, Theorem 12: no legal copy; read only through Kwon's restatement (Theorem 2.4).

## Source issues

- **Misprint** in Kwon (arXiv:1807.01572v1) at §2, the definition of an isomorphism of graphs of groups before Theorem 2.4: the source says "isomomorphism" twice; it should be "isomorphism"; affects nothing.

## For the human reviewers

- **Not tested.** The general van Kampen statement of §3.3, the first headline, is located only in Geoghegan (Proposition 6.2.2, Appendix to Section 6.2), which is paywalled and was not read; Hatcher covers one-edge cases only.
