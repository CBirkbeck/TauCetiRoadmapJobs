# Review of SuturedManifoldsAndTautFoliations (pull request #7152 at a57e032)
**Verdict:** needs changes

**Summary.** Changes are needed. All seven findings of the previous review are repaired, and the hyperbolicity of Yazdi's manifolds now follows from GeometricTopology §8.6. A full reading finds eight further statements that fail on an explicit instance: the sutured form of Gabai's theorem when the whole boundary is `R₊`; the irreducibility clause of the filling theorem; "minimal genus" for links in §3.2; the definition of product sutured manifolds, which excludes closed fibres; the realization theorem for `b₁ = 0`; the Summary's form of Gabai's theorem without incompressibility; two Dependencies citations in a form the tools misread; and one Check on guts. Each has a one-clause repair. There are four small corrections and no format notes. Nothing new is left for a human to decide.

## R01 (P2) — The sutured form of Gabai's theorem in §5.2, and the step in §5.1, fail when the whole boundary is `R₊(γ)` or `R₋(γ)`

§5.2 (lines 467–469) states that "a taut sutured manifold `(M, γ)` with `∂M ≠ ∅` or `H₂(M) ≠ 0` has a hierarchy of §3.1 and carries a taut foliation of finite depth". Take `M = T² × [0, 1]` with `γ = ∅` and `R₊(γ) = ∂M`. It is taut: `M` is irreducible and `R₊` is two incompressible tori with `χ₋ = 0`. A foliation of `(M, γ)` in §4.1's sense has both boundary tori as leaves. No closed transversal meets a boundary leaf, and there is no transverse arc "from `R₋` to `R₊`" because `R₋ = ∅`. So `(M, γ)` carries no taut foliation as §4.1 defines one. The exterior of a nontrivial knot with `γ = ∅` is a second instance.

§5.1 fails on the same example. Decompose along the vertical annulus `α × [0, 1]`, which is well groomed. The result is a solid torus with two longitudinal sutures, which is a product and carries the product foliation, yet `(M, γ)` carries no taut foliation.

Smallest change: in §5.1 and in the sutured form of §5.2, exclude `∅ ≠ ∂M = R₊(γ)` and `∅ ≠ ∂M = R₋(γ)`, or assert tautness there for interior leaves only. I could not read Gabai I, Theorem 5.1, to quote its own wording of this exception.

## R02 (P2) — The clause "and `M(α)` is irreducible" in §7.4 fails for a graph manifold with two reducible fillings

§7.4 (lines 643–644) says that for all slopes but at most one "`S` remains norm-minimizing in the filling `M(α)`, and `M(α)` is irreducible". Let `Y = P × S¹` with `P` a pair of pants, boundary tori `T₁, T₂, T₃` and fibre `h`. Let `C` be the `(p, q)` cable space, `q ≥ 2`, in a solid torus `V`. Glue `∂V` to `T₁` so that the meridian of `V` is `h`. Then `M = C ∪ Y` is irreducible with three boundary tori; let `P₀` be the boundary of the cable knot. The vertical annulus `S` from `T₂` to `T₃` is incompressible, has `χ₋ = 0`, is nonzero in `H₂(M, ∂M)` and is disjoint from `P₀`.

- Filling `P₀` along the meridian gives `Y` filled along its fibre, which is `(S¹ × D²) # (S¹ × D²)`.
- Filling along the cabling slope gives a connected sum with the lens space `L(q, p)`, since `C` filled along that slope is `(S¹ × D²) # L(q, p)`.

So two distinct slopes give reducible fillings. `S` stays incompressible in the second and compresses only in the first, so the first half of the sentence is unaffected.

Smallest change: delete "and `M(α)` is irreducible", or state it under the extra hypothesis Gabai II uses for it (the example has an essential torus). I could not read Gabai II. §7.5 does not use the clause.

## R03 (P2) — In §3.2, "minimal genus" is the wrong notion for links: the unlink and one plumbing refute both statements

