# Review of MinimalSurfacesInThreeManifolds (pull request #7158 at c18b23c)
**Verdict:** needs changes

**Summary.** Changes are needed. The main problem is that the flaring extension of §1.4, through which every existence theorem for mean-convex ambients passes, is false whenever a boundary component is an unstable minimal surface, for example the hemisphere of S³ that the README itself lists as weakly mean convex. Seven more findings: §8.2 (iii) fails when two components of the surface are parallel; the genus bound of §10.3 and maximum principle (I) of §9.1 claim more than their sources prove; a Check in §4.3 is false; and three points in `Suggested.lean` do not match the README (the Simon–Smith statements allow C¹ metrics, the cusped theorem drops orientability, and the closed case of Theorem B is statable but missing). There are eight small corrections and two format notes, and nothing is left for a human to decide.

## R01 (P1) — The flaring extension of §1.4 does not exist when a component of ∂M is an unstable minimal surface, e.g. for the closed hemisphere of the round S³

Layers 3–8 reach mean-convex ambients only through §1.4 (§3.1, §4.4, §5.3, §6.2, §6.3, §7.2, §8.1 and §8.3 all cite it). §1.1's Check (line 163) calls the closed round hemisphere of S³ weakly mean convex. For that M, no smooth N can satisfy item 1, which says the leaves `∂M × {t}`, `t > 0`, are "strictly mean convex as seen from `M ∪ ∂M × [0, t]`".

Here is why. N is a Riemannian manifold in the sense of the Conventions, so its metric is smooth. Across ∂M it therefore agrees with the round metric to second order. A leaf near ∂M is a normal graph of `w_t = tφ + o(t)` with `φ > 0` over the totally geodesic equator. Its mean curvature as seen from M is `H = −(Δw_t + 2w_t) + o(t)`, because the Jacobi operator is `Δ + |A|² + Ric(ν, ν) = Δ + 2`. Integrating over ∂M gives `∫H = −2t∫φ + o(t) < 0`, so for small t some point of the leaf has `H < 0`. For constant `w = s` the leaf is the latitude sphere `x₄ = sin s`, whose mean curvature vector points away from M. The same holds for every unstable minimal boundary component, since then `−Jφ ≥ 0` has no positive solution φ. The route already shows the problem: multiplying `h_t` by `e^(2λt)` for `t ≥ 0` only makes `∂_t g` jump by `2λh₀` across ∂M, so the metric it builds is only Lipschitz. The unit-ball Check's metric `dr² + r² e^(2λ(r−1)) g_(S²)` has the r-derivative of its angular coefficient equal to 2 inside and `2 + 2λ` outside `r = 1`. When `H > 0` on ∂M a smooth extension does exist, since then `H(t) > 0` for small t. There are two possible repairs:

