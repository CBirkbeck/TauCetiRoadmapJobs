# Review of SurfaceBundlesAndMappingClassGroupsOfSpheres (pull request #3775 at 2ab06d0)

**Verdict:** needs changes

**Summary.** Changes are needed, for one finding (P2): in §6.1 the fundamental group of a bundle over a graph is given with each off-tree edge `e` acting by `(φ e)_*`, which holds only when the labelling is the identity on the tree, and the sentence does not assume that. The five findings and nine small corrections of the previous review are all repaired at this head. There are three small corrections and two format notes, none blocking. For the human reviewers: Farb–Margalit, the source cited most, could again not be read legally.

## R01 (P2) — §6.1 says each off-tree edge `e` acts on `π₁(F, x₀)` by `(φ e)_*`, which is false unless `φ` is the identity on the tree

§6.2 item 4 and the overview take the semidirect product from this sentence, and an implementer who states it as written for an arbitrary labelling states a false isomorphism. In §6.1, lines 781–785: "If `F` is path-connected and every `φ e` fixes `x₀ ∈ F`, then … `π₁(E(Γ, φ)) ≅ π₁(F, x₀) ⋊ π₁(Γ, v₀)`, the edge `e` off the tree acting by `(φ e)_*`." The only hypotheses are path-connectedness and the common fixed point; the normal form "`φ` the identity on a chosen maximal tree" appears three lines earlier as a conclusion of the classification, not as an assumption here.

Take the triangle with darts `a : u → v`, `b : v → w`, `c : w → u`, labels `φ a = L_A`, `φ b = φ c = id`, fibre `F = T²`, `x₀ = 0`, `A = [[2, 1], [1, 1]]`, tree `{a, b}`. The off-tree edge `c` has `(φ c)_* = id`, so the sentence gives `ℤ² × ℤ`, with `H₁ = ℤ³`. But by the README's own monodromy formula the loop `a b c` has monodromy `[φ c][φ b][φ a] = [L_A]`, the total space is the mapping torus `M_A`, and `H₁(M_A) = ℤ ⊕ coker(A − I) = ℤ` (§4.3's Check). The generator of `π₁(Γ, v₀)` attached to `e` acts by the monodromy of the whole loop (tree path, `e`, tree path back), which is `(φ e)_*` only when the tree labels are trivial.

The smallest change: "…`≅ π₁(F, x₀) ⋊ π₁(Γ, v₀)`, a loop `γ` acting by `ρ(γ)_*` computed with the representatives `φ e`; when `φ` is the identity on the tree, the generator of the off-tree edge `e` acts by `(φ e)_*`."

## C01 — §6.2 cites GeometricTopology §1.7 for a band presentation that it states only for orientable surfaces

§6.2 (lines 804–805) takes `B` to be any "compact connected smooth surface with nonempty boundary, presented as a disc with `r = 1 − χ(B)` bands attached (GeometricTopology §1.7)", and §5.4 names non-orientable bases. GeometricTopology §1.7 on main states the presentation as "A compact connected orientable surface with nonempty boundary is a disc with `2g + b − 1` bands attached". The count `1 − χ(B)` is right for the Möbius band (`χ = 0`, one band), so nothing stated is false; the non-orientable case just has no supplier. Either add "orientable" to `B`, or say that the non-orientable band presentation is derived here from §1.7's handle steps (a disc, a band or a cap at each critical point).

## C02 — Three names are attributed to GraphsOfSpaces that it does not declare

§6.1 (lines 769–770) writes "by `TotalSpace.lift`" and "`GraphOfSpaces.points Γ`", and §5.4 (line 734) and the supplier contract (line 1001) write `mappingTorusFundamentalGroupEquiv`. At the GraphsOfSpaces head the universal property of the total space (§2.2) and the graph of points (§2.1) are stated in prose with no declaration, and the mapping-torus theorem is `exists_mappingTorusFundamentalGroupEquiv` (its §6.3 and `Suggested.lean`). A reader who searches for the three names finds nothing. Write "the universal property of §2.2", "the graph of points over `Γ` (§2.1)", and the supplier's actual name.

## C03 — The module docstring does not account for the smooth headline of §4.1

The overview's torus headline is "Every self-diffeomorphism of `T² = ℝ²/ℤ²` is smoothly isotopic to the linear map with the same matrix", and §4.1 and §4.2 build on it. `Suggested.lean` states the bundle theorems of §§4.3–4.4 but not this one, and its docstring explains the absence only of the topological classification (GeometricTopology's), of Layers 1 to 3 and of the monodromy. Add a sentence that the smooth isotopy statement and the gluing statement of §4.2 are in the README only, and what its statement would need first: the smooth `L_A` on `UnitAddCircle × UnitAddCircle`, which §4.1 itself still has to define.

