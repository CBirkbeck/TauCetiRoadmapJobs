# TARGET-EntireCurvesAndGeneralTypePartIV: triage report

**Verdict:** `part-ii`. Name EntireCurvesAndGeneralTypePartIV (kept). Base EntireCurvesAndGeneralType. Brief: `packages/EntireCurvesAndGeneralTypePartIV/target.md`.

## What was read

- **The full filed text.** The job brief quotes the issue truncated. The full body of board issue #37104 (TauCetiProject/TauCetiRoadmapJobs) was read: Scope, "Owned elsewhere", Notation, §§17–21 with their routes, Checks, Needs, Sources and Status lines, "Not in this part", "Why", Known sources and Licence.
- **The open targets the brief lists.** The bodies of all 49 issues were fetched and searched for entire curve, Brody, Kobayashi, hyperbolic modulo, derivative bound, reparametri and this roadmap's name. Hits were found only in #38169–#38172 (EffectiveBombieriLangAndLangVojta, Parts I–IV). Read in full there: #38171 §§16 and 18, and #38172 §24.
- **The family's designs:**
  - Part I: the latest text, the FIX-DESIGN round-2 output, with the labels of the submitted #38246. Read whole: Conventions, Layers 1–6, Downstream consumers, Scope and ownership, supplier contracts.
  - Part II: the package README under review (same labels as the design #38433). Read: Conventions, 8.2–8.4, Layer 11, Downstream consumers, Scope and ownership.
  - Part III: the submitted design #38593. Read: Conventions, 12.1, 12.6, Layer 16, Downstream consumers. Also its triage brief `packages/EntireCurvesAndGeneralTypePartIII/target.md` and report, as the models for this brief.
- **Open roadmap pull requests and main.**
  - `roadmaps grep -i` for: Brody; "entire curve"; Kobayashi; the narrower "Kobayashi (pseudo|hyperbol|metric|distance)"; "hyperbolic modulo"; reparametri; Green.Griffiths; "Lang.s conjecture|conjecture of Lang"; "closed homogeneous"; Zalcman; Marty; "spherical derivative"; "no (non-?constant )?entire curve|without entire curve|entire curves".
  - `roadmaps show BlochLandauAndSchottky --pr 3335`, for its summary and its "Left to other roadmaps" paragraph.
- **Board packages.** The board's index of packages under review lists only EntireCurvesAndGeneralTypePartII for this family. The open pull request list has no roadmap of the family. The merge order ends with EntireCurvesAndGeneralTypePartII and has no entry for Parts I or III.
- **Libraries at the pins.** Tau Ceti and Mathlib were searched for:
  - Brody, Kobayashi, entire curves (none);
  - Borel–Carathéodory; the Schwarz lemma; disc automorphisms (none as a declaration; Blaschke factors in Mathlib's canonical decomposition);
  - harmonic conjugates, the Dirichlet problem on balls and the weak maximum principle;
  - Cauchy estimates, removable singularities, order of zeros, power series on discs, and locally uniform limits.

## What was found

### No duplicate, no merge

- **No roadmap owns these objects.**
  - "hyperbolic modulo", "Green–Griffiths", the entire-curve phrasings, Zalcman (except as an exclusion), Brody (except E. J. Brody of the lens spaces in GeometricTopology): no match on main or in any open roadmap pull request.
  - The Kobayashi hits are other people, except BlochLandauAndSchottky line 384, BallQuotientsAndComplexHyperbolicLattices §10.1 (lines 203, 651) and GeometricFreyMazur line 329.
  - BlochLandauAndSchottky (#3335) lists, among the things it does not treat, Zalcman's rescaling lemma, the spherical derivative and Kobayashi hyperbolicity.
  - BallQuotientsAndComplexHyperbolicLattices §10.1 is the distance-decreasing property for balls and ball quotients.
  - GeometricFreyMazur uses the Kobayashi metric in one route.
  - "closed homogeneous" matches only homogeneous spaces of groups and unrelated algebra.
- **Theorems A and B.** Within the family, the Part I design states the two theorems in prose only:
  - its Summary;
  - the Downstream consumers line "Its §21 proves the family's two theorems in the terms of 1.1, 1.2 and 1.4";
  - Scope: "Not in this roadmap: the proofs of the family's two theorems".
  - There is no labelled "Theorem A" in Part I; its triage decided the Lean statements belong to this part's acceptance test. Hence correction 1.
- **No merge.**
  - #38169 lists, among its inputs, "Theorems A and B of EntireCurvesAndGeneralType §1 (proved in EntireCurvesAndGeneralTypePartIV §21 ...)".
  - #38171 §16 uses both theorems in its route (a): case (i) by Theorem A, case (ii) by Theorem B.
  - #38172 §24 uses Theorem A over a number field or a field finitely generated over ℚ.
  - All three are consumers. #38171 §18's (LB) is a named hypothesis on logarithmic general type, which the filed text excludes ("Not in this part"). #38171 says itself that "EntireCurvesAndGeneralTypePartIV ends by saying that the logarithmic variant of the development is not restated".
  - The open designs DESIGN-EntireCurvesAndGeneralType (#38246) and DESIGN-EntireCurvesAndGeneralTypePartIII (#38593) are suppliers. Each excludes this part's content and names this part as its consumer.

### Ownership inside the family (corrections 2 and 6)

- Part I 1.1(a), second bullet: "S(V) is stable under multiplication by nonzero scalars, and S(V) ∪ {0} is closed in ℂ^(M+1)". This is §18(c)'s first conclusion.
- Part I 1.2(c) proves, with a T1 route, that d_S is scale-invariant, symmetric and subject to the triangle inequality, and that it is monotone under inclusion and linear maps. This is step 0 of §18(b)'s route.
- Part I 4.7(g) writes out the set of points that §18 calls S_x, for smooth models; Part I 6.5(h) takes "a cone ... with the points of 4.7(g)" for any model.
- Part I 6.5 defines framed maps with "for some B" the two comparisons that the filed §19 calls (β1), (β2), and P_l(p) = Σ_i Σ_α l_(i,α)·u(p)_i·minor_α(u_0(p), …, u_n(p)).
- Part III 16.1(b)(ii) is exactly the filed (W1): class P along each branch and, near each point, det ≥ c in the viscosity sense on a polydisc inside the branch's domain.
- Part I's Downstream consumers line for this part lists §1(b), §1(c), §1(e), §2(d), §3(a)(ii), §3(c)(i), §3(c)(iii), §4(a), §4(b), §4(c), §4(g), Layer 5 with §5(b), and §6(a)(i), §6(a)(iii), §6(e), §6(h), §6(i). It omits 1.1(a) (used by Theorems A and B) and 3.1(b)(i) (the Green formula, step 3 of §19(a)).
- Part II's and Part III's consumer lines match this part's uses exactly: Part II 8.2(b), 8.2(e), 8.4(c), 8.4(d), (43)(i), (ii), (53); Part III 12.1(a)–(c), (58), 16.1(b), (29).

### Statuses in the base designs (correction 3)

Each was read at its "Route (T…)" marker:

- **Part I.**
  - T1: 1.2(c), 2.4(d), 3.1(b), 3.2(c)(iii), 4.2(a), 4.3(b), 5.3(b), 5.4(c), 5.6(e)(i), 6.2(a)(i), (ii), 6.4(e), 6.4(g), 6.5(h), 6.5(i).
  - T2: 3.2(c)(ii), 4.4(c), 4.6(e), 4.6(f), 4.7(g), 5.3(a), 5.6(e)(ii), 6.2(a)(iii), 6.2(b), 6.4(f), 1.5(h).
- **Part II.**
  - T1: (43); (53).
  - T2: (41) for k ≥ 2, (44), (45), (46), (48), (50).
- **Part III.**
  - T1: 12.1(d), (e), (54)–(56), (58), (5), (8), (10), (13), (15), (17), (20), (22), (25)–(29).
  - T2: (4), (6), (7), (9), (11), (12), (14), (16), (19), (21).

No T3 statement remains in any of the three designs on the chain this part uses. The filed Status lines still quote the filed (pre-design) statuses: T3 for Part I §4(b)(v), (vi), §4(g), §5(b), §6(a), §6(e), §6(h) and Part II (43); T2 for Part III (58).

### The routes the libraries now close (correction 4)

- **Step 1 of §17**, the reparametrisation, is Brody's lemma. The maximum of (1 − |z|²)·FS(X(ρz); ρX′(ρz))^(1/2) on the closed disc and a disc automorphism give it with the constant 16/9 (recomputed below). It needs no library beyond continuity and compactness.
- **Step 2 of §17**, the normalised lifts. It follows from three pinned results:
  - the Dirichlet problem on a disc (Tau Ceti `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`, TauCeti/Analysis/PDE/PoissonIntegral/Ball.lean);
  - the weak maximum principle for C² functions with nonnegative Laplacian (Tau Ceti `TauCeti.le_of_laplacian_nonneg_le_frontier`, TauCeti/Analysis/InnerProductSpace/Laplacian/WeakMaximumPrinciple.lean);
  - harmonic functions on a disc are real parts of holomorphic functions (Mathlib `InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq`, Mathlib/Analysis/Complex/Harmonic/Analytic.lean).
- **Step 3 of §17** is Mathlib's `Complex.borelCaratheodory` (Mathlib/Analysis/Complex/BorelCaratheodory.lean). It bounds ‖f(z)‖ on |z| < R by 2M|z|/(R − |z|) + ‖f(0)‖(R + |z|)/(R − |z|) when Re f ≤ M.
- **Steps 4–5** use:
  - `TendstoLocallyUniformlyOn.differentiableOn` and `TendstoLocallyUniformlyOn.deriv` (Mathlib/Analysis/Complex/LocallyUniformLimit.lean);
  - `DifferentiableOn.hasFPowerSeriesOnBall` (Mathlib/Analysis/Complex/CauchyIntegral.lean) and `HasFPowerSeriesOnBall.tendstoUniformlyOn` (Mathlib/Analysis/Analytic/Basic.lean).
- **The division by common zeros in §18(a), (b)** uses `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff` (Mathlib/Analysis/Analytic/IsolatedZeros.lean) and `Complex.differentiableOn_update_limUnder_of_bddAbove` (Mathlib/Analysis/Complex/RemovableSingularity.lean).
- **The Cauchy estimate in §18(b)** is `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le` (Mathlib/Analysis/Complex/Liouville.lean).

All names were checked in the pinned sources, with their namespaces.

## Filed statements against the development

Every final target was compared with its Lean statement in the worker's extractions of AAC26 at 91ea0fd (lines of the extraction):

- **AAC26 HyperbolicCones/Brody.lean.**
  - Sets without entire curve, line 45; closed homogeneous sets, lines 48–49.
  - (59), lines 51–52: S with that condition and no entire curve gives one D for all X holomorphic on the unit ball with values in S.
  - (60), lines 54–58: a homogeneous of no fixed degree, b homogeneous of degree e > 0, the conclusion a bound on a neighbourhood of y.
  - P_l, lines 60–61; framed maps, lines 63–75.
  - (61), lines 80–85: A and B homogeneous of the same degree, 0 < m, j ≤ (1 + δ)m.
  - (62), lines 87–92: 0 < n, 0 ≤ δ.
  - (58), lines 38–43.
- **AAC26 HyperbolicCones/Chain.lean.** Chains, lines 15–19; hyperbolicity modulo Δ, lines 21–22; (63), lines 24–30, with a homogeneous of degree e′ and b of degree e > 0.
- **AAC26 HyperbolicCones/Cone.lean.**
  - The derivative bound, line 71: X holomorphic on the unit ball with values in pts. It is vacuous at points off pts, so "a bound on a neighbourhood of y" in (60) and (63) is the filed "every x ∈ W ∩ pts".
  - The envelope condition, lines 73–76.
- **AAC26 ModelsAndBlowups/Dominates.lean.**
  - Theorem A, lines 22–24: k with `Algebra k ℂ`, 0 < n, the trdeg hypothesis, no entire curve in the points of V.
  - Theorem B, lines 26–29: G homogeneous, G ∉ I, hyperbolic modulo the zeros of G.
  - S_x, lines 62–63; the cone of a smooth model, lines 65–66.
  - (69), lines 68–75; (80), lines 160–164; (81), lines 166–170; (82), lines 172–177; (83), lines 179–182, with the model not assumed smooth.
- **AAC26 AnalyticStepProofs/BirationalData.lean.** Step k at line 12 + k, so steps 59–63 at lines 71–75, 69 at line 81, 81 at line 93, 83–85 at lines 95–97.
- **AAC26 PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean.** The steps are implications: step 59 (line 99) concludes (59); step 60 (line 101) concludes (60) from (59); step 61 (line 103) concludes (61); step 62 (lines 105–106) concludes (62).
- **AAC26 ModelsAndBlowups/HyperbolicFiniteCondition.lean.**
  - Step 81, line 26.
  - Step 83, lines 30–31. Its inputs are those of the filed Assembly: data, sections with j < m, the count, the framed map, the envelope from a section, the descent to sections, the weight, and the polynomials.
  - Steps 84, 85, lines 33–37: the model, the smooth model, the cone, (69), then (60) or (63), then (83).
- **AAC26 AnalyticStepProofs/IntegralFilter.lean.** The development's final theorems, lines 185 and 187.
- **AAC26 HolomorphicCurveEstimates/SpaceEqBall.lean.** Step 1 of §17, lines 48–52: only 0 ∉ S is assumed, 64M² ≤ FS at 0, and the conclusion FS = 1 at 0 and FS ≤ 16 on the disc of radius M.
- **AAC26 PlurisubharmonicWeights/DifferentiableOnEqBall.lean.** Step 2 of §17, lines 77–82. It is stated for every bound B ≥ 0, with the lower bound e^(−(B+1)r²) and the upper bound N. The filed text specialises to B = 16; the brief restores B as a parameter.
- **AAC26 HolomorphicCurveEstimates/BrodyCondition.lean** line 91: the proof of step 59 starts from the contradiction hypothesis and step 1 with R = k + 1, as filed.

No filed statement differs from the development's except by the specialisation B = 16 above. The filed "D ≥ 0" in (59) is harmless, since the constant discs give FS = 0.

## Checks recomputed

- **Brody's reparametrisation (correction 4).**
  - With ρ ≥ 1/4, λ ≥ u(0) = ρ·FS(X(0); X′(0))^(1/2) ≥ 8ρR ≥ 2R.
  - For |ζ| < λ/2, (1 − |ζ|²/λ²)^(−2) ≤ (3/4)^(−2) = 16/9.
  - The identity (1 − |w|²)|φ′(w)| = 1 − |φ(w)|² for φ(w) = (w + z_0)/(1 + conj(z_0)w) was checked: φ′(w) = (1 − |z_0|²)/(1 + conj(z_0)w)², and 1 − |φ(w)|² = (1 − |z_0|²)(1 − |w|²)/abs(1 + conj(z_0)w)².
- **Normalised lifts.**
  - With 0 ≤ Lev(v; z; 1) ≤ B, Δ(v − H) = Δv ≥ 0, and Δ(H − v − B(r′² − |z|²)) = −Δv + 4B ≥ 0. Both functions are ≤ 0 on |z| = r′.
  - So −B(r′² − |z|²) ≤ v − H ≤ 0, and |e^h·g|² = e^(v − H) ∈ [e^(−Br′²), 1] ⊆ [e^(−(B+1)r²), 1] when Br′² ≤ (B + 1)r².
- **§18(a), step 2.** db(w)U = h(x)V + (dh(x)V)x, and db(w)w = e·b(w). FS(b(w); db(w)U) equals FS(x; V) by invariance (c = h(x), a = dh(x)V) and FS(b(w); db(w)U^⊥) by invariance again. With FS ≤ |V|²/|y|² and |U^⊥|² = |w|²·FS(w; U), this gives FS(x; V) ≤ κ(x)·FS(w; U).
- **§18(b).**
  - h(cq) = c^(ee′−1)h(q), from b(a(cq)) = c^(ee′)·h(q)·q.
  - For Y = |y|²X/ℓ_y(X) − y: ℓ_y(Y) = 0 and |Y|² = |y|²(1/ν − 1) ≤ |y|²ε/(1 − ε).
  - So R_k² ≤ ε/((1 − ε)r²), and the choice r_k = 2(ε/(1 − ε))^(1/2)/R_k makes the bound R_k²/4 < R_k².
  - The chain from a(x_k) to a(X_k(z_k)) uses the disc a(X_k(z/2)) divided by a polynomial with its common zeros in |z| ≤ 1. The end point is reached at 2z_k, and the scalar is p(2z_k) ≠ 0 because a(X_k(z_k)) ≠ 0 (h ≠ 0 there).
  - The contradiction is h(q)q = c^e·h(y)·y, so ν(q) = 1.
- **§18(c).**
  - b_l(a(Y)) and h(Y)·Y_l are both homogeneous of degree e(d + 1), with h = Y_0^(e−1)·T(A_0, …, A_(M_V)) of degree (e − 1) + ed.
  - Every P ∈ I vanishes at 0: a nonzero constant component would make I the unit ideal.
- **§19, the Check of (a).** P_l = det((1, ξ), (0, 1)) = 1, and Gram((1, ξ), (0, 1)) = (1 + |ξ|²) − |ξ|² = 1, so β = 1. (ii) reads |A(1, ξ)|²(1 + |ξ|²)^(3m) ≤ c(1 + |ξ|²)^j, so j ≥ 3m + deg A(1, ·) and δ ≥ 2. Directly, Φ_(δ,0) = (1 + δ)log|det Q|² − (2 − δ)log|y|².
- **§20, the Check.** Part II 8.2, Checks: on ℂ² with K = 0, γ is a supersolution at level δ exactly when δ < 2 + e^γ. At δ = 2 every constant qualifies, so φ_min,2 = −∞.
- **§21(a), step 5.**
  - j_0 = ⌈ma⌉ − 1 ≥ 0, and i = j_1 − j_0 ≥ E_1 + 1.
  - i < mτ + E_1 + 2 ≤ 2mτ, and j_0 + i + 1 < m(a + τ) + E_1 + 2 ≤ m(a + 2).
  - So r ≤ C′·2mτ·(m(a + 2))^(n−1) < C_1·τ·m^n ≤ r, with C_1 = 2C′(a + 2)^(n−1) + 1.
- **§21, the Checks.**
  - Plane cubic: under Part I's Remark of 5.4, dim H(3m, m − 1 + i) = 9(i − 1) for i ≥ 2, that is 9(j − m) for j ≥ m + 1.
  - Genus 2 and degree d: the degree 2j − 3d(m − j) is ≥ 2 = g exactly for j/m ≥ (3d + 2/m)/(3d + 2). By Riemann–Roch h⁰ ≥ deg − 1 ≥ 1, so inf 𝒬 = 3d/(3d + 2) < 1.
- **Theorem A for n = 0.** k(V) is then algebraic over k and of general type in dimension 0 by Part I 1.4(e) (m = 0, ω_0 = 1). The hypothesis is not needed.
- **The explicit lift of correction 5.** At a lattice point, σ has a simple zero and ℘′ a pole of order 3, so σ³℘′ is nonzero there.
  - At z = 0 the lift is (0, −2, 0), and the derivative of its first coordinate σ³℘ is 1. So f′(0) is not a multiple of f(0), and FS(f(0); f′(0)) > 0.
  - The lift satisfies the homogeneous cubic Y²Z = 4X³ − g₂XZ² − g₃Z³.

## Sources

- **AAC26 only**, the key of Parts I–III. The recorded fetch in `sources.toml` is AH/HyperbolicCones/Brody.lean.
- **Already cached from the earlier parts' jobs (8):** Brody.lean, Chain.lean, Cone.lean, EqnRoot.lean, HolomorphicPeakFunctions/Space.lean, IntegralFilter.lean, BirationalData.lean, Dominates.lean. The step-wrapper files ConeConditionPtsConditionCondition.lean and HyperbolicFiniteCondition.lean, and P/AbcPolynomialMethod/AbcStatements/ProjVariety.lean, were also cached.
- **Fetched by this job (13)**, each through `sources fetch` into its own scratch manifest: HyperbolicCones/SpaceMvPolynomial.lean, HolomorphicCurveEstimates/BrodyCondition.lean, HolomorphicCurveEstimates/SpaceEqBall.lean, HolomorphicCurveEstimates/SpaceNeDeriv.lean, PlurisubharmonicWeights/DifferentiableOnEqBall.lean, AnalyticStepProofs/SpaceMvPolynomial.lean, AnalyticStepProofs/FrameSpace.lean, AnalyticStepProofs/CharZeroRingHom.lean, AnalyticStepProofs/RelevantCoord.lean, ModelsAndBlowups/HbmaxHcons.lean, LogGeneralType/MvPolynomialIsHomogeneousCondition.lean, LogGeneralType/HboundCompare.lean, LogGeneralType/AddSubOfLe.lean.
- None of the 21 files the filed text names was refused, and none contains `sorry`, `admit` or an `axiom`.
- **Brody 1978** (Trans. Amer. Math. Soc. 235). One `sources fetch` by citation, into a scratch manifest. The service resolved DOI 10.1090/s0002-9947-1978-0470252-3, and the publisher's site answered HTTP 403. The work was not looked for elsewhere.
  - It is not needed: the route of correction 4 is self-contained, and the brief cites the paper only as the classical source. Nothing was requested.
  - A design that wants a locator in it asks through `needs-references.toml`.
- `needs-references.toml` was not written: no text the brief needs is missing.

## Why the verdict

- **Not a duplicate.** No roadmap, pull request, package or library owns:
  - closed homogeneous sets without entire curve and the uniform derivative bound;
  - local derivative bounds and their transport;
  - the maps between S_x and S(V);
  - the envelope condition from a section, the weight at the threshold, the counting argument, or the family's two theorems as statements.
  - The facts owned inside the family are imported (correction 2).
- **Not a merge.** No open target or design plans these objects:
  - Parts I–III are suppliers and hand these statements to this part.
  - The EffectiveBombieriLangAndLangVojta targets consume Theorems A and B.
  - Their (LB) is the logarithmic analogue, which the family excludes.
- **`part-ii`.** The target continues the family in the same direction: from Part II's supersolution bound and Part III's weight and polynomials to the two theorems. It owns no definition of the earlier parts. The base is Part I, as in the triages of Parts II and III.
- **Name kept.** EntireCurvesAndGeneralTypePartIV exists nowhere except this job's package folder.

## Untrusted text

No passage of the issue, the other targets, the roadmaps or the fetched files asked for any action outside this job.
