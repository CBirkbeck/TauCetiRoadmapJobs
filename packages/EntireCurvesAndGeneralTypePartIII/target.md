Verdict: part-ii
Name: EntireCurvesAndGeneralTypePartIII
Base: EntireCurvesAndGeneralType
Owner: none

# Entire curves and general type, Part III: the envelope of supersolutions and its viscosity Monge–Ampère bound, plurisubharmonic functions in disc and viscosity form, L² estimates for ∂̄, bumps from determinant bounds, and holomorphic functions with growth bounds on a branched cover

This target was filed as board issue #37103. It holds §§12–16 of a four-part family numbered continuously:

- EntireCurvesAndGeneralType, §§1–6, board issue #37101, verdict `design`. Its design is DESIGN-EntireCurvesAndGeneralType (#38246, submitted). Its repair FIX-DESIGN round 2 (#38441) is parked on a references request; it keeps the submitted labels.
- EntireCurvesAndGeneralTypePartII, §§7–11, board issue #37102, verdict `part-ii` (brief `packages/EntireCurvesAndGeneralTypePartII/target.md`). Its design is DESIGN-EntireCurvesAndGeneralTypePartII (#38433, submitted).
- EntireCurvesAndGeneralTypePartIV, §§17–21, board issue #37104, open and not yet triaged.

**Why `part-ii`.** The four targets are one development cut into parts. This part starts where Part II stops:

- Part II defines supersolutions at a level δ on a smooth cone and their infimum φ_min,δ (§8(a), (b)). It proves nothing about φ_min,δ beyond finiteness.
- This part shows that, read in a holomorphic chart of the cone, φ_min,δ gives a weight with a positive lower bound for the complex Monge–Ampère determinant in the viscosity sense (§12).
- It then turns such a bound into many holomorphic functions on a branched cover of ℂ^n, through plurisubharmonic functions, L² estimates for ∂̄ and peak functions (§§13–16).

The base is Part I, as for Part II. Part I supplies the calculus on discs (§3), the cones (§4) and branched-cover data (§6); Part II supplies supersolutions (§8). This part restates no definition of either and cites both by section and clause.

**Not planned elsewhere.** The searches are in the report. No roadmap on main, no open roadmap pull request, no board package and neither pinned library defines or states any of the following:

- a lower bound "det ≥ c" for the complex Monge–Ampère determinant in the viscosity sense;
- plurisubharmonicity in viscosity form and its equivalence with the sub-mean-value form;
- the bump property;
- the smooth minimum and the bump for supersolutions on a cone, and the viscosity bound for their infimum;
- holomorphic functions on a branched cover with L² bounds along branches, and their reduction to polynomials.

The neighbours, and how they bound this part:

- ComplexHessianEquations excludes viscosity solutions and Bedford–Taylor theory from its scope.
- SingularHermitianMetricsAndL2Methods (nested under RiemannHypothesisForDirichletLFunctions, main) excludes Monge–Ampère operators on singular weights.
- HamiltonJacobiAndConservationLaws excludes second-order equations in the viscosity sense.
- OptimalTransport owns viscosity solutions of the real Monge–Ampère equation (Tau Ceti `TauCeti.IsMongeAmpereViscositySolution`), for convex functions only.

Several general facts this part uses are owned elsewhere and are imported, not planned again (corrections 2–5 below):

- plurisubharmonic functions, their regularisation by radial mollifiers, uniform exponential integrability and Hörmander's estimate with the datum measured by the Levi form (SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 1.2, 3.8);
- Weyl's lemma, the Poisson integral of a ball and the flat Morse–Sard theorem (pinned Tau Ceti declarations);
- the Riemann extension theorem (ComplexKahlerGeometry §3.5).

**No merge.** No open target or design shares an object with this one except as supplier or consumer:

