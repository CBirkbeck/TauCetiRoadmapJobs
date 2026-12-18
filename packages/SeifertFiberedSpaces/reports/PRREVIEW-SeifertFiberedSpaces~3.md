# Review of SeifertFiberedSpaces (pull request #7165 at b98f5c0)
**Verdict:** needs changes

**Summary.** Changes are needed: four findings, all P2. §4.1 states a uniqueness of transverse Euclidean structures that fails for four of the seven closed Euclidean bases; the induction step of §2.4's bounded route and the pants decomposition of §1.6's route each fail on a named instance; and §5.1 says the fibre sign is undefined in a case where it is defined. All ten remarks of the previous review are repaired. There are one small correction and two format notes, and three points are left to the human reviewers.

## R01 (P2) — §4.1's uniqueness "up to isotopy and scaling" fails for `T²`, `K`, `S²(2, 2, 2, 2)` and `P²(2, 2)`

§4.1 (lines 670–671) asks an implementer to prove that the transverse structure "is unique up to isotopy and scaling when `χ° ≥ 0` and `Q` is closed". For `χ° = 0` this is false outside the three triangle orbifolds. A transverse structure is a presentation `Q ≅ E²/Γ`, and for `Q = T²` the lattices `ℤ ⊕ iℤ` and `ℤ ⊕ e^{2πi/3}ℤ` give two of them: no similarity of `E²` carries the basis `(1, i)` to a multiple of `(1, e^{2πi/3})`, so no homeomorphism isotopic to the identity carries one structure to a scalar multiple of the other. The same lattices give two structures on `S²(2, 2, 2, 2) = E²/p2`, since `p2` exists for every lattice. For `K = E²/pg` and `P²(2, 2) = E²/pgg` the lattice must be rectangular, and the ratio of its sides is a free parameter.

Smallest repair: "unique up to isotopy and scaling when `χ° > 0`, or when `Q` is `S²(3, 3, 3)`, `S²(2, 4, 4)` or `S²(2, 3, 6)`; for `T²` and `S²(2, 2, 2, 2)` the Euclidean structures up to isotopy and scaling form a copy of `ℍ²`, and for `K` and `P²(2, 2)` a half-line."

## R02 (P2) — §2.4's bounded route: the reason that excludes horizontal annuli does not survive the cut, and a later annulus need not be essential in the cut manifold

The isotopy statement of §2.4 for `∂M ≠ ∅` has no other support than this route, and §§5.2 and 5.3 consume it. The first step is right: `f(A₁)` is vertical because `χ°(Q_N) ≠ 0`. The route then says (line 457) "Cut along `A₁` and `f(A₁)` and repeat with `A₂` in the cut manifolds". Take `M = N = F × S¹` with `F` a pair of pants and `α₁` an arc joining two boundary circles. The cut manifold has base an annulus, it is `T² × I`, and it does contain horizontal annuli, so the stated reason gives nothing at the second step. The condition on the arcs (lines 449–450) also allows three arcs in the pair of pants, joining the boundary circles in pairs: after cutting along the first two the base is a disc, the third annulus is boundary parallel in a solid torus, and GeometricTopology §8.4's essential-surface bullet does not apply to it.

Smallest repair, either of two. (a) Apply the vertical-or-horizontal theorem once, to the essential surface `f(A₁ ∪ … ∪ A_s)` in `N`: Hatcher's Proposition 1.12 is stated for every essential surface and his proof of Proposition 2.4 uses it for a whole system at once (Hat line 1313), while GeometricTopology §8.4's bullet is stated for a connected surface, so say that the disconnected form is derived here. (b) Keep the induction, but first make `f` fibre-preserving on `∂M` (the first step, applied to an essential vertical annulus through each boundary component; the fibre slope of a boundary component is an isotopy invariant), choose each arc essential in the base cut along the earlier ones, and exclude a horizontal `f(A_{i+1})` because its boundary is vertical. The clause "which the excluded bases are exactly the bases with `χ° = 0` and nonempty boundary rule out" (lines 455–456) should be reworded in either case.

