Verdict: part-ii
Name: EntireCurvesAndGeneralTypePartIV
Base: EntireCurvesAndGeneralType
Owner: none

# Entire curves and general type, Part IV: the reparametrisation lemma in a cone, the transport of derivative bounds, the envelope condition from sections, the weight at the threshold, and the family's two theorems

This target was filed as board issue #37104. It holds §§17–21, the last part of a four-part family numbered continuously:

- EntireCurvesAndGeneralType, §§1–6, board issue #37101, verdict `design`. Its design is DESIGN-EntireCurvesAndGeneralType (#38246, submitted). The round-2 repair FIX-DESIGN-EntireCurvesAndGeneralType is parked on a references request; it keeps the submitted labels. The labels below are those of that repair.
- EntireCurvesAndGeneralTypePartII, §§7–11, board issue #37102, verdict `part-ii`. Its design (#38433) is done. Its package is under review, and it is the last entry of the merge order.
- EntireCurvesAndGeneralTypePartIII, §§12–16, board issue #37103, verdict `part-ii`. Its design DESIGN-EntireCurvesAndGeneralTypePartIII (#38593) is submitted.

**Why `part-ii`.** The four targets are one development cut into parts, and this part starts where Part III stops:

- Part II proves the supersolution bound (53): a supersolution is at least −D at a point of the cone that has derivative bound D and satisfies the envelope condition.
- Part III proves that the infimum of supersolutions, read along a framed chart, has a lower Monge–Ampère bound in the viscosity sense (58), and that such a weight on a branched cover gives many polynomials with growth bounds (29).
- This part produces the two conditions at a point that (53) needs. Derivative bounds come from the absence of entire curves, or from hyperbolicity modulo a set, transported through polynomial maps (§§17–18). The envelope condition comes from one nonzero section (§19).
- It then builds the weight at the threshold level (§20). Finally, the counting argument shows that a model whose cone has local derivative bounds off a hypersurface has a function field of general type, and the family's two theorems follow (§21).