§3.2 (lines 337–341) defines the complementary sutured manifold "of a Seifert surface of a link" and asserts that the surface "is of minimal genus exactly when its complementary sutured manifold is taut", and that a Murasugi sum is of minimal genus when both summands are. The unknotted untwisted annulus is a connected Seifert surface of genus `0` for the two-component unlink, so it has minimal genus (GeometricTopology §4.3 takes connected surfaces). Its complement is a solid torus with two meridional sutures, whose `R₊` is a compressible annulus, so it is not taut. Plumbing this annulus with a Hopf band gives a genus-one surface bounded by the unknot (the twist knot with no twists), although both summands have minimal genus.

Smallest change: state both results for surfaces of maximal Euler characteristic among Seifert surfaces without closed components, which is Gabai's sense of "minimal genus" for links, or state them for knots and non-split links with that convention made explicit.

## R04 (P2) — §2.1 defines product sutured manifolds only over surfaces "with no closed components", so the fibre criterion fails for every closed fibred manifold

§2.1 (lines 213–215) defines `(F × [0, 1], ∂F × [0, 1])` "for a compact oriented surface `F` with no closed components". Its own Check (lines 229–230) then calls `M\\F` a product sutured manifold for the fibre of any fibration. §2.5 states that a taut `S` is a fibre "exactly when `M\\S` is a product sutured manifold". For `Σ_g × S¹` or Yazdi's `M_f` the fibre is closed, so under the definition §2.5 is false in one direction. §4.4 and §8.4 use the same notion.

Smallest change: allow closed components in the definition, and in the last clause of §2.1 say that the product over a connected `F` is taut when `F` is not a sphere (`S² × [0, 1]` is reducible).

## R05 (P2) — The realization theorem of §6.4 and of the Summary fails for `b₁(M) = 0`

§6.4 (lines 557–558) and the Summary (lines 21–23) state it for every compact orientable irreducible `M` with empty or toral boundary. For `M = S³` the space `H²(M; ℝ)` is zero and the dual unit ball is the single point `0`, a vertex. `S³` carries no taut foliation (GeometricTopology §10.2). The route of §6.4 needs a taut surface in a nonzero class, which does not exist here. Yazdi's Theorem 1.2 and Gabai–Yazdi's Theorem 1.4 leave the case unstated; Yazdi's surrounding text assumes positive first Betti number. This is the hypothesis that §3.1 and §5.2 now carry.

Smallest change: add `H₂(M, ∂M; ℝ) ≠ 0` in both places.

## R06 (P2) — The Summary's statement of Gabai's theorem omits incompressibility, and fails for an annulus in the solid torus

The Summary (lines 14–16) asks only that `S` "minimizes `χ₋` in its nonzero class of `H₂(M, ∂M; ℤ)` and has no null-homologous union of components". In `M = D² × S¹`, tube a meridian disc to a boundary-parallel disc. The annulus `A` obtained represents the generator, has `χ₋ = 0 = x`, and is connected, but one component of `∂A` bounds a disc in `∂M`. A foliation transverse to `∂M` with `A` as a leaf would induce on that disc a foliation tangent to its boundary circle, which Poincaré–Hopf forbids. §5.2 itself is correct, because its "taut surface (§1.4)" includes incompressibility.

Smallest change: write "a taut surface" in the Summary, or add "incompressible".

## R07 (P2) — Two Dependencies paragraphs cite GeometricTopology sections in a form that reads as this roadmap's own sections

The Dependencies of Layer 3 (line 357) read "GeometricTopology §5.4.1 and §4.3", and those of Layer 4 (line 445) read "GeometricTopology Layer 10 and §5.4.1". The second id in each carries no roadmap name. This roadmap has a §4.3, so the first is read as an edge from Layer 3 to its own §4.3, which lies in a later layer, and the supplier edge is dropped.

