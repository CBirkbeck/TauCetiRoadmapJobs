<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38760#issuecomment-7851238677 -->
Review (claude) of 3904108

Verdict: accepted

**Source independence:** 15 locators and 5 further passages (Conventions; the Remark of 17.1; the routes of 17.3, 18.5 and 21.1) compared with 1 source, none shared (the eleven files read are Lean code without prose, and none of their identifiers occurs in the README or the plan); largest share AAC26, 18 of 18 locators; contents compared with AAC26 (its folders and the order of its steps): independent

**Research link:** Theorems A and B are the final theorems of the Alpöge–Anonymous–Claude Lean development (2026; AH/AnalyticStepProofs/IntegralFilter.lean, read). (59) is the cone form of Brody's lemma, named so in the README with no text cited. Planned consumer: the EffectiveBombieriLangAndLangVojta family (README, Downstream consumers). Rests on the README and AAC26.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: all four headlines are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (complex and algebraic geometry). No author match known. Fit: the lowest rung rests on pinned Mathlib and Tau Ceti complex analysis.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. All four remarks of the second round are repaired (the opening sentence of the route of (59), the missing outline in 21.4, "nonzero entries" in the fourth headline, and the citation for Z.pts ≠ ∅ in (62)), and the repaired passages hold on the instances that refuted the originals. I recomputed the fifteen sampled statements against the Lean development, every cited section of the three earlier parts at their present heads (Part II and Part III now at their package texts), and the library declarations at the pins. There are no small corrections and two format notes, neither blocking.

## N01 — The route of 19.2 takes log(c·B^j) without saying that B > 0

Steps 4–6 of 19.2 (lines 268–270) use log(c·B^j); the route records c > 0 (line 259) but not B > 0, which for j ≥ 1 is needed. It follows at once from the comparison at the fixed point p, as the repaired route of (62) now says: |u(p)|²·Gram(F(p)) > 0 is at most B·|P_l|²·(1 + |ξ|²). Adding "and B > 0 by the comparison at p" after "c > 0 by (ii) at a point where f(u(p)) ≠ 0" would say it; no citation is needed, since p is given.

## N02 — The reason in the second Check of 18.3 covers only the points with h(y) ≠ 0

"Δ = S is allowed, and then (b) asserts nothing at any y, as a(y) ∈ Δ" (line 179): a(y) lies in S ∪ {0}, and a(y) = 0 is not in Δ = S. At such y, h(y) = 0 (step 1 of 18.2), so the conclusion is still empty. "…as a(y) ∈ Δ wherever h(y) ≠ 0" would be exact.

## Questions for the author

- Carried from the two earlier rounds, and left open by the repair for want of a source in the manifest: Theorem A asserts "no entire curve on the cone ⇒ general type" for every projective variety over a field embedded in ℂ. To my knowledge (I read no text for it) this implication is a conjecture of Lang in the refereed literature in dimension at least two. Would the Summary say in one sentence that the only source of the general statement is the Lean development?

## Repairs of the second round

| remark | status | repaired passage |
|---|---|---|
| The first sentence of the route of (59) fails for S = ∅ (P2) | repaired | 17.4, route: "A bound D may be replaced by max(D, 0), so it suffices to find some real bound; when S is nonempty every bound is ≥ 0, by the constant discs, and when S = ∅ every real number is a bound." On S = ∅ with the bound −1: max(−1, 0) = 0 is a bound and is ≥ 0. The statement of (59), with D ≥ 0, is what step 4 of 18.2 uses, and it still supplies D_S ≥ 0 |
| 21.4 omits EntireCurvesAndGeneralType §3.2(c)(ii) (small correction) | repaired | 21.4, last bullet: "…and, through (25) and (28), on EntireCurvesAndGeneralType §3.2(c)(ii) (T2)." Chain re-read in the Part III package text: (29) needs (26), (27), (28); (27) needs (21), (22), (25); step 5 of (25) and the route of (28) apply §3.2(c)(ii); the base route reads "(ii) (T2)" |
| The fourth headline drops "nonzero" (format note) | repaired | Summary: "Let x = (1, x_1, …, x_M), with nonzero entries, generate K over k" |
| Z.pts ≠ ∅ used without citation in (62) (format note) | repaired | 20.1, route: "…and, Z.pts being nonempty (EntireCurvesAndGeneralType §6.2(a)(i)), B > 0"; the needs line of 20.1, the Dependencies of Layer 20, the base bullet of 21.4 and the supplier contracts ("§6.2(a)(i): Z.pts is nonempty") all carry it |

