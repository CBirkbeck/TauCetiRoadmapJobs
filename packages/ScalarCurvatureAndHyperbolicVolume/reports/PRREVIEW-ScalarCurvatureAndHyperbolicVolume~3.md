# Review of ScalarCurvatureAndHyperbolicVolume (pull request #7237 at ab8e620)
**Verdict:** needs changes

**Summary.** Changes are needed for four findings, all P2 and all local. §1.3 asserts that a doubled metric is smooth across the boundary exactly when the boundary is totally geodesic, and the "if" direction is false. In §7.3 the guts, as defined, include product regions `T² × [0, 1]`, which are not pared acylindrical; and the argument given there for map-based acylindricity is refuted by the roadmap's own pair-of-pants example. The `ℓ¹` seminorm on relative homology of §4.1 is also built by the open roadmap SuturedManifoldsAndTautFoliations. The four findings of the previous review are repaired. There are two small corrections and one format note, none blocking, and nothing is left for a human to decide.

## R01 (P2) — §1.3 says the doubled metric is smooth across `∂X` exactly when `∂X` is totally geodesic; a totally geodesic boundary gives only a `C¹` double

An implementer asked to prove the sentence (README lines 242–243) is asked to prove something false. Take `X = T² × [0, 1]` with `g = dt² + φ(t)² (dx² + dy²)`, `φ(t) = 1 + t³ (1 − t)³`. Then `φ′(0) = φ′(1) = 0`, so both boundary tori are totally geodesic. The doubled metric across `t = 0` has warping function `1 + |t|³ (1 − |t|)³`, whose third derivative jumps from `−6` to `6`. Its scalar curvature `−4φ″/φ − 2φ′²/φ²` equals `−24 |t| + O(t²)` along the normal geodesics, so it is not differentiable at the corner and the metric is smooth in no smooth structure.

What holds: the doubled metric is `C¹` across `∂X` exactly when `∂X` is totally geodesic, so a smooth double forces a totally geodesic boundary; and when `g` has constant curvature the converse holds. §7.1 uses only the first of these and the Check of §1.3 only the second, so replacing the sentence by these two statements changes nothing downstream. Agol–Storm–Thurston state only "only if" (proof of Theorem 7.1).

## R02 (P2) — The guts of §7.3, defined as the components of `A_C` that are not solid tori, include product regions `T² × [0, 1]`, for which the next sentence is false

§7.3 (lines 834–843) goes on: "so `(guts, ∂₁)` is pared acylindrical … and carries a hyperbolic metric with totally geodesic boundary". CharacteristicSubmanifoldsOfThreeManifolds §6.2 says the closure of the complement of `Σ` consists of the simple pieces and of a product region `E × [0, 1]` for each frontier annulus or torus `E` with JS pairs on both sides, and its §6.3 excludes exactly these regions from the statement the README cites ("other than the product regions …, which are JS pairs and not pared"). For `E` an annulus the region is a solid torus and is discarded; for `E` a torus it is not.

Instance: let `Y` be a hyperbolic piece with one genus-two boundary component and one torus, glued along the torus to a Seifert piece with two boundary tori, which is glued in turn to a second Seifert piece with non-matching fibres. Then `F = ∂Y` is incompressible, `P = ∅`, and `A_C` contains `T² × [0, 1]` between the two Seifert pieces. It has `∂_h = ∅` and virtually abelian `π₁`, so GeometrizationAndItsConsequences §5.3 does not apply to it, and the route of the guts bound places it neither in `D(guts)` nor in the graph-manifold part.

Smallest repair: define the guts as the union of the simple pieces of `A_C` (neither solid tori nor product regions between two frontier components, CharacteristicSubmanifoldsOfThreeManifolds §6.2), and put the regions `T² × [0, 1]` with the graph-manifold part in the route. In the two uses (§§7.3 and 8.3, `Y` cut from a hyperbolic manifold) no such region occurs, so the bounds are unaffected.

