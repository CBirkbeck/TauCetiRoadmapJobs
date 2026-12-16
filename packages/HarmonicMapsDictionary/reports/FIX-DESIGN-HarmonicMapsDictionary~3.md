# FIX-DESIGN-HarmonicMapsDictionary~3: repair report

One review: `REV-DESIGN-HarmonicMapsDictionary~2`, with two findings (F01, F02), three small
corrections (C01–C03), no format note and one question for the author. I checked every item
against the cited texts, the sibling roadmaps on main and at their open heads, and the pinned
Tau Ceti. All five items hold and are applied. Files edited:
`packages/HarmonicMapsDictionary/design/README.md`, `design/plan.json` and `sources.toml` (two
locator strings).

## REV-DESIGN-HarmonicMapsDictionary~2/F01 (P2) — applied

Old → new: 3.4 opens "Let Σ be a connected Riemann surface". The cited fact now holds "on the
interior of Σ", with its derivation (C03). New negative-control Checks: the reviewer's two discs and
a boundary witness. 5.1 (c): "from a connected surface". 5.2's g_u sentence: "with u nonconstant
on a connected closed surface".

### Evidence for F01

- The reviewer's instance is right. On Σ = D ⊔ D, f = (inclusion into ℂ) ⊔ (constant) has Φ = 0,
  is harmonic and is not constant. But df = 0 on the second disc, so f is not immersive off a
  discrete set. SS26 Remark 2.5 argues from the zeros of one holomorphic section (SS26 line 511),
  which needs a connected surface. RiemannianGeometry/MinimalSurfaces §6.3b opens with "Let Σ be a
  connected Riemann surface without boundary" (its README line 1434 on main).
- Repairing the sentence, not only the line: with "connected" added, 3.4 still claimed the
  branched-immersion property on a surface *with* boundary, and that is false too. On the closed
  unit disc take g′(z) = exp(−s^(1/2)) sin(s^(1/4)) with s = 1/(1 − z) and principal branches.
  - Re s ≥ 1/2 off z = 1, so Re s^(1/2) ≥ abs(s)^(1/2)/√2 and abs(Im s^(1/4)) ≤ abs(s)^(1/4).
    This gives abs(g′) ≤ exp(−abs(s)^(1/2)/√2 + abs(s)^(1/4)). At s = 10⁴ (z = 0.9999) the bound
    is e^(−60.7).
  - Every z-derivative is exp(−s^(1/2)) times sin and cos of s^(1/4), with coefficients that are
    Laurent polynomials in s^(1/4), since d/dz = s² d/ds. So g is C^∞ up to the boundary,
    holomorphic, minimal into the flat ℂ and not constant.
  - Its critical points 1 − (nπ)^(−4) (n = 1: 0.98973) accumulate at the boundary point 1, which
    is critical too. So no discrete branch set exists.

  The README now states the branched-immersion property on the interior, which is all that SS26
  Remark 2.5 and MinimalSurfaces §6.3b give, and records the witness as a Check.
- Pattern sweep (connectedness used through "nonconstant"):
  - 5.1 (c): reviewer-named. On D ⊔ D, the identity on one disc and a constant point of S¹ on the
    other satisfy 5.1 (b), are weakly conformal and are not constant. Now "connected surface".
    KS24b §2.4 (p. 15, line 658) takes "a connected compact surface with boundary".
  - 5.2, the paragraph after the definitions: for constant u, g_u = ½abs(du)²g = 0, so the "number
    of eigenvalues below 2 of g_u" means nothing, while ind_S = 0 (first Check of 5.2). The
    sentence now asks for u nonconstant on a connected closed surface, where du vanishes only at
    isolated points (∂u is holomorphic, SS26 Definition 2.3; KS24b §2.3 line 631).
  - Already connected: Summary 4, 1.3, the 5.1 Check "Let M be connected", 5.2 (b). Closed
    surfaces of genus g ≥ 2 (3.1, 3.3) are connected by definition of the genus. The 5.2 bullet
    "components of a nonconstant u lie in the 0-eigenspace" holds for every u.
- plan.json: in 3.4 the statement and the hypotheses changed, and tests `two_discs` and
  `boundary_accumulation` were added. In 5.1 the statement (c) changed. In 5.2 the test
  `closed_surface_ks24b` changed.

## REV-DESIGN-HarmonicMapsDictionary~2/F02 (P2) — applied

Old → new: 7.3: "on a ball in R(u), u = ι ∘ f" became "every regular point p has a ball B_r(p),
one whose image lies in a geodesic …, on which u = ι ∘ f", larger balls excepted (Checks).
Summary 3: "On a regular ball" became "Near each regular point". New tripod sub-Check: the
0.95-disc.

### Evidence for F02