- allow N's metric to be smooth on each side of ∂M and only Lipschitz across it, and say which results of Layers 1–2 hold for such metrics; or
- state §1.4 for strictly mean-convex ∂M, and reduce the weak case to it. To do so, deform the metric of M in an interior collar until ∂M is strictly mean convex (the device §6.4's route already uses), then pass to the limit.

## R02 (P2) — The two Simon–Smith statements in `Suggested.lean` allow a C² manifold with a C¹ metric, while the README and its sources assume smooth metrics

The README's Conventions require a smooth metric, and CdL Theorem 1.6 is stated for a closed Riemannian three-manifold. As written, an implementer would have to prove min-max existence for metrics without curvature. The cited route cannot do that: Schoen's estimate (MinimalSurfaces §7.5) and the regularity step of §10.2 need curvature bounds. The two statements are `exists_closedEmbeddedMinimalSurface` and `exists_embeddedMinimalSphere_of_homeomorph_sphere` (lines 122–152). Both take `[IsManifold (𝓡 3) 2 M]` and `[IsContMDiffRiemannianBundle (𝓡 3) 1 …]`, and the elaborated types confirm it.

Repair: take `[IsManifold (𝓡 3) ∞ M]` and a smooth metric. Two variants elaborate at the pins (checked):
- a `Bundle.ContMDiffRiemannianMetric (𝓡 3) ∞` installed by `letI`, as the hyperbolic theorems do with `g.metric`; or
- the binder `[IsContMDiffRiemannianBundle (𝓡 3) ∞ …]` added next to the `1` binder.

The `∞` binder alone does not work: instance search for the C¹ bundle that `IsMinimalImmersion` needs times out.

## R03 (P2) — `exists_closedEmbeddedMinimalSurface_of_finiteVolume_hyperbolic` drops the orientability that Layer 9 and CHMR assume

The Lean statement therefore covers manifolds with Klein-bottle cusps, which no cited proof treats. Layer 9 opens (line 1077) with "`M` is an orientable complete hyperbolic three-manifold of finite volume with at least one cusp …, as Collin, Hauswirth, Mazet and Rosenberg assume". The theorem (lines 156–169) has no orientation hypothesis. Neither `TauCeti.HyperbolicMetric.HasFiniteVolume` nor `TauCeti.IsFiniteVolumeHyperbolic` assumes orientability. GeometricTopology §7.3 records that cusp cross-sections may then be Klein bottles. CHMR models every end as a horoball quotient by a ℤ² group of parabolic translations (§2, p. 3) and fills each cusp with a solid torus (§5, pp. 12–13). Its proof of Theorem B relies on `N(2n)` being orientable (p. 14).

Repair: add `(hor : ∃ A, TauCeti.IsOrientedAtlas (𝓡 3) ∞ A)`, as `exists_equivariant_essential_sphere` does. Alternatively, keep the general form and give it its own README statement with a source for Klein-bottle cusps.

## R04 (P2) — §8.2 (iii) claims that S′ is isotopic to S, which fails when two components of S are parallel

Item (iii) supplies the equivariant least-area surface used in §8.4 and, through it, in CFW §5.3. Here is a counterexample. Let M be closed hyperbolic with a closed non-separating totally geodesic surface F, let G be trivial, and let `S = F × {−ε, ε}` in a product neighbourhood. Then:

- Each component of S is two-sided and incompressible, bounds no twisted I-bundle, and has no side-exchanging stabiliser.
- The least-area surface homotopic to either component is F: in the Fuchsian cover `ℍ³/π₁F`, nearest-point projection to F strictly decreases area off F.
- So `S′₁ = S′₂ = F`, and `S′ = F` has one component. It is not isotopic to S, and its area is half the least area of surfaces homotopic to S.

Item (i), with its "disjoint, equal, or …", allows exactly this.

Repair: add to (ii) that no two components of S are homotopic in M. Then (i) makes `gS′_i` disjoint across cosets and orbits. Alternatively, drop "isotopic to S" when components are parallel.

## R05 (P2) — The genus bound of §10.3, read as written, is not what De Lellis–Pellandini or Ketover prove, and DLP is wrongly limited to orientable limits

Line 1246 states "`Σ_i g(Γ_i) ≤ liminf g(Σ^k_(t_k))`, `g` the genus counted for nonorientable components as Ketover does". Ketover counts the genus of a nonorientable surface by its cross-caps (p. 3). He proves `Σ_(i∈O) n_i g(Γ_i) + ½ Σ_(i∈N) n_i (g(Γ_i) − 1) ≤ g` (Theorem 1.2, (1.8)), and credits the bound without multiplicities, (1.5), to Colding–De Lellis and De Lellis–Pellandini. DLP Theorem 0.6 (arXiv version) proves `Σ_O g(Γ_i) + ½ Σ_N (g(Γ_i) − 1) ≤ g₀`, nonorientable components included. Ketover's Theorem 1.2 allows genus-1 slices converging with multiplicity 2 to a Klein bottle, which has two cross-caps. On that degeneration the README's inequality reads `2 ≤ 1`, while (1.8) reads `1 ≤ 1`.

Repair: state the bound as DLP Theorem 0.6 does, with weight `½(g − 1)` on nonorientable components, credit DLP for it, and cite Ketover Theorem 1.2 for the version with multiplicities. The deduction of the sphere in S³ is unaffected, since S³ contains no closed nonorientable embedded surface.

## R06 (P2) — Maximum principle (I) of §9.1 assumes less than CHMR Proposition 7 does

Lines 1094–1097 assume only that the height z "has a local maximum at a point at intrinsic distance at least `ε₀` from its boundary". CHMR Proposition 7 (p. 8) assumes `z(q) ≤ z(p)` for every q in the intrinsic `ε₀`-disc about p. Its proof uses this to make `u(0)` the maximum of the graph u over a disc of fixed radius `μ(k₀, ε₀) > 2Λ₀`, and then compares u with its lattice translates. With only a local maximum, the region where `z(p)` is largest can be smaller than the lattice, and `Λ₀` can no longer depend on `(k₀, ε₀)` alone.

Repair: replace "has a local maximum at a point" with "attains at p its maximum over the intrinsic `ε₀`-disc about p". Principle (II) and §§9.2–9.5 use only global maxima on compact surfaces, so nothing downstream changes.

## R07 (P2) — The Check of §4.3 concludes that there are no nonconstant harmonic spheres from asphericity, which is false

Line 549 reads "`N = T³` or a closed hyperbolic manifold: aspherical, so there are no nonconstant harmonic spheres." Here is an aspherical counterexample. Give T³ a metric that equals `dρ² + φ(ρ)² g_(S²)` in a ball, with `φ(ρ) = ρ` near 0 and near the radius, and `φ′(ρ₀) = 0` at an interior `ρ₀`. The manifold is still aspherical, but the sphere `ρ = ρ₀` is totally geodesic, hence a conformal harmonic sphere. Sacks–Uhlenbeck give harmonic spheres when the universal cover is not contractible; the converse fails.

Repair: "the flat T³ or a closed hyperbolic manifold: nonpositively curved, so a harmonic sphere lifts to the universal cover, where the squared distance to each point is subharmonic along it, and is constant."

## R08 (P2) — The closed case of CHMR Theorem B, a headline of the summary (§9.2), can be stated with the carriers the file already uses, but it is neither stated nor named as left out

The file states §8.5 item 3 as `smoothIsotopic_minimalImmersion_of_incompressible`, without the least-area clause. The same statement elaborates at the pins (checked, 25 lines) with these changes:

- add `[SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]`, `g.HasFiniteVolume` and `¬ CompactSpace M`;
- add oriented atlases on M and on S;
- replace infinite `π₁(S)` by non-abelian `π₁(S)`, which excludes the torus.

The module docstring's list of what is not stated covers the least-area property, not this.

Repair: state it, for instance as `smoothIsotopic_minimalImmersion_of_incompressible_of_finiteVolume`, or name it in the docstring with its reason.

## C01 — Three consumer roadmaps are given ownership, but they exist nowhere

TamenessAndTheCoveringTheorem, ScalarCurvatureAndHyperbolicVolume and PositivityOfUniversalPairings are not on main, not in an open pull request and not in the merge order. Even so, three places treat them as existing:

- Scope and ownership (lines 1342–1344) says they own Γ-minimal surfaces and "CFW, Theorems 5.1 and 5.5 and all of CFW §5.3, including Sublemma 5.12".
- §9.4 (lines 1172–1173) says one of them "uses the asymptotics".
- Downstream consumers (line 1275) says "which that roadmap owns".

Say that these roadmaps are planned, and that CFW §5.3 and Sublemma 5.12 have no owner yet.

## C02 — The Check of §9.4 gives the model ends total curvature 0

The region `{z ≥ L}` of the end `{ax + by = c}/⟨v⟩` has `K ≡ −1` and area `|v|/L`, so its total curvature is `−|v|/L`. The horocycle boundary has geodesic curvature 1 and contributes `+|v|/L`. Say that the curvature of the truncated end tends to 0 as `L → ∞`, which is the statement the route of §9.4 uses.

## C03 — §10.1 bounds the number of singular points "across the family", but the bound belongs to the saturated set

Within one family the point set P of Definition 1.2 is a single finite set, so a bound there says nothing. CdL Remark 1.3 asks for one bound `N(Λ)` for all families of Λ, and Theorem 1.6 uses it. Move the clause to the definition of a saturated set.

## C04 — Many locators name a section by its topic instead of its number

Examples: "[SU1, the section on ε-regularity]", "[SY, the sections on the existence argument]", "[MY1, the section on the sphere theorem]", "[MSY, the sections on the minimization]", "[FHS, the sections on disjointness and on group actions]", "[Waldhausen, the section on parallel incompressible surfaces]". Layer 2's standard facts carry no locator at all (for example the Courant–Lebesgue lemma and Morrey's ε-conformality lemma). Give theorem or section numbers. Jost and Colding–Minicozzi, already in the references, would serve for Layer 2.

