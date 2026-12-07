# Review of SurfaceBundlesAndMappingClassGroupsOfSpheres (pull request #3775 at 94fee60)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the action of an off-tree edge on `π₁(F, x₀)` in §6.1) is repaired, the three small corrections and two format notes are repaired too, and the 136 changed lines introduce no new defect. The two torus statements added to `Suggested.lean` (the smooth and the based linear representatives of §4.1) are true as stated and are not closed by one tactic. There is one format note, not blocking. For the human reviewers: Farb–Margalit, the source cited most, could again not be read legally.

## N01 — Line 22 of `TauCetiRoadmap/SurfaceBundlesAndMappingClassGroupsOfSpheres/Suggested.lean` (in the module docstring, the bullet on §4.1) is 117 characters long; breaking it after "exactly one matrix" keeps the file within 100.

## Previous findings

- R01 — repaired: §6.1 now reads "an edge loop `e_1 ⋯ e_k` at `v₀` acting, by conjugation with its lift along the section, by `(φ e_k)_* ∘ ⋯ ∘ (φ e_1)_*`", with `(φ e)_*` only "when `φ` is the identity on the tree"; the triangle is a Check.
- C01 — repaired: §6.2 reads "GeometricTopology §1.7 for orientable `B`; in general the one-disc band models of GeometricTopology §4.3.2", and §4.3.2 on main states those models with `2g+r−1` or `k+r−1` bands.
- C02 — repaired: §6.1 cites "the universal property of the total space, GraphsOfSpaces §2.2" and "the graph of points over `Γ` (§2.1 there)"; §5.4 and the contract name `exists_mappingTorusFundamentalGroupEquiv`, which GraphsOfSpaces declares.
- C03 — repaired: both statements of §4.1 are now stated in Lean (`existsUnique_diffeotopy_torusLinearMap`, `exists_ambientIsotopy_torusHomeomorph`), and the docstring says the gluing statement of §4.2 lacks a carrier for glued manifolds.
- N01 — repaired: the overview now uses `σ_0, …, σ_{n−2}` with `(σ_0 ⋯ σ_{n−2})^n = 1`, as §3.2 does.
- N02 — repaired: `HNNExtension` and AlgebraicTopology §1.3 left the contracts; every Lean declaration is now named in the README at its statement.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §6.1 action on `π₁(F, x₀)` (earlier R01) | triangle `a, b, c`, labels `L_A, id, id`, `A=[[2,1],[1,1]]`, tree `{a,b}` | head: loop `a b c` acts by `(φc)(φb)(φa)_* = A`; `det(A−I)=−1`, `H₁=ℤ`; monodromy `[L_A]` gives the same | true | none |
| §6.1 conjugation convention | `γ̃ * g * γ̃⁻¹` in Mathlib's product (`γ̃⁻¹` traversed first) | sliding `g` along `γ` gives `τ_γ(g)`; `γ.trans δ = δ * γ ↦ τ_δ∘τ_γ`, a homomorphism; `SemidirectProduct`: `g n g⁻¹ = φ(g) n` | consistent with §5.4 | none |
| §6.1 off-tree clause | tree labels trivial; triangle (tree label `L_A`) | trivial tree: loop of `e` acts by `id∘(φe)∘id`; triangle: `c` acts by `A`, own label would give `ℤ²×ℤ`, `H₁=ℤ³` | true; Check separates | none |
| `existsUnique_diffeotopy_torusLinearMap` (§4.1) | `f = id`, translation by `(1/2,0)`, `L_{−I}`; two candidates `A, B` | `id`, translation: `A = I` (flow of translations); `−I`: `A=−I`; `Φ.final ≃ id` since `Diffeotopy` starts at the identity, so `L_A ≃ L_B`, `A=B` | true | none |
| `exists_ambientIsotopy_torusHomeomorph` (§4.1) | `f = id`; `f = A.torusHomeomorph`; base point | `A=1`, `Φ = refl`; `A.torusHomeomorph 1 = 1` (by `simp`); `AmbientIsotopy` starts at the identity | true | none |
| `torusLinearMap` | `A = 1`, point `0`; comparison with `torusHomeomorph` | `torusLinearMap 1 = id`, `torusLinearMap A 0 = 0` (both by `simp`); `(a^{a₁₁}b^{a₁₂}, a^{a₂₁}b^{a₂₂})` is the same formula written multiplicatively | matches *Conventions* | none |
| §4.3 added sentence, `torusBundle A` | positive loop in `TauCeti.MappingTorus φ`, `(φx, t+1) ∼ (x, t)` | `(x,1) = (φ⁻¹x, 0)`: monodromy `A⁻¹`; inverse loop acts by `A`; `SmoothMappingTorus L_{A⁻¹} ≅ MappingTorus L_A` | true | none |
| §4.4 item 2, `torusBundle A ≅ M_{A⁻¹}` | conjugacy of inverses | `A ∼ B^{±1}` iff `A⁻¹ ∼ B^{∓1}`; Hatcher3M Theorem 2.6 states `ϕ` conjugate to `ψ^{±1}` in `GL₂(ℤ)` | true | none |
| §6.2 band count (earlier C01) | orientable `χ = 2−2g−r`; non-orientable `χ = 2−k−r`; Möbius band | `1−χ = 2g+r−1`, resp. `k+r−1`, the supplier's counts; Möbius: `k=r=1`, one band | true | none |
| Overview, sphere presentation (earlier N01) | `n = 3` | `σ_0, σ_1`; `(σ_0σ_1)³ = 1`, `σ_0σ_1σ_1σ_0 = 1`, the relations of §3.2's Check | agrees with §3.2 | none |
| §2.2 added sentence, `exists_braidGroup_hom_halfTwistHom` | braid relations under reversal of composition | relations are symmetric under reversing products, so `σ_i ↦ h_i` extends for either composition order; `n=3` value in §2.3's Check | true | none |