## R03 (P2) — §7.3 derives map-based acylindricity of the guts from an annulus-theorem step that the pair-of-pants example of §8.5 refutes

The parenthesis at lines 838–842 argues: the pieces "contain no essential embedded annulus …, and the annulus theorem in its boundary-pattern form … turns an essential singular cylinder into an embedded one". Conventions 10 and the Check of §8.5 record that `P₀ × [0, 1]` with `P = ∂P₀ × [0, 1]` has no essential embedded annulus and does have an essential singular cylinder (over a figure-eight curve). Its `∂_h` is incompressible and its product pattern is useful (CharacteristicSubmanifoldsOfThreeManifolds §1.4, Check on products). So the step, as written, would prove that this pair is pared acylindrical in Thurston's sense, which the README denies. The conclusion for guts is true, but this argument does not reach it, and Miyamoto's inequality and the guts bound rest on it through GeometrizationAndItsConsequences §5.3.

What separates a simple piece from `P₀ × [0, 1]` is that it is not an `I`-pair. The supplier statement that uses this is the homotopy form of the enclosing theorem (CharacteristicSubmanifoldsOfThreeManifolds §6.3, first paragraph): an essential singular cylinder in a piece `C`, thickened to a map of the Seifert JS pair `S¹ × [0, 1] × [0, 1]`, is homotopic into `Σ`. Replace the appeal to §5.2 by that argument; §6.3 is already on the `*Needs:*` line, and §5.2 can leave it if nothing else uses it.

## R04 (P2) — The `ℓ¹` seminorm on the relative homology of a pair is built here (§4.1) and in SuturedManifoldsAndTautFoliations §7.1

Two roadmaps would each define the same carrier and prove the same monotonicity under maps of pairs, so the library would get it twice. §4.1 defines `‖M, ∂M‖` as "the `ℓ¹` seminorm of the real relative fundamental class in `H_n(M, ∂M; ℝ)`" and proves `|deg f| ‖M, ∂M‖ ≤ ‖N, ∂N‖`. The open pull request #7152 defines, in `TauCetiRoadmap/SuturedManifoldsAndTautFoliations/README.md` §7.1 (line 630), the Gromov norm on `H₂(M, ∂M; ℝ)` "as the `ℓ¹`-seminorm of relative cycles, extending Tau Ceti's `SSet.homologyL1Seminorm` to pairs", and proves that it does not increase under pushforward. Neither cites the other, and neither roadmap is a supplier of the other.

The seminorm on `H_k(X, A; ℝ)`, for every pair and degree, with its monotonicity, needs one owner. Its natural home is GeometricTopology §7.2 on main, which owns the absolute `ℓ¹` seminorm: add it there as a new section in this pull request and cite it from §4.1. The alternative is to state it in §4.1 in that generality and record the ownership under Scope and ownership, so that the other roadmap can cite §4.1. Either way §4.1 keeps the relative simplicial volume and its own theory.

## C01 — `metadata.toml` lacks `core = true`

The file has only `topic = "math.DG"`. The roadmap is differential geometry and three-manifold topology, and its neighbours RicciFlow, SingularRicciFlows and PositiveMass carry the key. Without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## C02 — §3.4 starts the flows of §3.2 from metrics to which the background is only `(1 + 2ε)`-fair

§3.2 gives the `h`-flow from `g₀` when `h` is `(1 + ε(n))`-fair to `g₀`. §3.4 (lines 436–438) takes `h` `(1 + ε(n))`-fair to the limit `g` and notes that the `g_j` are "eventually `(1 + 2ε)`-fair to `h`", which is weaker than what §3.2 asks: for `h = (1 + ε(n)) g` and `g_j = (1 + 1/j)⁻¹ g`, `h` is `(1 + ε(n))(1 + 1/j)`-fair to `g_j` and no better. Assume in §3.4 that `h` is `(1 + ε(n)/2)`-fair to `g`, as §8.7 already does with `ε(3)/2`; the `g_j` are then eventually `(1 + ε(n))`-fair and §3.2 applies.

