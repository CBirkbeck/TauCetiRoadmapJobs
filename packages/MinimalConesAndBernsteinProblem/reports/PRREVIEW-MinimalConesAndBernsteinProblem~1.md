# Review of MinimalConesAndBernsteinProblem (pull request #7207 at d33daa9)
**Verdict:** needs changes

**Summary.** There is one finding. The Summary lists the singular-set theorem (Federer's bound, which also gives regularity for `n ≤ 7`) as a headline. It can be stated at the pins with a short regularity predicate, but `Suggested.lean` does not state it, and its docstring does not say it cannot be stated. Every sampled target, Check and worked example whose value I computed came out right, including the README's `ψ'(π/2) = −21/4`, where del Pino–Kowalczyk–Wei have a misprint. There are five small corrections and two format notes, none of them blocking. One point is left for the human reviewers: the most-cited source (Giusti's book) could not be read.

## R01 (P2) — The singular-set theorem is a headline of the Summary, can be stated at the pins, and is missing from `Suggested.lean`

The acceptance test leaves out one of the six headline theorems. That headline is the one the Scope section names as this roadmap's own: Federer's dimension reduction, and through it interior regularity for `n ≤ 7`. The module docstring does not mark it as unstatable. It says only that the forms below are "suggestions, not an exhaustive checklist". The README already proposes names for this theorem in 2.2 and 2.4 (`IsLocalPerimeterMinimizer.mem_reg_iff`, `IsLocalPerimeterMinimizer.hausdorffMeasure_sing_eq_zero`), so a Lean form was intended.

I checked that it can be stated. The following lines elaborate against the pinned Mathlib, the pinned Tau Ceti and this file's own definitions (in a probe file importing this module, `lake env lean`, `sorry` the only warning):

```lean
/-- `∂F` is, near `x`, the graph of a `C¹` function over a hyperplane. -/
def IsRegularBoundaryPoint (F : Set E) (x : E) : Prop :=
  ∃ r > 0, ∃ ν : E, ‖ν‖ = 1 ∧ ∃ φ : E → ℝ, ContDiff ℝ 1 φ ∧
    measureBoundary F ∩ Metric.ball x r =
      {y ∈ Metric.ball x r | inner ℝ y ν = φ (y - inner ℝ y ν • ν)}

theorem federer {Ω : Opens E} {F : Set E} (hF : IsLocalPerimeterMinimizer Ω F) (s : ℝ)
    (hs : (finrank ℝ E : ℝ) - 8 < s) :
    μH[s] {x ∈ measureBoundary F ∩ (Ω : Set E) | ¬ IsRegularBoundaryPoint F x} = 0 := by
  sorry
```

For `n ≤ 7` the value `s = 0` is allowed, and `μH[0]` is counting measure, so this single statement also says that the singular set is empty there. The smallest repair is to add the predicate and this theorem (with a docstring citing 2.4) under a Layer 2 section comment, and to name the predicate in the definition of `reg ∂F` in 2.2. If the author prefers not to state it, the module docstring should name the theorem and say what is missing. I found nothing missing.

## C01 — The coordinate form of Bernstein's theorem follows from the general form in one term

`exists_affine_of_minimalSurfaceEquation_euclideanSpace` is closed by `exists_affine_of_minimalSurfaceEquation_of_finrank_le_seven (by simpa using hm) hu h`. I checked this in a probe file, where it elaborates. So as a target it asks an implementer for nothing beyond 4.4. If it is meant as a sanity check that `MinimalSurfaceEquationAt` unfolds to the written equation, the docstring could say so. Otherwise one of the two statements could be dropped.

## C02 — `IsLocalPerimeterMinimizer.of_tendsto` fixes the open set, while 1.3 lets it vary, and the tangent-cone statement of 1.5 needs the varying form

The prose of 1.3 (line 189) takes `F_k` minimizing in `Ω_k`, where every compact subset of `Ω` eventually lies in `Ω_k`. The Lean statement fixes `Ω_k = Ω`. Blow-ups `(F − x)/r_k` minimize in `(Ω − x)/r_k`, which changes with `k`, so 1.5 cannot use the Lean form. Either state it with a sequence of open sets `Ω' : ℕ → Opens E` and the eventual-containment hypothesis, or say in the docstring that it covers the case `Ω_k = Ω`.

## C03 — The headline of 2.5 has no source locator

2.5 (line 432) gives a route but no source. One that states the theorem is Savin's survey, §1, p. 3 ("the only global minimal surfaces are the hyperplanes in dimension `n ≤ 7`", attributed to Simons; SavinSurvey2010 line 108–109). Giusti, Chapter 17, could be added once checked.

## C04 — Cozzi–Figalli Theorem 6.6 is cited for the monotonicity identity, but it proves only monotonicity

In 1.4 (line 231) the identity with the integral of `⟪ν_F, y − x⟫² ‖y − x‖^{−n−1}` is credited to "Cozzi–Figalli, Theorem 6.6; Maggi, Chapter 28". Cozzi–Figalli's Theorem 6.6 states only that `H^{n−1}(∂E ∩ B_r(x))/r^{n−1}` is non-decreasing, proved by comparison with a cone (CozziFigalli2017 line 1123–1145). Keep that citation for the monotonicity and cite the identity to Varifolds §6.1 and Maggi alone.

## C05 — PDE §9.2's Leray–Schauder step is set up for its own map, not for the minimal surface operator

The existence route of 3.4 (line 551) applies "the Leray–Schauder adapter of PDE §9.2" to `Q_τ u = 0, u = τφ`. PDE §9.2 derives its adapter for one specific map: `v ↦ T(v)` on `C(Ω̄)`, built from divergence-form coefficients `A(x, v(x))`. The minimal surface operator has coefficients that depend on `∇u`. So what 3.4 actually uses is the abstract principle (a compact map whose homotopy solutions are bounded has a fixed point), applied to a map on `C^{1,β}` that 3.4 constructs itself. A sentence would fix this. Cite BanachAlgebras §8.2 (`schauder_fixedPoint`), from which §9.2 derives the principle by radial truncation, and say that the compact map is built in 3.4. The existence theorem itself rests on Gilbarg–Trudinger and is not affected.

## N01 — Lean names and README names do not match in either direction

Nine backticked names in the README are not declared in `Suggested.lean`:
- `isLocalPerimeterMinimizer_of_calibration`
- `IsLocalPerimeterMinimizer.perimeter_ball_div_pow_sub`
- `IsLocalPerimeterMinimizer.ae_eq_halfSpace_of_density_infty_eq_one`
- `isLocalPerimeterMinimizer_cylinder_iff`
- `IsLocalPerimeterMinimizer.mem_reg_iff`
- `IsLocalPerimeterMinimizer.ae_eq_halfSpace_of_isCone`
- `IsLocalPerimeterMinimizer.hausdorffMeasure_sing_eq_zero`
- `IsLocalPerimeterMinimizer.ae_eq_halfSpace_of_isCone_of_monotone`
- `existsUnique_minimalSurfaceEquation_ball`

Write these as proposed names in prose, or declare them (R01 covers two of them). In the other direction, six Lean declarations are never named in the README: `measureBoundary`, `IsHalfSpace`, `IsMonotoneIn`, `MinimalSurfaceEquationAt`, `isLocalPerimeterMinimizer_halfSpace` and `exists_affine_of_minimalSurfaceEquation_euclideanSpace`.

## N02 — Mooney 2024 is in the References but is cited nowhere in the text

Its §5 and §6 (the minimal surface equation in higher dimensions; the Bombieri–De Giorgi–Giusti graph built from solutions on balls) match the route of 5.3 and could be cited there.

## Verified sound

| statement | instances tried | values computed (README side / check side) | result | change |
|---|---|---|---|---|
| 1.1 definition | `F=(1,2)` in `(0,3)` ⊂ ℝ; quadrant; unit disc, chord | `P=2` vs `P(∅)=0`; legs `2t` vs hypotenuse `√2 t`; chord `2sin(θ/2) < θ` | all Checks true | none |
| 1.1 `isLocalPerimeterMinimizer_halfSpace` | `finrank 0` | `‖ν‖=1` impossible, so vacuous; constant field `ν` calibrates otherwise | true | none |
| 1.2 volume bound / `le_volume_inter_ball` | ODE; half-space; `n=1` | `(m^{1/n})' ≥ ω_n^{1/n}/2` gives `m ≥ 2⁻ⁿω_n rⁿ`; half-space `ω_n rⁿ/2`; ℝ: `r = 2⁻¹·2r`, equality | true; Lean form equivalent | none |
| 1.2 perimeter bound | `n=2,3` half-space | `ω₁=2 ≤ π`; `ω₂=π ≤ 2π` | true | none |
| 1.2 cusp Check | `{x₂>√|x₁|}`, `B_r(0)` | area `≤ 2r³/3 = o(r²)` | true | none |
| 1.3 / `of_tendsto` | sin-graph Check; half-lines | limit perimeter `≈ 2·1.216 ≈ 2.43 > 2`; `(k,∞) → ∅` | true; Lean fixes `Ω` | C02 |
| 1.4 monotonicity identity | Varifolds §6.1 with `k=n−1` | `r^{−k−2}|P_{S⊥}(y−x)|² = ⟪ν,y−x⟫²|y−x|^{−n−1}` | matches | C04 (locator) |
| 1.4 Simons density | link `S³(1/√2)²` | `H⁶ = (π²/√2)² = π⁴/2`; `7ω₇ = 16π³/15`; `Θ = 15π/32 ≈ 1.473` | true | none |
| 1.4 disc Check | `P(B;B_r(0))/(2r)` | `0` for `r ≤ 1`, `π/r` for `r > 1` | true | none |
| 1.5 rigidity route | two dilations | `D_x^t∘D_y^{1/t}(z) = z + (1−t)(x−y)` | true | none |
| 1.5 blow-down Check | `{x₁<5}` | `{x₁ < 5/R} → {x₁<0}` | true | none |
| 2.1 split-a-line route | cone `C`, `sr<1` | both sides equal `(C − (1−sr)x)/r` | true | none |
| 2.1 cylinder density | cone `C'×V` | `∫_{|v|<r}(r²−|v|²)^{(k−1)/2}dv` ratio gives `Θ(C')` | true | none |
| 2.2 quadrant Check | corner of `Q` | `P(Q;B_r(0)) = 2r = ω₁r`, ratio `1`, not `C¹` | true | none |
| 2.3 Checks | `n=3` double cone | link circles at latitude `±45°`, not geodesics | true | none |
| 2.4 Federer | `S×ℝᵏ`; reduction | `dim sing = k = n−8`; iterating `s−(n−8)>0` down to a dimension-8 cone with `x≠0` singular | true | R01 (Lean) |
| 2.5 / `ae_eq_halfSpace_of_finrank_le_seven` | `n=0,1,8` | `n=0`: Dirac volume, `measureBoundary=∅`, vacuous; `n=1`: half-lines; `n=8`: Simons region | true | C03 (locator) |
| 3.1 subgraph normal | `u=⟪a,x⟫` | subgraph `{⟪(x,t),(−a,1)⟫<0}`, normal `(−a,1)/√(1+a²)` | true | none |
| 3.1 `Q(‖x‖²)` Check | `ℝ²` | `(1+4|x|²)·4 − 8|x|² = 4+8|x|²`; `Q = 4(1+2|x|²)/(1+4|x|²)^{3/2}` | true | none |
| 3.2 gradient estimate | `m=0,1`; scaling | `m=1`: `|u'| ≤ (M−u(x₀))/R ≤ e^{·}`; `u_λ` leaves both sides fixed | true | none |
| 3.2 route | `w = log v`, `f=1/v` | `Δw = −Δf/f + |∇f|²/f² = |A|² + |∇w|²` | true | none |
| 3.3 linear growth | affine `u`; `C<0`; `m=1` | `C=‖a‖+|b|`; `C<0` unsatisfiable; equation `u''=0` | true | none |
| 3.4 comparison | weak form; `u₁=1−|x|²` | `∫⟨T∇u₁,∇η⟩ ≤ ∫⟨T∇u₂,∇η⟩ ⇔ Qu₁ ≥ Qu₂`; `Qu₁<0`, `u₁>0` inside | true | C05 (route) |
| 4.1 monotone sets | half-space; Simons; `v:G→EReal` | threshold `t⟪e,ν⟫ → ∓∞`; normal `∝(−x,y)`; `F'_+={v=⊤}`, `F'_-ᶜ={v=⊥}` | true | none |
| 4.2 step 3 | polar on `Γ'`, `n=8` | `∫ℓη'/r = (∫_{link}ℓ)·∫η'r^{6}dr = −6(∫_{link}ℓ)∫ηr^{5}dr ≠ 0` | true | none |
| 4.3 / `ae_eq_halfSpace_of_monotone` | `n=8,9` | `n=9`: `S×ℝ` and BDG subgraph monotone, not half-spaces | true | none |
| 4.4 Bernstein | `m=1`; `x₁x₂`; `m≥8`; Lean `finrank 0` | `u''=0`; expression `−2x₁x₂`; false by 5.4; trivial | true | C01 (padding) |
| 5.1 reduced operator | `Φ=a²−b²` | `(ab)⁻³(∂_a(2a⁴b³) − ∂_b(2a³b⁴)) = 8−8 = 0` | true | none |
| 5.2 ODE | derived from weighted `div(∇F/|∇F|)` | `7U + V' + 6cot(2θ)V = 0` gives the README's equation | true | none |
| 5.2 Checks | `ψ₋`, `ψ₊`, `θ=π/2` | `ψ₋`: value `45`; `ψ₊`: `21−66=−45<0`; `36ψ'(π/2) = −189`, so `−21/4` | true (source misprint) | none |
| 5.3 / `exists_minimalSurfaceEquation_simons` | `F̄` vs DKW (3.45); integral; affine test | same argument `(v²−u²)(1+r(1+A|cos2θ|^{λ−1}))`; converges iff `λ>1`; vanishing on spanning cone excludes affine | true | none |
| 5.4 blow-down | `F(Rz)/R` | `≥ R²F₀(z) → ∞` on `T`; `Θ_∞ = 15π/32` | true | none |
| Lean binders | `#check` of all 18 | all instance binders present; `subgraph` needs none | true | none |

- Downstream use: Bernstein's theorem (4.4, `exists_affine_of_minimalSurfaceEquation_of_finrank_le_seven`), 6 clauses: `G` → Mathlib inner product space; `finrank ≤ 7` → Mathlib; `C²` → `ContDiff`; equation → `MinimalSurfaceEquationAt` (Mathlib `gradient`, `Laplacian.laplacian`, `iteratedFDeriv`); subgraph minimizing in `WithLp 2 (G × ℝ)` → 3.1, 1.1, `measureSpaceOfInnerProductSpace`, `WithLp.borelSpace`, `TauCeti.perimeter`; affine → 4.3, 4.1.
- Downstream use: monotone entire minimizers (4.3, used by FlatLevelSetsInPhaseTransitions §4.5), 6 clauses: `E` → Mathlib; `finrank ≤ 8` → Mathlib; minimizer → 1.1 `IsLocalPerimeterMinimizer`; nontrivial → `measureBoundary` (Mathlib `Measure.support`); unit `e`, monotone → 4.1 `IsMonotoneIn`; half-space → `IsHalfSpace`. Route: 1.3–1.5, 2.1–2.4 (GeometricCurrents G6.2–G6.6, Varifolds §6.1), 4.2 (MinimalSurfaces §7.3, PDE §3.2).
- Downstream use: entire minimizers for `n ≤ 7` (2.5, used by FlatLevelSetsInPhaseTransitions §4.4), 5 clauses: as above without monotonicity; route 1.5 and 2.3 (GeometricCurrents G6.5).
- Source locators checked against the text: 16. These are Cozzi–Figalli Prop. 2.4, Lemma 6.1, Cor. 6.2, Thm 6.3, Thm 6.6, Prop. 6.7, Thm 6.8 and Cor. 6.9; Savin survey Thms 4.1, 4.2 and 5.1; Savin 2009, proof of Thm 2.4; del Pino–Kowalczyk–Wei Lemma 3.1 with (3.8)–(3.13), Lemma 3.5, (3.44)–(3.46) and Thms 3.1–3.2. All support the statements as written, except the C04 point.
- Library declarations opened: 18 Tau Ceti declarations in `TauCeti/Analysis/BoundedVariation/{Perimeter, Isometry, Dilation, Hyperplane, Perimeter/Splice, Isoperimetric/Basic, RelativeIsoperimetric, CutByBall/Basic, Compactness, ReducedBoundary/Basic, VariationMeasure}.lean` and `TauCeti/MeasureTheory/Covering/EssentialBoundary/Basic.lean`. Mathlib `MeasureTheory.Measure.support` was printed. The instances on `WithLp 2 (G × ℝ)` were synthesized.
- Cross-roadmap citations resolved: 43 rows (table below). All exist and state what is used; PDE §9.2 only partly (C05).
- Automatic checks: the targeted build passes, with `sorry` as the only warning. Elaborating `Suggested.lean` gives 12 `sorry` warnings and nothing else. The dependency check reports `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`. The scanner's eight undeclared names are real (N01).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GeometricMeasureTheory §5.3 | yes | yes | `P(F;U)=Hⁿ⁻¹(∂*F∩U)` |
| 1.1 | GeometricMeasureTheory §5.4 | yes | yes | frontier bound for the Simons region |
| 1.1 | GeometricMeasureTheory §6.1 | yes | yes | Gauss–Green for the calibration |
| 1.1 | GeometricCurrents G7 | yes | yes | `simonsRegion`, `perimeter_simonsRegion_le` in its `Suggested.lean`; same coordinates |
| 1.2 | GeometricMeasureTheory §5.1 | yes | yes | truncation inequality for a.e. radius |
| 1.2 | GeometricMeasureTheory §5.2 | yes | yes | density `1/2`; one-dimensional structure |
| 1.2 | GeometricMeasureTheory §5.4 | yes | yes | Federer's theorem on the essential boundary |
| 1.3 | GeometricMeasureTheory §4.2 | yes | yes | stated on bounded Lipschitz domains; balls suffice locally |
| 1.4 | GeometricMeasureTheory §5.2, §5.3 | yes | yes | |
| 1.4 | GeometricCurrents G6.1 | yes | yes | local minimizers are stationary |
| 1.4 | GeometricCurrents G6.2 | yes | yes | paragraph added in this pull request: mass equals perimeter; minimality equivalence |
| 1.4 | Varifolds §2.2 | yes | yes | `v(Γ, θ)` |
| 1.4 | Varifolds §6.1 | yes | yes | stationary identity on `{σ ≤ r < ρ}` |
| 1.4 | Varifolds §9.3 | yes | yes | varifold of a current; stationarity agrees |
| 1.5 | GeometricCurrents G4i | yes | yes | tangent currents and cones |
| 1.5 | GeometricCurrents G4j | yes | yes | tangent cones at infinity |
| 1.5 | GeometricCurrents G6.2 | yes | yes | |
| 2.1 | GeometricMeasureTheory §5.3 | yes | yes | |
| 2.2 | GeometricMeasureTheory §5.2 | yes | yes | |
| 2.2 | GeometricCurrents G4k | yes | yes | `C^r`-regular and singular points |
| 2.2 | GeometricCurrents G6.2 | yes | yes | |
| 2.2 | GeometricCurrents G6.3 | yes | yes | acceptance theorem stated for boundary currents of minimizing sets |
| 2.2 | GeometricCurrents G6.4 | yes | yes | `C^{1,α}` minimizing graph is smooth |
| 2.3 | GeometricCurrents G6.2 | yes | yes | |
| 2.3 | GeometricCurrents G6.5 | yes | yes | hypercone flatness through ambient dimension seven |
| 2.3 | GeometricCurrents G6.6 | yes | yes | `2 ≤ n ≤ 7` |
| 3.1 | GeometricMeasureTheory §2.2 | yes | yes | area integrand `√(1+‖∇φ‖²)` |
| 3.1 | GeometricMeasureTheory §5.3 | yes | yes | |
| 3.1 | GeometricMeasureTheory §6.2 | yes | yes | chart normal of a `C¹` domain |
| 3.1 | MinimalSurfaces §2.1 | yes | yes | both forms of the equation; MinimalSurfaces is the roadmap nested under RiemannianGeometry |
| 3.2 | MinimalSurfaces §2.2 | yes | yes | `k ≥ 2` under a gradient bound |
| 3.2 | MinimalSurfaces §3.5 | yes | yes | mean value inequality, `a = 0` |
| 3.2 | MinimalSurfaces §7.3 | yes | yes | `J⟨ν,e⟩ = 0` |
| 3.3 | PDE §5.4 | yes | yes | Harnack inequality for nonnegative weak solutions |
| 3.4 | PDE §3.2 | yes | yes | |
| 3.4 | PDE §5.4 | yes | yes | |
| 3.4 | PDE §5.6 | yes | yes | `C^{2,α}` Dirichlet problem |
| 3.4 | PDE §9.2 | yes | partly | adapter set up for coefficients `A(x,u)`; C05 |
| 3.4 | MinimalSurfaces §§2.1, 2.2 | yes | yes | |
| 4.1, 4.2 | GeometricMeasureTheory §5.3 | yes | yes | `Dχ = −ν|Dχ|` |
| 4.2 | MinimalSurfaces §7.3 | yes | yes | Jacobi equation for `⟨ν,e⟩` |
| 4.2 | PDE §3.2 | yes | yes | strong maximum principle, no zeroth-order term |
| 5.4 | GeometricCurrents G7 | yes | yes | |

Overlap check: I read the scope and ownership of GeometricCurrents (main and #5447, #5417), GeometricMeasureTheory (main and #5417, #5447), Varifolds (main and #7019), RiemannianGeometry/MinimalSurfaces, and FlatLevelSetsInPhaseTransitions and AllenCahnPhaseTransitions of this pull request. Shared objects and their owners: the Simons region and its minimality (GeometricCurrents G7, cited); the set–current correspondence (GeometricCurrents G6.2, cited); Bernstein over `ℝ²` (MinimalSurfaces §7.6, cited); Savin's `C^{1,α}` regularity of flat minimal boundaries (FlatLevelSetsInPhaseTransitions §3.4, a second proof, not owned here). Nothing else is shared. A search of all open heads for perimeter minimizers, Bernstein's theorem, the BDG graph and the minimal surface equation found no other owner.

Source independence: 12 passages compared with 4 sources (Cozzi–Figalli, Savin survey, Savin 2009, del Pino–Kowalczyk–Wei). None share wording beyond forced formulas. The largest share of locators is Giusti, 11 of about 47. Contents were compared with Giusti, using the chapter scopes the README's References give, since the book's contents page could not be read, and with Cozzi–Figalli, which was read. Both are independent: no layer maps one to one onto a run of chapters, and Layers 4–5 follow routes other than Giusti's.

Research link: Layers 2 and 4 are the theorems on entire and monotone minimizers that Savin 2009 (Theorems 2.3–2.4) uses for De Giorgi's conjecture in `n ≤ 8`. Layer 5 is the Bombieri–De Giorgi–Giusti graph that del Pino–Kowalczyk–Wei 2011 (§3) refine to build counterexamples for `N ≥ 9`. This rests on those sources as read.

Scope: mainstream mathematics — Simons, Ann. of Math. 88 (1968); Bombieri–De Giorgi–Giusti, Invent. Math. 7 (1969) (both from DKW's and Savin's bibliographies); Savin, Ann. of Math. 169 (2009) (journal page); del Pino–Kowalczyk–Wei, Ann. of Math. 174 (2011); Cozzi–Figalli, Springer LNM 2186 (2017) (CVGMT record). No cited author matches `kim-em`.

## Not verifiable

- Giusti 1984 (Birkhäuser book): no legal copy; the locators of 1.1, 1.5, 2.1, 2.4, 4.2 (Thm 17.4) and 4.4 were not checked.
- Maggi 2012 (Cambridge book): no legal copy; 1.1, 1.2, 1.3 and 2.1 not checked.
- Gilbarg–Trudinger (Springer book): Theorems 16.5 (3.2) and 16.8 (3.4) not checked.
- Alberti–Ambrosio–Cabré 2001: the repository copy refused access (HTTP 403) and the publisher is paywalled; proof of Thm 7.1, Step 3 (4.1, 4.2) not checked.
- Moser 1961 and Bombieri–De Giorgi–Miranda 1969 (3.3): paywalled; not checked.

## Source issues

- **Misprint** in DelPinoKowalczykWei2011 at Lemma 3.1, proof, pp. 10–11 (arXiv v2): the source gives `ψ'(π/2) = −21`; it should be `−21/4`, since at `π/2` equation (3.8) reads `9ψ' + 9(21 + 3ψ') = 0`; affects nothing.
- **Misprint** in CozziFigalli2017 at Theorem 6.8, p. 24 (CVGMT preprint): the source says non-flat minimizing cones exist for `n > 8`; it should be `n ≥ 8`, as the Simons cone it then gives lies in `ℝ⁸`; affects nothing.

## For the human reviewers

- Not tested: Giusti's *Minimal Surfaces and Functions of Bounded Variation* has the largest share of locators (11 of about 47), and neither its text nor its contents page could be read. The checks of wording and of arrangement were not made against it.