The rows of the previous review, of `2ab06d0`, stand for the untouched statements.

- Source locators checked against the text: Hatcher3M Theorem 2.6 (Hatcher3M line 1379), cited by the changed sentence of §4.4; the diff adds no locator.
- Library declarations opened at the pin: `TauCeti.Diffeotopy` and `Diffeotopy.final` (`Geometry/Diffeomorphism/Diffeotopy/Basic.lean`), `TauCeti.AmbientIsotopy` and `AmbientIsotopy.final` (`Topology/Homotopy/Isotopy/Basic.lean`), `Matrix.GeneralLinearGroup.torusHomeomorph`, `torusHomeomorph_apply` (`Topology/Circle/MatrixAction.lean`), `AddCircle.instChartedSpace` by `#check`. No pinned declaration states an isotopy of a torus homeomorphism or diffeomorphism to a linear one.
- Cross-roadmap citations resolved: GeometricTopology §§1.7, 4.3.2 on main (and present at its open revision); GraphsOfSpaces §§2.1 (graph of points), 2.2 (universal property), 6.3 and `exists_mappingTorusFundamentalGroupEquiv` at its head.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else; the elaborated types of the two new theorems match §4.1; neither closes under `rfl`, `simp`, `infer_instance`, `decide`, `trivial` or the identity isotopy.
- Automatic checks: all passed; no change outside the roadmap folder.
- The pull request's title and description agree with this head: the supplier list names GeometricTopology §4.3.2 and the paragraph on `Suggested.lean` names the smooth and the based linear representatives.

Overlap check: read MappingClassGroupsAndCanonicalRepresentations, SurfaceGroupCharacterVarieties, TeichmullerGeometry (main) and TanglesLongKnotsAndSatellites, FourDimensionalTorusSurgery, GraphsOfSpaces, the open revisions of SurfaceGroupCharacterVarieties and GeometricTopology; shared: `Mod^±(F)`, puncture extension and outer action, owner SurfaceGroupCharacterVarieties (cited); `π₁` of graphs of spaces and of mapping tori, owner GraphsOfSpaces (cited); torus isotopy classification (topological, unbased), owner GeometricTopology §5.2 (cited; the smooth and the based versions stated here are this roadmap's, by its scope section); nothing else shared.

Source independence: changed passages only; 4 changed passages compared with 1 source (Hatcher3M), none shared; largest share Farb–Margalit, 10 of 20 in-text citations; its text and table of contents could not be read legally, so wording and arrangement were not compared with it. The diff adds, removes and reorders no layer.

Research link: Layers 2–4 are classical results consumed by the GraphManifolds and FourDimensionalTorusSurgery roadmaps: Artin's theorem (Artin 1947; Birman 1974), Magnus's presentation of `Mod(S_{0,n})` (1934), the torus-bundle classification (Hatcher, *Notes*, Theorem 2.6). Layers 5–6 are Steenrod's (1951) classification over one-dimensional bases. Rests on the README.

## Not verifiable

- Farb–Margalit, *A Primer on Mapping Class Groups* (§§2.2.2, 2.2.5, 4.2, 5.1.3, 9.1, 9.1.3, 9.1.4, 9.2, Theorems 8.8, 9.1, Propositions 2.6, 2.7): no legal copy found; §4.2 is cited by the changed bullet of §4.1.
- Steenrod, *The Topology of Fibre Bundles*, §§11, 13, 18: no legal copy found.
- Artin, *Theory of braids*, Theorems 14–16; Magnus 1934; Birman 1974; Earle–Eells 1969: not readable legally or cited without a locator, as in the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: Farb–Margalit, the source with the largest share of the citations (10 of 20), could not be read legally, so the README's wording and arrangement were not compared with it.