## N01 — Some citations that carry a target have no numbered locator

Francaviglia–Frigerio–Martelli in §4.4 would take "Theorem 1.4" (it states the equality and refers elsewhere for proofs). Miyamoto ("the main theorem"), Soma, Hamilton §2 (cited through Agol–Storm–Thurston), Manning and both Besson–Courtois–Gallot papers have no theorem number.

## Questions for the author

- §9.3 names "the linear algebra lemma on `det(H)/det(K)^(1/2)`". At `H = I/n`, `K = I − H`, the bound `|Jac F_c| ≤ (c/(n − 1))ⁿ` comes out of `(c/√n)ⁿ · det(H)^(1/2)/det(K) = (c/√n)ⁿ · n^(n/2)/(n − 1)ⁿ`, while `det(H)/det(K)^(1/2) = n^(−n/2) (n − 1)^(−n/2)` does not give it. Is `det(H)^(1/2)/det(I − H)` meant? I could not open Besson–Courtois–Gallot 1996 (paywalled) to compare.
- §9.3 asks for `F_c` smooth. The kernel `e^(−c d(y, z))` is only Lipschitz in `y` across cut loci of an arbitrary `g`; is `C¹`, which the degree and Jacobian argument needs, what the source proves? Same obstacle.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.3 doubles | `dt² + φ²(dx²+dy²)`, `φ = 1 + t³(1−t)³` | `φ′(0) = 0`, II `= 0`; doubled `φ‴(0±) = ±6`; `R = −24|t| + O(t²)` | "exactly when" false | R01 |
| 1.3 drilling model | tube radius `R` | `coth R + tanh R = 2 coth 2R`; `−2κ + 2κ = 0`; both sides of the identity `= sinh²R/cosh 2R`; AST Thm 10.1 proof agrees | holds | none |
| 3.4 flows, scalar bound | hyperbolic data; `h = (1+ε)g`, `g_j = (1+1/j)⁻¹g` | `ρ′ = (2/3)ρ²`, `ρ = −6/(1+4t)`: `24/(1+4t)²` both sides; fairness `(1+ε)(1+1/j)` | bound holds; AST Thm 6.1, Cor 6.3 match | C02 |
| 4.2 amenable vanishing | Seifert base covered by discs; Nil, Sol; `Σ_g × S¹` | multiplicity `3 ≤ n = 3`; Gromov §3.1 vanishing theorem and Cor (1) agree; `‖Σ_g‖ = 4g − 4` | holds | none |
| 4.3 gluing | `D(S¹×D²)`; hyperbolic filling | `0 = 2·0`; kernels `⟨meridian⟩` vs `1`; Bucher et al. Thm 3: amenable boundary, `≤`, `=` if compatible | holds | none |
| 4.4 relative proportionality | figure-eight exterior | `2v₃/v₃ = 2`; Francaviglia–Frigerio–Martelli Thm 1.4 states it | holds | N01 |
| 5.1 profile | flow `(1+4t)g` | `d log V_R/dt ≤ −R_min + R_min = 0`; `F′ = −(1+4t)^(−3/2)∫(R + 6/(1+4t))`; rigidity: `24/(1+4s)² = 0 + 2|Ric₀|² + 24/(1+4s)²` | holds | none |
| 5.3 Perelman | hyperbolic `g`; late slices; flat `T³` | `V_R = vol = v₃‖M‖`; `8t^(3/2)·(4t)^(−3/2) = 1`; `V_R(T³) = 0 = ‖T³‖`; AST Thm 3.1 | holds; Check now true | none |
| 6.1 scalar curvature | `T³`, Weeks, `Σ_g × S¹` | `(v₃‖M‖/vol)^(2/3) ≤ −R_min/6`; Bourguignon VIII.4, VIII.6 are the first variation and its remark | holds | none |
| 6.2 Yamabe | hyperbolic `M`, `u = 1` | library quotient with `a₃ = 8`, `p = 6`: `−6 vol/vol^(1/3) = −6 vol^(2/3)`; Anderson (2.6) | holds | none |
| 7.1 main inequality | `∂X = ∅`; geodesic boundary | `vol(X) ≥ ½v₃·2‖X‖`; `2vol(X) = v₃‖DX‖`; AST Thm 7.1 same hypotheses and equality case | holds | none |
| 7.3 guts, Miyamoto | `k` ideal octahedra; `Y` with a JSJ torus between Seifert pieces; `P₀ × [0,1]` | `χ = −k`, `vol = kV₈`; `T² × [0,1] ⊂ A_C`, not pared; step applies to `P₀ × [0,1]` | definition and step fail | R02, R03 |
| 7.4 compact cores | equidistant barrier; Fuchsian | `H = 2 tanh ρ > 0`; Hess `cosh d ≥ sinh d tanh d > 0`; AST Thm 8.1 | holds | none |
| 7.5 closed gluing | `S` geodesic, `vol A ≠ vol B`; `B = A` | `2vol(AB) = vol(AA) + vol(BB)`, `vol(AA) ≠ vol(BB)`; CFW Thm 5.1 alternative fails, README form holds | holds | none |
| 8.2 finite volume | rescale by `1+ε`; geodesic `Σ` | `−6(1+ε)/(1+ε) = −6`; `½v₃·2‖D(N∖∖Σ),∂‖`; equality `vol(N) = vol(N)`; AST Thm 9.1 | holds | none |
| 8.7 approximants | `ε = 1/log log z₀`, depth `z₀²` | `e^(3/ε) = (log z₀)³`; `a z₀² e^(3/ε)/z₀⁶ → 0`; `H′ ≥ e^(−f)(−η + 2η)`; `v₃‖W‖ = 2vol(AA)` | holds | none |
| 8.5, 8.8 gluing with cusps | `A = B = P₀ × [0,1]` | excluded by Conventions 10; supplier §5.3 states the map form with `∂_h ≠ ∅`, `π₁` not virtually abelian | repaired | none |
| 9.3 Jacobian | `H = I/n` | `(c/√n)ⁿ n^(n/2)/(n−1)ⁿ = (c/(n−1))ⁿ` | bound consistent; lemma's name questioned | question |
| 9.4 and Lean | `F^*g_N = c²g`; `d = 0` | `h(g) = c(n−1)`, `vol(g) = c⁻ⁿ|d|vol(N)`: equality both ways | Lean matches README | none |
| Lean `hypVolume`, Yamabe, Ricci forms | definitions opened | `hypVolume` is the volume of a chosen hyperbolic metric (well defined by Mostow, `n ≥ 3`); `IsGreatest` over `Set.range yamabeConstant` | match §§5.4, 6.2, 9.4 | none |