The base is Part I, as for Parts II and III (the family's convention). Parts II and III are suppliers, cited by section and clause; this part restates no definition of theirs.

**Not planned elsewhere.** The searches are listed in the report. No roadmap on main, no open roadmap pull request, no board package and neither pinned library defines or states any of the following:

- closed homogeneous sets, or a uniform bound for the Fubini–Study derivative of holomorphic discs in a set without entire curve (Brody's lemma in any form);
- local derivative bounds on a cone, or their transport through polynomial maps with b∘a = h·id;
- the polynomial maps between the set S_x of a model and the complex cone S(V);
- the envelope condition from a section, the weight at the threshold, or the counting argument;
- the family's Theorems A and B. Part I states these in prose only (correction 1).

The neighbours, and how they bound this part:

- BlochLandauAndSchottky (open pull request #3335) excludes Zalcman's rescaling lemma, the spherical derivative and Kobayashi hyperbolicity. Its Ahlfors lemma is a one-variable curvature statement.
- BallQuotientsAndComplexHyperbolicLattices §10.1 (main) proves that holomorphic maps between balls and their quotients decrease distances. Part I's Downstream consumers already name it as a possible later user of the chain pseudo-distance of Part I 1.2(c).
- GeometricFreyMazur (main) uses the Kobayashi metric inside one route and states no result about it.

**No merge.** No open target or design plans the same theory:

- Parts I–III (DESIGN #38246, #38433, #38593) are suppliers. Part I lists "the proofs of the family's two theorems and everything named in Downstream consumers for Parts II–IV" as not in its roadmap. Part II hands "their derivation from the absence of entire curves and from sections, and the family's two theorems" to this part. Part III's Downstream consumers name this part's uses.
- EffectiveBombieriLangAndLangVojtaPartIII (#38171) §16 and EffectiveBombieriLangAndLangVojtaPartIV (#38172) §24 consume Theorems A and B. They cite them as "Theorems A and B of EntireCurvesAndGeneralType §1, proved in EntireCurvesAndGeneralTypePartIV §21". They are consumers.
- #38171 §18 has the logarithmic analogue of Theorem B, hypothesis (LB), as a named hypothesis there. This part excludes the logarithmic variant (filed "Not in this part"), so (LB) is a neighbour, not a merge (Consumers).
- No other open target mentions entire curves, Brody, Kobayashi, hyperbolicity modulo a set or derivative bounds.

## Scope

### What this roadmap owns

In the order the mathematics forces (Layer k = family §k, as in Parts I–III):

1. **Derivative bounds from the absence of entire curves (filed §17, Layer 17).**
   - Closed homogeneous sets S ⊆ ℂ^N: 0 ∉ S, S ∪ {0} closed, c·S ⊆ S for c ≠ 0.
   - (59): a closed homogeneous set without entire curve has a uniform bound for the Fubini–Study derivative of holomorphic discs in it at their centre.
   - The two auxiliary statements of its route become clauses of this roadmap (correction 4): the reparametrisation of a disc with a large derivative, and the normalised lifts of a disc with bounded derivative.
2. **Transport of derivative bounds (filed §18, Layer 18).**
   - Local derivative bounds at points of a cone.
   - The set S_x of an arbitrary model x. This is the name for the set Part I 4.7(g) writes out for smooth models.
   - (a) [step 60]: transport from a closed homogeneous set without entire curve through polynomial maps with b∘a = h·id on pts.
   - (b) [step 63]: the same from a set hyperbolic modulo an arbitrary subset Δ, at the points y with a(y) ∉ Δ.
   - (c) [step 69]: such maps between S_x and S(V) for every model x of k(V).
3. **The envelope condition from a section (filed §19, Layer 19).**
   - The multilinear form P_l(y; Q) and its scaling law.
   - (a) [step 61]: a comparison of two homogeneous polynomials along a framed map gives the envelope condition.
   - (b) [step 81]: a nonzero section at ((n + 2)m, j) with j ≤ (1 + δ)m gives the envelope condition at level δ off a hypersurface of the branched cover.
4. **The weight at the threshold (filed §20, Layer 20).** (62): from local derivative bounds and the envelope condition at every level above δ, a weight on the branched cover with local determinant bounds along the branches and the upper bound (1 + δ)·log(1 + |ξ|²) − (n + 2)·log|u|², with an explicit formula through φ_min,δ.
5. **Counting and the two theorems (filed §21, Layer 21).**
   - (a) [step 83]: if a model's cone has local derivative bounds off a hypersurface, its function field is of general type.
   - (b) [step 84]: Theorem A. (c) [step 85]: Theorem B. Both are stated in full here (correction 1).
   - The assembly: which statement of which part enters which theorem.

### Boundaries

- **Part I (base).** This part imports, and does not restate, the following (section numbers and clause labels of the Part I design):
  - 1.1(a), with its bullet that S(V) is scale-stable and S(V) ∪ {0} closed; 1.2(b) (sets without entire curve); 1.2(c) (chains, d_S, hyperbolicity modulo a set, with symmetry, the triangle inequality and invariance under scalars); 1.4(e) (general type in dimension n), with its bullet that algebraic extensions are of general type in dimension 0.
  - 2.1 (models); 2.4(d) (smooth models in characteristic 0).
  - 3.1(b)(i) (the Green formula on the disc); 3.2(c)(iii) (normal families); the library laws §3(a) of the Levi form; §3(c)(i).
  - 4.1 (cones, pts, T_y, frames, F_χ); 4.2(a) (Gram, FS, the Levi form of log|·|², FS(cy; cV + ay) = FS(y; V), FS ≤ |V|²/|y|²); 4.3(b)(i)–(vii); 4.4 and (c) (curvature fields); 4.5 (Φ_(δ,φ)); 4.7(g) (the cone of a smooth model).
  - 5.1 (domination); 5.2 (data, sections H(E, j)); 5.3(b); 5.4(c); 5.6(e)(i), (ii).
  - 6.1 (branched-cover data); 6.2(a)(i), (iii); 6.3 (presentations); 6.4(e); 6.5 (framed maps, adapted framed maps) with (h) and (i).
- **Part II.**
  - 8.2(a) (supersolutions), 8.2(b) (φ_min,δ), 8.2(e) (the pointwise reading; used in a Check);
  - (43)(i) (a constant supersolution, n ≥ 1) and (43)(ii) (openness in the level);
  - 8.4(c) (the derivative bound at a point), 8.4(d) (the envelope condition at level δ);
  - (53) (the supersolution bound, δ ≥ 0).
- **Part III.**
  - 12.1(a)–(c) (class P; det ≥ c at a point and in the viscosity sense);
  - (58) (the viscosity bound for the infimum of supersolutions along a framed chart);
  - 16.1(b)(ii) (local determinant bounds along the branches);
  - (29) (many polynomials with growth bounds from a weight).
- **The logarithmic variant** of the development (AAC26, AH/LogGeneralType/IsLogGeneralType.lean) is not in this part, as filed and as Part I says. EffectiveBombieriLangAndLangVojtaPartIII §18 keeps it as the named hypothesis (LB).
- **Kobayashi theory.** Part I excludes the general Kobayashi theory of complex spaces. (59) is the cone form of Brody's lemma for compact subsets of ℙ^(N−1)(ℂ): S ↦ its image in projective space is a bijection between closed homogeneous sets and closed subsets of ℙ^(N−1)(ℂ), and FS is the pull-back of the Fubini–Study length. Brody's theorem for compact complex manifolds is not planned here.
- **Not owned and not restated, from Mathlib and Tau Ceti** (exact names under Suppliers):
  - holomorphic maps, power series and Taylor polynomials, and the Cauchy estimates;
  - removable singularities, isolated zeros and the order of a zero;
  - locally uniform limits of holomorphic maps and of their derivatives;
  - the Borel–Carathéodory theorem, and harmonic functions on discs as real parts of holomorphic functions;
  - the Dirichlet problem on balls and the weak maximum principle (Tau Ceti);
  - polynomial rings, compactness, monotone convergence.

### Numbering

- The filed labels stay visible as bold aliases: §17 (59) with the steps 1–5 of its route; §18(a)–(c) [steps 60, 63, 69]; §19(a), (b) [steps 61, 81]; §20 (62); §21(a)–(c) [steps 83, 84, 85].
- Step numbers are the development's. Step k is the k-th field of the structure in AAC26, AH/AnalyticStepProofs/BirationalData.lean; most steps are implications whose conclusion is the statement filed here. The steps that are not this part's belong elsewhere:
  - Part I: 18, 23, 24, 30–32, 47, 57, 64–68, 70–82;
  - Part II: 33–53;
  - Part III: 4–29 and 54–58.
- As in Parts II and III, the design organises each layer by its mathematics, with section numbers 17.1, 17.2, …, and keeps every filed label as an alias.

### Conventions (adopt Part I's design, not the filed notation)

- **Carriers.** Points of ℂ^N, ℂ^n live in `EuclideanSpace ℂ (Fin N)`. |·| is the Euclidean norm, and the filed ‖·‖ is ‖·‖_∞, so B(y, s) is a polydisc (Part I, Conventions). The filed ℓ_y(z) = Σ conj(y_i)·z_i is ⟪y, z⟫, which is conjugate-linear in the first entry, as in Part I.
- **Discs.** The filed 𝔻 is Part I's D. The filed mean_𝕋 is Part I's m(·) = `Real.circleAverage · 0 1`. Part II already writes 𝔻 and m. "X : 𝔻 → S holomorphic" means X : ℂ → ℂ^N complex differentiable on 𝔻 with X(𝔻) ⊆ S; this is the development's form and Part II 8.4(c)'s.
- **Fubini–Study.** FS carries no 1/π (Part I).
- **Branches.** Write branches (U, β), as Part III does. §21 uses τ ∈ (0, 1] for the parameter of Part III (29), and the filed §20 writes branches (U, τ); the two would clash.
- **Overloaded letters.** The design gives distinct names to:
  - the filed "h": a holomorphic function in §17, a polynomial on ℂ^N in §18, a polynomial in ξ in §§19–20, a polynomial over k in §21;
  - "A": a polynomial in §19, a constant in §20;
  - "D": the derivative bound, while D is the unit disc in Part I.
- **Status words.** As in Part I: T1, the route written is complete from Mathlib, Tau Ceti, the cited sections and earlier statements (it may rest on T2 statements elsewhere); T2, an outline, with the development's proof as the detailed reference. The filed text's T3 does not survive correction 3.

### Corrections the design must make

1. **Theorems A and B are stated here, in full.** The filed §21(b), (c) say "Theorem A (B) of EntireCurvesAndGeneralType §1 holds". The Part I design has no labelled Theorems A and B. It states them in prose (its Summary and Downstream consumers) and defines their predicates (1.1(a), 1.2(b), (c), 1.4(e)). Part I's triage decided that their formal statements are this part's acceptance test. So R21(b), (c) below state them with their hypotheses, and the consumers (#38171 §16, #38172 §24) should cite this part's §21(b), (c).
2. **Cite, do not re-prove.**
   - §18(c)'s first conclusion, that S(V) is a closed homogeneous set, is the bullet of Part I 1.1(a). The route of (c) cites it.
   - Step 0 of the route of §18(b) is Part I 1.2(c). That clause reverses a chain by a disc automorphism, concatenates chains, rescales their ends, and proves d_S symmetric, scale-invariant and subject to the triangle inequality (T1 there). Part I uses (a − z)/(1 − conj(a)·z) where the filed text uses (z + s)/(1 + conj(s)·z); either works.
   - S_x is the set Part I 4.7(g) writes out, read for every model. Part I 6.5(h) [step 80] is stated for a cone with exactly these points.
   - β of §19 is the constant B in Part I 6.5's definition of a framed map. P_l(y; Q) extends Part I 6.5's P_l(p) = P_l(u(p); F(p)).
   - (W1) of §20 is "w has local determinant bounds along the branches", Part III 16.1(b)(ii), in the sense of Part III 12.1(a)–(c). State it by that clause rather than repeating the definition.
3. **Statuses.** The filed Status lines quote statuses of the base parts that their designs have since changed. Recompute them from the designs:
   - Part I: 1.2(c), 2.4(d), 3.2(c)(iii), 4.2(a), 4.3(b)(i)–(vii), 5.3(b), 5.4(c), 5.6(e)(i), 6.2(a)(i), 6.4(e), 6.5(h) and 6.5(i) are T1; §3(a), §3(c)(i) and the library clauses of 4.2(a) are pinned declarations. 4.4(c), 4.6(e), (f), 4.7(g), 5.3(a), 5.6(e)(ii), 6.2(a)(iii), 6.2(b) and 6.4(f) are T2. The filed text has 4.3(b)(v), (vi), 4.7(g), 5.3(b), 6.2(a)(iii), 6.4(e) and 6.5(h) at T3, and 3.2(c)(iii), 4.2(a), 4.3(b)(i), (iii), (iv) and 6.5(i) at T2.
   - Part II: (43)(i), (ii) are T1 (filed T3); (53) is T1, relative to Part II's T2 statements (41) for k ≥ 2, (44)–(46), (48) and (50).
   - Part III: (58) and (29) are T1 (filed: (58) T2), relative to Part III's T2 statements, among them (16) and (21).
   - With the current designs no T3 statement remains anywhere in the chain to Theorems A and B. The T2 leaves are in Parts I–III; the Status line of §21 lists them from the designs' own Status lines.
4. **§17 becomes T1.** The filed route leaves steps 1 and 2 to the development "with no route written". Both have short classical routes. Write them as clauses of their own:
   - **Step 1, the reparametrisation (Brody's lemma; R17(b)).** Let X : 𝔻 → S be holomorphic with FS(X(0); X′(0)) ≥ 64R², and fix ρ ∈ [1/4, 1).
     - On 𝔻̄ put u(z) = (1 − |z|²)·FS(X(ρz); ρ·X′(ρz))^(1/2). It is continuous and vanishes on 𝕋, so it has a maximum λ at some z_0 ∈ 𝔻, with λ ≥ u(0) ≥ 8ρR ≥ 2R.
     - With φ(w) = (w + z_0)/(1 + conj(z_0)·w) one has (1 − |w|²)·|φ′(w)| = 1 − |φ(w)|². So Y(w) = X(ρφ(w)) satisfies (1 − |w|²)·FS(Y(w); Y′(w))^(1/2) ≤ λ, with equality at w = 0.
     - g(ζ) = Y(ζ/λ) on {|ζ| < λ} has values in S, FS(g(0); g′(0)) = 1, and FS(g(ζ); g′(ζ)) ≤ (1 − |ζ|²/λ²)^(−2) ≤ 16/9 for |ζ| < λ/2, a disc that contains {|ζ| < R}.
     - Only FS(y; cV) = |c|²·FS(y; V) and the continuity of FS off y = 0 are used; the bound 16/9 is better than the filed 16.
   - **Step 2, the normalised lifts (R17(c)).** Let g be holomorphic on {|z| < R} with values in S and FS(g; g′) ≤ B. Then v = log|g|² has Lev(v; z; 1) = FS(g(z); g′(z)) ∈ [0, B] (Part I 4.2(a) and §3(a)(ii)).
     - For r < r′ < R with B·r′² ≤ (B + 1)·r², let H be harmonic on {|z| < r′} with boundary values v (Tau Ceti `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`).
     - The weak maximum principle (Tau Ceti `TauCeti.le_of_laplacian_nonneg_le_frontier`), applied to v − H and to H − v − B·(r′² − |z|²), gives −B·r′² ≤ v − H ≤ 0.
     - Write H = Re F with F holomorphic (Mathlib `InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq`), normalise Im F(0) = 0, and put h = −F/2. Then e^(−(B+1)r²) ≤ |e^h·g|² ≤ 1.
     - The development states this for every B ≥ 0, with e^(−(B+1)r²) and upper bound N; the filed text specialises to B = 16. State it for every B.
   - **Step 3** is Mathlib `Complex.borelCaratheodory`: a holomorphic function on a disc is bounded on smaller discs by an upper bound for its real part and |f(0)|.
   - **Step 4** uses Part I 3.2(c)(iii), with Mathlib `TendstoLocallyUniformlyOn.deriv` for the convergence of derivatives.
   - **Step 5** uses Mathlib `DifferentiableOn.hasFPowerSeriesOnBall` and `HasFPowerSeriesOnBall.tendstoUniformlyOn` for the Taylor polynomials, and `TendstoLocallyUniformlyOn.differentiableOn` for the uniform limits.
   - **Result.** (59) is then T1 relative to Part I 3.2(c)(iii) and 4.2(a), both T1. Brody's paper is the classical source of step 1 (Sources).
5. **The Check of §17 on a plane cubic** leans on the lifting Remark of Part I 1.2. That Remark is not a planned statement: its reason is the triviality of line bundles on ℂ. Either use an explicit lift, or put the negative control on S = ℂ² ∖ {0}:
   - The explicit lift for y² = 4x³ − g₂x − g₃ is z ↦ σ(z)³·(℘(z), ℘′(z), 1), with σ the Weierstrass sigma function. It is entire and nowhere zero, since at a lattice point the factor σ³ cancels the triple pole of ℘′.
   - On S = ℂ² ∖ {0}, the entire curve (1, z) and the discs (1, Rz) show the failure (Part I 1.2, Checks; Part II 8.4, Checks).
6. **A note for Part I, not a change here.** Part I's Downstream consumers line for this part omits 1.1(a) and 3.1(b)(i), which §21(b), (c) and §19(a) use. A later revision of Part I may add them.

### Generality

The filed statements are already at the generality the source supports, and the design keeps it:

- (59) is for every closed homogeneous S ⊆ ℂ^N, not only for complex cones of varieties.
- §18(a), (b) are for every closed homogeneous S and, in (b), every subset Δ. The route of (b) does not use (59).
- §18(c) and §21(a) are for every model x; smoothness is not assumed.
- Theorems A and B are for every field k with a ring homomorphism to ℂ. No finite generation is assumed, nor smoothness, normality or geometric irreducibility of V.
- The development assumes n = dim V ≥ 1. For n = 0, k(V) is algebraic over k and is of general type in dimension 0 by the bullet of Part I 1.4(e). The design may state the theorems for every n, with n = 0 as a Check.
- In R17(c) the bound B is a parameter (correction 4); the filed B = 16 is a special case.
- The manifold form of (59), Brody's lemma on a compact Hermitian manifold, would need the Kobayashi theory that Part I excludes. It is a Boundary, not a generalisation owed here.

### Statuses after the corrections

- T1:
  - (59), R17(b) and R17(c), with correction 4;
  - §18(a), relative to (59), Part I 4.2(a) and Mathlib;
  - §18(b), relative to Part I 1.2(c), 4.2(a), 4.3(b)(i), (iii)–(vi);
  - §18(c), from the definitions of Part I 1.1 and 2.1;
  - §19(a), (b), relative to Part I 3.1(b)(i), 4.2(a), 4.3(b)(iii), (iv), 6.3, 6.4(e), 6.5;
  - (62), relative to Part I 4.4(c) (T2) and 6.2(a)(iii) (T2), Part II (43)(i), (ii) and (53), and Part III (58);
  - §21(a)–(c), relative to Part I 2.4(d), 4.7(g) (T2), 5.3(b), 5.4(c), 5.6(e), 6.5(h), (i), Part III (29), and the above.
- T2: none in this part.
- T3: none.
- Without correction 4, (59) stays T2 as filed, and §18(a) and the route of Theorem A are T1 relative to it.

## Final targets

Locators are files of AAC26 at commit 91ea0fd, relative to `projects/04-bombieri-lang-heights-hypersurfaces/src/P/ArithmeticHyperbolicity/` (AH), with the declaration that holds the statement. "Step k" is the k-th field of the structure in AH/AnalyticStepProofs/BirationalData.lean. Declaration names are locators only and are never used as mathematical names.

**R17. Derivative bounds from the absence of entire curves (filed §17).**

- (a) Definition. S ⊆ ℂ^N is a closed homogeneous set if 0 ∉ S, S ∪ {0} is closed and c·y ∈ S for y ∈ S and c ≠ 0. (AH/HyperbolicCones/Brody.lean: `IsClosedInsertCondition`.)
- (59) [step 59] For every N and every closed homogeneous S ⊆ ℂ^N without entire curve (Part I 1.2(b)) there is D ≥ 0 with FS(X(0); X′(0)) ≤ D for every X holomorphic on 𝔻 with X(𝔻) ⊆ S.
  - Locators: AH/HyperbolicCones/Brody.lean `BrodyImpl`; the step is `BrodyCondition_2` in AH/PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean; proof AH/HolomorphicCurveEstimates/BrodyCondition.lean `brodyCondition_2`, gluing in AH/HolomorphicCurveEstimates/SpaceNeDeriv.lean.
  - T1 with correction 4.
- (b) Reparametrisation (step 1 of the route). Let 0 ∉ S ⊆ ℂ^N, R > 0, and X holomorphic on 𝔻 with X(𝔻) ⊆ S and FS(X(0); X′(0)) ≥ 64R². Then there is g holomorphic on {|z| < R} with values in S, FS(g(0); g′(0)) = 1 and FS(g(z); g′(z)) ≤ 16 there. (AH/HolomorphicCurveEstimates/SpaceEqBall.lean `spaceEqBall`.) T1 (correction 4), where the constant 16/9 also holds.
- (c) Normalised lifts (step 2 of the route). Let 0 ∉ S ⊆ ℂ^N, 0 < r < R, B ≥ 0, and g holomorphic on {|z| < R} with values in S and FS(g(z); g′(z)) ≤ B there. Then there is h holomorphic on {|z| < r} with Im h(0) = 0 and e^(−(B+1)r²) ≤ |e^h·g|² ≤ N on {|z| < r}. (AH/PlurisubharmonicWeights/DifferentiableOnEqBall.lean `differentiableOnEqBall`.) T1 (correction 4), where the upper bound 1 also holds.
- Checks to keep:
  - N = 1, where FS ≡ 0;
  - the negative control of correction 5.

**R18. Transport of derivative bounds (filed §18).** C is a cone of dimension n in ℂ^N (Part I 4.1).

- Definitions:
  - y ∈ pts has a local derivative bound if there are D and a neighbourhood W of y in ℂ^N such that every x ∈ W ∩ pts has derivative bound D (Part II 8.4(c)). (Brody.lean and Chain.lean: the conclusions of the steps 60 and 63, a bound on a neighbourhood of y, vacuous off pts.)
  - For a model x = (x_0, …, x_M) of K over k with ι (Part I 2.1), S_x is the set of y ∈ ℂ^(M+1), y ≠ 0, with G^ι(y) = 0 for every homogeneous G ∈ k[Y_0, …, Y_M] such that G(x) = 0. (AH/ModelsAndBlowups/Dominates.lean `MvPolynomialIsHomogeneousCondition_18`.)
- (a) [step 60]
  - Data: S ⊆ ℂ^N′ closed homogeneous without entire curve; e ≥ 1; polynomial maps a : ℂ^N → ℂ^N′ and b : ℂ^N′ → ℂ^N over ℂ, every b_l homogeneous of degree e; a polynomial h on ℂ^N.
  - Hypothesis: a(y) ∈ S ∪ {0} and b(a(y)) = h(y)·y for every y ∈ pts.
  - Conclusion: every y ∈ pts with h(y) ≠ 0 has a local derivative bound.
  - Locators: Brody.lean `ConeSpaceCondition`; the step is `BrodyCondition`; proof AH/AnalyticStepProofs/SpaceMvPolynomial.lean.
  - T1.
- (b) [step 63]
  - Data: S ⊆ ℂ^N′ closed homogeneous and Δ ⊆ ℂ^N′ any subset with S hyperbolic modulo Δ (Part I 1.2(c)); e, a, b, h as in (a), and every a_i homogeneous of one degree e′ ≥ 0.
  - Hypothesis: as in (a).
  - Conclusion: every y ∈ pts with h(y) ≠ 0 and a(y) ∉ Δ has a local derivative bound.
  - Locators: AH/HyperbolicCones/Chain.lean `ConeSpaceCondition_4`; the step is `ArithmeticHyperbolicCondition_36`; proof AH/HyperbolicCones/SpaceMvPolynomial.lean.
  - T1; the route does not use (59).
- (c) [step 69]
  - Data: k with ι; V a projective variety over k (Part I 1.1(a)), given by M_V and I; x = (x_0, …, x_M) a model of k(V) over k; G ∈ k[X_0, …, X_(M_V)] homogeneous with G ∉ I.
  - Conclusion: S(V) is a closed homogeneous set. There are integers e ≥ 1 and e′ ≥ 0, a_0, …, a_(M_V) ∈ k[Y_0, …, Y_M] homogeneous of degree e′, b_0, …, b_M ∈ k[X_0, …, X_(M_V)] homogeneous of degree e, and h ∈ k[Y_0, …, Y_M], such that h(x)·G(a(x)) ≠ 0 in k(V), and a^ι(y) ∈ S(V) ∪ {0} and b^ι(a^ι(y)) = h^ι(y)·y for every y ∈ S_x.
  - Locators: Dominates.lean `BirationalImpl`; proof AH/LogGeneralType/MvPolynomialIsHomogeneousCondition.lean.
  - T1.
- Check to keep: for the model (1, v_1, …, v_(M_V)) of the coordinates of V, S_x = S(V) and a = b = id, h = 1, e = e′ = 1 work.

**R19. The envelope condition from a section (filed §19).**

- Setting:
  - C is a cone of dimension n in ℂ^(M+1), Z = (P, Δ) branched-cover data in n variables, and u a framed map from Z to C with numbers l_(i,α) and constant β (Part I 6.1, 6.5).
  - F(p) = (u_0(p), …, u_n(p)), and P_l(y; Q) = Σ_i Σ_α l_(i,α)·y_i·minor_α(Q) for y ∈ ℂ^(M+1) and Q ∈ (ℂ^(M+1))^(n+1).
  - Prove the scaling law P_l(cy; ΛQ) = c·det Λ·P_l(y; Q).
  - (AH/HyperbolicCones/Brody.lean: `conjIdentity`, `ConeNumPolynomialNumData`.)
- (a) [step 61]
  - Data: m ≥ 1 and j ≥ 0 integers, δ real with j ≤ (1 + δ)m, A, B ∈ ℂ[y_0, …, y_M] homogeneous of one degree, c ∈ ℝ.
  - Hypotheses: (i) every y ∈ pts with B(y) ≠ 0 is y_0·u(p) for some p ∈ Z.pts; (ii) |A(u(p))|²·|u(p)|^(2(n+2)m) ≤ c·|B(u(p))|²·(1 + |ξ|²)^j for every p = (ξ, t) ∈ Z.pts.
  - Conclusion: the envelope condition at level δ (Part II 8.4(d)) holds at u(p) for every p ∈ Z.pts with A(u(p))·B(u(p)) ≠ 0.
  - Locators: Brody.lean `ConeMvPolynomialCondition`; proof AH/LogGeneralType/HboundCompare.lean.
  - T1.
- (b) [step 81]
  - Data: k with ι; ξ a transcendence basis of K/k; x a model of K over k; C a cone of dimension n in ℂ^(M+1) with pts = S_x; (t, P, Δ) a presentation of K over k(ξ) (Part I 6.3) with branched cover Z; u a framed map from Z to C adapted to x and (t, P, Δ); m ≥ 1, j ≥ 0, δ with j ≤ (1 + δ)m; s ∈ K a nonzero section at ((n + 2)m, j) for x and ξ (Part I 5.2).
  - Conclusion: there is a nonzero h ∈ ℂ[ξ_1, …, ξ_n] such that the envelope condition at level δ holds at u(p) for every p = (ξ, t) ∈ Z.pts with h(ξ) ≠ 0.
  - Locators: Dominates.lean `ModelPairCondition_2`; proof AH/ModelsAndBlowups/HbmaxHcons.lean.
  - T1.
- Check to keep (recomputed by the triage): C = ℂ², P = t, Δ = 1, u(ξ, 0) = (1, ξ), u_1 = (0, 1).
  - Here β = 1, (ii) forces j ≥ 3m + deg A(1, ·), hence δ ≥ 2.
  - Directly, the envelope condition holds everywhere at δ ≥ 2 and nowhere at δ < 2, matching Part II 8.4, Checks.

**R20. The weight at the threshold (filed §20).**

- (62) [step 62]
  - Data: n ≥ 1, δ ≥ 0, C a cone of dimension n in ℂ^(M+1), Z branched-cover data in n variables, u a framed map from Z to C, with F and P_l as in R19.
  - (H1) u(p) has a local derivative bound for every p ∈ Z.pts.
  - (H2) For every δ′ > δ there is a nonzero h ∈ ℂ[ξ] such that the envelope condition at level δ′ holds at u(p) for every p = (ξ, t) ∈ Z.pts with h(ξ) ≠ 0.
  - Conclusion: there are w : ℂ^n × ℂ → ℝ and A ∈ ℝ with:
    - (W1) w has local determinant bounds along the branches (Part III 16.1(b)(ii));
    - (W2) w(p) ≤ A + (1 + δ)·log(1 + |ξ|²) − (n + 2)·log|u(p)|² for every p = (ξ, t) ∈ Z.pts.
  - For every curvature field K of C one may take w = Φ_(δ, φ_min,δ)(u, F) − (1 + δ)·log|P_l(u; F)|² on Z.pts and w = 0 elsewhere, with φ_min,δ for (C, K) (Part II 8.2(b)), finite at every u(p).
  - Locators: Brody.lean `ConePtsCondition`; the step is `ConeConditionPtsConditionCondition`; (W1) in AH/HyperbolicCones/EqnRoot.lean; proof AH/AnalyticStepProofs/FrameSpace.lean.
  - T1.
- The quantifier order is part of the statement: in the route, the lower bound −D for supersolutions near a point does not depend on the supersolution.
- Check to keep: C = ℂ², K = 0, δ = 2. (H2) holds, (H1) fails at every point, and φ_min,2 = −∞, because every constant is a supersolution at level 2 (Part II 8.2, Checks: γ is one exactly when δ < 2 + e^γ).

**R21. Counting and the two theorems (filed §21).**

- (a) [step 83]
  - Data: k with ι; K/k of transcendence degree n ≥ 1; x = (x_0, …, x_M) a model of K over k (smoothness not assumed); C a cone of dimension n in ℂ^(M+1) with pts = S_x; h ∈ k[Y_0, …, Y_M] with h(x) ≠ 0.
  - Conclusion: if every y ∈ pts with h^ι(y) ≠ 0 has a local derivative bound, then K/k is of general type in dimension n (Part I 1.4(e)).
  - Locators: Dominates.lean `ModelConeCondition`; the step is `ArithmeticHyperbolicCondition_30` in AH/ModelsAndBlowups/HyperbolicFiniteCondition.lean; proof AH/LogGeneralType/AddSubOfLe.lean.
  - T1.
- (b) **Theorem A** [step 84]. Let k be a field with a ring homomorphism ι : k → ℂ and V a projective variety over k (Part I 1.1(a)) of dimension n ≥ 1. If S(V) has no entire curve (Part I 1.2(b)), then k(V)/k is of general type in dimension n (Part I 1.4(e)).
  - Locators: Dominates.lean `HasTrdegFunctionFieldCondition`; the step is `SmoothModelBirationalCondition_2` (HyperbolicFiniteCondition.lean); the development's final theorem is `integralFilter_3` in AH/AnalyticStepProofs/IntegralFilter.lean; route in AH/AnalyticStepProofs/CharZeroRingHom.lean, with the model of AH/AnalyticStepProofs/RelevantCoord.lean.
  - T1.
- (c) **Theorem B** [step 85]. Let k, ι, V and n be as in (b), and G ∈ k[X_0, …, X_M] homogeneous with G ∉ I. If S(V) is hyperbolic modulo {y ∈ ℂ^(M+1) : G^ι(y) = 0} (Part I 1.2(c)), then k(V)/k is of general type in dimension n.
  - Locators: Dominates.lean `ModelMvPolynomialCondition`; the step is `SmoothModelBirationalCondition`; final theorem `integralFilter`.
  - T1.
- The quantifier order of (a) is part of the route: C_1 is chosen from Part I 5.6(e)(ii) and a; then τ and E_1 from Part III (29); then m with mτ ≥ E_1 + 2.
- Checks to keep (under the classical reading of Part I's Remark of 5.4):
  - The plane cubic: a = 1 is attained, (H1) fails, and dim H(3m, j) = 9(j − m) for j ≥ m + 1 is within the count bound with C′ = 9.
  - A genus-2 curve: inf 𝒬 = 3d/(3d + 2) < 1, so the supposition of the route fails, as it must.

**Acceptance test.** `Suggested.lean` must state Theorems A and B: this is the family's acceptance test, by Part I's triage decision. It should also state (59), §18(a), (b), (c) and §21(a), and (62) and §19(a), (b) if the carriers allow.

- Theorems A and B need Part I's carriers:
  - projective varieties with function field and S(V);
  - sets without entire curve, chains and hyperbolicity modulo a set;
  - pluricanonical forms regular at valuation rings, and general type.
- (59) and §18 need Part II's `Cone`, `fsLength` and `Cone.HasDerivativeBound`.
- §19–§21(a) also need models, presentations, framed maps and sections (Part I); supersolutions (Part II); class P and the determinant bounds (Part III).
- This part's `Suggested.lean` cannot import theirs. It restates exactly the definitions of their `Suggested.lean` files that it uses, unchanged.

## Suppliers

- **EntireCurvesAndGeneralType (base; DESIGN #38246, submitted, not merged; round-2 repair parked).**
  - 1.1(a), 1.2(b), (c), 1.4(e);
  - 2.1, 2.4(d);
  - 3.1(b)(i), 3.2(c)(iii), §3(a), §3(c)(i);
  - 4.1, 4.2(a), 4.3(b)(i)–(vii), 4.4(c), 4.5, 4.7(g);
  - 5.1, 5.2, 5.3(b), 5.4(c), 5.6(e);
  - 6.1, 6.2(a)(i), (iii), 6.3, 6.4(e), 6.5 with (h), (i).
  - Part I is not in the merge order yet.
- **EntireCurvesAndGeneralTypePartII (design done; package under review; last entry of the merge order).** 8.2(a), (b), (e); (43)(i), (ii); 8.4(c), (d); (53).
- **EntireCurvesAndGeneralTypePartIII (DESIGN #38593, submitted).** 12.1(a)–(c); (58); 16.1(b)(ii); (29). This part comes after Part III in the merge order.
- **Mathlib.**
  - `Complex.borelCaratheodory` (Mathlib/Analysis/Complex/BorelCaratheodory.lean);
  - `InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq` (Mathlib/Analysis/Complex/Harmonic/Analytic.lean);
  - `DifferentiableOn.hasFPowerSeriesOnBall` (Mathlib/Analysis/Complex/CauchyIntegral.lean) and `HasFPowerSeriesOnBall.tendstoUniformlyOn`;
  - `TendstoLocallyUniformlyOn.differentiableOn` and `TendstoLocallyUniformlyOn.deriv` (Mathlib/Analysis/Complex/LocallyUniformLimit.lean);
  - `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le` (Cauchy estimate, Mathlib/Analysis/Complex/Liouville.lean);
  - `Complex.differentiableOn_update_limUnder_of_bddAbove` (removable singularities);
  - `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff` and `analyticOrderAt` (division by the zeros);
  - `Complex.norm_deriv_le_div_of_mapsTo_ball` (Schwarz lemma, for comparison);
  - `MvPolynomial`, `MvPolynomial.IsHomogeneous`, `IsCompact`, monotone convergence.
- **Tau Ceti (pinned).**
  - `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (Analysis/PDE/PoissonIntegral/Ball.lean);
  - `TauCeti.le_of_laplacian_nonneg_le_frontier` (Analysis/InnerProductSpace/Laplacian/WeakMaximumPrinciple.lean);
  - `TauCeti.montel`, through Part I 3.2(c)(iii);
  - `TauCeti.leviForm` and `TauCeti.fubiniStudyHermitian`, through Part I.
- **No other roadmap.** BlochLandauAndSchottky, BallQuotientsAndComplexHyperbolicLattices and GeometricFreyMazur are boundaries only.

## Consumers

- **EffectiveBombieriLangAndLangVojtaPartIII (#38171).** Its §16, height bounds on varieties without entire curves or hyperbolic modulo a hypersurface section, uses Theorems A and B (R21(b), (c)).
- **EffectiveBombieriLangAndLangVojtaPartIV (#38172).** Its §24, finiteness of rational points when the complex points carry no entire curve, uses Theorem A.
- **EffectiveBombieriLangAndLangVojta (#38169)** lists Theorems A and B among its inputs "proved in EntireCurvesAndGeneralTypePartIV §21".
- **The logarithmic analogue.** #38171 §18 keeps (LB), logarithmic general type from hyperbolicity modulo a hypersurface section with boundary, as a named hypothesis. The development proves it in AH/LogGeneralType. A later roadmap that proves (LB) could reuse (59), §18(a), (b) and §19(a), which are stated for arbitrary closed homogeneous sets and framed maps.
- **Later roadmaps.**
  - A roadmap on Kobayashi hyperbolicity or Brody's theorem for complex spaces would compare its Brody lemma with (59), as Part I's Remark of 1.2 compares d_S with the Kobayashi pseudo-distance.
  - R17(b), (c) are statements about holomorphic discs in any subset of ℂ^N ∖ {0}.

## Sources

- **AAC26.** The readable edition of the Alpöge–Anonymous–Claude Lean proofs: the same work and key as in Parts I–III.
  - Where: GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd (2026-12-16), folder `projects/04-bombieri-lang-heights-hypersurfaces/src/P/ArithmeticHyperbolicity/`.
  - Licence: Apache-2.0. The original release is by Levent Alpöge and the edition by Andrew V. Sutherland. Licence class `author-page`, status certified, recorded in `packages/EntireCurvesAndGeneralTypePartIV/sources.toml`.
  - Recorded fetch: AH/HyperbolicCones/Brody.lean.
  - All 21 files the filed text names exist at the commit and were read through the service: 8 were cached by the earlier parts' jobs and 13 were fetched by this job. None contains `sorry`, `admit` or an `axiom`.
  - Also read: the step wrappers in AH/PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean and AH/ModelsAndBlowups/HyperbolicFiniteCondition.lean, and the projective varieties of P/AbcPolynomialMethod/AbcStatements/ProjVariety.lean (cached).
  - Every final target above was compared with its Lean statement (report).
  - Cited for definitions, statements and proof routes.
- **R. Brody, Compact manifolds and hyperbolicity, Trans. Amer. Math. Soc. 235 (1978), DOI 10.1090/S0002-9947-1978-0470252-3.** This is the classical source of the reparametrisation lemma of correction 4.
  - The sources service found the DOI, but the publisher's site answered HTTP 403, so the text was not read.
  - The route of correction 4 is self-contained, and no statement here needs the paper. Nothing was requested.
  - A design that wants to attribute the lemma to Brody records the work in `sources.toml` first, and asks for the text through `needs-references.toml` if it needs a locator.
- **No other work is needed.** Corrections 1–6 use only Mathlib, Tau Ceti and Parts I–III. Nothing was requested in `needs-references.toml`.

## Risks

- **The family's theorem is open in the published literature.**
  - That a projective variety whose complex points carry no entire curve is of general type is a conjecture of Lang, open in general.
  - The only source is an unrefereed, machine-written Lean development. It is sorry-free at the pinned commit.
  - This part closes the chain with T1 routes (correction 4), but Theorems A and B are proved here only relative to the T2 statements of Parts I–III. Those carry the hard content: Part I 4.4(c), 4.7(g), 5.6(e)(ii), 6.2(a)(iii), 6.2(b); Part II (41) for k ≥ 2, (44)–(46), (48), (50); Part III (16), (21) and the other T2 statements upstream of (29).
- **The base parts are still designs.**
  - Part I's labels come from its submitted design, whose round-2 repair is parked; Part III's from #38593, submitted.
  - If a review renames a clause of Part I §§1, 4, 5, 6, Part II §§8, 11 or Part III §§12, 16, or changes (43), (53), (58) or (29), the Boundaries, the Status line of §21 and the Assembly must be redone.
- **Acceptance test before Part I's package.**
  - Theorems A and B need Part I's carriers (projective varieties, S(V), entire curves, chains, pluricanonical forms, general type). Part I has no package yet.
  - If this part's package restates them before Part I fixes its Lean names, two drifting copies of the same definitions appear, which is a defect. The package of this part should follow Part I's and Part III's packages.
- **Uniformity.**
  - (59): D depends on S only.
  - (62): the lower bound for supersolutions near a point must not depend on the supersolution.
  - §21(a): C_1 is chosen before τ and E_1, and m after both.
  - A restatement that lets these constants depend on the later data makes the counting argument fail.
- **Carriers.**
  - The development's discs are maps ℂ → ℂ^N holomorphic on 𝔻 with values in a set. Its local derivative bound is a bound on a neighbourhood of y in ℂ^N, vacuous off pts.
  - The polydiscs are ‖·‖_∞-balls, and FS carries no 1/π (Tau Ceti's `TauCeti.fubiniStudyHermitian` has it).
- **Size.** Five layers of about fifteen statements in all, comparable to Part I's Layer 6. The design stays small only if Parts I–III are cited and never restated.