## C05 — The trefoil Check of §6.2 holds only for domains of ℝ³

It says the trefoil "lies on the boundary of no mean-convex ambient in which it is null-homotopic". For an abstract mean-convex ambient this is false: every Jordan curve on the boundary sphere of a ball bounds an embedded disc. Write "no mean-convex domain of ℝ³".

## C06 — The docstring's reason for leaving out least area does not apply to isotopy classes

Lines 35–37 say the least-area property needs the Sobolev carriers of Layer 2. For §7.4, §8.5 item 3 and §9.2 the competitors are smooth embeddings, and their area is the Riemannian volume of the induced metric. That is the same `riemannianVolume` that `TauCeti.HyperbolicMetric.HasFiniteVolume` uses. Either state the least-area clause that way, or give the reason that actually applies.

## C07 — The docstring does not name the equivariant Dehn's lemma and loop theorem (§6.4)

These are part of headline 4 of the summary, and they are neither stated nor listed as left out. State them, or name them in the docstring with the missing carrier. (GeometricTopology's acceptance test also leaves out the non-equivariant loop theorem.)

## C08 — The description presents the planned consumers as existing roadmaps

"TamenessAndTheCoveringTheorem uses its least-area surfaces with mean-convex barriers for shrinkwrapping", and likewise for ScalarCurvatureAndHyperbolicVolume and PositivityOfUniversalPairings. None of the three exists. Write "The planned roadmaps … would use …".

## N01 — Pull-request numbers appear in the text

README lines 87, 140, 934, 1310, 1334, 1336, 1425 and 1436, and `Suggested.lean` lines 22 and 52, contain "(open, pull request #…)". Cite these suppliers by roadmap name and section only.

## N02 — Four references are cited nowhere

[CM], [HRW], [Jost] and [Schoen] are listed under References but never cited. Cite them where they are used (C04), or drop them.

## Questions for the author

- §8.4 says the preimage of S′ is "isotopic to S̃ through Γ-invariant surfaces". §8.2 (iii) gives an isotopy of S′ to S, not a G-equivariant one. Which result supplies the equivariant isotopy? The cited texts do not show one.
- §7.1 bounds sequences of γ-reductions by Kneser's bound from GeometricTopology §8.2. That bullet assumes every 2-sphere separates. How is the bound obtained when M has non-separating spheres, such as `S² × S¹`?

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 product formula, Checks | unit ball; exterior; solid cylinder; horoball complement | `φ = log(1−t)`: `H = −2φ′(0) = 2`; exterior `−2`; cylinder `1/r` with `κ = 0`; complement `−2` | true | none |
| 1.2 barrier (sample) | flat discs in unit ball; round hemisphere of S³ | discs meet ∂B only on boundary circles; equator has `H = 0`, the "component of ∂M" alternative | true; own route, no locator | none |
| 1.3 confinement | flaring end; `f = −‖x‖` | leaves `H = 2`, area `e^(2t)` times; disc `x₃ = ½` has boundary radius `√4.25 > 1`, passes `‖x‖ = ½` | true | none |
| 1.4 flaring (sample) | closed hemisphere of round S³; unit-ball Check | leaf `∫H = −2t∫φ + o(t) < 0`; ball metric's angular r-derivative 2 inside, `2 + 2λ` outside | false as stated | R01 |
| 2.1 Check | `(x, 2y)` on unit square | `E = ½·5 = 5/2`, `A = 2` | true | none |
| 2.2 Courant–Lebesgue (sample) | constant | `∫_δ^√δ dρ/ρ = ½ log(1/δ)`, so `∫u_θ² ≤ 4E/log(1/δ)`, osc `≤ (8πE/log(1/δ))^½` | true; no locator | C04 |
| 2.3 Checks | `(x, 2y)`; tori `ℂ/(ℤ+iℤ)`, `ℂ/(ℤ+2iℤ)` | `u_z = (½, −i)`, `Φ = −¾`; square torus `Φ = 0`; `Φ = ¼(4π² − π²) ≠ 0` | true | none |
| 2.4 Checks | identity of S²; `e^(1/z)`; `x/‖x‖` | `E(id) = ½·2·4π = 4π`; infinite spherical area near 0; weakly harmonic, discontinuous | true | none |
| 3.1 Plateau (headline) | great circle of S³; core of solid torus; round circle | hemisphere area `2π`; `𝒟 = ∅`; flat disc `πr²` | true for closed N; mean-convex case via 1.4 | R01 |
| 3.2 (sample) | polygonal curve | minimizer not C¹ at vertices; Hildebrandt unreadable | consistent | none |
| 3.3 (sample) | `z ↦ (z², z³)` in ℂ² | `u_z = (2z, 3z²)` vanishes at 0; holomorphic, so calibrated and area minimizing | true | none |
| 4.1 α-energy (sample) | fixed smooth u; degree-d maps S² → S² | `E_α → ½∫(1 + ‖du‖²) = E + ½ Area`; `inf E = 4π·abs(d)` by rational maps | true; SU1 unreadable | none |
| 4.2 | `z ↦ jz` | degree 1; limit constant ∞ off 0; bubble energy `4π` | true | none |
| 4.3 Sacks–Uhlenbeck (headline) | `S² × S¹`; `S²(R) × S³(r)`; T³ with neck | `π₂ = ℤ`, area `4π`; `a ≤ 4πr² < 4πR² = W₂`; neck sphere harmonic in aspherical T³ | Check false | R07 |
| 5.1 (sample) | `χ < 0`, `χ = 0` | curvature −1; flat of area 1 (ComplexCurveModuli §0.3, §0.4 present) | true | none |
| 5.2 collar | geodesic of length ℓ | modulus `2 arctan(1/sinh(ℓ/2))/ℓ ≥ (π − ℓ)/ℓ`, as `arctan(sinh x) ≤ x` | true | none |
| 5.3–5.4 Schoen–Yau (headline, Lean) | Gauss identity; `S² × S¹`; flat T³ | `R = 2 sec + 2 Ric(ν,ν)` gives `Ric(ν,ν) + ‖A‖² = ½R − K + ½‖A‖²`; ℤ has no ℤ²; flat `R = 0` | true; infinite π₁ iff `χ ≤ 0` | none |
| 6.1 exchange (sample) | two great spheres of S³ | total area `4π + 4π = 8π`, corners along a great circle | true; sources unreadable | none |
| 6.2 Checks | parallel circles in ball; trefoil | disjoint flat discs; trefoil bounds no embedded disc in ℝ³; abstract ball bounds every boundary curve | true for ℝ³ only | C05 |
| 6.3 (sample) | warped solid torus | projection forgetting θ is degree one, area non-increasing; meridian discs least, disjoint | true; MY1 unreadable | none |
| 6.4 (sample) | ℤ/2 on `D² × S¹`; route | `(−z, θ)` fixes each meridian disc; `(z, θ + π)` moves it off itself; `H = H₀ + 2λ` | true; MY2 unreadable | none |
| 6.5–6.6 equivariant sphere (headline, Lean) | `S¹ × ℝP²`; `ℝP³ # ℝP³`; antipodal ℤ/2 on `S² × S¹` | irreducible with `π₂ = ℤ`; neck sphere; `S² × {θ}`, `S² × {θ+π}` disjoint; G trivial gives GeometricTopology's `sphere_theorem` | true | none |
| 7.1 γ-reductions | `S² × {θ}` in `S² × S¹`; unknotted torus in S³ | piece bounded by `D ∪ D′` is a ball (Alexander): no reduction; meridian discs reduce to a sphere | true | none |
| 7.3 MSY (sample) | Heegaard torus in round S³; flat T³ | infimum 0, `k = 0`; `Γ₁ = T² × {t}`, `n₁ = 1` | consistent; MSY unreadable | none |
| 8.2 (iii) | two parallel copies of non-separating totally geodesic F, G trivial | `S′₁ = S′₂ = F`; S′ has one component, half the least area | false | R04 |
| 8.2 Checks | `(x+½, y, −t)`, `(x+½, y, t)` on flat T³ | `{t = ¼} ↦ {t = ¾}` disjoint; fixed levels `t = 0, ½`; second action fixes every level | true | none |
| 8.5 item 2, Checks | genus γ, stability with `φ = 1` | `Area + ½∫‖A‖² = 4π(γ−1)`, `∫‖A‖² ≤ 2 Area`; equality gives `‖A‖² ≡ 2`, `K ≡ −2` | true | none |
| 8.5 item 3 (Lean) | definition of `SmoothIsotopy`; one-sided S | slices are embeddings, so f₁ embedded; one-sided S non-separating: first alternative of 7.4 | true | none |
| 9.1 (sample) | `Ψ = z`; hemisphere of radius ρ, lattice longer than 2ρ | `f′/f = −Ψ′` gives `2Ψ′`, `−Ψ′²`, `ΨΨ″ − Ψ′²` = `2, −1, −1`; (I) needs maximum on ε₀-disc | (I) overstated | R06 |
| 9.2 Theorem B (sample) | CHMR pp. 2, 13–14; boundary-parallel torus | statement and route match; `T(z)` area proportional to `z⁻²` tends to 0 | true | none |
| 9.2 closed case (Lean) | probe statement | elaborates at the pins, 25 lines | statable, absent | R08 |
| 9.4 Check | end `{ax + by = c, z ≥ L}/⟨v⟩` | `K ≡ −1`, area `‖v‖/L`, total curvature `−‖v‖/L`; horocycle adds `+‖v‖/L` | imprecise | C02 |
| 9.5 Theorem A (Lean) | nonorientable M with a Klein-bottle cusp | CHMR models ends by ℤ² translations; Lean has no orientation hypothesis | overclaim | R03 |
| 10.1 (sample) | round S³ swept by `x₄` | widest slice `4π` = width; Definitions 1.1–1.2, Proposition 1.4 match; point bound is Remark 1.3 | true; slip | C03 |
| 10.2–10.3 (Lean) | C¹ metric; smooth variants | binders `IsManifold … 2`, bundle `1`; ∞ variants elaborate | overclaim | R02 |
| 10.3 genus bound (sample) | genus-1 slices to a Klein bottle, multiplicity 2 | README `2 ≤ 1`; Ketover (1.8) `2·½(2 − 1) = 1 ≤ 1` | misstated | R05 |

- Source locators checked against the text: 31 (CHMR Theorems A, B, C, D, 2, 10, Propositions 7–9, Remarks 1–3, §§2, 5, 6, 7; CdL Definitions 1.1–1.2, Remark 1.3, Proposition 1.4, Example 1.5, Theorems 1.6–1.7, Propositions 4.1, 5.1, 6.3; DLP Theorem 0.6; Ketover Theorems 1.1–1.2; CFW Theorem 5.6, Lemma 5.7, §5.3, §7.2; CHR main theorem).
- Library declarations opened at the pins: `TauCeti.IsMinimalImmersion`, `TauCeti.SmoothIsotopy`, `TauCeti.SmoothIsotopic`, `TauCeti.HyperbolicMetric`, `…HasFiniteVolume`, `TauCeti.IsFiniteVolumeHyperbolic`, `TauCeti.boundaryMeanCurvature`, `TauCeti.immersionMeanCurvatureVector`, `TauCeti.IsClosedConnectedSurface`, `…ThreeManifold`, scalar-curvature conventions, `TauCeti.parametricAreaOn`, `TauCeti.mapDirichletEnergyOn` and the two comparison lemmas; Mathlib `CovariantDerivative`, `CovariantDerivative.IsLeviCivitaConnection`.
- Cross-roadmap citations resolved: every Needs item and supplier citation of the 41 sections (table below); all found, two at open heads.
- Dependency check: `depcheck: 41 roadmaps, 142 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: only the six `sorry` warnings. `#check @` of all eight declarations matches signatures and README statements except R02 and R03; no section binder lost.
- Probes: closed-case Theorem B and two smooth-metric Simon–Smith variants elaborate; an `∞`-only bundle binder fails (C¹ instance search times out).
- Copy check: 8-word runs shared with the six cached sources outside the reference list: 8, all with CHMR, all statement- or formula-forced (longest 10 words).
- Automatic checks reviewed: pull-request numbers (real, N01); local-instance flags (set aside below); whole-Mathlib import (note only).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | MeanCurvatureFlowDictionary §6.1 | yes (open head) | yes | strict `IsMeanConvex`; weak notion in prose |
| 1.1 | RiemannianManifoldsWithConvexBoundary §1.4, §1.5, §2.1, §3.1 | yes | yes | second fundamental form, Weingarten, convexity, regular domains |
| 1.2, 2.3, 2.4, 3.2, 3.3, 5.3, 6.1 | MinimalSurfaces §6.3b | yes | yes | Σ without boundary; used on int Σ |
| 3.3, 5.4 | MinimalSurfaces §6.3c, §6.3d | yes | yes | second variation, stability |
| 6.1 | MinimalSurfaces §3.2 | yes | yes | tangency principle |
| 7.2, 7.5, 9.1, 10.2 | MinimalSurfaces §5.2 | yes | yes | includes varying metrics |
| 7.2, 7.5, 8.5, 9.1, 9.3, 9.4, 10.2 | MinimalSurfaces §7.5 | yes | yes | Riemannian Schoen estimate |
| 7.5, 8.5 | MinimalSurfaces §7.1, §7.2 | yes | yes | positive Jacobi functions |
| 7.5, 10.2 | MinimalSurfaces §7.7, §9.3 | yes | yes | limits of stable surfaces |
| 1.2 | PDE §3.2 | yes | yes | strong maximum principle, Hopf lemma |
| 2.1, 2.2, 2.4, 3.2, 4.1 | PDE §1.4, §1.6, §1.7, §3.1, §4.1, §5.1, §5.2 | yes | yes | embeddings, traces, Campanato, regularity |
| 1.3, 5.4, 7.5 | RiemannianGeometry R5a, R5a.5, R5b | yes | yes | Gauss equation, normal graphs, second variation |
| 2.1 | RiemannianGeometry R6; Surfaces §5.1 | yes | yes | retraction; conformal invariance of energy |
| 1.4 | RiemannianManifoldsWithConvexBoundary §3.3, §3.4 | yes | partly | extension is smooth across ∂M, which R01 contradicts |
| 1.4 | GeometricTopology §1.1 | yes | yes | collars |
| 10.1 | GeometricTopology §1.3.1 | yes | yes | triad with `∂W = ∅`: finitely many critical points, distinct values, closed regular levels, Morse charts |
| 2.1, 4.1 | SobolevMapsBetweenManifolds §4.2, §5.1, §10.1–§10.3 | yes | yes | §10.1 needs a boundaryless source, as 2.1 says |
| 2.1, 2.3 | PseudoholomorphicCurveAnalysis §2.4, §3.2 | yes | yes | Riemann surfaces, ∂̄-regularity |
| 2.3, 10.1 | TeichmullerGeometry §0.1, §0.2 | yes | yes | Beltrami and quadratic differentials; `Diff₀` |
| 3.1 | Poincare3D §9.2 | yes | yes | `Fill_g` for C¹ loops |
| 4.2, 4.3, 6.5 | Poincare3D §9.5 | yes | yes | three-dimensional; 4.2 reads it for any target |
| 5.1, 5.2 | ComplexCurveModuli §0.3, §0.4, §6.2 | yes | yes | flat tori, uniformization, collars |
| 5.3, 6.2, 6.3, 6.5, 7.1, 8.1 | GeometricTopology §8.1 | yes | yes | includes asphericity of irreducible orientable M |
| 7.1 | GeometricTopology §1.7, §8.2, §8.3 | yes | partly | §8.2's Kneser bound assumes spheres separate (question) |
| 8.1, 8.2 | GeometricTopology §8.3 | yes | yes | incompressible surfaces |
| 8.4, 8.5, 9.1 | GeometricTopology §7.1, §7.3, §7.3.1 | yes | yes | cusps; Klein bottles possible if nonorientable |
| 5.4, 8.5, 9.4 | PositiveMass §3.1 | yes | yes | Gauss–Bonnet, oriented surfaces |
| 6.4 | RiemannianManifoldsWithConvexBoundary §4.4 | yes | yes | boundary normal coordinates |
| 7.2, 9.5, 10.1, 10.2 | Varifolds §1.3, §1.4, §4.3, §6.2, §6.4, §7.6, §9.1 | yes | yes | compactness, monotonicity, constancy |
| 7.2, 10.1 | GeometricMeasureTheory §2.4 | yes | yes | coarea |
| 8.4 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | `selberg_lemma`, torsion-free in characteristic 0 |
| 8.1 (Check) | DiffeomorphismGroupsOfThreeManifolds §5.2 | yes (open head) | yes | torus case and Klein-bottle Check |
| 3.1 (Check), 7.2 | GeometricCurrents G5, G6.1 | yes | yes | G6.1 owns the one-sided maximum principle |

Downstream use: §8.5 item 3 (least-area incompressible surfaces in closed hyperbolic M, for CFW Theorem 5.1), 6 clauses: closed hyperbolic M → `TauCeti.HyperbolicMetric` with `CompactSpace`; incompressible → `FundamentalGroup.map` injective; embedded → `Manifold.IsSmoothEmbedding`; isotopic → `TauCeti.SmoothIsotopic`; minimal → `TauCeti.IsMinimalImmersion`; least area in the isotopy class → §7.4 ← §7.3 ← §7.2 (no Lean clause, C06), irreducibility → GeometricTopology §7.3.

Downstream use: §6.6 equivariant sphere theorem (CFW §7.2), 6 clauses: finite smooth action → `MulAction` with `ContMDiff`; closed orientable M → `CompactSpace`, `TauCeti.IsOrientedAtlas`; `π₂ ≠ 0` → `HomotopyGroup.Pi`; embedded sphere → `Topology.IsClosedEmbedding`, `TauCeti.IsLocallyFlat`; essential → `ContinuousMap.Homotopic`; translates equal or disjoint → §6.5 ← §4.3, §6.1, Poincare3D §9.5.

Downstream use: §8.3 (i) in the form of Calegari–Gabai Lemma 1.20, 4 clauses: compact P²-irreducible M with weakly mean-convex ∂M → `IsWeaklyMeanConvex` (§1.1); existence → §7.4 through §1.4 (false as stated, R01; the consumer's totally geodesic hyperbolic boundary is strictly stable, Jacobi operator `−Δ + 2`, so a smooth extension exists there); isotopy → `TauCeti.SmoothIsotopy`; one-sided alternative → §7.4.

Overlap check: read DiffeomorphismGroupsOfThreeManifolds and MeanCurvatureFlowDictionary (open heads), MinimalSurfaces (main, and the small-correction revision touching it), SeifertFiberedSpaces and SuturedManifoldsAndTautFoliations (open heads, by search), Poincare3D and GeometricTopology (main). Shared objects and their owners: strict mean convexity → MeanCurvatureFlowDictionary §6.1 (cited); torus case of Freedman–Hass–Scott → DiffeomorphismGroupsOfThreeManifolds §5.2 (earlier; §8.1 here is the general theorem); Plateau discs with `π₂ = 0` → Poincare3D §9.3 (a case of §3.1, cited); topological Dehn, loop and sphere theorems → GeometricTopology §8.1 (cited). Nothing else is shared.

Source independence: 31 passages compared with 6 sources (CHMR, CdL, CFW, CHR, DLP, Ketover), plus an 8-word-run comparison of the whole README; nothing is shared beyond statement-forced phrases (longest 10 words, CHMR Theorem C). Largest share: CHMR, 26 of about 92 locators. Contents compared with CHMR §§1–7: independent (only Layer 9 draws on it, in another order, with 9.5 after Layer 10's min-max).

Research link: Layers 8–9 supply the least-area incompressible surfaces in closed and cusped hyperbolic manifolds and orbifolds that Calegari–Freedman–Walker (JAMS 2010, Theorem 5.1, §5.3, Lemma 5.7) use, and Layer 6 the equivariant Dehn, loop and sphere theorems of their §7.2; §7.5 feeds Calegari–Gabai (JAMS 2006) Lemma 1.24. This rests on the README and on CFW, read at §5.3 and §7.2.

Scope: mainstream mathematics — Schoen–Yau (Ann. Math. 110, 1979), Meeks–Yau (112, 1980), Sacks–Uhlenbeck (113, 1981), Meeks–Simon–Yau (116, 1982), Freedman–Hass–Scott (Invent. Math. 71, 1983), CHMR (Trans. AMS 369, 2017), Colding–De Lellis (Surveys Diff. Geom., 2003); Annals venues confirmed by JSTOR DOI records, FHS by its Springer DOI.

## Not verifiable

- SU1, MY1, MSY, HS: their DOIs resolve to JSTOR records (1971131, 1971088, 2007026, 2001111), a host in no licence class; sampled 4.1, 6.1, 6.3 and 7.3 were not checked against them.
- FHS, MY2, Hildebrandt: Springer DOIs, paywalled; sampled 3.2, 6.1 and 6.4 were not checked against them.
- Alt: the sources service found no legal copy; Osserman and Gulliver (Annals) were not fetched; sampled 3.3 was not checked against them.
- SY, SU2, MY3, MY4, Morrey, Uhlenbeck, Waldhausen, Dunwoody, Smith (thesis), Pitts (monograph), Calegari–Gabai: not fetched (paywalled journals, a monograph, an unpublished thesis); their locators lie outside the sample.

Automatic checks set aside as false positives: the flag on a local instance in the signatures of the two hyperbolic theorems. They install the metric of a `TauCeti.HyperbolicMetric` exactly as the pinned Tau Ceti API does (`HyperbolicMetric.HasFiniteVolume` and the field `complete`), and an instance binder would separate the bundle's metric from g.

## Source issues

- **Misprint** in CHMR at §4, p. 8: the source says `g_Ψ` is the hyperbolic metric for `1/2 ≥ z ≥ 1`; it should be `1/2 ≤ z ≤ 1`; affects nothing.
- **Misprint** in CHMR at Proposition 9 (proof), p. 11: after the degree-2 case the second case is "degree larger than 3"; it should be at least 3; affects nothing.
- **Gap** in CFW at §5.3, p. 33 (paragraph before Lemma 5.7): the source takes a least-area surface in a finite manifold cover, disjoint from or equal to each deck translate, and says it covers an orbifold representative of `S_k`; that needs invariance under the lifted surface's stabiliser, which is not argued; affects the proof.

## For the human reviewers

- none