- Parts I and II (DESIGN #38246, #38433) are suppliers.
- Part IV (#37104) consumes §12(a)–(c), (58), §16(b) and (29), and lists them as owned here.
- The EffectiveBombieriLangAndLangVojta targets (#38169–#38172) reach this family only through Part IV §21. #38170's §8(b) is an L² existence statement on cover data of another form, from another part of the source repository, and it says itself that it is not among this family's statements. Its objects (cover data with sections over ℂ^n, effective weights) are not the branched covers of Part I §6. It is a neighbour for a later comparison, not a merge.
- No other open target is about plurisubharmonic functions, ∂̄ or Monge–Ampère bounds.

## Scope

### What this roadmap owns

In the order the mathematics forces:

1. **Determinant bounds and the envelope (filed §12, Layer 1).**
   - Functions of class P: upper semicontinuous and locally bounded below.
   - The bound det ≥ c at a point and in the viscosity sense, with its matrix reading (§12(a)–(d)).
   - The structure of φ_min,δ: invariance, upper semicontinuity, finiteness from above (§12(e)).
   - On a cone: perturbation of a scale-invariant function to one whose zero set on pts is regular (54), the smooth minimum of supersolutions (55), the bump below a scale-invariant function (56), and the viscosity bound for φ_min,δ in a holomorphic chart (58).
2. **Plurisubharmonic functions and L² estimates (filed §§13–14, Layer 2).**
   - Plurisubharmonicity in disc form and in viscosity form (§13(a), (b)), their equivalence (4), and their comparison with SingularHermitianMetricsAndL2Methods §0.1 (correction 5).
   - Circled mollifiers and mollification (5).
   - The sub-mean-value property of viscosity subharmonic functions (6).
   - Determinant bounds of mollifications (7), the eigenvalue pinching (8), and second-order control at all small scales on a set of positive measure (9).
   - Uniform integrability of e^(−k) (10).
   - The weighted a priori inequality for ∂̄, in smooth (11) and L² (12) form.
   - The Weyl lemma for ∂̄ in n variables (13).
   - L² solutions of ∂̄ in three settings: a cut-off form on any open set (14), pseudoconvex with a compact subset (15), and with an extra plurisubharmonic weight (16).
3. **Bumps and sections (filed §§15–16, Layer 3).**
   - Holomorphic approximation of a smooth weight (17).
   - Peak functions with Gaussian decay (19).
   - Disjoint polydiscs near a set of positive outer measure (20).
   - The bump property from a viscosity determinant bound (21), and its twist by a smooth function (22).
   - On branched-cover data:
     - holomorphic functions, plurisubharmonicity and determinant bounds along branches, and L² for (a, W) (§16(a)–(c));
     - the correction of a compactly supported function to a function holomorphic on the cover (25);
     - polynomiality under polynomial growth (26);
     - many independent L² functions (27);
     - sup bounds from L² bounds (28);
     - many independent polynomials with growth bounds (29).

Nothing here is about varieties or function fields.

### Boundaries

- **Part I (base).** This part imports, and does not restate, the following (labels of DESIGN-EntireCurvesAndGeneralType):
  - §3(a)(i)–(iv), the laws of the Levi form. These are pinned Tau Ceti declarations: `TauCeti.toMatrix₂_leviForm`, `TauCeti.leviForm_comp_apply`, `TauCeti.leviForm_scalar_comp_apply`, `TauCeti.leviForm_norm_sq`.
  - §3(b)(i), the Green formula on the disc. §3(c)(ii), the polydisc sub-mean inequality.
  - §3(d), pseudoconvex open sets of ℂ^n (section 3.3, a smooth plurisubharmonic exhaustion).
  - §4.1, cones, pts, T_y, frames and F_χ. §4.2(a), Gram and FS. §4.3(b)(i)–(vii). §4.4, curvature fields. §4.5, scale-invariant functions, Φ_(δ,φ), ω_(δ,φ) and (d)(i)–(iv). §4.6(f), invariant extensions.
  - §6.1, branched-cover data Z = (P, Δ), Z.pts, branches, ρ_a and S/Δ^e. §6(a)(i)–(iii), the branches. §6(b), the pseudoconvex neighbourhood with a holomorphic root (correction 10).
- **Part II.** This part imports, and does not restate:
  - §8.1, 𝒯_y, det_FS and the Gram identity;
  - §8(a), supersolutions at a level, at a point and on the cone;
  - §8(b), φ_min,δ;
  - §8(e), the pointwise reading;
  - §8(f), the continuity of the projection onto T_y;
  - (43)(i)–(iv).
- **Part IV (#37104).** It applies (58) along the branches of the cover at the threshold weight and (29) to count sections. It proves the family's two theorems. This part states neither theorem and depends on neither.
- **SingularHermitianMetricsAndL2Methods (main, nested under RiemannHypothesisForDirichletLFunctions).**
  - It owns plurisubharmonic functions with values in [−∞, ∞) (§0.1), their radial regularisation (§0.3(a)) and the Riesz representation on balls (§0.3a(a)).
  - It owns Skoda's uniform integrability (§1.2), Hörmander's estimates (§§3.1, 3.8) and peak sections on Kähler manifolds (§9.1).
  - This part states the real-valued, locally bounded-below forms its consumers use: the disc and viscosity forms, circled mollifiers, the polydisc normalisations, and the weights of the bump property. It derives them from those sections, without planning them again.
  - The twisted Bochner–Kodaira–Nakano inequality of §3.2 with η ≡ 1, and ComplexKahlerGeometry §6.1, contain (11) as the flat, trivial-bundle case. (11) is stated here in coordinates, because (12) and (14) use it in that form, and the comparison is a Remark.
- **PDE.**
  - §3.1 (Weyl's lemma) and §3.4 (the Poisson integral of a ball) are pinned in Tau Ceti, and this part cites the declarations (corrections 2–3).
  - §3.2a (upper semicontinuous subharmonic functions) is in open pull request #3027 only. (6) concludes the sphere- and ball-mean inequalities from which §3.2a's definition starts. (6) is self-contained here, and once #3027 merges the design may cite §3.2a for the passage from sphere means to ball means.
- **FlatLevelSetsInPhaseTransitions §1.1 (open pull request #7207).** It has viscosity harmonic functions: continuous, two-sided, tested by quadratic polynomials. (6) is the one-sided, upper semicontinuous form; neither contains the other.
- **ComplexHessianEquations.** Its §7.1 (Jensen on a disc) enters only through Part I §3(b)(i). Its Layer 7 (uniform integrability for C² functions) enters only through SingularHermitianMetricsAndL2Methods §1.2.
- **Not owned and not restated, from Mathlib:**
  - Lebesgue measure on ℂ^n and outer measure (`volume` on arbitrary sets);
  - measurable hulls (`MeasureTheory.toMeasurable`, `measure_toMeasurable`);
  - the lower Lebesgue integral (`MeasureTheory.lintegral`);
  - L² spaces and weak limits;
  - upper semicontinuity;
  - convolution and `ContDiffBump`;
  - Fubini's theorem, monotone and dominated convergence;
  - the Lebesgue density theorem (`IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div`) and the differentiation of measures (`VitaliFamily.ae_tendsto_rnDeriv`);
  - Hermitian matrices and their eigenvalues;
  - Hilbert's Nullstellensatz (`MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`).

### Numbering

- The filed labels stay visible: §12(a)–(e), (54)–(56), (58); §13(a)–(c), (4)–(9); §14 (the definition), (10)–(16); §15 (the definition), (17), (19)–(22); §16(a)–(c), (25)–(29).
- The statement numbers are the development's step numbers. Step k is the k-th field of the structure in AAC26, AH/AnalyticStepProofs/BirationalData.lean, so their order is not the mathematics' order. Steps 18, 23, 24 and 57 belong to Part I (§4(a), §6(a), §6(b), §4(f)), and steps 43 and 53 to Part II.
- As in Part II, the design organises by the mathematics. It gives its own section numbers (12.1, 12.2, …), keeps every filed label as a bold alias, and publishes a table from filed label to design section for Part IV.
- Part IV cites §12(a)–(c), (58), §16(b) and (29). Those labels must keep their meaning.

### Conventions (adopt Part I's design, not the filed notation)

- **Carriers.** Points of ℂ^n and ℂ^N live in `EuclideanSpace ℂ (Fin n)` (Part I, Conventions), with |·| the Euclidean norm and ‖·‖_∞ the max norm.
  - The filed ‖·‖ is ‖·‖_∞ throughout. That covers the polydiscs B(y, s) and B̄(y, s); the bounds ‖y‖², ‖u‖ of (17); the distance in (20); the support condition τm·‖z − y‖² ≤ 1 of the bump property; and the norm of Dη_k in (14).
  - The norm of Dη_k(y) is the operator norm for ‖·‖_∞ on the source. The design writes it explicitly; with Euclidean norms it changes only the constant b.
  - The development uses `Fin n → ℂ`, whose norm is the max norm. The two carriers have the same Lebesgue measure, by a measure-preserving equivalence (`EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp`).
- **Levi form and derivatives.** Lev(f; y; v) is the real part of `TauCeti.leviForm f y v v`. ∂_jg(y) and ∂̄_jg(y) are `TauCeti.wirtingerDeriv g y e_j` and `TauCeti.conjWirtingerDeriv g y e_j`. On ℂ, Lev(u; z; 1) = Δu(z)/4.
- **Inner products.** Part I's ⟪u, v⟫ is conjugate-linear in the first entry. The filed ⟨u, v⟩ appears only inside the modulus in the route of (56), where the order does not matter.
- **Fubini–Study.** FS carries no 1/π (Part I).
- **Integrals.**
  - The filed weighted integrals ∫_Ω f·e^(−w) are lower Lebesgue integrals of possibly non-measurable functions, with values in [0, ∞] (Mathlib `lintegral` of `ENNReal.ofReal (f·exp(−w))`). The design keeps that reading, which the development uses.
  - The mollification w_s(y) = ∫ρ(ζ)·w(y + sζ) dλ(ζ) is a Bochner integral, used only where w is bounded and Borel near B̄(y, s).
- **Branches.** The filed (U, β) is Part I's (U, τ). τ is reserved for the parameter of the bump property.
- **Partial objects.** Logarithms of Gram determinants, φ_min,δ where it is −∞, ratios and integrals are asserted only under the hypotheses that make them defined. A formalisation may give junk values elsewhere, and no statement uses them.

### Corrections the design must make

The filed text is mathematically sound. The triage compared every filed statement with the development's statement at its locator. They agree, except for the harmless additions listed in the report: B(t, r) ⊆ U in (58) and in §16(b); "Λ positive" in (8). The triage recomputed the routes of §12(d), (54), (58), (17), (20), (22), (27) and (29), and every Check. The corrections below bring the text in line with the base designs and the library.

1. **Statuses of the base parts.** The filed Status lines quote the statuses of the filed Parts I and II. Their designs changed them:
   - §3(a) is library: pinned declarations, not "T2 there".
   - §3(b)(i) is T1; §3(c)(ii) is T2.
   - §4(a), §4(b) and §4(d) are T1; §4(f) is T2.
   - §6(a)(i) and (ii) are T1; §6(a)(iii) and §6(b) are T2.
   - Part II (43)(i)–(iv) are T1, not T3.
   - Every "relative to … (T2 or T3 there)" in the Status lines is to be recomputed from these. In particular §12(d) is T1 outright, and §12(e) is T1.
2. **(54) cites the Morse–Sard theorem itself.**
   - The flat Morse–Sard theorem is the pinned `TauCeti.addHaar_image_criticalPoints_eq_zero` (Tau Ceti, Analysis/Calculus/Sard/OutermostStratum.lean). It is stated on a set U for maps that are C^k at each point of U, with k > dim E − dim F.
   - DifferentialGeometry §10.2 only consumes it. Cite the declaration.
   - The filed outline is then complete, given Part I §4(b)(iii)–(vi): (54) is T1.
3. **(13) and (6) cite pinned declarations.**
   - Weyl's lemma in every dimension is `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` (Analysis/InnerProductSpace/Harmonic/Weyl.lean). PDE §3.1 lists it as planned, but it is in Tau Ceti. So (13) is T1 from the library. Its n = 1 case is the pinned `TauCeti.HasWeakConjWirtingerDerivOn.exists_differentiableOn_ae_eq` (Analysis/Complex/Wirtinger/Weyl.lean), a Check.
   - The Poisson integral of a ball is `TauCeti.ballPoissonIntegral`, with `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (Analysis/PDE/PoissonIntegral/Ball.lean). The route of (6) cites these.
   - (6) is stated for every closed ball of a finite-dimensional real inner product space (translate and dilate). The filed unit-ball form is a Check, and the route of (4) needs the general form for its ellipsoids.
4. **§12(d) is one matrix lemma, shared with Part II.**
   - The lemma: for a Hermitian n × n matrix W, n ≥ 1 and c > 0, tr(M*WM) ≥ n for every M with c·abs(det M)² > 1 exactly when W ≥ 0 and det W ≥ c.
   - It is also the argument of the route of Part II §8(e), which is stated on 𝒯_y and not as a matrix lemma.
   - The design states the lemma once, as the first clause of §12(d), and reads it through the Levi matrix (`TauCeti.toMatrix₂_leviForm`). If Part II's review splits the lemma out as a clause of its own, cite that clause instead.
5. **The §13 Remark becomes a clause, because routes use it.**
   - The routes of (10), (15) and (16) apply SingularHermitianMetricsAndL2Methods §§1.2 and 3.8, which take plurisubharmonic functions in the sense of its §0.1.
   - So the design proves the comparison as a clause, not a Remark: on an open Ω ⊆ ℂ^n, w of class P is plurisubharmonic in disc form exactly when its image in EReal is plurisubharmonic in the sense of §0.1. The route is §0.1's equivalence with subharmonicity on complex lines, plus local boundedness below.
   - The C² criterion, that (a) and (b) are each equivalent to Lev ≥ 0, is also a clause.
   - (5): for a radial mollifier, smoothness, w ≤ w_s and Lev(w_s) ≥ 0 are SingularHermitianMetricsAndL2Methods §0.3(a) (radial mollifiers, decreasing limits) with §0.1's C² criterion. The circled form is this roadmap's own clause, proved by circle averaging along complex lines; it asserts no monotonicity in s. Its Boundary note names §0.3(a).
6. **Status raises the design should attempt.** For each, the design writes the outline or keeps T3 with the reason.
   - (9), T3 → T2.
     - The Riesz measure μ of w is the Laplacian of w as a distribution (SingularHermitianMetricsAndL2Methods §0.3a(a)). Its density with respect to λ exists λ-almost everywhere (Mathlib `VitaliFamily.ae_tendsto_rnDeriv`), so sup over t < r/4 of μ(B(y, t))/t^(2n) is finite at λ-almost every y. Fix T for which this supremum is ≤ T on a set of positive measure.
     - At such y, tr Lev w_s(z) = Δw_s(z)/4 = (μ ∗ ρ_s)(z)/4 ≤ ‖ρ‖_∞·s^(−2n)·μ(B(y, 11s))/4 for z ∈ B(y, 10s), which is ≤ C·T.
     - w_s(y) − w(y) is an average over complex directions of circle means minus centre values. Part I §3(b)(i), applied on complex lines to the regularisations of SingularHermitianMetricsAndL2Methods §0.3(a), bounds it by a kernel of size abs(x)^(2−2n) on the polydisc of radius about s, integrated against μ. The dyadic sum gives C·T·s².
     - The development takes steps 1, 2, 5 as hypotheses, consistent with this.
   - (14), T3 → T2: Hörmander's method.
     - Set H₁ = L²(e^(−(φ−2ψ))), H₂ = (0,1)-forms in L²(e^(−(φ−ψ))), H₃ = (0,2)-forms in L²(e^(−φ)), with T and S the weak ∂̄.
     - The cut-offs η_k, with ‖Dη_k‖² ≤ b·e^ψ, make compactly supported data dense in Dom T* ∩ Dom S for the graph norm.
     - (12) and Lev φ ≥ Lev φ₀ + 2·abs(∂ψ)²·abs(v)² give ∫Lev(φ₀; ·; f)e^(−φ) ≤ 2‖T*f‖² + ‖Sf‖².
     - Admissibility gives abs(⟨∂̄g, f⟩)² ≤ (∫F·e^(−(φ−2ψ)))·∫Lev(φ₀; ·; f)e^(−φ). The Riesz representation then gives u with ∂̄u = ∂̄g and ∫abs(u)²e^(−(φ−2ψ)) ≤ 2∫F·e^(−(φ−2ψ)).
     - h = g − u is holomorphic by (13).
     - The development takes steps 1, 12, 13 as hypotheses, consistent with this. A design that cites Hörmander for the density step records the work in `sources.toml` first; the triage requested none.
   - (25), T3 → T2, through Part I §6(b) and (16).
     - On the pseudoconvex Ω ⊆ ℂ × ℂ^n with holomorphic root r, put g̃(s, ξ) = g(ξ) where r(s, ξ) = β(ξ) and ξ ∈ B(ξ₀, r), and g̃ = 0 elsewhere. This is smooth: {r = β} is open and closed over U, because the roots are simple where Δ ≠ 0. And ∂̄g̃ = ∂̄_ξg.
     - The weight W(s, ξ) = w(ξ, r(s, ξ)) is locally a w_β′, so it is plurisubharmonic in disc form by (4). Take φ = l·ℓ(ξ), whose Levi form is ≥ l·(1 + abs(ξ)²)^(−2)·abs(v)² in the ξ-directions, and F = abs(∂̄g)²/(l·c₀).
     - (16) gives h̃ holomorphic on Ω. Put h(ξ, t) = h̃(t, ξ).
     - W is constant on the disc abs(s − t)² < ρ_a(ξ), so the sub-mean inequality in s gives the factor ρ_a in "L² for (a, w + lℓ)".
     - On B̄(ξ₀, r), ρ_a and (1 + abs(ξ)²)^(−2) are bounded below, so C depends only on Z, the branch and the polydisc.
     - The development takes steps 1, 3, 4, 16, 23, 24 as hypotheses, consistent with this.
   - (19), T3 (T2 possible). It is the local, Gaussian-decay form of the peak-section construction of SingularHermitianMetricsAndL2Methods §9.1:
     - a cut-off exponential of the holomorphic part of the second-order Taylor polynomial of v at 0;
     - ∂̄ solved by SingularHermitianMetricsAndL2Methods §3.8 or (16) on the polydisc B(0, R), with a weight of the form v − (l/2)·abs(z)² plus a logarithmic pole at 0;
     - the pointwise bound by SingularHermitianMetricsAndL2Methods §3.7(a) on unit polydiscs, uniformly in R.
     - The uniformity in R and v is the point. The design writes this outline if the constants close, else keeps T3.
7. **Routes that are complete.** (8), (17) and (22) are T1: the filed routes are complete from §12(d), Part I §3(a) and Mathlib. (20) is T1 if the design writes the measurable-hull step with `MeasureTheory.toMeasurable` and continuity from below of outer measure.
8. **(15) and (16).** (16) with w = 0, restricted to the interior of Q, gives (15). The design keeps (15) with its T1 route (SingularHermitianMetricsAndL2Methods §3.8 and (13)) and adds this as a Check. It does not write two Hörmander routes.
9. **Generality.** The statements are at the generality the family needs, with these points:
   - §12(a), §13(a), (b) are kept on every complex normed space E.
   - (54) is kept for every cone, with no curvature field and any dimension.
   - (6) is generalised as in correction 3.
   - The circled mollifier of §13(c), with support in the polydisc B(0, 1), is kept: every radial mollifier is circled.
10. **Missing supplier clause.** The development proves (25) from step 24, Part I §6(b), which the filed "Owned elsewhere" omits. Add it to the suppliers. Part I's design already lists §6(b) among this part's planned uses.

### Statuses after the corrections

- T1:
  - §12(a)–(e) and (54);
  - the §13 definitions, the comparison clause of correction 5, (8);
  - (10) relative to SingularHermitianMetricsAndL2Methods §1.2;
  - (13);
  - (15) relative to SingularHermitianMetricsAndL2Methods §3.8;
  - (17), (20), (22);
  - the §§14–16 definitions;
  - (27) relative to (21), (22), (25) and Part I §6(a);
  - (29) relative to (26)–(28).
- T2:
  - (55), (56), (58): outlines; inputs Part I §4(f) (T2) and Part II (43)(iii), (iv) (T1);
  - (4), (5), (6), (7), (11), (12), (16), (21), (26), (28);
  - (9), (14) and (25) if the design writes the outlines of correction 6.
- T3: (19), unless correction 6 closes.
- The hard content: (21) (the comparison of the weights m·w and m·w_s on the supports, which is the development's), (25), and (19).

## Final targets

Locators are files of AAC26 at commit 91ea0fd, relative to `projects/04-bombieri-lang-heights-hypersurfaces/src/P/ArithmeticHyperbolicity/` (AH), with the declaration that holds the statement. "Step k" is the k-th field of the structure in AH/AnalyticStepProofs/BirationalData.lean. Declaration names are locators only and are never used as mathematical names.

**Q12. The envelope of supersolutions (filed §12).**

- Definitions (AH/HolomorphicPeakFunctions/Space.lean: `ExpCondition`, `MatrixDetCondition_11`, `SpaceContDiffCondition_2`):
  - (a) Let E be a complex normed space and Ω ⊆ E open. w : E → ℝ is of class P on Ω if it is upper semicontinuous on Ω and locally bounded below at each point of Ω.
  - (b) f : ℂ^n → ℝ satisfies det ≥ c at y if Σ_j Lev(f; y; M_j) ≥ n for every complex n × n matrix M with c·abs(det M)² > 1, where M_j is the j-th row.
  - (c) w satisfies det ≥ c in the viscosity sense on an open Ω if every smooth ψ such that w − ψ has a local maximum at a point y ∈ Ω satisfies det ≥ c at y.
- (d) For n ≥ 1, c > 0 and f of class C² near y: f satisfies det ≥ c at y exactly when the Levi matrix H of f at y has H ≥ 0 and det H ≥ c (correction 4). For c ≤ 0 or n = 0 the condition is empty. T1.
- (e) For a cone with a curvature field of dimension n ≥ 1, on pts:
  - φ_min,δ < +∞;
  - φ_min,δ(ay) = φ_min,δ(y) for a ≠ 0;
  - φ_min,δ is upper semicontinuous with values in [−∞, ∞).
  - T1 from Part II §8(b) and (43)(i). Locator: AH/HyperbolicCones/Cone.lean, `sInfPtsCondition`.
- (54) [step 54] Let C be a cone, f scale-invariant and η > 0. There is a scale-invariant g with abs(g) ≤ η and abs(Lev(g; y; V)) ≤ η·FS(y; V) for y ≠ 0, such that every y ∈ pts with (f + g)(y) = 0 has V ∈ T_y with D(f + g)(y)V ≠ 0. A constant g works. T1 (correction 2). Locators: AH/HyperbolicCones/Brody.lean, `ConeSpaceCondition_3`; proof AH/HyperbolicCones/Shift.lean, `mulBoundCard`.
- (55) [step 55] The smooth minimum: given n ≥ 1, a supersolution φ at level δ, ψ scale-invariant and η > 0, with ψ a supersolution at every y ∈ pts where ψ(y) ≤ φ(y) + η, there is a supersolution χ with χ ≤ φ and χ ≤ ψ + η on pts. This includes the case of two supersolutions. T2. Locators: Brody.lean, `SpacePtsCondition_2`; proof AH/AnalyticStepProofs/FormHeightToCone.lean, `formHeightToCone`.
- (56) [step 56] The bump: given n ≥ 1, ψ scale-invariant, a supersolution at y ∈ pts, with φ_min,δ ≤ ψ on pts near y, some supersolution φ has φ(y) < ψ(y). T2. Locators: Brody.lean, `SpacePtsCondition`; proof AH/AnalyticStepProofs/FormHeightPts.lean, `formHeightPts`.
- (58) [step 58] The viscosity bound of the envelope.
  - Data: n ≥ 1, U ⊆ ℂ^n open, χ and g holomorphic on U, with F_χ(t) a frame through χ(t) and g(t) ≠ 0 for t ∈ U, and supersolutions uniformly bounded below near each χ(t).
  - Conclusions:
    - φ_min,δ is finite on χ(U);
    - w = Φ_(δ, φ_min,δ)(χ, F_χ) − (1 + δ)·log abs(g)² is of class P on U;
    - every t ∈ U has r, c > 0 with B(t, r) ⊆ U on which w satisfies det ≥ c in the viscosity sense.
  - The constant is c = e^(−D)·min over B̄(t, r) of Gram(F_χ)/abs(χ)^(2(n+1)), as in the development.
  - T2. Locators: Brody.lean, `SpaceIsOpenCondition_7`; proof AH/AnalyticStepProofs/SpaceField.lean, `spaceField`.
- Checks to keep:
  - §12(d) for n = 1: det ≥ c reads Lev(f; y; 1) ≥ c.
  - The witness V₁ = M₁₁·χ′(t₀) in the route of (58) for n = 1.
- Remark to keep (classical reading, used in no statement): (58) says (θ_δ + i∂∂̄φ_min,δ)^n ≥ e^(−D)·FS^n in the viscosity sense in a chart.

**Q13. Plurisubharmonic functions in two forms (filed §13).**

- Definitions (Space.lean: `ExpConditionClosedBallCondition`, `ContDiffIsLocalMaxCondition`, `ContDiffTsupportCondition`, `arithmeticHyperbolic`):
  - (a) w of class P on Ω is plurisubharmonic in disc form if w(y) ≤ mean_𝕋(ζ ↦ w(y + ζv)) whenever y + ζv ∈ Ω for abs(ζ) ≤ 1.
  - (b) w is plurisubharmonic in viscosity form if Lev(ψ; y; v) ≥ 0 for every v, whenever ψ is smooth and w − ψ has a local maximum at y ∈ Ω.
  - (c) A circled mollifier is a smooth ρ ≥ 0 with compact support in B(0, 1), ∫ρ = 1 and ρ(aζ) = ρ(ζ) for abs(a) = 1. The mollification is w_s(y) = ∫ρ(ζ)·w(y + sζ) dλ(ζ).
- The comparison clause of correction 5 (the filed Remark). T1.
- (4) [step 4] For w of class P on an open Ω ⊆ ℂ^n, viscosity form ⇔ disc form. T2. Locators: `SpaceIsOpenCondition_4`; proof AH/HolomorphicPeakFunctions/EqOrNeCircleAverageConst.lean.
- (5) [step 5] Circled mollifiers exist. For w plurisubharmonic in disc form on Ω:
  - w_s(y) → w(y) as s → 0⁺;
  - if B̄(y, s) ⊆ Ω, then w_s is smooth near y, w(y) ≤ w_s(y), and Lev(w_s; y; ·) ≥ 0.
  - T2. Locators: `SpaceIsOpenCondition_3`; proof AH/AnalyticStepProofs/ExistsSpaceHball.lean.
- (6) [step 6] Let w be upper semicontinuous and bounded below on a closed ball, and assume Δψ(y) ≥ 0 at every interior contact point y of a smooth ψ from above. Then w at the centre is at most its mean over the ball (correction 3 for the generality). T2. Locators: `EuclideanSpaceUpperSemicontinuous`; proof AH/PlurisubharmonicWeights/VolumeBall.lean.
- (7) [step 7] If w of class P has det ≥ c in the viscosity sense on Ω and B̄(y, s) ⊆ Ω, then w_s satisfies det ≥ c at y. T2. Locators: `SpaceIsOpenCondition_9`; proof AH/PlurisubharmonicWeights/EqZeroOrPosBBound.lean.
- (8) [step 8] Let n ≥ 1, c > 0, and f be C² with det ≥ c at y. Then:
  - 0 ≤ Lev(f; y; v) ≤ tr Lev f(y)·abs(v)²;
  - every Λ ≥ tr Lev f(y) is positive and gives Lev(f; y; v) ≥ (c/Λ^(n−1))·abs(v)².
  - T1. Locators: `SpaceContDiffAtCondition_2`; proof AH/AnalyticStepProofs/HdetMatrix.lean.
- (9) [step 9] For w plurisubharmonic in disc form on B(y₀, r) with abs(w) ≤ b, there is Λ such that the following set of y ∈ B(y₀, r/2) has positive measure: those with w_s(y) ≤ w(y) + Λs² and tr Lev w_s ≤ Λ on B(y, 10s) for all s ∈ (0, r/100). T3, or T2 by correction 6. Locators: `SpaceBallCondition`; proof AH/HolomorphicCurveEstimates/HconvBall.lean.
- Check to keep: w = abs(z)² on ℂ with a radial ρ.

**Q14. L² estimates for ∂̄ (filed §14).**

- Definition: admissible triples (g, F, φ) on Ω (Space.lean, `ContDiffOnContinuousOnCondition`): g and φ smooth on Ω, F continuous and ≥ 0 on Ω, Lev(φ; y; ·) ≥ 0, and abs(∂̄g(y)(v))² ≤ F(y)·Lev(φ; y; v).
- (10) [step 10] There are κ > 0 and C, depending on n, such that ∫_(B(0,1)) e^(−k) ≤ C for every k plurisubharmonic in disc form on B(0, 4), with k ≤ 0 there and k(0) ≥ −κ. T1. Locators: `NNRealSpaceCondition`; proof AH/PlurisubharmonicWeights/BallBoundToNNReal.lean.
- (11) [step 11] The weighted a priori inequality for compactly supported smooth α, as filed. T2. Locators: `SpaceContDiffCondition_3`; proof AH/HolomorphicPeakFunctions/ContDiffHasCompactSupport.lean.
- (12) [step 12] Its L² form, for data vanishing outside a bounded set with the stated weak derivatives. T2. Locators: `SpaceContDiffCondition`; proof AH/HolomorphicCurveEstimates/HbasicHsupp.lean.
- (13) [step 13] A locally integrable u with ∂̄_ju = 0 weakly on Ω for all j agrees almost everywhere with a holomorphic function. T1 (correction 3). Locators: `SpaceIsOpenCondition_2`; proof AH/PlurisubharmonicWeights/IndicatorClosedBall.lean.
- (14) [step 14] The cut-off existence theorem on an arbitrary open Ω, with the weights φ − 2ψ and φ − ψ and the constant 2, as filed. T3, or T2 by correction 6. Locators: `SpaceIsOpenCondition_8`; proof AH/PlurisubharmonicWeights/DifferentiableOnConstHM.lean, which exists at the commit but which the sources service refused (report).
- (15) [step 15] Ω pseudoconvex, Q ⊆ Ω compact: there is h holomorphic on the interior of Q with ∫ over the interior of abs(g − h)²e^(−φ) ≤ 2∫_Ω F·e^(−φ). T1. Locators: `SpaceIsCompactCondition_2`; proof AH/PlurisubharmonicWeights/ContDiffOnDetIdentity.lean.
- (16) [step 16] Ω pseudoconvex, w plurisubharmonic in disc form: there is h holomorphic on Ω with ∫_Ω abs(g − h)²e^(−(w+φ)) ≤ 2∫_Ω F·e^(−(w+φ)). T2. Locators: `SpaceDifferentiableOnCondition_2`; proof AH/AnalyticStepProofs/DifferentiableOnConstENNReal.lean.
- Checks to keep:
  - Ω = ℂ, φ = abs(z)², g = z̄: π ≤ 2π. SingularHermitianMetricsAndL2Methods §3.8 gives π with constant 1.
  - (16) with w = 0 implies (15) (correction 8).

**Q15. Peak functions from determinant bounds (filed §15).**

- (17) [step 17] P(y) = v(0) + 2Σ_j y_j∫_0^1 ∂_jv(ty) dt has Re P = v, and abs(∂̄P(y)(u)) ≤ max(n, 1)·Λ·‖y‖_∞·‖u‖_∞. T1. Locators: `SpaceContDiffOnCondition_3`; proof AH/PlurisubharmonicWeights/ContDiffFderiv.lean.
- (19) [step 19] For n ≥ 1, l > 0 and Λ there is C, uniform in R ≥ 3 and in v smooth on B(0, R) with l·abs(u)² ≤ Lev(v; y; u) ≤ Λ·abs(u)², and h holomorphic on B(0, R) with:
  - ∫_(B(0,1)) abs(h)²e^(−v) ≥ 1;
  - abs(h(y))²e^(−v(y)) ≤ C·e^(−(l/8)·‖y‖_∞²) on B(0, R − 1).
  - T3. Locators: `SpaceContDiffOnCondition_2`; proof AH/AnalyticStepProofs/ExpENNReal.lean.
- (20) [step 20] For G of positive outer measure there is c > 0 such that for every ε > 0 and every small s there are y_1, …, y_k ∈ G with:
  - k·s^(2n) ≥ c;
  - the B(y_i, s) pairwise disjoint;
  - every point of each B(y_i, s) within ε·s of G.
  - T1 or T2 (correction 7). Locators: `SpaceVolumeCondition`; proof AH/AnalyticStepProofs/EqZeroOrPosNonemptyOfMeasureNeZero.lean.
- Definition: the bump property of (U, w, ψ), as filed (Space.lean, `NNRealIocCondition`).
- (21) [step 21] Let n ≥ 1, w be of class P on B(y₀, r) with abs(w) ≤ b, and det ≥ c > 0 in the viscosity sense there. Then (B(y₀, r), w, 0) has the bump property. T2. Locators: `SpaceExpConditionCondition`; proof AH/PlurisubharmonicWeights/HlengthBall.lean.
- (22) [step 22] The bump property passes from ψ = 0 to any smooth ψ. T1. Locators: `SpaceContDiffCondition_4`; proof AH/AnalyticStepProofs/BallNonnegToNNReal.lean.
- Check to keep: (19) for v = l·abs(z)², n = 1.

**Q16. Sections on the cover (filed §16).** Z = (P, Δ) is branched-cover data in n variables (Part I §6.1), and ℓ(ξ) = log(1 + abs(ξ)²).

- Definitions (AH/HyperbolicCones/EqnRoot.lean: `DifferentiableOnCondition`, `ExpConditionCondition`, `ExpConditionBallCondition`, `NNRealCompletionIdentityCondition`):
  - (a) holomorphic on Z;
  - (b) plurisubharmonic along branches, and local determinant bounds along branches (for n ≥ 1 the second implies the first, by §12(d));
  - (c) L² for (a, W): ∫_U ρ_a·abs(h_β)²·e^(−W_β) ≤ B for every branch (U, β).
- (25) [step 25] The correction of compactly supported functions to functions holomorphic on Z, with the constant C independent of w, l and g, as filed. T3, or T2 by correction 6. Locators: `SpaceClosedBallCondition_2`; proof AH/HolomorphicCurveEstimates/RootHdisc.lean.
- (26) [step 26] There is e, depending on Z, such that every h holomorphic on Z with polynomial growth on Z.pts agrees on Z.pts with S/Δ^e for some S ∈ ℂ[ξ][t] with deg_t S < deg_t P. T2, relative to ComplexKahlerGeometry §3.5 (planned). Locators: `PtsDetIdentityCondition`; proof AH/PlurisubharmonicWeights/NormIdentityKey.lean, which exists but was refused by the service (report).
- (27) [step 27] Let n ≥ 1 and w have local determinant bounds along branches. There is a such that for every C ≥ 0 there is τ ∈ (0, 1] such that for all large m there are k ≥ C·τ·m^n functions holomorphic on Z, each L² for (a, m·w + τm·ℓ), linearly independent on Z.pts. T1 relative to (21), (22), (25). Locators: `SpaceNNRealCondition`; proof AH/AnalyticStepProofs/ArithmeticHyperbolic2.lean, `arithmeticHyperbolic_8`.
- (28) [step 28] Sup bounds from L² bounds, as filed, with E and E′ independent of h, w, i, j and A. T2. Locators: `AddSubmonoidIsFormCondition_2`; proof AH/AnalyticStepProofs/AndEventuallyGeAtTop.lean.
- (29) [step 29] The polynomials, as filed:
  - Data: n ≥ 1, a ≥ 0, w with local determinant bounds along branches and w ≤ A + a·ℓ − b·log abs(X/Δ^e)² on Z.pts.
  - Conclusion: for every C ≥ 0 there are τ ∈ (0, 1] and E such that for all large m there are k ≥ C·τ·m^n polynomials S_i ∈ ℂ[ξ][t] with deg_t S_i < deg_t P, linearly independent over ℂ, with abs(S_i)²·abs(X/Δ^e)^(2bm) ≤ B_i·(1 + abs(ξ)²)^(⌈m(a+τ)⌉+E) on Z.pts.
  - T1 relative to (26)–(28). Locators: `PolynomialMvPolynomialCondition_9`; the implication in AH/PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean; proof AH/AnalyticStepProofs/TotalDegr.lean.
- Check to keep: the trivial cover P = t, Δ = 1. The triage recomputed it: dimension (m(a + τ))^n/n! against C·τ·m^n.

**Acceptance test.** `Suggested.lean` should state these headline theorems: §12(d), (54), (58), (4), (5), (7), (9), (16), (19), (21), (25), (26), (27) and (29).

- All but (54) and (58) need only Mathlib, Tau Ceti, the class P, Levi-form and mollifier definitions, and Part I's branched-cover data.
- (54) and (58) need the cone, curvature-field, Φ, ω and supersolution definitions of Parts I and II.
- A Part III `Suggested.lean` does not import theirs. It restates exactly the definitions of their `Suggested.lean` files that it uses, unchanged.

## Suppliers

- **EntireCurvesAndGeneralType (base; DESIGN #38246, submitted, not merged).**
  - §3(a)(i)–(iv), library.
  - §3(b)(i), §3(c)(ii), §3(d).
  - §4.1, §4.2(a), §4.3(b)(i)–(vii), §4.4, §4.5 with (d)(i)–(iv), §4.6(f).
  - §6.1, §6(a)(i)–(iii), §6(b).
  - The family has no entry in the merge order yet.
- **EntireCurvesAndGeneralTypePartII (DESIGN #38433, submitted).** §8.1, §8(a), §8(b), §8(e), §8(f), and (43)(i)–(iv).
- **SingularHermitianMetricsAndL2Methods (main, nested under RiemannHypothesisForDirichletLFunctions).** All planned, none in Tau Ceti yet:
  - §0.1 (plurisubharmonic functions; correction 5);
  - §0.3(a) (radial regularisation; (5), (9), (16));
  - §0.3a(a) (Riesz representation; (9) by correction 6);
  - §1.2 (uniform Skoda; (10));
  - §3.7(a) (sub-mean with a weight; (19) by correction 6);
  - §3.8 (Hörmander with the datum measured by the Levi form; (15), (16), (19)).
  - For comparison only: §3.2 (with (11)) and §9.1 (with (19)).
- **ComplexKahlerGeometry §3.5.** `riemann_extension`, local form on open subsets of ℂ^n, used in (26). Planned. Tau Ceti has only the coordinate-hyperplane case, `TauCeti.exists_analyticOnNhd_prod_eqOn` (Analysis/Complex/RemovableSingularity.lean).
- **Tau Ceti (pinned).**
  - `TauCeti.addHaar_image_criticalPoints_eq_zero` (54);
  - `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` and `TauCeti.HasWeakConjWirtingerDerivOn.exists_differentiableOn_ae_eq` (13);
  - `TauCeti.ballPoissonIntegral` and `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (6);
  - through Part I: `TauCeti.leviForm` and its laws, `TauCeti.wirtingerDeriv`, `TauCeti.conjWirtingerDeriv`, `DifferentiableOn.analyticOnNhd_of_finiteDimensional`.
- **Mathlib.**
  - `MeasureTheory.lintegral`, `MeasureTheory.toMeasurable`, `MeasureTheory.Lp`;
  - `IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div`, `VitaliFamily.ae_tendsto_rnDeriv`;
  - `UpperSemicontinuousOn`, `MeasureTheory.convolution`, `ContDiffBump`;
  - `Matrix.IsHermitian.eigenvalues`, `Real.geom_mean_le_arith_mean_weighted`;
  - `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`, `Polynomial.Monic`.
- **For comparison only (Remarks and Boundaries).**
  - PDE §3.2a (open pull request #3027) and FlatLevelSetsInPhaseTransitions §1.1 (open pull request #7207), for (6);
  - ComplexKahlerGeometry §6.1, for (11);
  - OptimalTransport (the real Monge–Ampère viscosity notion), for §12(c).

## Consumers

- **EntireCurvesAndGeneralTypePartIV (#37104).**
  - §12(a)–(c), the bound det ≥ c in the viscosity sense on open sets of ℂ^n;
  - §16(b), local determinant bounds along branches;
  - (58), for the weight at the threshold (its §20);
  - (29), for the count of sections (its §21).
- **Indirectly**, the consumers of the family's two theorems: the EffectiveBombieriLangAndLangVojta targets (#38169–#38172), through Part IV §21.
- **Later roadmaps.**
  - The viscosity Monge–Ampère bounds, the equivalence (4), the mollification (7) and the bump property (21) are general facts of pluripotential theory. A roadmap on viscosity solutions of complex Monge–Ampère equations, or on Bedford–Taylor theory (excluded by SingularHermitianMetricsAndL2Methods and ComplexHessianEquations), could cite them.
  - (20) is a packing lemma for sets of positive outer measure.
  - (26) and (28) are statements on functions on branched covers of ℂ^n that a roadmap on Nevanlinna theory or on analytic covers could cite.

## Sources

- **AAC26.** The readable edition of the Alpöge–Anonymous–Claude Lean proofs, the same work and key as in Parts I and II.
  - Where: GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd (2026-12-16), folder `projects/04-bombieri-lang-heights-hypersurfaces/src/P/ArithmeticHyperbolicity/`.
  - Licence: Apache-2.0. The original release is by Levent Alpöge and the edition by Andrew V. Sutherland. Licence class `author-page`, status certified.
  - Recorded fetch: AH/HolomorphicPeakFunctions/Space.lean, which holds the definitions and steps 4–17 and 19–22.
  - All 33 files the filed text names exist at the commit.
    - 31 were read through the service: Space.lean, 5 cached from the earlier parts' jobs, and 25 fetched by this job. None contains `sorry`, `admit` or an `axiom`.
    - AH/PlurisubharmonicWeights/DifferentiableOnConstHM.lean (proof of (14)) and AH/PlurisubharmonicWeights/NormIdentityKey.lean (proof of (26)) were refused as "not a document". This is the known quirk for some files of this repository. Their statements were read in Space.lean and AH/HyperbolicCones/EqnRoot.lean, and neither route needs their proofs.
  - Cited for definitions, statements and the routes of the T2 and T3 clauses.
- **No other work is needed.**
  - Corrections 1–10 use only Mathlib, Tau Ceti and the roadmaps above.
  - A design that cites Hörmander for (14), or a published source for the viscosity Monge–Ampère notion, records it in `sources.toml` first.
  - Nothing was requested in `needs-references.toml`.

## Risks

- **The family's theorem is open in the published literature.**
  - The only source is an unrefereed, machine-written Lean development.
  - Here the T3 clauses are (9), (14), (19) and (25) as filed, and (21) leaves the comparison of weights to the development.
  - Mitigation: the development is sorry-free at the pinned commit, and every statement here was compared with its Lean statement (report). Correction 6 gives outlines that would lower the T3 count to (19).
- **The base parts are still designs.**
  - Part I's labels and statuses come from its submitted design (#38246), whose round-2 repair is parked. Part II's come from #38433.
  - If review renames a clause of §3, §4, §6 or §8, or changes (43), the Boundaries and the status recomputation must be redone.
- **Supplier status.**
  - SingularHermitianMetricsAndL2Methods (§§0.1, 0.3, 0.3a, 1.2, 3.7, 3.8) and ComplexKahlerGeometry §3.5 are planned on main, not implemented. (10), (15), (16), (26), and the outlines of correction 6, cannot be proved in Lean before they land.
  - PDE §3.2a is only in open pull request #3027.
- **Uniformity.**
  - The content of (19), (21), (25) and (27) is uniformity: C in R and v; τ and the count in m; the constant C₂₅ independent of w, l and g.
  - The design must keep the development's quantifier order exactly: a before C in (27) and (25); τ after C; E after τ in (29); E, E′ before h, w, i, j and A in (28). A restatement with the constants depending on the weight would make (27) and (29) unprovable.
- **Integrals and carriers.**
  - The weighted integrals are lower integrals of functions not known to be measurable. A design that silently switches to Bochner integrals changes (14)–(16), (21) and (25) for non-measurable weights.
  - The max-norm polydiscs are built into (20), (21) and the bump property; the Euclidean balls of SingularHermitianMetricsAndL2Methods must be converted explicitly.
- **Size.** About forty clauses in three layers. The design stays manageable only if Parts I–II and SingularHermitianMetricsAndL2Methods are cited and never restated.
- **Acceptance test.** `Suggested.lean` must restate Parts I–II's definitions verbatim; two drifting copies would be a defect.