Smallest change: "GeometricTopology §§5.4.1 and 4.3" and "GeometricTopology Layer 10 and GeometricTopology §5.4.1".

## R08 (P2) — The Check of §8.4 says the guts of a fibred class are empty; by §8.4's definition they are a nonempty product

The Check (lines 776–777) says "`B_f` is the fibre and `Guts(B_f)` is empty, a product". §8.4 defines `Guts(B) = M\\N(B)`. For `B` a fibre `F`, `N(B)` is a collar of `F` and `M\\N(B) ≅ F × [0, 1]`, which is not empty. Agol's Lemma 4.3 is about exactly this case, guts that are a product.

Smallest change: "`Guts(B_f)` is a union of products `F × [0, 1]`".

## Deferred findings

- D01 — stands
- D02 — resolved: §9.6 now obtains hyperbolicity from GeometricTopology §8.6, so this roadmap needs no hyperbolization roadmap.

## C01 — The spiralling construction of §4.4 gives depth zero when `R(γ) = ∅`

Lines 425–430 call the result "a depth-one taut foliation". For closed `N` with `G` a fibre, `R(γ)` is empty, nothing is added and the result is the fibration, all of whose leaves are compact. Add "when `R(γ) ≠ ∅`".

## C02 — The cover formula of §7.2 does not need irreducibility

§7.2 (line 616), the Summary (lines 26–27) and `thurstonNorm_transfer` assume `M` irreducible. Yazdi's Theorem 2.19 states the formula for every compact oriented `M`. It also follows from §7.1 alone: `‖p^! z‖₁ ≤ d ‖z‖₁` and `p_* p^! z = d z`. Either drop the hypothesis, or say that it belongs to the foliation route and not to the statement.

## C03 — §3.1 attributes a terminal form to Juhász's Theorem 8.2 that the theorem does not state

Lines 317–320 end the hierarchy in "a union of taut sutured balls ... as stated by Juhász". Juhász's Definition 8.1 and Theorem 8.2 end it in a product sutured manifold `(R × I, ∂R × I)`. Balls follow after further product-disc and annulus decompositions (§2.4). Say so, or cite Kitayama's remark after Theorem 2.15 for the ball form.

## C04 — The clause "embedded in an irreducible manifold with its boundary" in §2.1 has no clear meaning and is not needed

In lines 219–221 it is unclear what is embedded in what. The statement holds without the clause. A simply connected compact `M` with nonempty boundary has sphere boundary components; a taut `M` is irreducible, so a pushed-in boundary sphere bounds a ball and `M` is a ball; incompressibility of `R±` then leaves one suture.

## Questions for the author

- The first direction of §2.3 excludes only spheres and discs with boundary in `R(γ)`. Does Gabai I, Lemma 3.5, also restrict how `S` meets `R(γ)` (parallel coherently oriented nonseparating curves or arcs)? I found no counterexample and could not read Gabai I.
- The prescribed form of §3.1 takes `S` "taut in a nonzero class" for any taut `(M, γ)`, while the second direction of §2.3 asks for `x_s`-minimality. Is the prescribed form meant only for `γ = T(γ) = ∂M` or `M` closed, as in Gabai's Theorem 5.5, where the two norms agree?

## Earlier findings