## R03 (P2) — §1.6's route cannot cut `D²(2, 2, 2)` or `P²(2, 2, 2)` into generalized pairs of pants with `χ° < 0`

The route for the hyperbolic case with boundary or nonorientable underlying surface (lines 278–289) cuts `Q₀` into spheres with three holes and gives each piece with `χ° < 0` a hyperbolic structure with geodesic boundary. For `Q₀ = D²(2, 2, 2)`, a sphere with four holes, the only decompositions use one curve separating the holes two and two, and the side without the boundary circle is `D²(2, 2)` with `χ° = 1 − 1/2 − 1/2 = 0`; the other side has `χ° = −1/2`. By the Gauss–Bonnet formula of the same section `D²(2, 2)` has no hyperbolic structure with geodesic boundary. So the route produces no structure on `D²(2, 2, 2)` (`χ° = −1/2`), on `P²(2, 2, 2)` (the same `Q₀` with its boundary capped), or on any disc or projective plane with at least three cone points all of order `2`. Every other case does decompose (`D²(2, 2, 3)` as `{∂, 2} ∪ {2, 3}`).

Smallest repair: allow a second way to close a boundary geodesic, parallel to the cross-cap already in the route: identify the geodesic with itself by the reflection fixing two antipodal points, which become cone points of angle `π`, that is of order `2`. Then a curve around two cone points of order `2` is never needed.

## R04 (P2) — §5.1 says the sign is not defined for every nonorientable `M` with fibres not coherently orientable; for bases with `χ° < 0` it is defined

§5.1 (lines 721–722): "For nonorientable `M` whose fibres are not coherently orientable it is not defined on the kernel (Checks)." The Check shows this for `K × S¹` over `T²` only, and the general sentence is false. Pull that bundle back to `Σ₂` by a map `Σ₂ → T²` of degree one: `M` is nonorientable, its fibres are not coherently orientable, and its universal cover is `ℝ × ℍ²` fibred by lines. Let `Φ_s` be fibre-preserving homeomorphisms from the identity to a `Φ_1` covering the identity of `Σ₂`. The lift `Φ̃_1` that starts at the identity commutes with the deck group; it covers a lift of the identity of `Σ₂` commuting with `π₁(Σ₂)`, which is the identity of `ℍ²` because the centre of `π₁(Σ₂)` is trivial. So `Φ̃_1` maps each line to itself and commutes there with the fibre translation `t`. An orientation-reversing homeomorphism of a line has exactly one fixed point `x`, and `t x ≠ x` would be a second. Hence `Φ_1` has degree `+1` on the fibres, and the sign is well defined on the kernel.

Smallest repair: "it need not be defined on the kernel (Checks)"; or, to keep a statement, "it is defined when `χ°(Q) < 0`, and can fail to be when `χ°(Q) = 0` (Checks)".

## C01 — §5.2 uses §2.4's homotopy theorem for manifolds that §2.4's statement excludes

§2.4 states Theorem 3.9 for `M` "not covered by `S³`, `S² × ℝ` or `T³`" (lines 440–441), and §5.2's closed route (lines 757–761) applies it to the torus bundles of orders `3`, `4` and `6`, which are covered by `T³`. The route of §2.4 does cover them (its closed case lists the three triangle bases), so only the statement lags: add "or `M` is closed with base `S²(3, 3, 3)`, `S²(2, 4, 4)` or `S²(2, 3, 6)`" to §2.4's statement of the homotopy theorem.

## N01 — [Hat] names no version, and Hatcher's current file numbers the same results differently

The locators (Proposition 1.14, Lemmas 1.16–1.18, p. 39) are those of the version with Proposition 1.14 on essential vertical and horizontal surfaces; in the other version on the author's page these are Proposition 1.13 and Lemmas 1.14–1.16. Say in References which version is cited.

