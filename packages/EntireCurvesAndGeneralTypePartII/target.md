Verdict: part-ii
Name: EntireCurvesAndGeneralTypePartII
Base: EntireCurvesAndGeneralType
Owner: none

# Entire curves and general type, Part II: energy of discs in a smooth cone, supersolutions at a level, extremal discs, second variation and the supersolution bound

This target was filed as board issue #37102. It holds §§7–11 of a four-part family numbered continuously:

- EntireCurvesAndGeneralType, §§1–6, board issue #37101. Its triage verdict was `design` (brief `packages/EntireCurvesAndGeneralType/target.md`). Its design is DESIGN-EntireCurvesAndGeneralType (#38246, submitted), with `packages/EntireCurvesAndGeneralType/design/README.md` on that job's branch.
- EntireCurvesAndGeneralTypePartIII, §§12–16 (#37103).
- EntireCurvesAndGeneralTypePartIV, §§17–21 (#37104).

**Why `part-ii`.** The four targets were filed as one development cut into parts. Part I builds the tools this part needs:

- the calculus on discs (§3);
- smooth cones in ℂ^N with frames, Gram determinants, the Fubini–Study length, a curvature field K, the forms ω_(δ,φ), the Green integral I_(δ,φ) and its Jensen identity (§4).

This part works on those objects in the same direction. It covers holomorphic discs in a cone and their energy, supersolutions at a level δ, the variational problem for discs through a point, and the bound φ(x) ≥ −D. It starts where Part I stops: it defines no cone, no form and no integral formula of its own, and cites Part I by section and clause.

**Not planned elsewhere.** The searches are in the report. No roadmap on main, no open roadmap pull request, no board package and neither pinned library defines any of the following:

- supersolutions at a level on a smooth cone;
- the derivative bound or the envelope condition at a point;
- the functional J_ε on discs through a point and its maximisers;
- deformations of a framed disc and the second variation of the Green integral or of the energy;
- the matrix factorisation (41) on the circle.

Three general facts used here are owned elsewhere. They are imported, not planned again (corrections 1–3 below):

- characters of the disc algebra (BanachAlgebras §3.1);
- similarity of nearby idempotents in a Banach algebra (the route of StableHomotopyKTheory §4.29);
- splitting a function holomorphic on an annulus into an inner and an outer part (Tau Ceti `IsCompact.exists_eqOn_add_tendsto_cocompact`).

**No merge.** No open target or design shares an object with this one except as supplier or consumer:

- Part I (DESIGN #38246) is the base.
- Parts III (#37103) and IV (#37104) consume §8 and §11. Each lists them as owned here.
- The EffectiveBombieriLangAndLangVojta targets (#38169–#38172) cite the family only through Part I and PartIV §21. #38170 mentions "Parts II–IV" only in a comparison of branched covers.
- No other open target is about discs, cones or Monge–Ampère inequalities.

## Scope

### What this roadmap owns

In the order the mathematics forces:

1. **Discs in a cone (filed §7, Layer 1).**
   - The classes 𝒟(E) and 𝒜_T(E) of maps on the closed disc, T-bounded framed data (X, B, L), and admissible discs Adm(x) through a point, with the absolute convergence of the Green integral along them.
   - A bound on the logarithmic derivative at the centre from small energy, uniform in the dimension (33).
   - Shrinking a disc, X_r(z) = X(rz), with its effect on energy and on the Green integral (34).
   - The Bezout identity in 𝒟 (35).
   - Idempotent matrix functions in 𝒟 are conjugate to their value at 0 (36).
   - Holomorphic frames with bounded duals along discs in the cone (37).
   - Splitting of real-analytic functions on the circle (40).
   - Normalisation to unit length on the circle without increasing energy (42).
2. **Supersolutions and conditions at a point (filed §8, Layer 2).**
   - Supersolutions at a level δ, at a point and on the cone (§8(a)).
   - The infimum φ_min,δ (§8(b)).
   - The derivative bound (§8(c)) and the envelope condition (§8(d)) at a point.
   - The pointwise reading (§8(e)) and the four structural facts (43)(i)–(iv).
   - An adapted Hermitian metric (44).
   - Holomorphic factorisation of real-analytic positive definite matrix functions on the circle (41).
   - A lower bound for the Levi form of the logarithm of a Hermitian length along discs (45).
   - Boundary frames orthonormal for the adapted metric (46).
3. **Extremal discs and the estimate (filed §§9–11, Layer 3).**
   - Maximisers of J_ε among discs through x: their existence with small energy cost (38) and their continuity up to the circle (39).
   - Deformations of framed discs (48).
   - Second-order bounds for the Green integral (49) and for the energy (50), and the choice of the energy-minimising gauge (51).
   - The near-maximiser inequality (52) and the supersolution bound (53): if δ ≥ 0, φ is a supersolution at level δ, and x ∈ pts has derivative bound D and satisfies the envelope condition at level δ, then φ(x) ≥ −D.

### Boundaries

- **Part I (base).** This part restates nothing from Part I. It imports:
  - §3: the Levi form and its laws, the Green formula §3(b)(i), the Cauchy–Pompeiu forms §3(b)(ii)–(iii), normal families §3(c)(iii);
  - §4: cones, pts, T_y, frames, Gram, FS, invariant functions, the energy E, curvature fields, Φ_(δ,φ), ω_(δ,φ), I_(δ,φ), and the facts (F1)–(F3) of the filed Notation.
  - The filed (F1)–(F3) are Part I clauses, translated in the table under Conventions below.
- **Part III (#37103)** studies φ_min,δ: its semicontinuity, its viscosity Monge–Ampère bound, plurisubharmonic functions in disc form, L² estimates and functions on the branched cover. This part only defines φ_min,δ (§8(b)) and proves nothing about it beyond (43)(i).
- **Part IV (#37104)** derives the derivative bound from the absence of entire curves, transports it, derives the envelope condition from sections, and applies (53) at the threshold weight. This part does not depend on Theorems A or B and states neither.
- **Not owned and not restated:**
  - Mathlib: holomorphic and analytic maps, the Cauchy integral formula, the maximum modulus principle, circle averages, the Lebesgue integral with Fatou's lemma and dominated convergence, Hermitian and positive definite matrices, Stone–Weierstrass, partitions of unity, `Ideal.toCharacterSpace`;
  - Tau Ceti: listed under Suppliers;
  - BanachAlgebras §3.1 and the conjugation lemma in the route of StableHomotopyKTheory §4.29.

### Numbering

- The filed labels stay visible: §7(a)–(c), (33)–(37), (40), (42); §8(a)–(e), (41), (43)(i)–(iv), (44)–(46); the definitions of §§9–10, (38), (39), (48)–(51); (52), (53). Parts III and IV cite (43)(i), (ii), (iv), §8(a)–(e) and (53).
- The statement numbers (33)–(53) are the development's step numbers, so their order is not the mathematics' order: (41) is used in §8 and (40) in §7. The design organises by the mathematics. It gives its own section numbers (7.1, 7.2, …), keeps each filed label as an alias in bold, and publishes a table from filed label to design section for the consumers. "Step k" stays a locator only.

### Conventions (adopt Part I's design, not the filed notation)

Part I's design fixes the carriers and normalisations for the whole family (its Conventions). This part uses them unchanged. Where the filed text differs, the design translates as follows.

- **Inner product.** Part I uses Mathlib's ⟪u, v⟫ = Σ conj(u_i)·v_i on `EuclideanSpace ℂ (Fin N)`, conjugate-linear in the first entry. The filed ⟨u, v⟩ = Σ u_i·conj(v_i) is ⟪v, u⟫.
  - So p = ⟨V, X⟩/abs(X)² of §10 is ⟪X, V⟫/abs(X)².
  - ∂̄p = ⟨V^⊥, X′⟩/abs(X)² becomes ⟪X′, V^⊥⟫/abs(X)².
  - The design must check every formula of §10(51) after this swap.
- **Norms.** abs(v) is the Euclidean norm. ‖v‖_∞ = max_i abs(v_i) is the filed ‖·‖. The bounds of §7(a) use ‖·‖_∞, extended to tuples and matrices coordinatewise. B(a, s) in ℂ is the disc, and Part I's polydisc in ℂ^1.
- **Fubini–Study.** FS(y; V) = (abs(y)²·abs(V)² − abs(⟪y, V⟫)²)/abs(y)⁴, without Tau Ceti's 1/π. Part I gives the witness FS(e_1; e_2) = 1.
- **Other notation.** The circle mean m(f) is `Real.circleAverage f 0 1`; mean over abs(t) = s is `Real.circleAverage · 0 s`. K(y)(V) is the Hermitian form of the curvature field, written K(y)(V, V) in the filed text. "Holomorphic near 𝔻̄" is Part I's "analytic near D̄".
- **Frames.** Part I's frame at y is n + 1 independent tangent vectors (B_0, …, B_n), and it is "through y" when B_0 = y. The filed "(y, V_1, …, V_n) is a frame" is a frame through y.
- **Partial objects.** Logarithms of Gram determinants, ratios and integrals are asserted only under the hypotheses that make them defined, as in Part I.

**Filed facts (F1)–(F3) and their Part I clauses.** Statuses are those of Part I's design (#38246), which differ from the statuses the filed text quotes.

- (F1): §4(a) (step 18).
  - Gram(MB) = abs(det M)²·Gram(B) and the criterion for Gram > 0 are pinned library declarations carried by label (a).
  - The inequality Gram(y, V) ≤ abs(y)^(2(n+1))·(Σ_j FS(y; V_j)/n)^n, Lev(log abs(·)²) = FS and FS ≤ abs(V)²/abs(y)² are new in Part I, T1.
  - FS ≥ 0 and the invariance FS(cy; cV + ay) = FS(y; V) are library facts.
- (F2): §4(d)(i)–(iv) (step 32), T1 in the design, against T2 in the filed text.
- (F3):
  - K ≥ 0: the definition in §4.4.
  - Scaling: §4(b)(iii).
  - The compact unit slice: §4(b)(i).
  - Frames through every point: §4(b)(iv).
  - Polynomial tangent fields: §4(b)(ii).
  - Uniform charts: §4(e) (step 47).
  - §4(b) is T1 in the design; the filed text has T2 and T3. §4(e) is T2.
- Hence every "relative to EntireCurvesAndGeneralType §4(a), (b), (d) (T2 or T3 there)" in the filed Status lines now reads "relative to T1 clauses of Part I", and only §4(e) is T2. The Status lines below already use this.

### Corrections the design must make

The filed text is mathematically sound. The triage recomputed its routes for (33), (34), (42), (e), (51) (on an example), (52) and (53), and its Checks of §9 and §11 (report, "Checks recomputed"). Every filed statement agrees with the development's at its locator; the report gives the two differences. Several clauses can still be sourced from the library or raised in status, and the principles require it.

1. **(35) is a corollary of the disc algebra's character theory.** Every f_i ∈ 𝒟 lies in Tau Ceti's disc algebra `TauCeti.discAlgebra 0 1`, a commutative unital Banach algebra (`TauCeti.isClosed_discAlgebra`).
   - If the f_i generated a proper ideal, it would lie in a maximal ideal M.
   - `Ideal.toCharacterSpace M` (Mathlib) is then a character vanishing at every f_i.
   - BanachAlgebras §3.1 (the disk-algebra example: characters are evaluations at points of the closed disc) makes that character an evaluation at some z_0 ∈ 𝔻̄, where all f_i vanish, which is absurd.
   - The filed polynomial-approximation step then carries the identity Σ c_i f_i = 1 into 𝒟.
   - The design states (35) in two parts: (i) in the disc algebra, (ii) the refinement to 𝒟. Status T1, citing BanachAlgebras §3.1. That section is planned on main but not yet in Tau Ceti.
2. **(36) is T1.**
   - The filed outline is a complete proof: u = qp + (1 − q)(1 − p) = 1 − (p − q)(2p − 1) and qu = up, both checked.
   - Its Banach-algebra step, that idempotents p, q with ‖p − q‖·‖2p − 1‖ < 1 are conjugate by u, is the conjugation lemma already in the route of StableHomotopyKTheory §4.29, together with "compactness of a path of idempotents gives a conjugation". Cite that section for it and do not plan it again.
   - The general form, idempotents joined by a norm-continuous path of idempotents in a unital Banach algebra are conjugate by a finite product of such u, may be stated as (36)(i), with the matrix-valued 𝒟 case as (36)(ii).
3. **(40) is T1 from the pinned Tau Ceti.**
   - `AnalyticOnNhd.exists_complexification` (Analysis/Analytic/Complexification/Neighborhood.lean) extends Re f and Im f, read on an open set of ℝ² around 𝕋, holomorphically to a neighbourhood of their real points in ℂ².
   - Composing with z ↦ ((z + 1/z)/2, (z − 1/z)/(2i)), which maps 𝕋 to real points, gives F holomorphic on an annulus r < abs(z) < R with r < 1 < R and F = f on 𝕋.
   - `IsCompact.exists_eqOn_add_tendsto_cocompact` (Analysis/Complex/SeparationOfSingularities.lean), with K = closedBall 0 r' and V = ball 0 R for some r < r' < 1, splits F = g + h with g holomorphic on abs(z) < R and h holomorphic on abs(z) > r', tending to 0 at ∞.
   - Then a = g, and b(w) = conj(h(1/conj(w))) for w ≠ 0 with b(0) = 0. b is holomorphic on abs(w) < 1/r' by Mathlib's removable-singularity theorem, `Complex.differentiableOn_update_limUnder_of_bddAbove`.
   - Hence (42) is T1 (given (40), Part I §3(b)(iii) and §4(b)(iii)), (51) is T1 outright, and (41) for k = 1 is T1 (apply (40) to log H).
4. **(37): the statement on cones in its outline has a T1 route.** The development's fact (polynomials m_i and polynomial matrices Q_i with Q_i(y)V = m_i(y)V on T_y, image in T_y, some m_i(y) ≠ 0) follows from Part I §4.1 and §4(b)(iv) by adjugates.
   - For a choice of c equations with Jacobian J(y) (c × N) and c columns I, let m_I = det J_I and put Q_I = m_I·(m_I·Id − E_I·adj(J_I)·J).
   - Then J·Q_I = 0, Q_I V = m_I²·V on ker J, and Q_I(y) = 0 where m_I(y) = 0.
   - Where m_I(y) ≠ 0, ker J(y) = T_y by Part I §4(b)(iv): any c independent gradients span all gradients.
   - This is the development's own construction, indexed by c equations and c coordinates. (37) is then T1 relative to (35) and (36).
5. **(34) is T1.** Its filed outline is complete given Part I §4(a) and §4(d), and both are T1 in Part I's design.
6. **(43)(i), (ii) and (iv) have routes; the design writes them.**
   - (i), T1. For φ = c constant, ω_(δ,c) = ω_(δ,0), and the bound abs(ω_(δ,0)(y; V)) ≤ b·FS(y; V) of Part I §4(d)(ii) puts the FS-eigenvalues of ω in [−b, b], so det_FS ω ≤ b^n. With e^c > max(b, 1)^n, the condition "ω ≥ 0 and det_FS ω ≥ e^c" fails everywhere, and by §8(e) (n ≥ 1) c is a supersolution at every point.
   - (ii) and (iv), T1 or T2: openness plus compactness.
     - The witnesses of §8(a) have strict slack, and their inequalities are continuous in (y, δ).
     - Frames move continuously: compose a witness with the orthogonal projection onto T_(y′). It is continuous on pts because dim T_y is constant (Part I §4(b)(iv), as in the route of Part I §4(c)).
     - In (iv), ψ enters only through ψ(y′) and Lev(ψ; y′; ·) on T_(y′).
     - The tube lemma on the compact unit slice (Part I §4(b)(i)) and scaling ((43)(iii)) give the uniform δ-interval and the uniform η and neighbourhood U.
     - These match the components of the development's proof of step 43 (AH/LogGeneralType/PtsCondition.lean), which uses only Part I §4(a), (b), (d).
   - Parts III and IV cite (43)(i), (ii), (iv) as T3 inputs, so this raise matters downstream.
7. **(45) has a T2 outline.** Replace c by its Hermitian part (c + c*)/2. It is smooth and scale-invariant, Hermitian everywhere and positive definite on a conic neighbourhood of S, and it has the same Re(η*cη).
   - Scale invariance under complex a ≠ 0 gives ∂c(y)(y) = 0 and ∂̄c(y)(y) = 0, and, differentiating these, (∂∂̄c)(y)(y, W) = 0 = (∂∂̄c)(y)(W, y).
   - So along a holomorphic X the first and mixed second t-derivatives of c(X(t)) involve only the component of X′ orthogonal to X. They are bounded by C·FS(X; X′)^(1/2) and C·FS(X; X′) on the cone over S, uniformly by compactness.
   - The Levi form of log of η*hη for holomorphic η and a smooth Hermitian positive h is at least minus the Chern curvature of h evaluated on η, divided by η*hη (the Chern curvature is ∂̄(h⁻¹∂h)). That gives the bound −β·FS(X; X′).
   - A design that cites a textbook for this inequality records it in `sources.toml` first. The triage requested none.
8. **Generality.**
   - (33) holds, with the filed route unchanged, for holomorphic maps into 𝕍 ∖ {0} for any complex normed space 𝕍, with c(L) depending only on L. It is stated for ℂ^N in the filed text, uniformly in N, and with a constant depending on N and L in the development. The design states the general form, and the filed form becomes a Check.
   - (35) and (36) gain the Banach-algebra forms of corrections 1–2.
   - The other statements are at the generality the family needs and stay as filed.

### Statuses after the corrections

- T1:
  - §7(a)–(c), (33), (34), (35), (36), (37), (40), (42);
  - §8(a)–(e), (43)(i), (43)(iii) (and (43)(ii), (iv) if the design writes the openness route in full);
  - §9 (38), (39);
  - the §10 definitions and (51);
  - §11 (52), (53), relative to the T2/T3 statements listed below.
- T2:
  - (44), (45) (correction 7);
  - (46): it rests on (41), (45) and the development's uniform T′;
  - (49) and (50): the uniformity of their errors over all T-bounded data is the development's.
- T3:
  - (41) for k ≥ 2;
  - (48).
- The weight of (53) lies on the uniform constants of (46) and (48)–(50), as the filed text says.

## Final targets

Notation as in Conventions. C is a cone of dimension n in ℂ^N with a curvature field K (Part I §4.1, §4.4); δ ∈ ℝ; φ is invariant (scale-invariant in Part I's word) unless said otherwise. Locators are files of AAC26 at commit 91ea0fd. Paths are relative to `projects/04-bombieri-lang-heights-hypersurfaces/src/P/ArithmeticHyperbolicity/` (AH), with the declaration that holds the statement; "step k" is the k-th field of the structure in AH/AnalyticStepProofs/BirationalData.lean. The statements are in AH/HyperbolicCones/Regular.lean unless said otherwise.

**P7. Discs in a cone (filed §7).**

- Definitions:
  - (a) For a finite-dimensional complex space 𝕍 of vectors or matrices:
    - 𝒟(𝕍) is the set of f continuous on 𝔻̄ and holomorphic on 𝔻 with ∫_𝔻 abs(f′)² dA < ∞;
    - 𝒜_T(𝕍) is the set of f holomorphic near 𝔻̄ with ‖f‖_∞ ≤ T on 𝔻̄ and ∫_𝔻 ‖f′‖_∞² dA ≤ T.
  - (b) T-bounded data (X, B, L):
    - X, B, L are holomorphic near 𝔻̄ and lie in 𝒜_T;
    - (X(z), B_1(z), …, B_n(z)) is a frame through X(z) for every z ∈ 𝔻̄;
    - (L_0, …, L_n) is dual to it under the bilinear pairing.
    - Then abs(X) ≥ 1/(N·T) on 𝔻̄.
  - (c) Adm(x) is the set of holomorphic X : 𝔻 → pts with X(0) ∈ ℂ·x and E(X) < ∞. Along X ∈ Adm(x), I_(δ,φ)(X) converges absolutely.
  - Locators: AH/HyperbolicCones/Cone.lean, `ContinuousOnClosedBallCondition`, `AnalyticOnNhdClosedBallCondition`, `EqnCondition_2`, `NatAbsMinCondition`, `ballDetIdentity`, `ballLog`.
- (33) [step 33, `SpaceDifferentiableOnCondition`] For every L ≥ 0 there is c(L) such that, for every complex normed space 𝕍 (filed: 𝕍 = ℂ^N for every N), a ∈ ℂ, s > 0 and holomorphic X : B(a, s) → 𝕍 ∖ {0} with E(X; B(a, s)) = ∫_(B(a,s)) ‖X′‖²/‖X‖² dA ≤ L:
  s²·‖X′(a)‖²/‖X(a)‖² ≤ c(L)·E(X; B(a, s)).
  T1. The filed route gives c(L) = 2π·4^(k+2)/(k·log 2), where k ≥ 1 satisfies k·log 2 ≥ 32πL.
- (34) [step 34] For invariant φ there is c_φ = 2b_φ/π such that for X ∈ Adm(x) and 0 < r < 1:
  - X_r ∈ Adm(x);
  - E(X_r) = E(X; B(0, r));
  - abs(I(X) − I(X_r)) ≤ c_φ·E(X)·log(1/r).
  - T1.
- (35) [step 35] (i) Finitely many elements of the disc algebra with no common zero on 𝔻̄ generate the unit ideal. (ii) If f ∈ 𝒟(ℂ^m) has no zero on 𝔻̄, then some g ∈ 𝒟(ℂ^m) has Σ g_i f_i = 1 on 𝔻̄. T1 (correction 1).
- (36) [step 36] (i) The Banach-algebra form (correction 2). (ii) If P ∈ 𝒟(M_m(ℂ)) is idempotent on 𝔻̄, there are U, W ∈ 𝒟(M_m(ℂ)) with WU = 1 and PU = U·P(0) on 𝔻̄. T1.
- (37) [step 37] If X ∈ 𝒟(ℂ^N) has X(𝔻̄) ⊆ pts, there is T such that for every r ∈ (0, 1) some B, L make (X_r, B, L) T-bounded data. T1 (correction 4).
- (40) [step 40] If f : ℂ → ℂ is real-analytic at every point of 𝕋, there are a, b holomorphic near 𝔻̄ with f = a + conj(b) on 𝕋. T1 (correction 3).
- (42) [step 42] For every T there is T′ such that every T-bounded (X, B, L) has h holomorphic near 𝔻̄ and L′ with:
  - (e^h·X, B, L′) T′-bounded;
  - abs(e^h·X) = 1 on 𝕋;
  - E(e^h·X) = E(X) − ∫_𝔻 abs(∂H)² dA ≤ E(X), where H = 2·Re h.
  - T1.
- Locators of the proofs, all under AH/: AnalyticStepProofs/LogLogPos.lean (33), MaxHdiff.lean (34), EvalSumGt.lean (35), NormedRingMatrix.lean (36), SphereContinuousOn.lean (40), SqrtMax.lean (42); HyperbolicCones/ClosedBallEqnCondition.lean (37), with the statement on cones in HyperbolicCones/Matrix.lean.
- Checks to keep:
  - (33): k and c(L) as above. For X(z) = (1, z) in ℂ² on B(0, 1), E = π·log 2 and abs(X′(0))²/abs(X(0))² = 1. The inequality then says 1 ≤ c(L)·π·log 2 with L = π·log 2, which holds since c(L) ≥ 2π·4³/log 2.
  - (42): the energy identity E(e^h X) = E(X) − ∫ abs(∂H)², recomputed in the report.
  - (36): qu = up and u = 1 − (p − q)(2p − 1) for idempotents p, q.

**P8. Supersolutions and conditions at a point (filed §8).**

- Notation: 𝒯_y = T_y/ℂy. FS and ω_(δ,φ) descend to 𝒯_y, and FS is positive definite there. det_FS ω is the determinant of ω in an FS-orthonormal basis. Gram(y, V_1, …, V_n) = abs(y)^(2(n+1))·det_FS(V).
- Definitions:
  - (a) φ, real and C² near y ∈ pts, is a supersolution at level δ at y if some frame (y, V_1, …, V_n) through y has Σ_j ω_(δ,φ)(y; V_j) < n and Gram(y, V) > e^(−φ(y))·abs(y)^(2(n+1)). A supersolution at level δ is an invariant φ that is one at every point of pts.
  - (b) φ_min,δ(y) = inf of ψ(y) over supersolutions ψ at level δ, in [−∞, +∞]. The development takes the infimum in ℝ, with junk value 0; no statement here uses that value.
  - (c) x ∈ pts has derivative bound D if FS(x; X′(0)) ≤ D for every holomorphic X : 𝔻 → pts with X(0) = x.
  - (d) x satisfies the envelope condition at level δ if some A has Φ_(δ,0)(x, B(0)) − A ≤ m(Φ_(δ,0)(X, B)) for all X, B holomorphic near 𝔻̄ with X(0) = x and B(z) a frame at X(z) on 𝔻̄. This uses no curvature field. Via the Jensen identity it reads I_(δ,0)(X) ≥ −A.
  - Locators: AH/HyperbolicCones/Cone.lean, `SpaceConsCondition`, `PtsCondition_2`, `sInfPtsCondition`, `DerivCondition`, `SpaceAnalyticOnNhdCondition`.
- (e) Let n ≥ 1. φ is a supersolution at level δ at y exactly when it is not the case that ω_(δ,φ)(y; ·) ≥ 0 on 𝒯_y and det_FS ω_(δ,φ)(y) ≥ e^(φ(y)). For n = 1 this reads ω < e^φ·FS on T_y ∖ ℂy. T1. No step of the development states it: it is the filed text's own reformulation, proved by the filed route (eigenvalues and the arithmetic–geometric mean inequality).
- (43) [step 43, `PtsCondition_3` in AH/HyperbolicCones/Brody.lean] Let n ≥ 1.
  - (i) Some constant is a supersolution at level δ.
  - (ii) A supersolution at level δ is one at every level near δ.
  - (iii) Supersolutions at y are supersolutions at cy, and ω_(δ,φ)(y; V) < 0 for some V ∈ T_y forces one at y.
  - (iv) The uniform stability under perturbations ψ of a supersolution on a compact S ⊆ pts, as filed.
  - Status: T1 for (i) and (iii); T1 or T2 for (ii) and (iv) (correction 6).
  - Locators: AH/PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean (the conditional form) and AH/LogGeneralType/PtsCondition.lean (proof).
- (44) [step 44, `SpacePtsConditionCondition` with `IsHomogeneousPtsCondition` in Cone.lean] The adapted metric, given by:
  - homogeneous polynomial fields σ_1, …, σ_R of one degree e, spanning T_y;
  - c(y), polynomial in the y_p·conj(y_q) and positive definite on the unit slice;
  - with every frame through y that is orthonormal for the dual metric witnessing Σ ω ≤ n and Gram ≥ e^(−φ).
  - T2. Locator: AH/HolomorphicCurveEstimates/FormHeightHspan.lean.
- (41) [step 41, `AnalyticOnNhdSphereCondition`] If H : ℂ → M_k(ℂ) is real-analytic at every point of 𝕋 and positive definite on 𝕋, there is U holomorphic near 𝔻̄ with det U ≠ 0 on 𝔻̄ and U*U = H on 𝕋. T3 for k ≥ 2; T1 for k = 1. Locator: AH/HolomorphicCurveEstimates/SphereMatrix.lean.
- (45) [step 45, `SpaceContDiffOnCondition`] The lower bound Lev log Re(η*c(X)η) ≥ −β·FS(X; X′), as filed. T2 (correction 7). Locator: AH/HolomorphicCurveEstimates/UnfoldContDiffOn.lean.
- (46) [step 46, `SpacePtsConditionCondition_3`] The boundary frame, with one constant A₄₆ and T′ uniform over T-bounded data with abs(X) = 1 on 𝕋, as filed. T2. Locators: AH/FrameWeightBounds/WeightBoundToCone.lean, with DetIdentityBound.lean, BallBound2.lean, SpaceLeAdd.lean and SphereEqAnalyticOnNhd.lean in the same folder.
- Checks to keep:
  - §8(e) for n = 1.
  - The elliptic-curve Check: flat metrics are supersolutions at level 0, so supersolutions can be unbounded below.
  - (43)(i) with the explicit constant of correction 6.
- Remarks to keep, used in no statement:
  - The classical reading: a supersolution is a strict supersolution of (θ_δ + i∂∂̄φ)^n = e^φ·ω_FS^n on Y. The equation itself is the Kähler–Einstein (Aubin–Yau) equation, which ComplexHessianEquations excludes and ShimuraVarieties §7.0g owns (comparison only).
  - (41) is a matrix analogue of PositiveDefiniteSequencesAndToeplitzForms §4.1 (Fejér–Riesz). That roadmap excludes the matrix case from its scope.

**P9. Extremal discs (filed §9).**

- Definitions: J_ε(X) = FS(X(0); X′(0)) − I(X) − ε·E(X) on Adm(x); M(ε) = sup J_ε; maximisers and θ-near-maximisers.
  - Multiplying X by a nowhere-zero holomorphic function changes neither the centre term nor I.
  - Locators: Cone.lean, `mvPolynomialInProof_4`, `MvPolynomialCondition_5`.
- (38) [step 38, `SpacePtsCondition_4`] If x has derivative bound D and satisfies the envelope condition at level δ, then for every η > 0 there are ε > 0 and a maximiser X of J_ε through x with ε·(1 + E(X)) ≤ η and I(X) ≤ D. T1. Locator: AH/HolomorphicCurveEstimates/HlowerEqExistsHXCDistinct.lean.
- (39) [step 39, `RegularImpl`] Every maximiser of J_ε (ε > 0) through x extends to a map in 𝒟(ℂ^N) with values in pts on 𝔻̄. T1. Locator: AH/AnalyticStepProofs/IsClosedSpace.lean.
- Check to keep: the flat model, where sup J_ε = (1 − επ)²/(2πε) → ∞ shows that the derivative bound is needed.

**P10. Second variation (filed §10).**

- Definitions:
  - A deformation of X along V with bounds (ρ, T), as filed (`AddSubmonoidIsOpenIsOpenAnalyticOn` in Cone.lean).
  - p = ⟪X, V⟫/abs(X)².
  - Q(X, V, a) = ∫_𝔻 (abs(V′ − a′X − pX′)² − FS(X; V)·abs(X′)²)/abs(X)² dA (`ballDetIdentity_2` in Regular.lean).
- (48) [step 48, `ConeClosedBallCondition`] The deformation exists with bounds (ρ, T′) uniform over T-bounded data and tangent V ∈ 𝒜_T with V(0) = 0. T3. Locator: AH/HyperbolicCones/SpaceField.lean.
- (49) [step 49, `SpaceCircleIntegrableCondition`] The Green integral bound m_s I(Y_t) ≤ I(X) + s²·(m(ω_(δ,φ)(X; V)) + η) for 0 < s < s₀, uniform over the data. T2. Locator: AH/LogGeneralType/ToConeHform.lean, with SpaceIdentity.lean and SphereLeAdd.lean.
- (50) [step 50, `ConeAnalyticOnNhdCondition_2`] The energy bound m_s E(e^(−ta)Y_t) ≤ E(X) + s²·(Q(X, V, a) + η) for 0 < s < s₀, uniform over the data. T2. Locator: AH/HolomorphicCurveEstimates/MaxMulPos.lean.
- (51) [step 51, `SpaceClosedBallCondition`] The gauge: some a with ∫ abs(a′)² ≤ T′ and Q(X, V, a) ≤ ∫_𝔻 Lev_z FS(X; V) dA + 2A·E(X). T1 (correction 3). Locator: AH/PlurisubharmonicWeights/ClosedBall.lean.
- Checks to keep:
  - N = 1, as filed.
  - The pointwise identity behind (51) for X = (1, z), V = (1, 0), a = 0, recomputed by the triage: both sides equal (1 − s)/(1 + s)³ with s = abs(z)².

**P11. The supersolution bound (filed §11).**

- (52) [step 52, `SpacePtsConditionCondition_4`] Let δ ≥ 0 and φ a supersolution at level δ. There is A ≥ 0, which can be taken to be (2n + 1)·max(A₄₆, 0), such that for all T, ε > 0 and η > 0 there is θ > 0 with the following. For every x and T-bounded (X, B, L) with X ∈ Adm(x) a θ-near-maximiser of J_ε through x:
  φ(x) ≥ −I(X) − A·ε·(1 + E(X)) − η.
  T1 relative to §§7–10. Locator: AH/LogGeneralType/FormHeightMax.lean, with SpaceLeBallLog.lean, CircleAverageLeN.lean and PowLeAdd.lean.
- (53) [step 53, `SpacePtsConditionCondition_2`] Let δ ≥ 0, φ a supersolution at level δ, and x ∈ pts with derivative bound D satisfying the envelope condition at level δ. Then φ(x) ≥ −D. T1 relative to §§7–10. Locator: AH/AnalyticStepProofs/LeOfForallPosLeAdd.lean.
- Checks to keep:
  - The n = 1 extremal disc. For λ > 2 the maximiser is z ↦ rz with 1 − r² = 2/λ, J_0 = λ − 2 + 2·log(2/λ) ≥ 0 and φ(0) = log(2/λ) ≥ −λ = −D. The triage recomputed these.
  - The elliptic curve: no point has both conditions at level 0.
- The filed "Where the hypotheses enter" paragraph is kept as a Remark.

**Acceptance test.** `Suggested.lean` should state these headline theorems: (33), (35), (36), (40), (41), §8(e), (43), (38), (39), (51), (52) and (53).

- Of these, (33), (35), (36), (40) and (41) need no cone, so they are stated on Mathlib and Tau Ceti alone.
- The others need the minimal cone, curvature-field, ω and I definitions of Part I. A Part II `Suggested.lean` does not import Part I's, so it restates exactly the definitions of Part I's `Suggested.lean` that it uses, unchanged.

## Suppliers

All on main unless said otherwise.

- **EntireCurvesAndGeneralType (base; board design #38246, not merged).**
  - §3(a): the laws of the Levi form, pinned Tau Ceti declarations.
  - §3(b)(i): the Green formula. §3(b)(ii)–(iii): the Cauchy–Pompeiu forms.
  - §3(c)(iii): normal families, applied coordinatewise.
  - §4.1: cones, pts, T_y, frames. §4.4: curvature fields. §4.5: invariant functions, E, Φ, ω, I.
  - §4(a), §4(b)(i)–(iv), §4(d)(i)–(iv), §4(e), as tabulated under Conventions.
  - Part I is earlier in the family's order. The merge order holds no entry for the family yet.
- **BanachAlgebras §3.1.** The disk-algebra example: its characters are the evaluations at points of the closed disc. Used in (35). Planned; not yet in Tau Ceti.
- **StableHomotopyKTheory §4.29.** The conjugation lemma for nearby idempotents in a unital Banach algebra, and its use along a compact path of idempotents (route of `continuousFunctions_projective_free`). Used in (36).
- **Tau Ceti (pinned).**
  - `TauCeti.discAlgebra`, `TauCeti.isClosed_discAlgebra` (Analysis/Complex/HolomorphicFunctions/DiscAlgebra.lean): the carrier of the disc algebra in (35).
  - `IsCompact.exists_eqOn_add_tendsto_cocompact` (Analysis/Complex/SeparationOfSingularities.lean): the annulus splitting in (40).
  - `AnalyticOnNhd.exists_complexification` (Analysis/Analytic/Complexification/Neighborhood.lean): the complexification in (40).
  - Through Part I: `TauCeti.leviForm` and its laws, `TauCeti.wirtingerDeriv`, `TauCeti.conjWirtingerDeriv`, `TauCeti.cauchyPompeiu_jordanBoundaryCycle` and `TauCeti.montel`.
- **Mathlib.**
  - `Ideal.toCharacterSpace` (Analysis/CStarAlgebra/GelfandDuality.lean);
  - `Complex.differentiableOn_update_limUnder_of_bddAbove` (removable singularities);
  - the Cauchy integral formula (`Complex.two_pi_I_inv_smul_circleIntegral_sub_inv_smul_of_differentiable_on_off_countable`);
  - `Real.circleAverage`;
  - Fatou's lemma and dominated convergence;
  - `Matrix.PosDef`;
  - Stone–Weierstrass and partitions of unity, for (44).
- **For comparison only (Remarks).** PositiveDefiniteSequencesAndToeplitzForms §4.1, for (41); ComplexHessianEquations and ShimuraVarieties §7.0g, for the classical reading of §8.

## Consumers

- **EntireCurvesAndGeneralTypePartIII (#37103).** §8(a) (supersolutions at a point), §8(b) (φ_min,δ), the §8 notation (𝒯_y, det_FS), and (43)(i) and (43)(iv).
- **EntireCurvesAndGeneralTypePartIV (#37104).** §8(b), (c), (d), (e); (43)(i), (ii); and (53) (§11), for the weight at the threshold (its §20). Through these it proves Theorems A and B (its §21).
- **Indirectly**, every consumer of Theorems A and B: the EffectiveBombieriLangAndLangVojta targets (#38169–#38172), through PartIV §21.
- **Later roadmaps.**
  - (35), (36), (40) and (41) are general facts about functions on the closed disc. A roadmap on Hardy spaces or Toeplitz operators with matrix symbols could cite them, and PositiveDefiniteSequencesAndToeplitzForms could cite (41) when it extends Fejér–Riesz to matrices.
  - (33) is an ε-regularity statement for holomorphic discs that a roadmap on Brody curves or Kobayashi hyperbolicity could cite.

## Sources

- **AAC26.** The readable edition of the Alpöge–Anonymous–Claude Lean proofs, the same work and key as in EntireCurvesAndGeneralType.
  - Where: GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd (2026-12-16), folder `projects/04-bombieri-lang-heights-hypersurfaces/src/P/ArithmeticHyperbolicity/`.
  - Licence: Apache-2.0. The original release is by Levent Alpöge, the edition by Andrew V. Sutherland. Licence class `author-page`, status certified.
  - Recorded fetch: AH/HyperbolicCones/Regular.lean, which holds the statements of steps 33–53.
  - All 36 files the filed text names exist at the commit.
    - 34 of them (Regular.lean and 33 others) were read through the service. None of the 34 contains `sorry`, `admit` or an `axiom`.
    - AH/AnalyticStepProofs/SphereContinuousOn.lean (proof of (40)) and AH/AnalyticStepProofs/IsClosedSpace.lean (proof of (39)) were refused by the service as "not a document". This is the known quirk for some files of this repository. Their statements were read in Regular.lean, and the triage gives (40) a route of its own (correction 3).
  - Cited for definitions, statements and the routes of the T2 and T3 clauses.
- **No other work is needed.**
  - Corrections 1–7 use only Mathlib, Tau Ceti and the roadmaps above.
  - A design that wants a published proof for (41) (matrix spectral factorisation) or a textbook for the curvature inequality of correction 7 records it in `sources.toml` first.
  - Nothing was requested in `needs-references.toml`.

## Risks

- **The family's theorem is open in the published literature.** Theorem A is the direction "no entire curves implies general type" of Lang's conjecture. Its only source is an unrefereed, machine-written Lean development.
  - Here the T3 clauses are (41) for k ≥ 2 and (48).
  - The T2 clauses (46), (49) and (50) leave their uniform constants to the development, and (53) rests on exactly those constants.
  - Mitigation: the development is sorry-free at the pinned commit. The design must restate each T2/T3 clause against the Lean statement at its locator (done here for all of them), not from the filed prose alone.
- **Depends on a base that is still a design.** Part I's labels, statuses and Conventions come from its submitted design (#38246). If review renames a clause of §4 or changes a convention, this brief's translation table must be redone.
  - The inner-product order is the likeliest source of sign and conjugation errors, especially in §10(51).
- **Supplier status.** BanachAlgebras §3.1 (disc-algebra characters) is planned on main, not implemented. StableHomotopyKTheory §4.29 holds the conjugation lemma only inside a route. (35) and (36) cannot be proved in Lean before these land, or before the design proves the two facts locally with a note to their owners.
- **Uniformity.** The hard content of (46) and (48)–(50) is uniformity over all T-bounded data, and the outlines do not derive it. The design must state these clauses with the exact quantifier order of the development: A₄₆ before T, T′ after T, and s₀ after (ρ, T, η). A careless restatement that lets constants depend on the disc would make (52) unprovable.
- **Size.** About thirty clauses in three layers. The design stays manageable only if Part I's §§3–4 are cited, never restated, and the Banach-algebra facts are imported (corrections 1–2).
- **Acceptance test.** `Suggested.lean` must restate Part I's cone definitions verbatim. Two drifting copies would be a defect, so the PKG job should copy them from Part I's package once it exists.