- R01 — repaired: "Geometrization (GeometricTopology §8.6, the statement `TauCeti.GeometrizationConjecture`) gives the closed orientable irreducible `M` a geometric torus decomposition" (§9.6); the two planned roadmaps are gone.
- R02 — repaired: "cuts each of `R₊(γ)`, `R₋(γ)` along the arc in which the disc meets it" (§2.4), with a Check that `χ₋(R(γ))` drops from `2` to `0`.
- R03 — repaired where raised: "with `M` not a rational homology sphere containing no essential torus" (§3.1); "with `∂M ≠ ∅` or `H₂(M) ≠ 0`" (§5.2); "with nonempty boundary" (§2.1). The same omission in §6.4 is R05 of this report.
- R04 — repaired: "`S` is conditioned and incompressible, has no sphere components ... and no null-homologous nonempty union of components" (§2.3).
- R05 — repaired: "Reeb stability for foliations transverse to the boundary" (§4.2), with the tangent-boundary Check.
- R06 — repaired: "Prove that every such `Y` is homeomorphic to the smooth zero-surgery" (§7.5), with a collar route that I checked.
- R07 — repaired: "The hypotheses exclude this union already" (§5.3); `hsub` is no longer in `Suggested.lean`.
- C01–C12, N01–N03 — repaired. The questions on Gabai's two foliations, on `∂`-incompressibility in §1.2 and on irreducibility in §8.2 are answered in the text.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 isotopy claim and second Check | knot exterior, `∂`-parallel annulus `T`, Seifert surface `S` | spanning arc of `T` is homotopic into `∂M`, so inessential in `∂`-incompressible `S`; other arcs cut discs off `T` | Check true | none |
| 1.4 copies of a taut surface | relations among disjoint surfaces | relations form a cut lattice; a nonnegative relation contains a `0/1` one | true | none |
| 2.1 products (sample) | `F` closed genus `g`; `F = S²` | definition excludes closed `F`; `S² × I` reducible | definition too narrow | R04, C04 |
| 2.2 sutured norm (sample) | Yazdi's `N`; Ex. 2.16; doubling | `χ_s(D) = 1 − 3 = −2`, balls `[−1/2, 1/2]`, `[−2, 2]`; `χ(DS) = 2χ(S) − k` | matches Yazdi §1.1, Defs. 2.11–2.14 | none |
| 2.4 product discs | pants `× I`; `D² × I`, disc meeting suture 4× | `χ₋(R)`: 2 → 0; orientations give 1+1 sutures or 2+2 | Checks true | none |
| 2.5 fibres (sample) | `Σ_g × S¹`; three copies, one reversed | closed fibre excluded by 2.1; `χ₋ = 3x` | iff fails under 2.1's definition | R04 |
| 3.1 hierarchy | `(S³, ∅)`; `(T² × I, T(γ) = ∂M)`; Juhász Thm. 8.2 | annulus cut gives product; source ends in a product | consistent | C03 |
| 3.2 Murasugi, alternating (sample) | unlink annulus; annulus plumbed with Hopf band; trefoil, figure-eight | complement has meridional sutures; plumbing bounds the unknot with genus 1; spans 2, genus 1 | false for links as worded | R03 |
| 4.2 stability (sample) | Yazdi Thms. 2.4–2.6 | transverse boundary assumed in 2.5, 2.6; none in 2.4 | matches | none |
| 4.3 foliated products (sample) | Yazdi Thm. 2.2, Lemma 2.3; Li Lemma 3.1 | non-planar: one holonomy; planar non-disc: `μ`, `μ⁻¹` | matches | none |
| 4.4 spiralling | `N` closed, `G` a fibre | `R(γ) = ∅`: depth 0 | degenerate case | C01 |
| 5.1, 5.2 sutured form | `T² × I`, `R₊ = ∂M`; knot exterior, `γ = ∅` | taut; no leaf-wise transversal for boundary leaves; annulus cut gives a product | false | R01 |
| 5.2 Gabai's theorem (headline) | solid torus, disc tubed to `∂`-parallel disc | class `[D]`, `χ₋ = 0`, trivial boundary curve | layer true; Summary false | R06 |
| 5.3 closed form (headline, Lean) | compression of genus `g`; null union | `χ₋` drops by 2 in both cases; rest has smaller `χ₋` | true; `hsub` rightly gone | none |
| 6.2 general position (sample) | Yazdi §3.4, Gabai–Yazdi §1 | taut, incompressible, `∂`-incompressible | matches | none |
| 6.4 realization (headline) | `S³`; `T³`; `Σ_g × S¹` | ball `{0}` and no taut foliation; `{0}` realized; `±(2g − 2)` realized | false for `b₁ = 0` | R05 |
| 7.1 norms (headline, Lean) | `N` triangles; `c = 0` | `−χ ≤ N/2 − V`; relative: `N/2 − b/2`; empty family gives `0` | true | none |
| 7.2 covers (sample, headline) | Yazdi Thm. 2.19, Prop. 2.20; Kitayama Cor. 2.17 | no irreducibility in sources; `ℓ¹` argument | true; hypothesis unused | C02 |
| 7.4 filling (sample) | cable space `∪ P × S¹` | reducible at meridian and at cabling slope; `S` compresses only at the first | clause false | R02 |
| 7.5 zero-surgery (headline) | unknot; trefoil; wild `Φ` | `S² × S¹`; `x = 0`, genus 1; `Φ⁻¹(∂N)` separates, incompressible, parallel by Yazdi Lemma 2.22 | route sound | none |
| 8.1, 8.2 (sample) | Agol §4 | carried iff `mF = G + H`; `nF` lw-taut; `C_F` lw-taut [TW 3.3]; `C_f` [TW 3.7] | matches Agol | none |
| 8.4 guts (headline) | `B` a fibre | `M\\N(F) ≅ F × I ≠ ∅`; Lemmas 4.1, 4.3, Cor. 4.2 match | Check false | R08 |
| 9.1, 9.2 (sample) | Gabai–Yazdi §1, Thm. 1.1, Cor. 1.2 | `|χ| = |⟨e, S⟩| ≤ x ≤ χ₋`; same-sign saddles | matches | none |
| 9.3 solid tori (sample) | Yazdi Prop. 6.7, Cor. 6.8, Ex. 3.13–3.14 | two or four sutures; `±2` on `D`; six sutures give `0` | matches | none |
| 9.6 Yazdi (sample, headline) | `g = 3, 6`; Seifert bases | dual square `(±2, ±(2g − 2))`; `a` edge midpoint, norm 1; `b₁ ≤ 1` over `S²(≤3)`, `P²(≤1)`; `2g − 2 > 2` | consistent with pinned statement | none |