- Source locators checked against the text: 31 (Agol–Storm–Thurston 17, Calegari–Freedman–Walker 7, Gromov 3, Bucher et al. 1, Bourguignon 2, Anderson 1), plus Francaviglia–Frigerio–Martelli Theorem 1.4.
- Library declarations opened at the pin: `TauCeti.Yamabe.yamabeQuotient` (`Analysis/PDE/Yamabe/Quotient.lean`), `TauCeti.hypVolume` (`Geometry/Manifold/Riemannian/Hyperbolic/Volume.lean`), `TauCeti.HyperbolicMetric`, `TauCeti.IsHyperbolic`, `TauCeti.HomologicalOrientation.fundamentalClassRel`, `mapFundamentalClass`, `TauCeti.UniversalCover` with `contMDiff_proj`, `isInvertible_mfderiv_proj`, `basepointLift`, `MeasureTheory.convolution`, `BoundedContinuousFunction.arzela_ascoli`.
- Cross-roadmap citations resolved: every cited heading found (13 roadmaps on main, 5 at open heads); contents read for the rows of the table below marked "read".
- Elaboration: `lake env lean` on `Suggested.lean` gives nine `sorry` warnings and nothing else. The one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `positivity`) closes none of the nine theorems.
- Signatures: the 16 elaborated types were compared with the README statements; the only binder absent from a type is `[T2Space M]` on `totalVolume`, which the total volume does not use.
- Dependency check: `depcheck: 52 roadmaps, 182 edges, 0 problem(s)` (the whole output; no UPWARD, CYCLE or moved line).
- Previous findings: R01 repaired (Conventions 10: "every `π₁`-injective map … is homotopic relative to the boundary into `∂Â`", with the negative control in §8.5); R02 repaired ("RicciFlow §§2.1–2.4 and 3.2", "GeometricTopology §§7.2 and 8.4", "§§8.1 and 8.2"); R03 repaired (`isGreatest_range_yamabeConstant_of_isHyperbolic`, `abs_mul_hypVolume_le_totalVolume_of_ricci_ge`); R04 repaired ("or flat, like `T³`"). C01–C05 and N01–N02 are applied; the earlier question on §4.3 is answered by "all of whose boundary components are tori".
- Pull request text: title and description agree with the head (a new roadmap; the statable headlines and the four families named as not statable match the module docstring).
- Downstream use: `vol(AB) ≥ min(vol(AA), vol(BB))` with its equality case (PositivityOfUniversalPairings §9.2), 8 clauses: finite-type `S`, `χ < 0` → Conventions 10; pared pairs → Conventions 10 with GeometrizationAndItsConsequences §5.3; hyperbolicity → §8.5 (closed: §7.5); volumes → GeometricTopology §§7.2–7.3; least-area `S` → §8.6; inequality → §§8.2, 4.4; strictness → §§8.7–8.8; equality ↔ isometric boundary metrics → GeometrizationAndItsConsequences §§5.2–5.3.
- Downstream use: Perelman's inequality, 5 clauses: closed oriented 3-manifold → `IsManifold (𝓡 3) ∞` with `TauCeti.HomologicalOrientation`; metric → `ContMDiffRiemannianMetric`; `V_R` → `perelmanVolume`; `‖M‖` → `simplicialVolume`; `v₃` → `regularIdealTetrahedronVolume`. Stated in Lean.
- Downstream use: Agol–Storm–Thurston Theorem 7.1, 5 clauses: compact `X` → MinimalSurfacesInThreeManifolds Conventions; `R ≥ −6` → `scalarCurvature`; minimal boundary → MinimalSurfacesInThreeManifolds §1.1; `DX`, `‖DX‖` → §1.3 (with R01); equality → §5.5. Not statable: no doubles at the pins, as the docstring says.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 3.2 | RicciFlow §§2.1–2.4, 3.2; Poincare3D §2.2 | yes | yes | |
| 1.1, 9.1 | RiemannianGeometry R4 | yes | yes | |
| 1.2, 2.1 | RiemannianGeometry R5a.5 | yes | yes, normal graphs | |
| 1.2 | MinimalSurfacesInThreeManifolds §1.1 | yes (open head) | yes | |
| 1.2, 2.3, 6.2 | Yamabe §§0.1, 3.1, 9.1, 9.2, 10.3 | yes | yes | |
| 1.3, 1.4, 8.6 | GeometricTopology §§7.1, 7.3, 7.3.1 | yes | yes | |
| 1.4 | MinimalSurfacesInThreeManifolds §9.1 | yes | yes, read: curvatures `−Ψ′²`, `ΨΨ″ − Ψ′²` | |
| 2.2 | PositiveMass §§0.1, 0.4, 1.4, 8.1 | yes | yes | |
| 2.3 | RiemannianGeometry R5c; PDE §5.4 | yes | yes | |
| 3.1 | RicciFlow §2.4; DifferentialGeometry Layer 3 | yes | yes | |
| 3.4, 5.1, 6.1 | RicciFlow §§1.2, 4.1, 4.2 | yes | yes, read: scalar comparison, strong positivity | |
| 4.1 | AlgebraicTopology Layer 2, §6.3 | yes | yes | relative `ℓ¹` seminorm also in SuturedManifoldsAndTautFoliations §7.1: R04 |
| 4.2 | GeometricTopology §§7.2, 8.4; AmenableGroups §1.4 | yes | yes, read: bounded cohomology of spaces, duality | |
| 4.3 | GraphManifolds Layer 4; GeometricTopologyPartII §4.5 (Check) | yes | yes, read: filling lowers volume | |
| 4.4 | GeometricTopology §§7.2, 7.3 | yes | yes, read: relative measure chains | |
| 4.5 | GeometrizationAndItsConsequences §3.4; GeometricTopology §8.2 | yes | yes | |
| 5.2, 5.3 | Poincare3D §§1.3, 6.2, 7.2, 12.1 | yes | yes | |
| 5.3, 6.1 | SingularRicciFlows §7.2 | yes | yes, read: item 1 | |
| 5.3 | GeometrizationAndItsConsequences §3.2 | yes | yes, read: `H_i` of curvature `−1/4` | |
| 5.4, 5.5, 7.3, 7.5, 9.4 | GeometricTopology §7.2 | yes | yes | |
| 5.5, 6.1 | PositiveScalarCurvature §§2.1, 3.3 | yes | closed case; local form proved here | |
| 6.1 | GeometricTopology §§8.1, 8.2 | yes | yes, read: §8.1 irreducible with infinite `π₁` is aspherical; §8.2 prime decomposition | |
| 8.8 | GeometricTopology §7.3 | yes | yes, read: finite-volume Mostow–Prasad | |
| 9.1 | GeometricTopology §7.1 | yes | yes, read: models of hyperbolic space, volume and curvature | |
| 9.2 | GeometricTopology §7.1 | yes | yes, read: hyperbolic space and its isometries | |
| 7.2 | MinimalSurfacesInThreeManifolds §7.4 | yes | yes, read: the three alternatives | |
| 7.2, 7.5, 8.1, 8.4, 8.5 | CharacteristicSubmanifoldsOfThreeManifolds §§1.2, 1.5, 3.1 | yes | yes | |
| 7.3 | CharacteristicSubmanifoldsOfThreeManifolds §§5.2, 6.3, 6.4 | yes | §6.3 excludes product regions; §5.2 does not give the step | R02, R03 |
| 7.3, 8.5, 8.8 | GeometrizationAndItsConsequences §§4.2, 5.3 | yes | yes, read: map-based form | |
| 7.4, 8.4 | GeometricallyFiniteKleinianGroups §§3.1–3.3, 4.2, 4.3 | yes | yes | |
| 7.4, 8.4 | MinimalSurfacesInThreeManifolds §§1.2, 8.5; GeometricTopology §8.1 | yes | yes | |
| 7.5 | GeometrizationAndItsConsequences §§3.5, 5.1, 5.2; MinimalSurfacesInThreeManifolds §8.2 | yes | yes, read: §5.1, §5.2, §8.2 (iii) | |
| 8.2, 8.6 | MinimalSurfacesInThreeManifolds §§6.1, 7.5, 8.3, 9.1, 9.3, 9.4 | yes | yes, read: §9.3 | |
| 9.3 | DifferentialGeometry Layer 10 | yes | yes | |