## N02 — The scope cites "Hempel, Theorem 10.5" (line 1212) with no entry in References.

## Questions for the author

- In §2.4's Assembly (lines 513–514), when `g_*⁻¹ ∘ φ` is the identity on `π₁ᵒʳᵇ(Q_M)` and inverts `t`, as the fibre reflection of `S¹ × Σ₂` in §5.1's Check does, which homeomorphism is composed with `g`? One "reversing base and fibre" does not induce an inner automorphism of `π₁ᵒʳᵇ(Q_M)`. I did not work out whether the classification bullet of GeometricTopology §8.4 gives a fibre-reversing homeomorphism covering the identity whenever the invariants allow `t ↦ t⁻¹`, so this is a question.
- Scott's 1978 paper has a published correction (J. London Math. Soc. (2) 32 (1985), 217–220). Does the "§3" locator of §7.3 rely on the corrected part? Both texts are behind the publisher's paywall.

## Verified sound

Previous review (at d7b7c65), remark by remark:

| item | passage at this head | status |
|---|---|---|
| R01 compact cover | `(hZ : TauCeti.IsCompactConnectedSurface Z)` in `not_isOrbifoldCover_of_sphere` | repaired |
| R02 Haken predicate | Conventions: "every irreducible `M` with `∂M ≠ ∅`, the solid torus included, is sufficiently large"; §3.2 "contains an essential surface other than a disc"; docstring rewritten | repaired |
| R03 sign of §5.1 | "It is defined on the kernel … when the fibres are coherently orientable … or when `M` is orientable"; Check on `K × S¹` | repaired; new overclaim R04 |
| R04 torus, dihedral quotient | "`αβ` … is `±I` or has order `4`; order `4` forces `p = 0` … So `β = ±α`" | repaired; recomputed below |
| R05 cohomological dimension | *Needs:* "FinitenessAndDualityOfGroups §§2.3, 2.7, 5.2, 6.2 and 6.6"; collapse "derived here" | repaired |
| C01 `I`-bundles | "the orientable `I`-bundles over the annulus, the Möbius band, the torus and the Klein bottle" | repaired |
| C02 Klein bottle boundary | "the boundary tori and Klein bottles"; "annuli, tori or Klein bottles" | repaired |
| C03 consumers | five open roadmaps named with sections; description names them | repaired |
| N01, N02 | "order `q/ℓ ≥ q/d > 1`"; "is the once-holed torus" | repaired |