- Source locators checked against the text: Yazdi 24 (§1.1; Thms. 1.2, 2.2, 2.4–2.6, 2.18–2.19, 3.1, 5.3; Lemmas 2.3, 2.21, 2.22; Prop. 2.20, 3.12, 6.7; Cor. 6.8; Defs. 2.8–2.14, 3.9–3.10, 6.3; Exs. 2.16, 3.13–3.14; Rem. 4.2, 6.9; §7); Gabai–Yazdi 4; Agol 9; Kitayama 7; Juhász 3; Li 1.
- Library declarations opened at the pin: `TauCeti.GeometrizationConjecture`, `TauCeti.IsGeometricTorusDecomposition` (`LowDimTopology/Geometrization.lean`); `TauCeti.GabaiZeroSurgeryGenusTheorem` (`LowDimTopology/DehnSurgery/ZeroSurgeryGenus.lean`); `TauCeti.DehnFilling` (`LowDimTopology/DehnSurgery/Filling.lean`); `TauCeti.EulerClassBounded`, `TauCeti.EulerClassNormOne`, `TauCeti.EulerClassOneConjecture`, `TauCeti.YazdiEulerClassOneTheorem` (`Geometry/Manifold/Foliation/EulerClass.lean`); `TauCeti.IsHyperbolic`, `TauCeti.IsFiniteVolumeHyperbolic` (`Geometry/Manifold/Riemannian/Hyperbolic.lean` and `Hyperbolic/FiniteVolume.lean`); `Matrix.IsIrreducible.exists_mulVec_eq_smul` (`LinearAlgebra/Matrix/PerronFrobenius/`); Mathlib `Matrix.IsPrimitive.isIrreducible` (`LinearAlgebra/Matrix/Irreducible/Defs.lean`).
- Cross-roadmap citations resolved: GeometricTopology on main (§§4.3, 5.4.1, 8.6, 10.1–10.3 reread); GeometricTopologyPartII §§11.1–11.3 and SeifertFiberedSpaces §§2.2, 3.2 at their open heads; all present and stating what is used.
- Dependency check: `depcheck: 45 roadmaps, 151 edges, 0 problem(s)`. The worker's automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else. The one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `decide`) closes none of the six theorems. `#check @` on the declarations shows every binder present, `TauCeti.Orientable (𝓡 3) M` included.
- Downstream use: `exists_taut_foliation_of_norm_minimizing`, 7 clauses: closed orientable smooth `M` → Mathlib, `TauCeti.Orientable`; irreducible → `TauCeti.IsSphereBoundsBall`; `c ≠ 0` → `TauCeti.secondHomology`; smooth embedded representative → `EmbeddedRepresentative`, `Manifold.IsSmoothEmbedding`; norm-minimal → `thurstonNorm` (§7.1 for wild representatives); `χ < 0` → `TauCeti.eulerChar`; taut foliation with leaves → `TauCeti.Foliation`, §§4.1, 5.2.
- Downstream use: `TauCeti.GabaiZeroSurgeryGenusTheorem`, 6 clauses: `K` → `SmoothCircleEmbedding`; every `Φ` → §7.5's collar route; `Y` → `TauCeti.DehnFilling`; generator → `Submodule.span`; `minimalGenus` → §§7.1, 7.5; `seifertGenus` → GeometricTopology §4.3.
- Downstream use: `TauCeti.YazdiEulerClassOneTheorem`, 5 clauses: closed orientable `M` → §9.6; `IsHyperbolic` → GeometricTopology §8.6 with SeifertFiberedSpaces §§2.2, 3.2; `Even e` → `a = 2b`; `EulerClassNormOne` → §7.1 and Lemma 5.1; no smooth taut `F` → §§4.1, 6.1, 9.2, 9.3.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GeometricTopology §§1.1, 1.5, 5.4.1, 11.2 | yes, main | yes | |
| 1.1 | AlgebraicTopology §§6.3, 6.4 | yes, main | yes | |
| 1.2, 1.4 | GeometricTopology §§8.1, 8.3 | yes | yes | |
| 1.3, 2.2, 6.4, 8.2, 8.4 | GeometricTopologyPartII §11.1 | yes, open head | yes: norm, dual norm, integral dual vertices | |
| 2.1, 2.3, 3.1, 4.1 | GeometricTopology §5.4.1 | yes | yes: sutured manifolds, conditioned surfaces, hierarchy with product terminals | |
| 3.2, 7.3, 7.5 | GeometricTopology §§4.3, 4.3.2 | yes | yes; Seifert surfaces there are connected | R03 |
| 4.1, 4.2 | GeometricTopology §§10.1, 10.2 | yes | yes | |
| 6.1, 9.2 | GeometricTopologyPartII §11.2 | yes | yes | |
| 6.1 | CharacteristicClasses §§2.1–2.3 | yes | yes | |
| 6.2, 6.3, 7.1 | GeometricTopologyPartII §11.3 | yes | yes | |
| 7.1 | GeometricTopology §§7.2, 8.2 | yes | yes | |
| 7.4, 7.5 | GeometricTopology §§1.5, 5.1–5.3, 8.1, 11.2 | yes | yes; the wild-neighbourhood comparison is now a target of §7.5 | |
| 9.2 | GeometricTopology §7.3 | yes | yes | |
| 9.4, 9.5 | GeometricTopology §§1.7.2, 9.3 | yes | yes | |
| 9.6 | GeometricTopology §§5.2, 8.4, 8.6, 10.3, 11.2 | yes | yes: §8.6 states `TauCeti.GeometrizationConjecture` with locally flat incompressible tori | |
| 9.6 | SeifertFiberedSpaces §§2.2, 3.2 | yes, open head | yes: fibre exact sequence; vertical tori outside `S²(≤3)`, `P²(≤1)` | |