Overlap check: read GeometrizationAndItsConsequences, MinimalSurfacesInThreeManifolds, TamenessAndTheCoveringTheorem, HyperbolizationOfHakenManifolds, CharacteristicSubmanifoldsOfThreeManifolds, SingularRicciFlows, RicciFlow, Poincare3D, GeometricTopology, PositivityOfUniversalPairings; modified cusp metrics: MinimalSurfacesInThreeManifolds §9.1 (cited); pared hyperbolization with totally geodesic boundary: GeometrizationAndItsConsequences §§5.2–5.3 (cited); relative measure proportionality: GeometricTopology §7.3 (cited); Calegari–Freedman–Walker Lemma 5.4 and Theorem 5.23: PositivityOfUniversalPairings. Also read SuturedManifoldsAndTautFoliations §7.1: the `ℓ¹` seminorm on relative homology is built there and in §4.1 (R04). Amenable vanishing, volume entropy and Miyamoto's inequality have no other owner. No `Suggested.lean` name collides.

Source independence: 14 passages compared with 6 sources (Agol–Storm–Thurston, Calegari–Freedman–Walker, Gromov, Bucher et al., Bourguignon, Anderson), none shared beyond forced formulas and the alternative of CFW Theorem 5.1 that §7.5 quotes in order to correct it; largest share Agol–Storm–Thurston, about 30 of about 100 locators; contents compared with Agol–Storm–Thurston: independent (Layers 1, 4, 6 and 9 have no counterpart there, and the order of Layers 2, 3, 5, 7, 8 is forced by §5.5 needing §§2.3 and 3.4, §7.1 needing §5.5, and Layer 8 needing §7.2).