The repaired patterns elsewhere: the empty-instance pattern has no further occurrence (18.1 claims no sign for D; 18.2 takes D_S from the statement of (59)); the "T2 outline not listed" pattern has none (table below, row 21.4); the "positivity used without a word" pattern has one more instance, N01, which needs no citation.

## Supplier citations

EntireCurvesAndGeneralType ("ECGT") was read at the head of its board design (69b1681, unchanged). EntireCurvesAndGeneralTypePartII ("II") was read in its package text at e316482, two red-team repairs later than the text the earlier rounds read, and EntireCurvesAndGeneralTypePartIII ("III") in its package text at dcb241a; every id cited here exists there with the statement used. Rows for the changed sections come first.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 20.1 | ECGT §6.2(a)(i) | yes | yes | "(i) Z.pts ≠ ∅", for all Z; route T1 (a non-root of Δ, a root of the monic P(ξ, ·)) |
| 21.4 | ECGT §3.2(c)(ii) | yes | yes | sub-mean-value inequality on a polydisc; "(ii) (T2)" |
| 21.4 | ECGT §6.2(a)(i) | yes | yes | T1, as above |
| 21.4 | III (25), (28) | yes (§§16.2, 16.5) | yes | both "Route (T1)"; each applies ECGT §3.2(c)(ii) |
| 21.4 | ECGT §§4.4(c), 4.6(e), 4.6(f), 4.7(g), 5.3(a), 5.6(e)(ii), 6.2(a)(iii), 6.2(b), 6.4(f) | yes | yes | the eleven "T2" routes of ECGT are these, §3.2(c)(ii) and §1.5(h); §1.5(h) is on no route to the theorems |
| 21.4 | II (41), (44), (45), (46), (48), (50) | yes | yes | exactly the six T2 routes of II ((41) for k ≥ 2 only) |
| 17.1, 18.4, 18.5, 21.2, 21.3 | ECGT §1.1(a) | yes | yes | (M, I) with homogeneous components and some X_b ∉ I; S(V) scalar-stable, S(V) ∪ {0} closed; k(V) generated by the X_i/X_b for one b |
| 17.4, 21.2 | ECGT §1.2(b) | yes | yes | f(z)_i·f(w)_j = f(z)_j·f(w)_i |
| 18.3, 21.3 | ECGT §1.2(c) | yes | yes | chains with scalars at each step; scaling, symmetry, triangle inequality; hyperbolic modulo Δ |
| 21.1–21.3 | ECGT §1.4(e) | yes | yes | general type in dimension n; algebraic extensions in dimension 0 (m = 0, ω_0 = 1) |
| 18.4, 18.5, 21.2, 21.3 | ECGT §§2.1, 2.4(d), 4.7(g) | yes | yes | models: nonzero entries, x_0 = 1; char 0 and a model give a smooth model; smooth model of transcendence degree n gives a cone with the points of S_x |
| 17.4 | ECGT §3.2(c)(iii) | yes | yes | normal families in eventual form, T1 |
| 19.2 | ECGT §3.1(b)(i) | yes | yes | Green formula for C² functions near the closed disc |
| 17.1–19.2 | ECGT §§4.1, 4.2(a), 4.3(b)(i), (iii)–(vii), 4.4, 4.5 | yes | yes | FS invariance and FS ≤ abs(V)²/abs(y)²; compact unit slice; T_y of dimension n + 1 |
| 19.3, 21.1 | ECGT §§5.1, 5.2, 5.3(b), 5.4(c), 5.6(e) | yes | yes | §5.4(c): char 0, data, m > j ≥ 0; §5.6(e): char 0, n ≥ 1, (ii) for all E, j, i ≥ 0 with H(E, j) = 0 |
| 19.2–21.1 | ECGT §§6.1, 6.2(a)(iii), 6.3, 6.4(e), 6.5, 6.5(h), 6.5(i) | yes | yes | framed maps: U_(0,0) = Δ^e, comparison "for some B"; (h): model not assumed smooth, h^ι(u(p)) ≠ 0; (i): deg_t S_i < deg_t P, independence over k |
| 18.1–18.3, 19.2, 20.1 | II §§8.2(b), 8.3, 8.4(c), 8.4(d), 11.2 | yes | yes | (43)(i), (ii) for n ≥ 1; derivative bound over discs with X(0) = x, D ≥ 0; (53) for δ ≥ 0 |
| 20.1, 21.1 | III §§12.1, 12.6, 16.1(b), 16.6 | yes | yes | (58): n ≥ 1, D uniform in the supersolution near each t; 16.1(b)(ii); (29): n ≥ 1, b ∈ ℕ, a ≥ 0, X_0 = Δ^e, "τ and E come after C and before m" |