| statement | instances tried | values computed (README / computed) | result | change |
|---|---|---|---|---|
| 1.1 signatures, `χ°` | `S²(2,3,7)`, `S²(2,3,6)`, `S²(2,3,5)`, `D²(2,2)` | −1/42, 0, 1/30, 0 / same | holds | none |
| 1.2 multiplicativity; `eulerChar_eq_mul_of_isOrbifoldCover` | `zⁿ` onto `S²(n,n)`; `z²` onto `S²(2)`; Klein quartic | `2 = n·(2/n)`; `2 ≠ 2·(3/2)` rejected; `−4 = 168·(−1/42)` | holds | none |
| 1.3 additivity, presentations | arc in `D²(2,2)`; `b ≥ 1` | `0 = 1/2 + 1/2 − 1`; rank `2g + b − 1`; CFW (4.3.1) at line 1226 | holds | none |
| 1.5 bad list; `not_isOrbifoldCover_of_sphere` | teardrop, spindle, compact connected `Z`; `B = ∅` | off the cone points a connected finite cover of `ℂ` or `ℂ^×`: degree 1, or local degrees `d = p = q`; `B = ∅` forces `e = 1 ≠ p` | holds with `hZ` | none |
| 1.5 lists | all signatures with `χ° ≥ 0` | 8 closed with `χ° > 0`; 7 closed and 3 bounded with `χ° = 0` | holds | none |
| 1.6 geometric structures | `S²(2,3,7)`; `D²(2,2,2)`; `D²(2,2,3)` | area `π/21`; pieces `−1/2` and `0`; pieces `−1/2`, `−1/6` | statement holds; route fails on `D²(2,2,2)` | R03 |
| 1.7; `exists_isOrbifoldCover_of_not_bad` | `D²(2,3)`; `D²(p)`; `S²(n,n)` | index 6, `χ = −1`, one boundary circle; `z ↦ z^p`; `z ↦ zⁿ` | holds | none |
| 1.8 groupoids | `E²/p2` | isotropy `ℤ/2` at four points, trivial elsewhere | holds | none |
| 2.1 base orbifold | `(t²z, t³w)` on `S³`; trefoil | stabilizers `ℤ/2`, `ℤ/3`, base `S²(2,3)`; `1 − 1/2 − 2/3 = −1/6` | holds | none |
| 2.2; `fiber_orderOf_eq_zero_and_normal` | `χ° = 0`, `e ≠ 0`; `p2`, `pgg` | `w g w⁻¹ = g t^{±e det}` forces `t^c ∈ ⟨g⟩`, `c ≠ 0`; normal translation subgroups exist | holds | none |
| 2.3 covers | `S³ → L(n,1)` | `e(S³) = (1/n) e(L(n,1))` | holds | none |
| 2.4 bounded route | pants `× S¹`, one arc; three arcs | cut base an annulus, `χ° = 0`, horizontal annuli exist; third annulus boundary parallel | first step holds, induction not | R02, C01 |
| 2.4 Euclidean Dehn–Nielsen–Baer | wallpaper groups | linear parts agree, cocycle of finite group in `ℝ²` is a coboundary | holds | none |
| 3.1 Lemma 4.12 | `V(p,q)`; `M₅` | `1 = q·(1/q)`; `χ = n·0`; Hatcher's formula on printed p. 39 | holds | none |
| 3.2 sufficiently large | solid torus; `Σ(2,3,7)`; `P²(a,b)` | half-ball disc satisfies the pinned predicate; base `S²` with 3 cone points, `e ≠ 0`: not; torus over the splitting curve essential | holds | none |
| 3.3 `I`-bundles | `P² ×~ I`; `Mb ×~ I` | `∂ₕ = S²`; solid torus over `D²(2)` | holds | none |
| 4.1 transverse structures | `T²` with square and hexagonal lattice; `p2`; `pg`, `pgg` | 2, 2, 1, 1 real parameters up to scaling / README: unique | uniqueness fails for four bases | R01 |
| 4.2 homology spheres | `Σ(2,3,5)`, `Σ(2,3,7)` | `(1/30)·30 = 1`, `(1/42)·42 = 1`; `χ° > 0` only for `(2,3,5)` | holds | none |
| 5.1 sign | `K × S¹` over `T²`; its pullback to `Σ₂` | `Φ_1 = (t, −θ, b)` isotopic to the identity; over `Σ₂` degree forced `+1` | defined when `χ° < 0` | R04 |
| 5.2 big centre | Hantzsche–Wendt; orders 3, 4, 6 | `σασ⁻¹ = γ`, `σβσ⁻¹ = α`, `α² ↦ γ²`; centre `⟨sⁿ⟩` is the fibre | holds; CFW 4.17 at line 1061 | C01 |
| 5.3 boundary action | pants `× S¹`; ADT coordinates; nonorientable base | `Σn = 0`, lattice `ℤ²`; outward normals `∓∂_s` give `τ_j τ_k⁻¹`; `2Σn = 0` | holds | none |
| 6.1 torus, quotient `ℤ/2 ∗ ℤ/2` | actions `−I`, swap, `diag(1,−1)`; `β = [[p,q],[r,−p]]` | `H² = 0, 0, ℤ/2`; trace `2p ∈ {±2, 0}`; `p = 0` gives the swap, index 2 | holds | none |
| 6.1 reduction; `isSeifertFibered_of_normal_zpowers_of_isHaken` | `⟨z⟩ × L`; double `DM`; ball, solid torus | `cd = 3 > 2`; stable letters centralize `zᵏ`; no `g` of order 0, Seifert | holds | none |
| 6.2; `isSeifertFibered_of_normal_zpowers` | `∂M ≠ ∅`; Weeks manifold; lens spaces | half of `H₁(∂M; ℚ)` survives; no normal `ℤ`; no `g` of order 0 | holds under `hgeom` | none |
| 7.1 circle bundles | Heisenberg | `e(M̃) = (d_b/d_f)·1 ≠ 0` | holds | none |
| 7.2; `exists_finite_cover_surjective_int` | `Σ(2,3,7)`; `S² × S¹`; `ℝP³ # ℝP³` | `b₁ ≥ 6`; `b₁ = 1`; cover `S² × S¹`; Agol 9.1 at line 27 | holds | none |
| 7.3; `isLERF_fundamentalGroup` | `H ∩ K = 1`; class in `H²(π₁(F); ℤ/k)` | retraction `G' → Λ → H̄ ≅ H`; pullback multiplies by the degree | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GeometricTopology §1.7 | yes, main | yes | heading read |
| 1.2 | FuchsianOrbifolds §5.6 | yes, main | yes | Fuchsian Riemann–Hurwitz, heading read |
| 1.3 | GraphsOfSpaces §6.2 | yes, main | yes | heading read |
| 1.4 | AlgebraicTopology §5.8 | yes, main | yes | heading read |
| 1.6 | FuchsianOrbifolds §§2.1, 2.3, 2.6, 4.5 | yes, main | yes | headings read |
| 1.7 | ResidualFinitenessAndSubgroupSeparability §3.3 | yes, open head | yes | consequences of Selberg's lemma |
| 1.7 | FreeGroupsAndLimitGroups §§4.7, 4.9 | yes, main | yes | headings read |
| 1.8 | Orbifolds §§1.1–1.2 | yes, main | yes | headings read |
| 2.1 | GeometricTopology §8.4; GraphManifolds §§2.1–2.2 | yes, main | yes | base bullet read |
| 2.2 | GeometricTopology §§8.1, 8.4; GraphManifolds §2.7 | yes, main | yes | |
| 2.3, 7.1 | GraphManifolds §2.7 | yes, main | yes | |
| 2.4 | GeometricTopology §§1.7.2, 8.1, 8.4 | yes, main | partly | essential-surface bullet is for a connected surface (R02) |
| 2.4 | GraphManifolds §2.7; TeichmullerGeometry §5.2 | yes, main | yes | §5.2 read: cocompact surface groups, anticonformal naturality |
| 3.1 | GraphManifolds §§2.3, 2.8; GeometricTopology §8.4 | yes, main | yes | §2.8 read |
| 3.2 | GeometricTopology §§8.3, 8.4 | yes, main | yes | §8.3 read |
| 3.3, 3.4 | GeometricTopology §§1.7, 1.7.2, 8.1, 8.4; GraphManifolds §§1.1, 1.3 | yes, main | yes | |
| 4.2 | GraphManifolds §§2.6–2.7; GeometricTopology §8.6 | yes, main | yes | |
| 5.1 | GraphManifolds §§2.1, 2.4; GeometricTopology §1.7.2 | yes, main | yes | |
| 5.2 | GeometricTopologyPartII §8.3 | yes, open head | yes | heading read |
| 5.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §4.4 | yes, main | yes | classification of torus bundles |
| 5.3 | GeometricTopology §8.4; GraphManifolds §§1.1, 2.4, 2.6 | yes, main | yes | |
| 5.4 | GraphManifolds §§1.3, 2.4–2.5; GeometricTopology §§1.7.2, 7.3, 8.5, 8.6 | yes, main | yes | |
| 5.5 | GraphManifolds §§1.1–1.2, 2.7 | yes, main | yes | |
| 6.1 | GeometricTopology §§1.7.2, 8.1, 8.3, 8.3.1, 8.4, 8.5, 11.2 | yes, main | yes | §§8.3, 8.3.1 read |
| 6.1 | GraphManifolds §§1.2, 2.5, 2.8 | yes, main | yes | all three read |
| 6.1 | GraphsOfSpaces §6.2; FreeGroupsAndLimitGroups §§4.7, 4.9 | yes, main | yes | |
| 6.1 | TeichmullerGeometry §§5.4, 8.2 | yes, main | yes | both read; genus `≥ 2` use only |
| 6.1 | FinitenessAndDualityOfGroups §§2.3, 2.7, 5.2, 6.2, 6.6 | yes, main | yes | all five read; §6.6 asks a smooth manifold, §11.2 supplies it |
| 6.2 | AlgebraicTopology §6.4; GeometricTopology §§8.3, 8.6, 11.2 | yes, main | yes | |
| 7.2 | GeometricTopology §§1.7, 8.1, 8.3 | yes, main | yes | |
| 7.3 | ResidualFinitenessAndSubgroupSeparability §§1.2, 2.2, 4.5, 6.1, 7.2, 12.5 | yes, open head | yes | §§4.5, 6.1, 7.2, 12.5 read |