## N01 — The overview indexes the sphere presentation by `σ_1, …, σ_{n−1}` and §3.2 by `σ_0, …, σ_{n−2}`; one indexing would let the two be matched at sight.

## N02 — The supplier contracts list Mathlib `HNNExtension` and AlgebraicTopology §1.3, which no layer's *Needs:* line uses; and of the fourteen Lean declarations only `halfTwistHom` is named in the README.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Earlier R01: §5.2 convention Check | figure-eight, `ρ(a)=(0 1)`, `ρ(b)=(1 2)` | head: "would be an anti-homomorphism"; `ρ(ab)⁻¹=(1 2)(0 1)`, `ρ(a)⁻¹ρ(b)⁻¹=(0 1)(1 2)`, distinct 3-cycles | repaired | none |
| Earlier R02: §6.1 graph of spaces | chosen dart `e`, `rev e` | `ω_e=φ e`, `ω_{rev e}=id`, so `α_e=id`; `(x,0)_e∼(x,src)`, `(x,1)_e∼(φ e x,tgt)` on both sides | repaired | none |
| Earlier R03: §1.1, Layer 5 ownership | SurfaceGroupCharacterVarieties §§2.1–2.3, 3.3 on main | head: "The extension across punctures is SurfaceGroupCharacterVarieties §2.2"; `π₀G` for `G = F ≃ₜ F` is its `Mod^±(F)` | repaired | none |
| Earlier R04: §4.1 torus isotopy | GeometricTopology §5.2 | head: "this roadmap uses it and does not build it"; Lean theorem removed, docstring names the owner | repaired | none |
| Earlier R05: SurfaceTopology citations | text search | no occurrence in README or Lean file | repaired | none |
| §6.1 `π₁(E(Γ,φ))` action | triangle, labels `L_A, id, id`, `A=[[2,1],[1,1]]` | stated action gives `ℤ²×ℤ`, `H₁=ℤ³`; monodromy `[L_A]`, `H₁(M_A)=ℤ` | false unless tree labels trivial | R01 |
| §6.1 monodromy and Checks | rose; theta with `id, φ, ψ` | rose: `(x,1)∼(φx,0)`, monodromy `[φ]`; theta loops `e_1·rev e_0`: `[id][φ]=[φ]` | true | none |
| §6.2 band count and supplier | Möbius band; pants | Möbius: `1−χ=1` band; pants `1−(−1)=2`; supplier states orientable case only | true; citation over-reaches | C01 |
| §1.2 item 3, one circle uncapped | annulus; pants keeping `C_3` | annulus: `ℤ→Mod(D_1)=1`, kernel `ℤ`; pants: kernel `⟨T_1,T_2⟩≅ℤ²`, `T_3↦T_{∂D}=H_0²≠1` | true | none |
| §1.2 capping kernel `ℤ^b` | annulus, pants, one-holed torus | annulus kernel `ℤ` not `ℤ²` (`2g−2+b=0`); pants `ℤ³→1`; torus `ℤ` | true with hypothesis | none |
| Model disc | `n=0,1,3` | `n=0`: radius 1 about `−1/2`; points within `(n−1)/2 < n+1`; holes of radius `1/4` disjoint | true | none |
| 1.3 Half twists | squares, translational twist | `H_α²=T_{∂N}`; `H̃²`: outer `+2π`, each hole `−2π`, so `T_{∂N}T_1⁻¹T_2⁻¹` | true | none |
| 1.4 Low-complexity cases | `D_2`, `S_{0,2}`, `S_{0,3}` | `Mod(D_2)/⟨H_0²⟩≅ℤ/2` = point stabilizer in `S_3`, order 2 | true | none |
| 2.1 Artin homomorphism | `|i−j|≥2`, `=1`; direction of `plane_braid` | segments disjoint / one common endpoint; `plane_braid : π₁(Conf_n ℂ) → B_n`, inverse used | true | none |
| 2.2 free-group action | `n=2,3` | `h_0(x_1x_0)=x_1x_0`; `h_0²(x_j)=c x_j c⁻¹`, `c=x_1x_0`; `ιA_i⁻¹ι(x_{i+1})=x_{i+1}x_ix_{i+1}⁻¹` | true | none |
| 2.3 Checks / `halfTwistRep_injective_and_range` | `n=0,1,3` | `n=3`: both `h_0h_1h_0`, `h_1h_0h_1` send `x_2↦x_2x_1x_0x_1⁻¹x_2⁻¹`; `n=1` range `{id}` | true | none |
| 2.4 centre, framed braids | `n=1,2` | `n=1`: annulus `ℤ=ℤ¹⋊B_1`; `n=2`: centre is all of `ℤ`, so `n≥3` needed | true | none |
| 3.1 point-pushing | `n=2,3` | `PMod(S_{0,4})≅F_2`; `π₁(S_{0,2})=ℤ→PMod(S_{0,3})=1` not injective | true | none |
| 3.2 presentation of `Mod(S_{0,n})` | `n=2,3,4` | `n=2`: `ℤ/2`; `n=3`: order 6; `n=4`: `σ_0σ_1σ_2` a 4-cycle, order 4 | true | N01 |
| 3.3 action on `π₁` | `n=3` | swap sends `c_3` to `(c_2c_1)⁻¹∼c_3`; `c_1↦c_1⁻¹` fails in the abelianization | true | none |
| 3.4 four-punctured sphere | matrices, fixed points | product `=[[0,1],[−1,0]]`, square `−I`; `[[1,1],[0,1]]`: `e_2↔e_3`; `[[1,0],[−1,1]]`: `e_1↔e_3` | true | none |
| 4.1 linear representatives | swap, `−I`, translation | swap conjugates `[[1,1],[0,1]]` to `[[1,0],[1,1]]=T_b⁻¹`; translation by `(1/2,0)` isotopic to id | true | C03 |
| 4.2 gluing along tori | solid tori | `[[0,1],[1,0]]`: `S³`; `I`: `S¹×S²`; both `|det|=1` | true | none |
| 4.3 `π₁`, `H₁` / `nonempty_mulEquiv_fundamentalGroup_torusBundle` | `−I`, `[[1,n],[0,1]]`, `[[2,1],[1,1]]` | `ℤ⊕(ℤ/2)²`; `ℤ²⊕ℤ/|n|`; `det(A−I)=−1` so `ℤ`; negative loop acts by `φ_*` | true | none |
| 4.4 / `nonempty_homeomorph_torusBundle_iff` | eigenvalue-1 classes; `T(k)` | `H₁`: `ℤ³`, `ℤ²⊕ℤ/n`, `ℤ²⊕ℤ/2`, `ℤ²`; `T(1)³=T(0)²=(T(2)T(1))²=−I` | true on `GL₂(ℤ)` | none |
| 4.4 source | Hatcher3M, Theorem 2.6, printed p. 46 | source: diffeomorphic iff conjugate to `ψ^{±1}` in `GL₂(ℤ)`, for `SL₂(ℤ)`; README says the same | true | none |
| 5.3 / `exists_homeomorph_mappingTorus` | `F=Fin k`, `F=ℝ`, empty `F` | partitions of `k`; `π₀Homeo(ℝ)` two classes, two bundles; glue trivialization over `[0,1]` | true | none |
| `exists_homeomorph_prod_unitInterval` | Möbius band over `S¹` | finitely many charts glue over `[0,1]`; nontrivial over the circle | true | none |
| 5.4 / `fundamentalGroup_fiberBundle_exact` | Hopf; mapping torus | `ℤ→π₁(S³)=1` not injective; positive loop acts by `φ⁻¹_*` in `MappingTorus φ` | true | C02 |
| 6.3 holed fibres | monodromy `H̃_0` | covering `Ĉ` over the loop is the connected double cover: one torus | true | none |