## Verified sound

**Sources (the fifteen sampled statements, read at their locators in eleven files of the development fetched again this round).** Step k is the k-th field of the structure in AH/AnalyticStepProofs/BirationalData.lean (first field at line 13 of the extraction): steps 59, 60, 61, 62, 63, 69, 81, 83, 84, 85 are at lines 71, 72, 73, 74, 75, 81, 93, 95, 96, 97.

- 17.1, 17.4: AH/HyperbolicCones/Brody.lean lines 48–49 (0 ∉ S, S ∪ {0} closed, stable under nonzero scalars) and 51–52 (the statement of (59), with some real D; the README's D ≥ 0 is the repaired first sentence).
- 17.2: AH/HolomorphicCurveEstimates/SpaceEqBall.lean lines 48–52: 0 ∉ S, 0 < M, 64·M² ≤ FS at 0; radius M, FS = 1 at 0, FS ≤ 16. The README's form (FS > 4R², bound 16/9) implies it.
- 17.3: AH/PlurisubharmonicWeights/DifferentiableOnEqBall.lean lines 77–82: 0 < r < R, 0 ≤ B, Im h(0) = 0, lower bound e^(−(B+1)r²), upper bound N.
- 18.1, 18.2: Brody.lean lines 54–58 (0 < e, b homogeneous of degree e, a arbitrary; a bound D near y); the derivative bound at AH/HyperbolicCones/Cone.lean line 71.
- 18.3: AH/HyperbolicCones/Chain.lean lines 15–30 (chains, hyperbolicity modulo Δ, a homogeneous of degree e′, a(y) ∉ Δ).
- 18.5: AH/ModelsAndBlowups/Dominates.lean lines 62–63 (S_x) and 68–75 (0 < e, both homogeneities, h(x)·G(a(x)) ≠ 0, S(V) closed homogeneous).
- 19.1: Brody.lean lines 60–61 (the form) and 63–75 (framed maps, the comparison with some real B).
- 19.3: Dominates.lean lines 166–170 (0 < m, j ≤ (1 + δ)m, s ≠ 0, a section at ((n + 2)m, j)); 19.2 at Brody.lean lines 80–85.
- 20.1: Brody.lean lines 87–92 (0 < n, 0 ≤ δ, both hypotheses, both conclusions); the branch condition at AH/HyperbolicCones/EqnRoot.lean lines 41–42.
- 21.1: Dominates.lean lines 179–182 (0 < n, h(x) ≠ 0, bounds off h = 0).
- 21.2, 21.3: Dominates.lean lines 22–24 and 26–29 (0 < n; G homogeneous, G ∉ I); AH/ModelsAndBlowups/HyperbolicFiniteCondition.lean lines 33–37; the final theorems at AH/AnalyticStepProofs/IntegralFilter.lean lines 185 and 187.
- 21.4 is a remark with no source locator; its lists were checked against the suppliers (table above).
- The author flagged no locator as unverified. The eleven files contain no `sorry`, `admit` or `axiom`.

**Library declarations opened at the pins (23, all present under the names written).** Mathlib: `Complex.borelCaratheodory` (`Mathlib/Analysis/Complex/BorelCaratheodory.lean`, needs 0 < M; A_m > 0 in (59)), `InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq` (`Mathlib/Analysis/Complex/Harmonic/Analytic.lean`), `AnalyticOnNhd.circleAverage_log_norm` (`Mathlib/Analysis/Complex/JensenFormula.lean`), `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le` (`Mathlib/Analysis/Complex/Liouville.lean`), `Complex.differentiableOn_update_limUnder_of_bddAbove` (`Mathlib/Analysis/Complex/RemovableSingularity.lean`, for maps into a normed space), `DifferentiableOn.hasFPowerSeriesOnBall` (`Mathlib/Analysis/Complex/CauchyIntegral.lean`), `HasFPowerSeriesOnBall.tendstoUniformlyOn` (`Mathlib/Analysis/Analytic/Basic.lean`), `TendstoLocallyUniformlyOn.deriv` and `Complex.differentiableOn_tsum_of_summable_norm` (`Mathlib/Analysis/Complex/LocallyUniformLimit.lean`), `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff` (`Mathlib/Analysis/Analytic/IsolatedZeros.lean`), `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero` (`Mathlib/Analysis/Analytic/Uniqueness.lean`), `MvPolynomial.IsHomogeneous`, `MvPolynomial.homogeneousComponent` (`Mathlib/RingTheory/MvPolynomial/Homogeneous.lean`), `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv` (`Mathlib/RingTheory/MvPolynomial/EulerIdentity.lean`), `MvPolynomial.funext` (`Mathlib/Algebra/MvPolynomial/Funext.lean`), `Matrix.det_mul`, `IsCompact.exists_isMaxOn` (`Mathlib/Topology/Order/Compact.lean`). Tau Ceti: `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (`TauCeti/Analysis/PDE/PoissonIntegral/Ball.lean`), `TauCeti.le_of_laplacian_nonneg_le_frontier` (`TauCeti/Analysis/InnerProductSpace/Laplacian/WeakMaximumPrinciple.lean`: K compact, f continuous on K, C² with Δf ≥ 0 on the interior, f ≤ m on the frontier, as 17.3 uses it on the closed disc), `TauCeti.leviForm`, `TauCeti.leviForm_comp_apply` (`TauCeti/Analysis/Complex/LeviForm/Basic.lean`), `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose` (`TauCeti/LinearAlgebra/Matrix/Determinant/Rectangular.lean`), `TauCeti.fubiniStudyHermitian` (`TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean`).

**Adversarial table.** The first two rounds' tables carry computed values for every statement; the rows below are this round's, on the repaired passages, the sampled statements and the headlines, with instances of my own where one was available.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| (59), route, first sentence (repaired) | S = ∅ (N = 0 forces it); a punctured line ℂv ∖ {0} | S = ∅: no disc, −1 is a bound, max(−1, 0) = 0 is a bound. Line: X ≡ v has FS(v; 0) = 0, so every bound is ≥ 0 | true | none |
| (59), step 3 | m = 0, Λ = 16/9 | abs(G_(1,k))² ∈ [e^(−100/9), 1], abs(G_(0,k))² ∈ [e^(−25/9), 1]; 2·Re ψ ∈ [−100/9, 25/9]; A_0 = (25/9)·4/2 = 50/9 ≥ 50/9 | holds | none |
| (59), step 5 | θ_(m+1) − θ_m; overlap of the definitions of f | E_m + (ψ_m − E_m) = ψ_m; e^(−θ_(m+1))·G_(m+1) = e^(−θ_m−ψ_m)·e^(ψ_m)·G_m | holds | none |
| 17.1(d), second Check | X = (z − 1/2)·(1, z) | X(0) = (−1/2, 0), X′(0) = (1, −1/2); ((1/4)(5/4) − 1/4)/(1/16) = 1 = FS((1, 0); (0, 1)) | true | none |
| 17.1, cubic Check | f = σ³·(℘, ℘′, 1) at 0 | σ³℘ = z + …, σ³℘′ = −2 + O(z⁴), σ³ = z³ + …: f(0) = (0, −2, 0), f′(0) = (1, 0, 0), FS = 4/16 | true | none |
| 17.2 | u(0); the automorphism at z_0 = 1/2, w = 1/2 | u(0) = ρ·FS^(1/2) = 2R; φ(1/2) = 4/5, φ′(1/2) = 12/25, (3/4)(12/25) = 9/25 = 1 − 16/25; (1 − 1/4)^(−2) = 16/9 | holds | none |
| 17.3 | the two comparison functions; θ | Δ(v − H) = Δv ≥ 0; Δ(H − v − Λ(r′² − abs(z)²)) = 4Λ − Δv ≥ 0; both 0 on the circle; abs(e^θ·Y)² = e^(v − Re F) = e^(v − H) ∈ [e^(−Λr′²), 1] | holds | none |
| 18.2, step 2 | Veronese maps at x = (1, 1), V = (0, 1) | FS(x; V) = 1/4; a(x) = (1, 1, 1), U = (0, 1, 2), FS = (15 − 9)/9 = 2/3; κ = 3/2; 1/4 ≤ 1. abs(b(w))² = abs(h(x))²·abs(x)² gives the stated κ | holds | none |
| 18.2, step 4 | sign of D_S | (κ(y) + 1)·D_S bounds κ(x)·D_S only for D_S ≥ 0, which the statement of (59) gives | holds | none |
| 18.3, step 3 | Y = abs(y)²·X/⟪y, X⟫ − y | ⟪y, Y⟫ = abs(y)² − abs(y)² = 0; abs(y + Y)² = abs(y)²/ν, so abs(Y)² = abs(y)²(1/ν − 1) ≤ abs(y)²·ε/(1 − ε); Cauchy: FS ≤ ε/((1 − ε)r_k²) = k²/4 < k² | contradiction reached | none |
| 18.3, steps 4 and 6 | scalars of the chain; applying b | a(x_k) = p_k(0)·X̃(0), a(X_k(z_k)) = p_k(2z_k)·X̃(2z_k), abs(2z_k) < 2r_k < 1; h(q)·q = c^e·h(y)·y | holds | none |
| 18.5 | degrees; ℙ¹ with the model (1, t, t²) | deg b_j(a(Y)) = e(d + 1) = (e − 1) + ed + 1 = deg h·Y_j; a = (Y_0², Y_0Y_1), b = (X_0², X_0X_1, X_1²), h = Y_0³; b(a(Y)) − h·Y = (0, 0, Y_0²(Y_1² − Y_0Y_2)) | holds | none |
| 19.1 | ℂ², c = 2, Λ = diag(1, 3) | P_l(2y; ΛQ) = 2·det((1, ξ), (0, 3)) = 6 = 2·3·1; frame-free comparison: all four quantities scale by abs(c)²·abs(det Λ)² | holds | none |
| 19.2, steps 4–6 | n = 1, m = 2, δ = 1, j = 3 | E = 6, r = 1; m·Φ = 4·lG − 2·lX = (j + r)·lG + (j + r − E)·lX | exact | N01 (B > 0 unsaid) |
| 19.3, step 3 | M = 1, E = 3 | (a + b)³ ≤ 4(a³ + b³) = (M + 1)^(E−1)·Σ; Σ_i abs(ξ̂_i)^(2j) ≤ (n + 1)(1 + abs(ξ)²)^j | holds | none |
| (62), route, "B > 0" (repaired) | a point p; no point | at p: abs(u)²·Gram > 0 ≤ B·abs(P_l)²·(1 + abs(ξ)²) forces B > 0 and P_l ≠ 0; with Z.pts empty B = −1 would pass and log B would be undefined; ECGT §6.2(a)(i) excludes that | holds | none |
| (62), (W2) | exponents; trivial cover of ℂ² | (1 + δ) + (n + 1 − δ) = n + 2; w = −(2 − δ)·ℓ + φ_min,δ against A − (2 − δ)·ℓ | holds | none |
| 21.1, step 6 | a = 3/2, τ = 1/2, E_1 = 1, m = 6 | j_0 = 8 (8/6 < 3/2), j_1 = 12 + 1 = 13, i = 5 ∈ [2, 6) and ≤ 2mτ = 6; j_1 + 1 = 14 < m(a + 2τ) = 15 ≤ m(a + 2) = 21 | contradiction reached | none |
| 21.1, Checks | cubic; genus 2 | dim H(3m, m − 1 + i) = 9(i − 1) ≤ 9·i; degree 2j − 3d(m − j) ≥ 0 iff j/m ≥ 3d/(3d + 2) < 1 | true | none |
| Summary, fourth headline (repaired) | x = (1, 0, t) | not a model (ECGT §2.1 asks nonzero entries); the headline now excludes it, as 21.1 does | holds | none |
| Theorem A | n = 0; ℙ¹; G = 1 in 18.5 | k(V) algebraic, general type in dimension 0; (1, z) is an entire curve and k(t) is not of general type; G(a(x)) = 1 ≠ 0 | consistent | none |
| Theorem B | G with G^ι zero on S(V); G constant | impossible for G ∉ I: I·ℂ[X] is radical (characteristic 0) and contracts to I; G = c ≠ 0 gives hyperbolicity modulo ∅ | consistent | none |
| 21.4 (repaired) | T2 routes of the three earlier parts against the lists | ECGT: 11, of which §1.5(h) unused and the other 10 listed; II: 6, all listed; III: the T2 statements (4), (6), (7), (9), (11), (12), (14), (16), (19), (21) lie in Layers 13–15, upstream of (27) and not of (58) | complete | none |

Context, generality and vacuity are as the earlier rounds recorded them; the repairs changed no hypothesis of any statement.

**Duplication audit.** Searched the roadmaps on main and the open heads for Brody, "hyperbolic modulo" and "closed homogeneous set": the only hits for Brody are E. J. Brody's classification of lens spaces in GeometricTopology; no roadmap states a Brody lemma, closed homogeneous sets, the transport of derivative bounds, S_x or the two theorems. The pinned libraries have nothing on Brody's lemma or Kobayashi hyperbolicity: the only hits for those names are a reference to Kobayashi–Nomizu in `Mathlib/Geometry/Manifold/StructureGroupoid.lean` and citations of Burungale–Kobayashi–Ota in Tau Ceti's number theory, both unrelated. The Boundaries hold where they point: BallQuotientsAndComplexHyperbolicLattices §10.1 is "Distance-decreasing maps and hyperbolic embedding"; GeometricFreyMazur uses the Kobayashi metric inside "One proof route"; BlochLandauAndSchottky lists Zalcman's rescaling lemma, the spherical derivative and Kobayashi hyperbolicity among what it does not treat. No open pull request changes this roadmap or drops an id it cites. EffectiveBombieriLangAndLangVojta, named as a planned consumer, is neither on main nor open; the README says "planned" and gives it no ownership.

Overlap check: read ComplexHessianEquations, OptimalControlAndHamiltonJacobi, SingularHermitianMetricsAndL2Methods, BlochLandauAndSchottky, NewtonianPotentialAndKelvinTransform; nothing shared

**Supplier order.** Output of the dependency check:

    candidate: EntireCurvesAndGeneralTypePartIV is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartII (the intake inserts it when its design is accepted)
    depcheck: 44 roadmaps, 151 edges, 0 problem(s)

No UPWARD or CYCLE line. No gap is declared or found; the plan's `gaps` is empty and the package adds nothing to a supplier. Every needs line and Dependencies paragraph writes another roadmap with its full name and `§` or `§§`.

**Completeness.** Five layers with their dependencies; 17 targets, each with exact hypotheses and a locator; the plan agrees with the README (its text holds none of the repaired sentences). The Checks were evaluated again and are true, and each tests something. The organisation is the roadmap's own: no layer is named after a file or folder of the development, and Layer 18 holds steps 60, 63 and 69 before Layer 19's 61 and 81; the order 17 → 21 is forced ((59) enters 18.2, 18.4 enters 19.3, 18.1 and 19.1 enter (62), and 19.3 and (62) enter 21.1). No process words, pull-request numbers or machine paths in the README, the plan or the manifest.

**Headline theorems.** Theorem A (21.2), Theorem B (21.3), Brody's lemma on a cone ((59)), general type from local derivative bounds (21.1). A design has no `Suggested.lean`: nothing was elaborated (this lane does not elaborate), and the padding probe does not apply.

Downstream use: Theorem A, 6 clauses: field k with ι → Mathlib `Algebra k ℂ`; projective variety V → EntireCurvesAndGeneralType §1.1(a); dimension n → §1.1(a); S(V) → §1.1(a); no entire curve → §1.2(b); general type in dimension n → §1.4(e).
Downstream use: Theorem B, 8 clauses: those of Theorem A with the fifth replaced by: G homogeneous → Mathlib `MvPolynomial.IsHomogeneous`; G ∉ I → §1.1(a); hyperbolic modulo the zero set of G^ι → §1.2(c).
Both were taken from the Summary and the plan's consumer. Not written in Lean: the carriers are sections of designs and packages on the board, not declarations at the pins.

Source independence: 15 locators and 5 further passages (Conventions; the Remark of 17.1; the routes of 17.3, 18.5 and 21.1) compared with 1 source, none shared (the eleven files read are Lean code without prose, and none of their identifiers occurs in the README or the plan); largest share AAC26, 18 of 18 locators; contents compared with AAC26 (its folders and the order of its steps): independent

Research link: Theorems A and B are the final theorems of the Alpöge–Anonymous–Claude Lean development (2026; AH/AnalyticStepProofs/IntegralFilter.lean, read). (59) is the cone form of Brody's lemma, named so in the README with no text cited. Planned consumer: the EffectiveBombieriLangAndLangVojta family (README, Downstream consumers). Rests on the README and AAC26.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: all four headlines are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (complex and algebraic geometry). No author match known. Fit: the lowest rung rests on pinned Mathlib and Tau Ceti complex analysis.

## Not verifiable

- The three suppliers are texts on the board, not roadmaps on main: EntireCurvesAndGeneralType is a design still under review and not in the merge order; EntireCurvesAndGeneralTypePartII is in the merge order and at its package stage; EntireCurvesAndGeneralTypePartIII is at its package stage and not in the merge order yet. The citations were resolved at the heads named above; a later repair of any of them may move a cited clause.
- The proofs of the earlier parts' statements (in particular those marked T2 there) were not reviewed here, only that each cited section exists and states what is used.
- Elaboration: not available in this lane, and a design has no Lean file.
- Of the development, eleven files of P/ArithmeticHyperbolicity were read this round (statements and step numbering); the proof files named at each statement were not read again, and nothing was compiled.
- Whether the implication of Theorem A is open in the refereed literature: no text was read for it (see the question above).

Automatic checks set aside as false positives: the three cross-roadmap citations reported as found nowhere (EntireCurvesAndGeneralType, EntireCurvesAndGeneralTypePartII, EntireCurvesAndGeneralTypePartIII) are the family's earlier parts, which live on the board and are not yet roadmap folders; each citation was resolved by hand in the table above.

## Source issues

- none

## For the human reviewers

- **Not tested.** Theorems A and B have one source, the unrefereed Lean development AAC26, which was read and not compiled here; the reviewer believes, without having read a text, that Theorem A's implication is conjectural in the refereed literature.
- **Licence.** The manifest records AAC26 as `author-page` (raw files of the GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd); its LICENSE file, read this round, is the Apache License 2.0. The NOTICE file was not opened.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "390410829432ebca90b6f74774ee7a29bc86a5db", "job": "REV-DESIGN-EntireCurvesAndGeneralTypePartIV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
