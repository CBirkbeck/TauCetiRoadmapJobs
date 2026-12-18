# TARGET-EntireCurvesAndGeneralTypePartIII: triage report

**Verdict:** `part-ii`. Name EntireCurvesAndGeneralTypePartIII (kept). Base EntireCurvesAndGeneralType. Brief: `packages/EntireCurvesAndGeneralTypePartIII/target.md`.

## What was read

- **The full filed text.** The job brief quotes the issue truncated. The full body of board issue #37103 (TauCetiProject/TauCetiRoadmapJobs) was read: §§12–16, the "Owned elsewhere" list, Notation, "Not in this part", "Why", Known sources and Licence.
- **The open targets the brief lists, read in full where they could overlap:**
  - #37104 (EntireCurvesAndGeneralTypePartIV);
  - #38169–#38172 (EffectiveBombieriLangAndLangVojta, Parts I–IV);
  - #38397, #38399–#38401 (HeightBoundsForVarietiesWithGoodReduction);
  - #37967–#37969 (EffectiveVojtaInequalities);
  - #38461–#38464 (HeightsOfPointedCurvesAndConductorInequalities).
  - Each was searched for plurisubharmonic, viscosity, Hörmander, ∂̄, mollifier, peak, bump, branched cover, supersolution, φ_min and this roadmap's name.