Downstream use: classification of torus bundles (GraphManifolds §3.4, FourDimensionalTorusSurgery), 5 clauses: `M_A` → Tau Ceti `TauCeti.MappingTorus`, `torusHomeomorph`; homeomorphism, `IsConj` → Mathlib; `π₁(M_A)` → §4.3, GraphsOfSpaces §6.3; `H₁` → §4.3, Tau Ceti `wang_exact₁`; normal forms → §4.4. Stated in Lean.
Downstream use: classification of `G`-bundles over the circle and over surfaces with boundary (FourDimensionalTorusSurgery, its citations of §§5.3, 6.2), 6 clauses: `G`-bundle → Layer 5 preamble over Mathlib `FiberBundle`; `π₀G` → Layer 5 preamble, SurfaceGroupCharacterVarieties §2.1; monodromy → §5.2; triviality over cubes → §5.1; mapping-torus models → Tau Ceti; disc with bands → GeometricTopology §1.7 (orientable case; C01). The existence half is stated in Lean.
Downstream use: Artin's theorem `B_n ≅ Mod(D_n)` (overview), 6 clauses: `B_n` → Tau Ceti `BraidGroup`; `Mod(D_n)` → MordellLawrenceVenkatesh §5.9; `H_i` → §1.3; `Art` → §2.1; Birman sequence → MappingClassGroupsAndCanonicalRepresentations §0.3; faithfulness → GeometricTopology §4.2.8 Artin.F. No Lean carrier for `Mod(D_n)`; the docstring says so.