- Recomputed the reviewer's instance. Re z^(3/2) = abs(z)^(3/2) cos(3θ/2) vanishes on
  θ = ±π/3, π. The points are 1 (θ = 0) and 0.342·e^(±7πi/18) (θ = ±70°), one in each sector. Then
  abs(0.342e^(i70°) − 1)² = 1 + 0.116964 − 0.233942 = 0.883022 < 0.9025 = 0.95². Also
  0.342^(3/2) = 0.2000 and cos 105° = −0.2588, so the distances from the vertex are 2/3 and
  (2/3)(0.0518) ≈ 0.035. The disc misses 0, so it lies in R(u) = ℂ ∖ {0}, but its image meets three
  prongs and lies in no geodesic.
- The repaired sentence holds. The ball of the definition has u(B_r(p)) ⊆ ι(I), so u = ι ∘ f with
  f = ι⁻¹ ∘ u, which is harmonic by 2.3's ι ∘ f Check. At p = 1 every r ≤ √3/2 (the distance from
  1 to the rays ±π/3) works, and every r > √3/2 meets both rays and fails. On overlaps of two such
  balls, ι′⁻¹ ∘ ι is t ↦ ±t + c on f(each component), or f is constant there. So ∇u = ±df is still
  well defined on R(u), as HWZ26 says after Definition 5.3 (p. 17, line 777).
- Pattern: the tripod regularity Check ("near a point of a ray … for a local branch") is local
  already. 1.2's and 2.3's ι ∘ f Checks assume a global factorisation as a hypothesis. plan.json:
  the 7.3 statement changed and test `tripod_large_disc` was added.

## REV-DESIGN-HarmonicMapsDictionary~2/C01 (small correction) — applied

Old → new: 7.3 "HWZ26 Remark 5.13 and Theorem 5.15, p. 20" became "HWZ26 Remark 5.13, p. 19, and
Theorem 5.15, p. 20". The page-19 locator was also added to the plan's 7.3 locator and to the
HWZ26 locator in `sources.toml`.

Evidence: Remark 5.13 is at HWZ26 line 864, between the page
markers 19 (line 833) and 20 (line 899). The running heads match the markers.

## REV-DESIGN-HarmonicMapsDictionary~2/C02 (small correction) — applied

Old → new: "The least-area annuli and tori of DiffeomorphismGroupsOfThreeManifolds §5.2 are instances
of 3.3" became "The least-area tori … are instances of 3.3; its least-area annuli, open annuli
whose compact subannuli minimize area for their boundary, are a non-compact analogue outside 3.3's
closed surfaces".

Checked at the head of that roadmap's pull request: §5.2 defines properly embedded open annuli.

## REV-DESIGN-HarmonicMapsDictionary~2/C03 (small correction) — applied

Old → new: "That a nonconstant minimal map is a branched conformal immersion is cited (SS26 Remark
2.5)" became a derivation. f_z is holomorphic and has isolated zeros (SS26 Remark 2.5). Near a
zero, f_z = z^k ψ with ψ(0) ≠ 0, as in MinimalSurfaces §6.3b. Then f*h = 2h(ψ, ψ̄)abs(z)^(2k)abs(dz)².

Verified: for weakly conformal f, h(f_z, f̄_z) = ½h(f_x, f_x).

## Question for the author (4.2, last Check)

The reviewer's doubt is right: multiplying v ∈ W^(1,2)_0(Ω) by cutoffs converges only under a
Hardy-type control of ∫abs(v)²abs(∇η_k)². The Check now uses the reviewer's route:
v_k = P_u(F ∘ φ_k), with φ_k ∈ C_c^∞(Ω, ℝ^L) → v and F bounded, smooth, equal to the identity on
the ball of radius ‖v‖_∞. The steps:

- d(P_u w) = (DP(u)du)w + P_u dw.
- ∫_Ω abs(du)² abs(F ∘ φ_k − v)² → 0 by dominated convergence.
- The Gram matrices of Q_u converge, so negative definiteness passes to the approximations.

The route needs E(u; Ω) < ∞. KS24 assumes it: §2 takes M closed and u ∈ W^(1,2)(M, N), KS24
line 464. Without it, Q_u need not be defined on KS24's space. So the sentence before the Checks
now says "when E(u; Ω) is finite, as on KS24's closed M". The plan's api
`TauCeti.energyIndexOn_eq_W120` matches. Computed instance: equator u of S² on S¹,
Ω = S¹ ∖ {p}, v = sin(θ/2)e₃. Q = π/4 − π = −3π/4 in both forms.

## Checks run

- Dependency check (`gate --candidate … --only HarmonicMapsDictionary`), after the edits:

  ```
  candidate: HarmonicMapsDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
  depcheck: 36 roadmaps, 140 edges, 0 problem(s)
  ```

  No UPWARD or CYCLE line. The edge count is the same as the review's run before the edits.
