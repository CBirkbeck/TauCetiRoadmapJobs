# Review of GeometricTopologyPartII (pull request #3784 at fe9444b)

**Verdict:** needs changes

**Summary.** Needs changes: four findings. All five findings of the previous review are repaired. Two proof plans rest on theorems nobody owns: the cyclic surgery route of §9.1 (and through it Gordon–Luecke, §9.2) needs the atoroidal non-Seifert piece to be hyperbolic, which no layer or supplier provides and which the scope paragraph says is not used; and the topological lens space classification in dimensions at least five consumes Chapman's theorem, which the README itself says no roadmap owns. Two statements of Layer 11 are false as written: the fibred face theorem for torus bundles, and the gloss of the Euler class inequality without "connected". There are also three small corrections, one format note and two questions; the sources that could not be read are left to the human reviewers.

## R01 (P1) — The cyclic surgery route of §9.1 needs the atoroidal piece to be hyperbolic, and nothing in the roadmap or its suppliers provides that

An implementer of §9.1 reaches a compact irreducible atoroidal manifold with torus boundary that is not Seifert fibred and has no norm curve to work with; §9.2 uses §9.1 for the integrality of the slope, so both theorems GeometricTopology consumes (`cyclic_surgery_theorem`, `gordon_luecke_theorem`) are unsupported.

The route (line 1241) reduces to "the outermost piece, which is a cable space or a hyperbolic piece", and its first case assumes "`X(π₁ M̄)` has a norm curve". The only norm curve the roadmap produces is the canonical curve of a cusped *hyperbolic* manifold (§5.4, the bullet after the statement, from §4.6). That an atoroidal piece is hyperbolic is not a consequence of the JSJ theorem: the roadmap's own Check in §8.1 says "The theorem says atoroidal, not hyperbolic: the identification uses geometrization". The *Needs:* line of §9.1 lists §§5.3–5.4, Layer 8 and GeometricTopology 5.2, 5.4, 8.4: neither GeometricTopology 8.6 nor a hyperbolization target. The scope section (line 1690) says of hyperbolization that "nothing in this roadmap rests on them".