- Source locators checked against the text this round: 7 in Hatcher (Propositions 1.12, 1.14, Lemmas 1.16–1.18, Proposition 2.2, Theorem 2.3, Proposition 2.4 with its proof, printed pp. 39–40); 5 in CFW (Definition 4.10, Lemma 4.12, Theorem 4.17, (4.3.1), §6.3); 1 in Agol (Theorem 9.1); 2 in Thurston's notes (§4.8, Definitions 4.8.1–4.8.2; Chapter 13).
- Library declarations opened at the pin: `TauCeti.IsHakenSurfaceEmbedding`, `TauCeti.IsPossiblyNonorientableHakenThreeManifold`, `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold` (`Geometry/Manifold/Haken.lean`); `TauCeti.IsIncompressible` (`AlgebraicTopology/FundamentalGroup/Incompressible.lean`); `TauCeti.IsBranchedCover` (`Geometry/Manifold/BranchedCover.lean`); `TauCeti.IsLocalPowerAt` (`Topology/Covering/LocalPower.lean`); `TauCeti.GeometrizationConjecture` (`LowDimTopology/Geometrization.lean`); `TauCeti.isSeifertFibered_iff` (`LowDimTopology/SeifertFibration.lean`). No pinned declaration states a cone orbifold, an orbifold cover or LERF.
- Cross-roadmap citations resolved: 31 rows above, against main and the open heads of ResidualFinitenessAndSubgroupSeparability and GeometricTopologyPartII; all resolve. The five consumers named in the README cite this roadmap at their open heads.
- Automatic checks: all passed. The dependency check printed `depcheck: 46 roadmaps, 156 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` gave 8 `sorry` warnings and no errors. The 13 elaborated types match the README statements; no section binder is lost. A one-tactic battery (`rfl`, `trivial`, `infer_instance`, `simp`, `simp_all`) closed none of the 8 theorems.
- Downstream use: the big centre theorem for Calegari–Freedman–Walker, 6 clauses: compact orientable `M` → `TauCeti.IsCompactConnectedThreeManifold`; sufficiently large → Conventions, `TauCeti.IsPossiblyNonorientableHakenThreeManifold`; fibration → `TauCeti.IsSeifertFibration`; excluded manifolds → §§3.4, 5.2; isotopy → `TauCeti.Isotopic`, GeometricTopologyPartII §8.3, §2.4 (bounded route, R02); fibre-preserving → §5.1.
- Downstream use: the Seifert fibre space theorem, 5 clauses: compact orientable `M` → Tau Ceti; irreducible → `TauCeti.IsSphereBoundsBall`; normal `ℤ` → Mathlib `Subgroup.zpowers`, `orderOf`; Haken case → §6.1; closed non-Haken case → hypothesis `TauCeti.GeometrizationConjecture`, removed by GeometrizationAndItsConsequences §6.1.
- Downstream use: residual finiteness and LERF for Hempel and Agol, 4 clauses: compact Seifert `M` → Tau Ceti; `π₁` → Mathlib `FundamentalGroup`; LERF → `IsLERF` in `Suggested.lean`, the notion of ResidualFinitenessAndSubgroupSeparability; proof → §7.3 with the six cited sections.