- Source locators checked against the text: Hatcher3M Theorem 2.6 and §2.2 (printed p. 46; Hatcher3M lines 1537–1562); HatcherAT Example 2.48, its mapping-torus identification `(x, 0) ∼ (g(x), 1)` (HatcherAT lines 6588–6596). The others could not be read (below).
- Library declarations opened at the pin: the Tau Ceti names of the supplier contract searched in the pinned sources and found, among them `AmbientIsotopy`, `AmbientIsotopy.trans`, `.symm` (`Topology/Homotopy/Isotopy/Basic.lean`), `SerreGraph.IsOrientation` (`Combinatorics/Graph/Serre/Basic.lean`), `BraidGroup.strandIncl`, `Homeomorph.existsUnique_homotopic_torusHomeomorph` (`Topology/Circle/TorusHomotopy.lean`); 8 Mathlib names by `#check`.
- Cross-roadmap citations resolved: SurfaceGroupCharacterVarieties §§2.1–2.3, 3.3 (main, and unchanged at its open revision); GraphsOfSpaces §§2.1, 2.2, 3.1, 3.3, 5.4, 6.3 at its head; MordellLawrenceVenkatesh §5.21; MappingClassGroupsAndCanonicalRepresentations §§0.2, 0.4; GeometricTopology §§1.7, 4.2.8, 5.2; the consumers' citations of §§4.1–4.4, 5.3, 6.2 all exist here.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with eight `sorry` warnings and nothing else; the elaborated types of all eight theorems match the README statements, no binder lost; none of the eight closes under `rfl`, `simp`, `infer_instance`, `decide` or `trivial`.
- Automatic checks: only the TeX-syntax hits, set aside (below); no change outside the roadmap folder.
- Earlier small corrections C01–C09 and format notes N01–N05: all repaired (overview "fixing `0`", guide to the layers, the uncapped-circle version in §1.2, `1 − χ(B)`, radius `n + 1`, inverse of `plane_braid`, the calibration docstring, `exists_homeomorph_mappingTorus`, the description's supplier list, `import Mathlib`).

Overlap check: read MappingClassGroupsAndCanonicalRepresentations, SurfaceGroupCharacterVarieties, TeichmullerGeometry (main) and TanglesLongKnotsAndSatellites, FourDimensionalTorusSurgery, GraphsOfSpaces, GraphManifolds, the open revision of SurfaceGroupCharacterVarieties; shared: `Mod^±(F)`, puncture extension and outer action, owner SurfaceGroupCharacterVarieties (cited); `π₁` of graphs of spaces and of mapping tori, owner GraphsOfSpaces (cited); torus isotopy classification, owner GeometricTopology §5.2 (cited); nothing else shared.

Source independence: 6 passages compared with 2 sources (Hatcher3M, HatcherAT), none shared; largest share Farb–Margalit, 10 of 20 in-text citations; its text and table of contents could not be read legally, so wording and arrangement were not compared with it. The layer order is forced by the dependency lines: Layer 2 needs §§1.3–1.4, Layer 3 needs §§2.3–2.4, Layer 6 needs §§5.1–5.4.

Research link: Layers 2–4 are classical results consumed by the GraphManifolds and FourDimensionalTorusSurgery roadmaps: Artin's theorem (Artin 1947; Birman 1974), Magnus's presentation of `Mod(S_{0,n})` (1934), the torus-bundle classification (Hatcher, *Notes*, Theorem 2.6). Layers 5–6 are Steenrod's (1951) classification over one-dimensional bases. Rests on the README.

## Not verifiable

- Farb–Margalit, *A Primer on Mapping Class Groups* (§§2.2.2, 2.2.5, 4.2, 5.1.3, 9.1, 9.1.3, 9.1.4, 9.2, Theorems 8.8, 9.1, Propositions 2.6, 2.7): the DOI resolves to a publisher page in no open class; no legal copy found.
- Steenrod, *The Topology of Fibre Bundles*, §§11, 13, 18: no legal copy found.
- Artin, *Theory of braids*, Theorems 14–16: JSTOR landing page only.
- Magnus 1934 (cited in §3.2 without a theorem or page): paywalled publisher.
- Birman 1974 and Earle–Eells 1969: cited without a locator; not fetched.

Automatic checks set aside as false positives: the TeX-syntax hits on the displayed presentation of §3.2, which lies inside one code span broken across two lines.

## Source issues

- none

## For the human reviewers

- Not tested: Farb–Margalit, the source with the largest share of the citations (10 of 20), could not be read legally, so the README's wording and arrangement were not compared with it.