Overlap check: read VirtualFibering, GeometricTopologyPartII and SeifertFiberedSpaces (open), and GeometricTopology, GraphManifolds and SurfacesInFourManifolds (main). Sutured manifolds and the combinatorial hierarchy belong to GeometricTopology §5.4.1; the norm on `H₂(M, ∂M)`, smooth Euler classes and Thurston's inequality to GeometricTopologyPartII Layer 11; Seifert fibred spaces to SeifertFiberedSpaces; all are cited here. VirtualFibering owns Agol's criterion and cites this roadmap's §§2.1, 2.3, 2.4, 4.4, 7.2 and Layer 8, restating none of them. Nothing has two owners.

Source independence: 31 passages compared with 6 sources (Yazdi, Gabai–Yazdi, Agol, Kitayama, Juhász, Li), none shared beyond forced phrases; largest share Yazdi, 48 of about 130 locators; contents compared with Yazdi (arXiv v4, §§1–9): independent (Layers 1–8 have no counterpart there, and Layer 9 draws on its §§2.11 and 4–7 in the order its dependencies set).

Research link: Layers 2–5 are Gabai's construction of taut foliations from sutured hierarchies (Gabai, 1983), which Agol (2008) combines with Layer 8's guts in his criterion for virtual fibering; Layer 9 is Yazdi's and Gabai–Yazdi's 2020 refutation of Thurston's Euler class one conjecture. This rests on the README and on Agol §§3–5, Yazdi §1 and Gabai–Yazdi §1, which I read.