Overlap check: read CharacteristicSubmanifoldsOfThreeManifolds, GeometrizationAndItsConsequences, PositivityOfUniversalPairings, HyperbolizationOfHakenManifolds and VirtualPropertiesOfThreeManifoldGroups (open), and GraphManifolds, TeichmullerGeometry and SurfaceBundlesAndMappingClassGroupsOfSpheres (main). Nothing has two owners. The `I`-bundle theorem is CharacteristicSubmanifoldsOfThreeManifolds'; the removal of the geometrization hypothesis from §6.2 is GeometrizationAndItsConsequences §6.1's, which cites §6.2 here; LERF of Seifert groups is this roadmap's, and ResidualFinitenessAndSubgroupSeparability hands it here by name; Seifert pieces with boundary are GraphManifolds'; Dehn–Nielsen–Baer for closed surfaces is TeichmullerGeometry's and for cone orbifolds this roadmap's.

Source independence: 10 passages compared with 3 sources (Hatcher, CFW, Thurston), none shared beyond runs that a list of hypotheses forces. In the layers Scott and Hatcher are each named 17 times of 53 and CFW 14 times. Contents compared with Hatcher (§1.1, §1.2, §2.1, §2.2): independent. Sco83's text was not read, so neither its wording nor its arrangement was compared.