- Plan validation (`lanes.design.validate_plan`): `[]`. Summary: "design of HarmonicMapsDictionary:
  7 layers, 20 targets, 102 tests, 1 gap (1 for suppliers)". The three new tests are `two_discs`,
  `boundary_accumulation` and `tripod_large_disc`. The one gap is the planned CATZeroSpaces §6.4
  addition (`four-point-cat-zero`), which is unchanged.
- `roadmaps resolve` (main ea07cc6, 319 open heads): the one lead is "358: CATZeroSpaces §6.4:
  CATZeroSpaces has no 6.4". This is expected: it is the id of the supplier addition. On main,
  CATZeroSpaces Layer 6 still ends at 6.3. No Lean names were reported.
- `Suggested.lean`: a design has none, so no elaboration and no `#check` comparison were run.
- Line widths: no changed line exceeds 100 characters.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | RiemannianGeometry/MinimalSurfaces §6.3b | yes | yes | u_z = z^k ψ, ψ smooth, ψ(0) ≠ 0, B closed discrete; its route (chart, ∂_z̄ u_z + C u_z = 0, similarity principle) does not use m ≥ 3 |
| 3.4 | Poincare3D §9.5 | yes | yes | unchanged |
| 5.1 | DifferentialGeometry 12.5; PDE §3.2; RiemannianGeometry R5e | yes | yes | unchanged citations; only (c) changed |
| 5.2 | RiemannianGeometry R5c, R5e | yes | yes | unchanged citations |
| 4.2 | RiemannianGeometry R5c | yes | yes | unchanged; the Check's route uses only W^(1,2) facts of 4.1's needs |
| 7.3 | ContinuumRandomTrees §1.1 | yes | yes | unchanged |
| Downstream consumers | DiffeomorphismGroupsOfThreeManifolds §5.2 | yes (open head) | yes | consumer mention only, no edge |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.4 standing hypothesis | D ⊔ D with inclusion ⊔ constant; connected D with z ↦ z² | Φ = 0 and nonconstant, but df = 0 on an open disc; z²: f_z zero only at 0 | false without connectedness | F01 |
| 3.4 normal form f*h = 2h(ψ, ψ̄)abs(z)^(2k)abs(dz)² | identity of ℂ; z^d; (z², z³) | k = 0 and 2·½ = 1; 2h(ψ, ψ̄) = d²; 2h(ψ, ψ̄) = 4 + 9abs(z)² with k = 1 | matches the first two Checks | C03 |
| 3.4 at the boundary | g′ = exp(−s^(1/2)) sin(s^(1/4)) on the closed disc | Re s = ½ at z = −1, i; zeros 1 − (nπ)^(−4), n = 1: 0.98973; bound e^(−60.7) at s = 10⁴ | claim false at ∂Σ; holds on the interior | F01 |
| 5.1 (c) | D ⊔ D, identity ⊔ constant point of S¹ | ∂_ν x = x on one disc and ∂_ν u = 0 ∥ u on the other; Φ = 0 | nonconstant, but not a branched immersion | F01 |
| 5.2 g_u sentence | constant u on S²; identity of S² | g_u = 0 but ind_S = 0; abs(du)² = 2, g_u = g, eigenvalues 0, 2, 2, 2, 6, one below 2, ind_S = 1 | needs u nonconstant | F01 pattern |
| 7.3 factorisation | tripod, B_0.95(1); B_r(1) with r ≤ √3/2 | squared distance 0.883 < 0.9025; distances from the vertex 2/3 and 0.035; distance from 1 to the rays = 0.866 | false on the large disc; holds on the ball of the definition | F02 |
| Summary 3 | same | same | follows 7.3 | F02 |
| 7.3 page | HWZ26 page markers | Remark 5.13 at line 864, pages 19 and 20 start at lines 833 and 899 | p. 19 | C01 |
| Downstream §5.2 | open annulus A ⊆ L_C(α); least-area torus | annulus non-compact, compact pieces with fixed boundary; torus closed and minimizing in its homotopy class | only the tori are instances of 3.3 | C02 |
| 4.2 index comparison | Ω = S¹ ∖ {p}, equator, v = sin(θ/2)e₃; Ω = ∅ | Q = π/4 − π = −3π/4 in both forms; both indices 0 for ∅ | holds when E(u; Ω) < ∞ | question |

## Ownership and overlaps

- This round adds no construction. The overlap report lists no open pull request that changes
  this roadmap, and no dropped id. The 3.4 route cites RiemannianGeometry/MinimalSurfaces §6.3b
  (on main) for the local form, so it adds no new owner.
- I did not check ownership against open pull requests beyond the overlap report and
  DiffeomorphismGroupsOfThreeManifolds, which I read at its head for C02.

## For the maintainer

- No name that another roadmap cites has changed. The CATZeroSpaces §6.4 supplier addition is
  unchanged; the package stage writes it.
- 3.4's standing hypothesis is now "connected". A consumer that states minimal maps on a
  disconnected surface must apply 3.4 on each component.