- **The base parts' designs:**
  - DESIGN-EntireCurvesAndGeneralType: the latest text, the FIX-DESIGN round-2 output, with the same labels as the submitted #38246. Read: Conventions, Layers 3, 4 and 6, Downstream consumers, Scope and ownership, supplier contracts.
  - DESIGN-EntireCurvesAndGeneralTypePartII (#38433): Conventions, Layer 8, Downstream consumers, Scope and ownership.
  - The Part II triage brief `packages/EntireCurvesAndGeneralTypePartII/target.md`, as the model for this brief.
- **Roadmaps on main:**
  - SingularHermitianMetricsAndL2Methods (nested under RiemannHypothesisForDirichletLFunctions): Conventions, §§0.1–0.3a, 1.2, 3.1, 3.2, 3.7, 3.8, 3.8a, 9.1, Downstream consumers, Scope and ownership, supplier contracts.
  - PDE §§3.1, 3.4.
  - ComplexKahlerGeometry §§3.5, 6.1.
  - DifferentialGeometry §10.2 and its library list.
  - ComplexHessianEquations, scope line.
  - HamiltonJacobiAndConservationLaws, scope line.
  - CapacityAndFinePotentialTheory, Conventions and scope.
  - OptimalTransport, the viscosity Monge–Ampère paragraph.
- **Open roadmap pull requests:**
  - `roadmaps grep` for: viscosity, "viscosity sense", plurisubharmonic with viscosity, Monge–Ampère with viscosity, circled or circular mollifier, "bump property", "peak function", "branched cover", "disc form", plurisubharmonic, Hörmander, mollifi, "Lebesgue density", "peak section", Monge–Amp, "polynomial growth".
  - `roadmaps show PDE --pr 3027` for PDE §3.2a.
  - `roadmaps show FlatLevelSetsInPhaseTransitions` (#7207) for its §1.1.
- **Board packages.** The board's index of packages under review lists none, and the board folder has no other package on these objects.
- **Libraries at the pins.** Tau Ceti and Mathlib were searched for:
  - subharmonic and plurisubharmonic;
  - Weyl's lemma;
  - Poisson integral;
  - Sard and Morse–Sard;
  - removable singularities and Riemann extension;
  - matrix AM–GM (no lemma found);
  - Lebesgue density and differentiation of measures;
  - measurable hulls.
- **The merge order.** It has no entry for the family, nor for SingularHermitianMetricsAndL2Methods, PDE, ComplexKahlerGeometry or DifferentialGeometry; all are on main.

## What was found

### No duplicate, no merge

- **Viscosity Monge–Ampère bounds.**
  - No roadmap or library defines a viscosity lower bound for the complex Monge–Ampère determinant, or plurisubharmonicity in viscosity form.
  - ComplexHessianEquations (scope paragraph) puts pluripotential theory, viscosity solutions and subsolution theory outside its scope.
  - SingularHermitianMetricsAndL2Methods (Scope and ownership, "Not in this roadmap") excludes Monge–Ampère operators on singular weights and capacities.
  - HamiltonJacobiAndConservationLaws excludes second-order equations in the viscosity sense.
  - OptimalTransport's `TauCeti.IsMongeAmpereViscositySolution` is the real Monge–Ampère equation for convex functions.
  - FlatLevelSetsInPhaseTransitions §1.1 (#7207) has continuous viscosity-harmonic functions, two-sided: a neighbour of (6), not an owner.
- **The bump property, the cone statements and the cover statements.**
  - No hit anywhere for the bump property, for (54)–(56), (58), or for (25)–(29).
  - "branched cover" hits are topological (BelyiMaps, GeometricTopology, BirmanHildenTheory, …) or are this family.
- **The open targets.**
  - #37104 (Part IV) consumes §12(a)–(c), (58), §16(b) and (29). It states them as owned here.
  - #38170 §8(b) is an L² existence statement for "cover data" over ℂ^n with effective weights. It comes from another folder of the source repository (P/MilnorWoodMethod/GoodReductionHeights). Its own text says that it is not among this family's statements and that this part's §16 uses branched covers given by a monic polynomial. Different objects, so no merge.
  - The other open targets do not mention plurisubharmonic functions, ∂̄ or Monge–Ampère.

### Ownership of the general facts the filed text uses

- **SingularHermitianMetricsAndL2Methods** owns:
  - §0.1, plurisubharmonic functions with values in [−∞, ∞), defined by the sub-mean property along holomorphic discs, with the equivalence to subharmonicity on complex lines;
  - §0.3(a), regularisation by a radial mollifier, smooth, plurisubharmonic and decreasing to u;
  - §0.3a(a), the Riesz representation on balls;
  - §1.2, the uniform Skoda statement (α(n, A), C for u ≤ 0 on B(0, 2) with ∫(−u) ≤ A);
  - §3.7(a), the weighted sub-mean inequality;
  - §3.8, Hörmander's estimate with the datum measured by the Levi form, for φ plurisubharmonic of class C² on a pseudoconvex Ω with a continuous plurisubharmonic exhaustion;
  - §3.2, the twisted Bochner–Kodaira–Nakano inequality;
  - §9.1, peak sections.
  - Hence correction 5 (the comparison clause, the circled versus radial mollifier) and the Boundaries.
  - Part I's §3(d) exhaustion is smooth, so Part I's pseudoconvex sets satisfy §3.8's hypothesis.
- **Tau Ceti, pinned:**
  - Weyl's lemma in every dimension, `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` (Analysis/InnerProductSpace/Harmonic/Weyl.lean);
  - the one-variable ∂̄ form `TauCeti.HasWeakConjWirtingerDerivOn.exists_differentiableOn_ae_eq` (Analysis/Complex/Wirtinger/Weyl.lean);
  - the Poisson integral of a ball, `TauCeti.ballPoissonIntegral` and `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (Analysis/PDE/PoissonIntegral/Ball.lean);
  - the flat Morse–Sard theorem, `TauCeti.addHaar_image_criticalPoints_eq_zero` (Analysis/Calculus/Sard/OutermostStratum.lean), stated on a set U for maps C^k at each point, with k > dim E − dim F;
  - continuous subharmonic functions only (`TauCeti.SubharmonicOn`);
  - the Riemann extension only across a coordinate hyperplane (`TauCeti.exists_analyticOnNhd_prod_eqOn`).
  - Hence corrections 2–3.
- **PDE §3.2a** (upper semicontinuous subharmonic functions) is only in open pull request #3027, although CapacityAndFinePotentialTheory on main already cites it.
- **ComplexKahlerGeometry §3.5** plans `riemann_extension` on open subsets of ℂ^n, used in (26).

### The base designs

- **Part I.**
  - Its Downstream consumers paragraph lists this part's planned uses: §3(a)(i)–(iii), §3(b)(i), §3(c)(ii), §3(d), §4(b)(ii)–(iii), §4(f), §6(a)(i), §6(a)(iii) and §6(b).
  - §6(b) (step 24) is missing from the filed "Owned elsewhere"; correction 10 adds it.
  - Its Boundaries name "the further forms of plurisubharmonicity that EntireCurvesAndGeneralTypePartIII is planned to use (in disc and viscosity form)" as not in Part I.
- **Part II.** Its Downstream consumers list §8(a), §8(b), 8.1, (43)(i) and (43)(iv) for this part. Its Boundaries say that this part owns the semicontinuity and the Monge–Ampère bound of φ_min,δ.

### Filed labels and the base designs' sections

| Filed citation | Design section |
|---|---|
| Part I §3(a) | Scope and ownership (pinned Tau Ceti declarations) |
| Part I §3(b)(i) | 3.1 |
| Part I §3(c)(ii) | 3.2 |
| Part I §3(d), pseudoconvex | 3.3 |
| Part I cones, pts, T_y, frames, F_χ | 4.1 |
| Part I §4(a), Gram, FS | 4.2 |
| Part I §4(b)(i)–(vii) | 4.3 |
| Part I curvature fields | 4.4 |
| Part I scale-invariant, Φ, ω, §4(d) | 4.5 |
| Part I §4(f) | 4.6 |
| Part I §6 data, branches, ρ_a | 6.1 |
| Part I §6(a), §6(b) | 6.2 |
| Part II §8(a), §8(b), §8(e) | 8.2 |
| Part II (43)(i)–(iv) | 8.3 |
| Part II §8(f), 𝒯_y, det_FS | 8.1 |

## Filed statements against the development

Every filed statement was compared with the Lean statement at its locator. The witnesses are lines of the worker's extractions:

- AAC26 HolomorphicPeakFunctions/Space.lean (the recorded fetch):
  - class P, line 26; disc form, line 29; viscosity form, line 32; pseudoconvex, line 35;
  - det ≥ c, line 48; the viscosity bound, line 51; circled mollifier, line 54; w_s, line 57; the lower weighted integral, line 59;
  - (4) line 88, (5) line 91, (6) line 96, (7) line 102, (8) line 105, (9) line 109, (10) line 113, (11) line 116, (12) line 121, (13) line 130;
  - admissible triples, line 134; (14) line 138, (15) line 146, (16) line 150, (17) line 154, (19) line 158, (20) line 163;
  - the bump property, line 168; (21) line 175; (22) line 178.
- AAC26 HyperbolicCones/Brody.lean: (54) line 22, (55) line 26, (56) line 30, (57) line 34, (58) line 38.
- AAC26 HyperbolicCones/EqnRoot.lean: the branch conditions, lines 29–45; step 23, line 52; step 24, line 58; (25) line 62, (26) line 71, (27) line 75, (28) line 80, (29) line 86.
- AAC26 AnalyticStepProofs/SpaceField.lean line 229: the constant of (58), c·e^D·abs(χ(t₀))^(2(n+1)) ≤ Gram(F_χ(t₀)).
- AAC26 PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean, lines 9–51 and 90–96: the implications between steps.
  - Step 25 takes steps 1, 3, 4, 16, 23, 24, so the development uses Part I §6(b).
  - Step 9 takes steps 1, 2, 5.
  - Step 14 takes steps 1, 12, 13.
  - Step 19 takes steps 1, 3, 4, 16, 17, 18.
  - These support the outlines of correction 6.
- AAC26 AnalyticStepProofs/BirationalData.lean, lines 16–41 and 66–70: the step numbers 4–29 and 54–58, each matched to its statement.

All agree with the filed text, with three harmless differences:

- (58) and §16(b): the filed text adds B(t, r) ⊆ U, which the development does not ask. The condition passes to smaller polydiscs, as the filed text says.
- (8): the filed text adds that Λ is positive, which holds for n ≥ 1 and c > 0 (all eigenvalues are positive). The development has no n ≥ 1 hypothesis; for n = 0 both sides are 0.
- (20): "positive outer measure" is the development's `volume G ≠ 0` on an arbitrary set, which is the outer measure.

All locators of the filed text, file and line, were checked against the extractions; each points at the stated theorem.

## Checks recomputed

- **§12(d).**
  - The matrix lemma in both directions, including the three converse cases.
  - For n = 1 it reads Lev ≥ c.
  - For n = 0 or c ≤ 0 the condition is empty.
- **(54).** If −c is not a critical value of f on pts, the constant g = c works.
  - The critical points of f on pts near aχ(t) are those t with D(f∘χ)(t) = 0, because f is scale-invariant and (a, t) ↦ aχ(t) has image T_(aχ(t)).
  - So the critical values form a null set, by `TauCeti.addHaar_image_criticalPoints_eq_zero` on finitely many charts over the compact unit slice.
- **(58).**
  - On the line t₀ + ζM_j, Part I §4(d)(iii) with B = F_χ gives Lev(ψ; t₀; M_j) = ω(y₀; V_j), with V_j = Σ_k M_jk∂_kχ(t₀).
  - Gram(y₀, V_1, …, V_n) = abs(det M)²·Gram(F_χ(t₀)), since (y₀, V) = F_χ·diag(1, Mᵀ).
  - Gram > c⁻¹·Gram(F_χ(t₀)) ≥ e^D·abs(y₀)^(2(n+1)) ≥ e^(−φ̃(y₀))·abs(y₀)^(2(n+1)), because φ̃(y₀) = φ_min,δ(y₀) ≥ −D.
  - Then (56) gives the contradiction.
- **(55).** The three regions of the route:
  - where φ − ψ′ ≥ sL, ψ ≤ φ, so y lies in S′ and χ ≥ ψ − s·log 2;
  - in the middle region, ω_(δ,χ) ≤ (2b − e^(−L)κ/(4s))·FS < 0 when 8bs < e^(−L)κ.
- **(17).**
  - (d/dt)v(ty) = 2·Re Σ_j ∂_jv(ty)y_j, so Re P = v.
  - ∂̄P(y)(u) = 2∫_0^1 t·H(ty)(y, u) dt, with abs(H(a, b)) ≤ Λ·abs(a)·abs(b).
  - So abs(∂̄P(y)(u)) ≤ Λ·abs(y)·abs(u) ≤ nΛ·‖y‖_∞·‖u‖_∞.
- **(20).**
  - The polydisc of radius 2s has volume π^n·4^n·s^(2n), which gives c = λ*(G)/(2·4^n·π^n).
  - The density step: B(z, εs) ⊆ B(y, 2s) has the fraction (ε/2)^(2n).
- **(22).**
  - abs(ψ − Re L_i) ≤ (K/2)·abs(z − y_i)² ≤ nK/(2τm) on the support.
  - So both weights change by factors in [e^(−nK/2), e^(nK/2)], and the constant C·e^(nK) closes.
- **(27).** With C′ = C + 2C₂₅: C′·∫abs(∂̄G)² ≤ τm·‖G‖² (disjoint supports), ‖G‖² ≤ ‖G − h_β‖² (orthogonality), and τm·‖G − h_β‖² ≤ C₂₅·∫abs(∂̄G)². Together these give τm·‖G‖² ≤ (τm/2)·‖G‖², which is absurd for G ≠ 0.
- **(29).**
  - W = m·w + τm·ℓ ≤ mA + j·ℓ − bm·log abs(X/Δ^e)² with j = ⌈m(a + τ)⌉.
  - abs(X/Δ^e) ≥ 1, so the Δ^(E₂₈)h_i have polynomial growth.
  - E = E′₂₈ + e₂₆·deg Δ, independent of m.
  - Independence passes through Δ ≠ 0 on Z.pts.
- **The Checks.**
  - §13: w = abs(z)², with w_s(y) = abs(y)² + s²∫ρ·abs(ζ)², Lev = 1, and (8) giving Lev ≥ 1.
  - §14: ∫abs(z̄)²e^(−abs(z)²) = π and 2∫e^(−abs(z)²) = 2π.
  - §15: v = l·abs(z)² and a constant h.
  - §16: the trivial cover. The Levi matrix of ℓ has eigenvalues (1 + abs(ξ)²)^(−1) (n − 1 times) and (1 + abs(ξ)²)^(−2), so w = a·ℓ has local determinant bounds. The polynomials of degree ≤ D in n variables have dimension about D^n/n!.

## Sources

- **AAC26 only**, the key used by Parts I and II. The recorded fetch in `sources.toml` is AH/HolomorphicPeakFunctions/Space.lean, the definitions and steps 4–22.
- **Already cached from the earlier parts' jobs:** Cone.lean, Brody.lean, EqnRoot.lean, BirationalData.lean and ConeConditionPtsConditionCondition.lean.
- **This job fetched 27 proof files**, each through `sources fetch` into its own scratch manifest.
  - 25 were read: Shift.lean, FormHeightToCone.lean, FormHeightPts.lean, SpaceField.lean, EqOrNeCircleAverageConst.lean, ExistsSpaceHball.lean, VolumeBall.lean, EqZeroOrPosBBound.lean, HdetMatrix.lean, HconvBall.lean, BallBoundToNNReal.lean, ContDiffHasCompactSupport.lean, HbasicHsupp.lean, IndicatorClosedBall.lean, ContDiffOnDetIdentity.lean, DifferentiableOnConstENNReal.lean, ContDiffFderiv.lean, ExpENNReal.lean, EqZeroOrPosNonemptyOfMeasureNeZero.lean, HlengthBall.lean, BallNonnegToNNReal.lean, RootHdisc.lean, ArithmeticHyperbolic2.lean, AndEventuallyGeAtTop.lean, TotalDegr.lean. None contains `sorry`, `admit` or an `axiom`.
  - 2 were refused as "an unrecognised file, not a document": PlurisubharmonicWeights/DifferentiableOnConstHM.lean (the proof of (14)) and PlurisubharmonicWeights/NormIdentityKey.lean (the proof of (26)). This is the known quirk of this repository, seen for two files in the Part II triage. The statements of (14) and (26) were read in Space.lean and EqnRoot.lean, and the work is certified under AAC26, so nothing was requested.
- `needs-references.toml` was not written: no text is missing.

## Why the verdict

- **Not a duplicate.** No roadmap, pull request, package or library owns the viscosity Monge–Ampère bounds, the bump property, the cone statements (54)–(58) or the cover statements (25)–(29). The general facts that are owned elsewhere are imported (corrections 2–5).
- **Not a merge.** No open target or design plans these objects. Parts I, II and IV are supplier and consumers, and #38170 has different objects.
- **`part-ii`.** The target continues the family in the same direction, from Part II's φ_min,δ to sections on Part I's branched cover. It owns no definition of the earlier parts. The base is Part I, as in Part II's triage and in the convention of other multi-part families on the board (AnalyticNumberTheoryPartIII has Base AnalyticNumberTheoryPartI).
- **Name kept.** EntireCurvesAndGeneralTypePartIII exists nowhere except this job's package folder.

## Untrusted text

No passage of the issue, the other targets, the roadmaps or the fetched files asked for any action outside this job.