Research link: Layer 5 supplies the Seifert-piece facts that Calegari–Freedman–Walker (2010) use for positivity of the universal pairing; Layer 7 is the Seifert case of Agol's virtual Haken theorem (2013, Theorem 9.1) and Scott's LERF theorem (1978); Layer 6 is Waldhausen's (1967) Seifert fibre space theorem. Rests on the README and the CFW and Agol texts.

Scope: mainstream mathematics — geometric topology, stated in Scott, Bull. London Math. Soc. 15 (1983); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010); Scott, J. London Math. Soc. (2) 17 (1978); Waldhausen, Topology 6 (1967); venues from DOIs and earlier rounds' publisher records; no cited author is the pull request's author.

## Not verifiable

- Sco83: every locator (Theorems 2.3–2.5, pp. 424, 427, 437, Lemmas 3.1, 3.2, 3.7, Theorems 3.6, 3.8, 3.9, §4), so the Scott locators of the sampled §§1.2, 1.3, 1.5, 1.6, 2.3 and 4.1. The author's university page did not answer (a server error and an unresolved host), and the publisher's page is paywalled.
- Sco78, §3 (§7.3), and Wal67b (§6.1): publisher paywalls.
- Jac, Chapter VI (§6.1), and Rat, §3.5 (§1.6): books, not fetched.

## Source issues

- **Error** in CFW at Theorem 4.17, arXiv v3 p. 23: the source says every automorphism of a sufficiently large Seifert space off Theorem 4.13's list, other than `T² × I` and `T³`, is isotopic to a fibre-permuting one; it should also exclude the Hantzsche–Wendt manifold `M(−1, 0; 1/2, −1/2)`; affects a stated result.

## For the human reviewers

- Not tested: Sco83, tied with Hatcher for the largest share of the locators (17 of 53 in the layers), could not be read legally, so wording and arrangement were not checked against it.
- Licence: the only copy of Sco83 found was one taken from a third party's course page, which is not a legal place to read it; this review did not use it for any locator.
- §§5.2 and 5.5 state corrected forms of Calegari–Freedman–Walker's Theorem 4.17 and gluing number that no refereed source states in this form; the Hantzsche–Wendt computation was redone in this round.