Smallest change: add to §9.1 the target it uses, with an owner: the interior of a compact orientable irreducible atoroidal `3`-manifold with nonempty torus boundary that is not Seifert fibred carries a complete hyperbolic metric of finite volume. One owner that exists is GeometricTopology 8.6: the pinned `TauCeti.GeometrizationConjecture`, applied to the double of `M̄` (whose JSJ family is the boundary torus, by §8.1), gives a geometric torus decomposition whose non-Seifert pieces are `TauCeti.IsFiniteVolumeHyperbolic`. Then list that section in the *Needs:* lines of §§9.1–9.2 and correct the scope sentence. If another route is intended (Thurston's hyperbolization of Haken manifolds), it needs an owner in the same way.

## R02 (P1) — The topological classification of lens spaces in dimensions at least five rests on Chapman's theorem, which no roadmap owns

`nonempty_lensSpace_homeomorph_iff` is stated in `Suggested.lean` for every `k`, but for `k ≥ 2` the finished roadmap cannot prove it: Layer 10 says the topological form "uses in addition Chapman's theorem, which this roadmap consumes as a published theorem", and the scope section says "which no roadmap yet owns". A search of every roadmap on main and at the open heads finds the topological invariance of Whitehead torsion only in this README. The repository's rule for roadmaps ("No gaps": what a roadmap needs and does not exist is a target, here or in a roadmap it cites) excludes a cited paper as a supplier.

Either make the theorem a target (here, as a layer of its own, or in a named roadmap that Layer 10 then cites), or keep the smooth form in every dimension, keep the topological form where the suppliers give it (dimension three, through GeometricTopology 11.2, as step 4 of the route already says), and name the higher-dimensional topological form in the module docstring as outside what the plan proves.

## R03 (P2) — The fibred face theorem of §11.1 is false for torus bundles

§11.1 (lines 1384–1387) states, for every compact oriented `M`, that the fibred classes "are the integral points in the open cones over a union of top-dimensional open faces of the unit ball". On `T³` every class is represented by tori, so `x = 0`, the unit ball is all of `H¹(T³; ℝ)` and has no faces; the union of cones is empty, while every primitive class (for instance that of a coordinate projection `T³ → S¹`) is fibred. The same happens for every torus bundle over the circle and for `T² × [0, 1]`.

Add the hypothesis that excludes this case, for instance that `M` fibres over the circle with fibre of negative Euler characteristic (then no fibre is a torus, annulus, disc or sphere, and the statement holds also when `x` is only a seminorm: for `Σ_g × S¹`, `g ≥ 2`, the unit ball is a slab, its two faces are fibred and the cones over them are the classes nonzero on the circle factor). The `T³` instance would serve as a negative-control Check. I could not read Thurston's memoir to see how its Theorem 5 words the hypothesis.

## R04 (P2) — The gloss of `TauCeti.EulerClassBounded` in §11.3 omits "connected", and is false without it

§11.3 (line 1425) says the predicate means "`|⟨e, [S]⟩| ≤ −χ(S)` for every embedded closed oriented surface `S` with `χ(S) ≤ 0`". The pinned definition (`TauCeti/Geometry/Manifold/Foliation/EulerClass.lean`) quantifies over `[ConnectedSpace S]`, and GeometricTopology 10.3 says "closed connected oriented". Without connectedness the inequality fails on irreducible manifolds: in the mapping torus of a pseudo-Anosov map of `Σ₂`, foliated by the fibres, take `S` the union of a fibre and a small sphere bounding a ball; `χ(S) = −2 + 2 = 0` and `|⟨e, [S]⟩| = 2 > 0`. Insert "connected".

## C01 — §5.1's comparison with the building of ReductiveGroupsPartII RG2.2.4 has no right-hand side for the fields Layer 5 uses

§5.1 asks to prove that "completion identifies `T_v` with ReductiveGroupsPartII RG2.2.4's building of `GL₂` over the completion" for every discretely valued field. RG2.2.4 builds the lattice-chain model for "a nonarchimedean local field" (finite residue field). The fields of §5.2 are function fields `ℂ(D)`, whose completions `ℂ((t))` have residue field `ℂ`. Restrict the comparison to fields whose completion is a local field; the tree itself is built directly and is unaffected.

## C02 — In §5.1 the vertex stabilizers are the `GL(2, F)`-conjugates of `SL(2, 𝒪_v)`

"the stabilizers of vertices are the conjugates of `SL(2, 𝒪_v)`" (line 904) reads as conjugates in the acting group `SL(2, F)`, which has two orbits of vertices: the stabilizer of `[𝒪 ⊕ ϖ𝒪]` (the vertex of the section's second Check) is `diag(1, ϖ) SL(2, 𝒪_v) diag(1, ϖ)⁻¹` and is not an `SL(2, F)`-conjugate of `SL(2, 𝒪_v)`. Say "conjugates in `GL(2, F)`".

## C03 — Several route inputs are still cited to a book or memoir without a locator

Mumford (§3.2, the open mapping theorem); Kapovich, Porti and Hodgson–Kerckhoff 1998 (§3.3); Benedetti–Petronio (§4.2); Serre (§5.1); Browder, Hirzebruch–Neumann–Koh and Gompf–Stipsicz (§12.1); Steenrod (§12.1); Washington (Layer 10, step 5). Add the theorem, section or page. The locator for Canary–Epstein–Green asked for last time is now in place.

## N01 — `torusLinear` could be Tau Ceti's `Matrix.smulVecHom`

The consumer of §8.3 (FourDimensionalTorusSurgery §0.1) defines the linear map of the same carrier through the pinned `Matrix.smulVecHom`; `torusLinear` writes the sums by hand. Using the library map would let the two statements be matched without a lemma.

## Questions for the author

- §5.3 states that the dual surface can be chosen `∂`-incompressible for every compact orientable irreducible `M̄`, with no condition on the boundary. With torus boundary this follows from incompressibility (Hatcher, Lemma 1.11, which I read). Is the statement meant only for torus boundary, as elsewhere in Layer 5? Culler–Shalen's Proposition 2.3.1 could not be read.
- §7.5 excludes `n = 1` ("`n ≠ 0, 1, 2`"), but §7.4 gives irreducibility of `X(4, 2)` (`k ≠ l`), and `J(4, 2)` is the hyperbolic knot `5₂`. Is there a reason for the exclusion?

## Verified sound

Previous review, finding by finding. R01 (four supplier citations) repaired: §1.3 now cites "SmoothBundlesConnections B1.4 for the quotient, B5.2 for flat bundles and their holonomy" and states the stability of transversality with Mathlib `ContinuousLinearEquiv.isOpen`; §1.2 cites "CharacteristicClasses C3.2 … and C3.5 …; TangentialBordism §8.4"; §3.2 cites "SchemeAndStackFoundations §0.7"; §4.5 states the Schläfli formula as a target with locators. Each cited section was opened on main and states what is cited. R02 repaired ("acting transitively, faithfully and analytically"). R03 repaired ("the universal cover of `ℍ³ ∖ {axis}` by the `ℤ²` generated by lifts"). R04 repaired ("the dual norm on `H²(M, ∂M; ℝ) ≅ H₁(M; ℝ)`"). R05 repaired ("for connected `Γ` … and in general is the disjoint union"). C01, C02, C03, C05, C06, C07, N01, N02, N03 repaired; C04 partly (C03 above). The question on §5.3 stands.

| Statement | Instances tried | Values computed (source side / roadmap side) | Result | Change |
|---|---|---|---|---|
| 1.1 development (`exists_developingMap`, `exists_smul_of_isDevelopingMap`) | `SL₂(ℂ)` on `ℍ³`; trivial action; faithful analytic action | `−1` fixes all, violates `hG`; analytic map equal to identity on open set is identity on connected `X` | holds | none |
| 1.2 lifting | `ℤ/2 × ℤ/2`; knot exterior | lifts anticommute; `H²(π; ℤ/2) ↪ H²(N; ℤ/2)` (cells of dimension ≥ 3 added); `H²(X_K; ℤ/2) = 0` | holds | none |
| 1.3 Ehresmann–Thurston | Thurston Prop. 5.1; transversality | source: structures near `M₀` determined by holonomy near `H₀` / README items 1–2; invertibles open | holds | none |
| 1.4 cusp shape | change of basis; figure-eight | `τ′ = (r + sτ)/(p + qτ)`; `(−2√−3)² = −12` | holds | none |
| 1.5 completeness at parabolic holonomy | Thurston Lemma 5.8.1 | source: if `H(α)` stays parabolic so does `H(β)`, structure standard / README same | holds | none |
| 2.1 points of `X_k(Γ)` (`exists_semisimple_of_traceFunction`, `exists_conj_of_trace_eq`) | char 2, `Γ = ℤ`, `t = 0`; `Q₈` | `a + a⁻¹ = 0 ⇒ a = 1`, unique; middle identity derived from other two | true | none |
| 2.2 irreducible and reducible characters | trefoil; MPvL §2.1.1 | `m² = e^{±iπ/3}`, `y = 1 = r − 1` at `r = 2`; source cites C–S 1.5.2 for conjugacy | holds | none |
| 2.4 peripheral restriction | `ℤ²`; cyclic filling | `X(ℤ²) = 𝔾_m²/inversion`; cyclic `π₁` has only reducible characters | holds | source not readable |
| 3.2 canonical component | Thurston 5.6; MPvL §2.1.1; fibre formula | fibre isolated: `0 ≥ dim Z − k` per component, §3.1 gives `≥ k`; source: unique component of dimension 1 for knots | holds | none |
| 3.3 rigidity | rank-two parabolic `ℤ²` | `h⁰ = 1`, `B¹ = 2`, `H¹ = 2`, `Z¹ = 4` | holds | C03 |
| 3.4 `PSL₂` canonical component | MPvL §2.1.2; B–Z §3 | quotient by `μ₂`, map `X₀ → Y₀` of degree ≤ 2 / README "one or two" | holds | none |
| 4.3 Neumann–Zagier | commuting triangular matrices; figure-eight | `y(m − m⁻¹) = x(ℓ − ℓ⁻¹)`; `Q(0,1) = 12/(2√3) = 2√3` | holds | none |
| 4.4 (`hyperbolic_dehn_surgery`) | Thurston 5.8.2; B–P II Thm 1.1 | neighbourhood of `(∞,…,∞)` omits a compact set per factor, finitely many primitive vectors | true | none |
| 4.5 volumes, Schläfli (`hyperbolic_dehn_surgery_volume`) | H–K (23); B–P II §1; leading term | `dV/dα = −ℓ/2`; cone angle `2π|r/p| = 2π/t`; `|Re| = α|Im τ|/|p+qτ|² = α/Q`; `−½·(2π)²/2Q = −π²/Q` | holds | none |
| 5.1 tree | `diag(ϖ, ϖ⁻¹)`; `[[1, ϖ⁻¹],[0,1]]`; `ℂ((t))` | translation length 2; fixes `[𝒪 ⊕ ϖ𝒪]` not `[𝒪²]`; two `SL₂(F)`-orbits of vertices; RG2.2.4 needs finite residue field | statement loose in two places | C01, C02 |
| 5.2 ideal points | pole of some `I_γ` | fixed vertex iff all traces integral, so a pole gives no fixed vertex | holds | source not readable |
| 5.4 Culler–Shalen seminorm | B–Z Prop. 5.2, Thm 6.2(1), Remark 6.3(i); figure-eight | polygon balanced, vertices on kernels of `φ_x`; `‖(p,q)‖ ∝ |p−4q| + |p+4q|`, vertices `±(4,1)`, `±(−4,1)`, min at `μ` | holds | none |
| 6 A-polynomial | figure-eight | CCGLS polynomial `/ LM⁴ = −(README value)` | holds | none |
| 7.1 Riley normal form | dictionary `u = r − 2`; MPvL §2.2.2 | `y − 1 − u ↦ y − r + 1`; `u² + (3−y)u + 3 − y ↦ (1−r)y + r² − r + 1` | holds | none |
| 7.2 character curves | `J(4, ±2)`, `J(4, 4)` | `q = −((r−r²)y + r³ − r² − 1)`; `s − q = (r+r²−r³)y + r⁴−r³−r²+1`; `sq − 1 = −(1 − r²w)(1 + r(r−1)(r−2)w)`, `w = r − y` | holds | none |
| 7.5 peripheral traces | figure-eight | `h → τ² = −12`; `X(4, 2)` irreducible by 7.4 | holds | question |
| 8.1, 8.2 JSJ | Hatcher Thm 1.9, Lemmas 1.10–1.11, 1.16–1.18, Props 1.12–1.14, Cor. 1.15 | source: compact irreducible orientable, minimal family unique up to isotopy / README same | holds | none |
| 8.3 Waldhausen, `T³` (`exists_diffeotopy_of_homotopic`, `existsUnique_diffeotopic_torusLinear`) | `diag(−1,1,1)`; `A ≠ A′` | orientation reversing; different on `H₁` | true | N01; source not readable |
| 9.1 cyclic surgery | `T(2,3)`; atoroidal non-Seifert piece | `Δ(5,7) = 2`; norm curve only from hyperbolic `M` (§§4.6, 5.4); §8.1 Check: atoroidal ≠ hyperbolic | route input unowned | R01 |
| 9.2 Gordon–Luecke | unknot; route | `1/n` fillings `S³`; integrality from §9.1 | depends on R01 | R01; source not readable |
| 10 lens spaces (`nonempty_lensSpace_diffeomorph_iff`, `…_homeomorph_iff`) | `m = 7`; `m = 5`, `n = 3`; `k = 0`; Franz relation | `2 ≡ 3²`; cubes mod 5 are `1,3,2,4`; norm at prime `d | m` gives `p^{Σa_r} = 1`; circle: choose `a` | statements true; Chapman unowned | R02 |
| 11.1 Thurston norm, fibred faces | trefoil; `T² × I`; `T³`; `Σ_g × S¹` | `x = 1`; `x = 0`; `T³`: ball has no faces, all primitive classes fibred; slab with two fibred faces | fibred face statement fails for `T³` | R03 |
| 11.3 Euler class inequality | `T³ → T² → S²`; fibre ⊔ sphere | `2 > 0`; `χ = 0`, `|⟨e,[S]⟩| = 2`; pinned predicate has `ConnectedSpace S` | gloss false without "connected" | R04 |
| 12.1 plumbing | `n = 1` annuli; `D(TS²)`; `E₈`; triangle | `[[0,1],[−1,0]]`; `e = 2`, `|H₁(ℝP³)| = 2`; `e8Plumbing` weight `−2` = −Cartan; `0` and `−4` | holds | C03 |
| 12.3 knot traces | unknot, trefoil | `S² × D² ⊂ S⁴`; `g₄ = 1` | holds | none |

- Downstream use: hyperbolic Dehn surgery with volumes (consumer GeometricTopology 7.3), 6 clauses: `M` → `TauCeti.IsFiniteVolumeHyperbolic`; compact core → GeometricTopology 7.3; slopes → `TauCeti.Slope`; filling → `TauCeti.DehnFilling` (one knot; `k` cusps not statable, said in the docstring); volume → `TauCeti.hypVolumeOfMetric`, `cuspedVolume`; finiteness → `Set.Finite`.
- Downstream use: `π₀ Diff(T³) ≅ GL₃(ℤ)` (consumer FourDimensionalTorusSurgery §0.1), 5 clauses: `T³` → `Torus3` (the consumer's carrier is the same type); diffeomorphism → Mathlib `Diffeomorph`; isotopy → `TauCeti.Diffeotopy`; `GL₃(ℤ)` → Mathlib `GL`; linear map → `torusLinear`.
- Downstream use: cyclic surgery (consumer GeometricTopology 5.4), 6 clauses: irreducible → `TauCeti.IsSphereBoundsBall`; not Seifert → `TauCeti.IsSeifertFibered`; cyclic `π₁` → Mathlib `IsCyclic`; distance → GeometricTopology 5.1; norm curve for hyperbolic `M̄` → §§4.6, 5.4; hyperbolicity of the atoroidal piece → no provider (R01).
- Source locators checked against the text: 27 (Thurston Prop. 5.1, Thm 5.6, Lemmas 5.6.1, 5.6.2, 5.8.1, Thm 5.8.2; Hatcher Thm 1.9, Lemmas 1.10, 1.11, 1.16–1.18, Props 1.12–1.14, Cor. 1.15; Boileau–Porti II §1, Thm 1.1; MPvL §§2.1.1, 2.1.2, 2.2.2, Thms 1.1, 1.2, Cor. 1.5; Boyer–Zhang §3, Props 4.7, 5.2, Thm 6.2, Remark 6.3; Hodgson–Kerckhoff (23)).
- Library declarations opened at the pin: `TauCeti.EulerClassBounded` (`TauCeti/Geometry/Manifold/Foliation/EulerClass.lean`), `TauCeti.e8Plumbing` (`TauCeti/LowDimTopology/Plumbing/E8.lean`), `TauCeti.GeometrizationConjecture` and `TauCeti.IsGeometricTorusDecomposition` (`TauCeti/LowDimTopology/Geometrization.lean`), `Matrix.smulVecHom` (`TauCeti/Topology/Algebra/Module/Matrix.lean`), Mathlib `ContinuousLinearEquiv.isOpen` (`Mathlib/Analysis/Normed/Operator/BoundedLinearMaps.lean`).
- Cross-roadmap citations resolved: SmoothBundlesConnections B1.4, B2.1, B2.2, B5.2; CharacteristicClasses C1, C2, C3.2, C3.5; TangentialBordism §8.4; SchemeAndStackFoundations §0.7; ReductiveGroupsPartII RG2.2.4; RiemannianGeometry R4; MorseNovikov §4.1; FreeGroupsAndLimitGroups 4.6–4.9; IntegralHeckeAndGaloisDeterminants (both names exist there); GeometricTopology 5.4, 8.5.2, 8.6, 10.3; and, at their open heads, GraphManifolds, FourDimensionalTorusSurgery, SchurWeyl Layer 10 and SurfaceGroupCharacterVarieties Layer 0 (the two revisions are named in the description).
- Elaboration: `lake env lean` of `TauCetiRoadmap/GeometricTopologyPartII/Suggested.lean` gives ten `sorry` warnings and nothing else. On a copy, none of the ten theorems closes by `rfl`, `trivial`, `simp`, `infer_instance` or `decide`; `#check` of three signatures agrees with the README statements, no binder lost.
- Dependency check: `depcheck: 50 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Nothing in the pull request lies outside the roadmap folder. The title and description agree with the head.

Overlap check: read TanglesLongKnotsAndSatellites, GeometricTopology (main and its open revision), FourManifolds, CombinatorialHeegaardFloer, GraphManifolds, FourDimensionalTorusSurgery. Riley normal form, Riley polynomial and the groups of `J(k, l)`: TanglesLongKnotsAndSatellites, cited here. Statements of the Dehn surgery, cyclic surgery, Gordon–Luecke, JSJ, lens space and Thurston norm theorems: GeometricTopology; proofs here. Plumbing graphs and `M(Γ)`: GraphManifolds; four-dimensional plumbings and `∂P(Γ) = M(Γ)`: here, as GraphManifolds says. The `E₈` plumbing in dimension four: FourManifolds §1.6. Linear maps of `T³` and their API: FourDimensionalTorusSurgery §0.1; here only the definition needed to state §8.3. Lattice homology: CombinatorialHeegaardFloer.

Source independence: 16 passages compared with 6 sources (Thurston's notes, Hatcher, Boileau–Porti, Macasieb–Petersen–van Luijk, Boyer–Zhang, Hodgson–Kerckhoff), nothing shared beyond forced formulas and hypothesis lists; largest share Thurston's notes, about 24 of about 170 named citations; contents compared with Thurston's chapter 5 (§§5.1–5.9): independent (the README takes rigidity from GeometricTopology, omits the Teichmüller sections, and orders 3.1, 4.1–4.4 as their *Needs:* lines force). Goldman's book and the texts listed under Not verifiable could not be compared.

Research link: Layers 3–7 and 9 prove the deformation and character-variety theory of Thurston 1979, Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Cooper–Culler–Gillet–Long–Shalen 1994, Boyer–Zhang 1998 and Macasieb–Petersen–van Luijk 2011; §12.3 proves Piccirillo 2020. Basis: the README, and Thurston's notes, Boyer–Zhang and MPvL, which I read.

## Not verifiable

- Goldman, *Geometric Structures on Manifolds* (§§1.1, 1.3) and Canary–Epstein–Green, Lemma 1.7.2 (§1.3): no copy at a place the sources service accepts; §1.3 was compared with Thurston's Proposition 5.1 instead.
- Culler–Shalen 1983 (§§2.2, 3.2, 5.1–5.3), Culler–Gordon–Luecke–Shalen 1987 (§§4.6, 5.4, 9.1) and Waldhausen 1968 (§8.3): JSTOR only; checked only as Boyer–Zhang and MPvL restate them.
- Cooper–Culler–Gillet–Long–Shalen 1994 (§2.4, Layer 6), Culler 1986 (§1.2), Neumann–Zagier 1985, Cooper–Hodgson–Kerckhoff (Theorem 3.20, checked only through Hodgson–Kerckhoff's citation of it): paywalled.
- Gordon–Luecke 1989 (§9.2), Milnor 1966 (Layer 10): the publisher's site refused the request.
- Thurston's norm memoir (§11.1, Theorems 1, 2 and 5) and Hoste–Shanahan (§7.5): not found at a legal place.

## Source issues

- **Misprint** in Thurston1979 (*The Geometry and Topology of Three-Manifolds*) at Lemma 5.8.1, end of proof, printed p. 103: the source says the complex number of an isometry of trace λ + λ⁻¹ is log λ; it should be 2 log λ, the logarithm of the eigenvalue ratio; affects nothing.

## For the human reviewers

- Not tested: Goldman's book, Culler–Shalen 1983, CGLS 1987, Gordon–Luecke 1989, Milnor 1966 and Thurston's norm memoir could not be read from a legal place; their locators and wording were not compared. Thurston's notes, the largest share, were read.
- Scope: Layer 10 consumes Chapman's topological invariance of Whitehead torsion as a published theorem with no owner (README, Scope and ownership); raised as R02. Whether the project wants that theorem owned here or elsewhere is yours to decide.