Research link: Layers 5–8 are Perelman's volume inequality and the volume bounds of Agol–Storm–Thurston (2007); their cusped gluing form is the volume term of the hyperbolic complexity in Calegari–Freedman–Walker (2010, Theorem 5.23). Rests on the README and on both papers as read.

Scope: mainstream mathematics — headline targets stated in Agol–Storm–Thurston, J. Amer. Math. Soc. 20 (2007); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010); Miao, Adv. Theor. Math. Phys. 6 (2002); Besson–Courtois–Gallot, Geom. Funct. Anal. 5 (1995); venues as verified in the previous round, texts read on arXiv. No cited work is the author's.

## Not verifiable

- Simon, Comm. Anal. Geom. 10 (2002), for §§1.1, 3.2–3.4: no legal copy found; Agol–Storm–Thurston §6 confirms that Theorem 5.2 and Lemma 5.1 exist and what they give.
- Besson–Courtois–Gallot 1995 and 1996, for §§9.2–9.4: paywalled (the Cambridge page was refused).
- Miyamoto, Topology 33 (1994), for §7.3: paywalled; checked only against Agol–Storm–Thurston's statement of it (§2).
- Hamilton 1999 §2, Manning 1979, Soma 1981: not opened.

Automatic checks set aside as false positives: the check that every cited section resolves reported 26 citations of GeometrizationAndItsConsequences, CharacteristicSubmanifoldsOfThreeManifolds and GeometricallyFiniteKleinianGroups as naming no roadmap; it looks on main only, and each cited section exists at the head of the open pull request that adds that roadmap, which the description lists as a dependency.

## Source issues

- **Error** in CFW10 at Theorem 5.1, p. 28, and Theorem 5.5 (arXiv v3): the source says either the inequality is strict or the three volumes agree and `S` is totally geodesic; it should be that equality holds exactly when `S` is totally geodesic, the three volumes agreeing only if `vol(A) = vol(B)`; affects a stated result.
- **Gap** in AST07 at the proof of Theorem 8.2, p. 13 (arXiv v2): the source says the limit minimal surface is isotopic to the compressed surface, calling it not hard; it should prove the isotopy; affects the proof.
- **Misprint** in AST07 at the proof of Theorem 9.1, p. 14: the source bounds the volume of the cut double below by the simplicial volume alone; it should carry the factors `½` and `V₃`; affects nothing.
- **Misprint** in AST07 at Conjecture 12.3, p. 17: the source writes the lower bound as half the simplicial volume of the double; it should be `½ V₃ ‖DM‖`; affects nothing.

## For the human reviewers

- none