Scope: mainstream mathematics — Gabai, J. Differential Geom. 18 (1983) and 26 (1987); Agol, J. Topol. 1 (2008); Yazdi and Gabai–Yazdi, Acta Math. 225 (2020). Venues verified in the bibliographies of Kitayama and Juhász and in the pinned Tau Ceti module's references; the arXiv texts were read. The author's name matches no cited source.

## Not verifiable

- Gabai I (J. Differential Geom. 18, 1983): no readable copy; Lemmas 3.5 and 3.12, Theorems 4.2, 5.1 and 5.5, and Corollaries 6.13, 6.18, 6.22 and 6.23 were checked only through Juhász, Kitayama, Yazdi and Agol. Both directions of §2.3 rest on it.
- Gabai II, Corollary 2.4 (§7.4), and Gabai III (§7.5): no readable copy; Gabai III was checked through Kitayama, Theorem 2.18 and Corollaries 2.19 and 2.21.
- Scharlemann (J. Differential Geom. 29), Cantwell–Conlon, Tollefson–Wang, Tollefson, Floyd–Oertel, Oertel, Penner, Penner–Harer, Farb–Margalit, Roussarie, Haefliger, Thurston's memoir and Gabai's Murasugi-sum and alternating-link papers: not read (paywalled or no legal copy found); checked only where Agol or Yazdi restate them.

Automatic checks set aside as false positives: the signature listing reads the word "that" in the module docstring, after a line ending in "theorem", as a declaration; and it reports the binder `[Orientable (𝓡 3) M]` as dropped from four theorems, where it is present in each elaborated type, printed as `TauCeti.Orientable`.

## Source issues

- **Misprint** in Yazdi at Remark 6.9, p. 36: the source says Example 3.13 shows Corollary 6.8 fails beyond four sutures; it should be Example 3.14, the six-suture solid torus pairing to zero; affects nothing.
- **Misprint** in Yazdi at §7, opening of the proof of the main theorem, p. 37: the source cites "Lemma 1" for the dual norm of the class; it should be Lemma 5.1; affects nothing.
- **Error** in Yazdi at Theorem 1.2 (introduction): the source states the realization of dual-ball vertices for every compact irreducible manifold; it should assume nonzero second homology, since the three-sphere carries no taut foliation; affects a stated result.

## For the human reviewers

- none
