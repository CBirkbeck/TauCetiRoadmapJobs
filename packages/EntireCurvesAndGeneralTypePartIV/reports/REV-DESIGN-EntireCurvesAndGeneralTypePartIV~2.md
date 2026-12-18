<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38760#issuecomment-7849364487 -->
Review (claude) of 1dd6b1e

Verdict: needs_changes

**Source independence:** 16 locators and 5 further passages (Conventions; the Remark of 17.1; the routes of 17.2, 19.2 and 21.1) compared with 1 source, none shared (the cited files are Lean code without prose; none of its identifiers occurs in the README or the plan; the route of 17.2 differs from the development's, which halves the disc first); largest share AAC26, 18 of 18 locators; contents compared with AAC26 (its folders and the order of its steps): independent — Layer 18 holds steps 60, 63, 69 before Layer 19's 61, 81 and Layer 20's 62, and no layer corresponds to a folder.

**Research link:** Theorems A and B are the final theorems of the Alpöge–Anonymous–Claude Lean development (2026; AH/AnalyticStepProofs/IntegralFilter.lean, read). (59) is named in the README as the cone form of Brody's lemma, with no text cited. Planned consumer: the EffectiveBombieriLangAndLangVojta family (README, Downstream consumers). Rests on the README and AAC26.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: all four headlines are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (complex and algebraic geometry). No author match known. Fit: the lowest rung rests on pinned Mathlib and Tau Ceti complex analysis.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The first sentence of the route of (59) is false for S = ∅, which the README itself lists as a closed homogeneous set

   The route of (59) in 17.4 (line 99) begins: "D ≥ 0 holds for any bound, by the constant discs." An implementer who takes this as a step, "every bound is nonnegative", cannot prove it: when S is empty there is no holomorphic X : 𝔻 → S at all, constant or not, so every real number bounds FS(X(0); X′(0)) over the empty family of discs, and D = −1 is a bound that is not ≥ 0. The empty set is within the statement's range: (59) is stated "for every N and every closed homogeneous set S", and the third Check of 17.1(a) (line 49, added by the last repair) says "The empty union, ∅, is a closed homogeneous set"; for N = 0 it is the only one. This is the pattern of the first round's finding (a clause that fails on the empty instance), in the one other place of the design where it occurs. The statement of (59) itself is true for S = ∅ (take D = 0), so only the sentence of the route is wrong.

   The smallest change: "A bound D may be replaced by max(D, 0); when S is nonempty every bound is ≥ 0, by the constant discs." On the instance that refutes the original, S = ∅ with the bound −1, the repaired sentence gives max(−1, 0) = 0, which is a bound and is ≥ 0. The rest of the route ("Suppose that no D works …") is unaffected: for S = ∅ the supposition fails at once.

**Summary.** The design needs one change, a single sentence: the route of (59) opens with "D ≥ 0 holds for any bound, by the constant discs", which is false for the empty set, a closed homogeneous set by the README's own Check. All six remarks of the first round are repaired, and everything else I recomputed holds: the fifteen sampled statements against the source, every cited section of the three earlier parts at their present heads, and every library declaration at the pins. There are one small correction and two format notes, none blocking.

## C01 — The assembly remark 21.4 still omits one outline: EntireCurvesAndGeneralType §3.2(c)(ii), on which (29) rests through (25) and (28)

The Conventions say that 21.4 lists the outlines of the earlier parts on which the two theorems rest, and the last repair completed the list in three places. One more is missing. In EntireCurvesAndGeneralTypePartIII, the route of (28) applies "the sub-mean-value inequality on the polydisc (EntireCurvesAndGeneralType §3.2(c)(ii))", and step 5 of the route of (25) applies the same clause with n = 1; both (25) and (28) are T1 there and upstream of (29) ((29) needs (26), (27), (28); (27) needs (25)). In EntireCurvesAndGeneralType the route of §3.2(c) reads "(ii) (T2) … (iii) (T1)". The base bullet of 21.4 lists only §3.2(c)(iii), and the Part III bullet names (21), (16), "the other T2 statements of that roadmap" and §6.2(b), so a reader who takes 21.4 as complete misses this outline.

The change: in the last bullet of 21.4 (line 405), "…and, through (25), on EntireCurvesAndGeneralType §6.2(b) (T2), and, through (25) and (28), on EntireCurvesAndGeneralType §3.2(c)(ii) (T2)."

## N01 — The fourth headline of the Summary drops "nonzero" from the tuple

The Summary (line 10) says "Let x = (1, x_1, …, x_M) generate K over k", while 21.1 asks for a model, whose entries are nonzero (EntireCurvesAndGeneralType §2.1). "Let x = (1, x_1, …, x_M), with nonzero entries, generate K over k" would make the headline the statement the layer makes.

## N02 — The route of (62) uses that Z.pts is nonempty without citing it

"…so P_l(u(p); F(p)) ≠ 0 and B > 0" (line 323) needs a point p; that is EntireCurvesAndGeneralType §6.2(a)(i), while the needs line of 20.1 lists only §6.2(a)(iii). Adding (i) there would name it.

## Questions for the author

- Carried from the first round, still unanswered: Theorem A asserts "no entire curve on the cone ⇒ general type" for every projective variety over a field embedded in ℂ. To my knowledge this implication is, in the refereed literature, a conjecture in dimension at least two (Lang; Green–Griffiths), and I have not checked that against a text; the README cites none. Would the Summary say in one sentence how Theorems A and B stand relative to the published literature, so that a reader knows the only source of the general statement is the Lean development?

## Repairs of the first round

| remark | status | repaired passage |
|---|---|---|
| F01, empty family | repaired | 17.1(a), second bullet: "Intersections of nonempty families and finite unions of closed homogeneous sets are closed homogeneous sets"; new Check: "The family in the second bullet must be nonempty: the intersection of the empty family of subsets of ℂ^N is ℂ^N, which contains 0"; the plan's API line has the same words and a test for the empty family |
| C01, §6.4(f) in 21.4 | repaired | "§6.5(h) and §6.5(i) (the latter resting, through §6.4(g), on §6.4(f), T2)"; also "(48) resting on EntireCurvesAndGeneralType §4.6(e) (T2)" and "through (25), on EntireCurvesAndGeneralType §6.2(b) (T2)". Each chain re-read: §6.5(i) needs §6.4(g); §6.4(g) needs §6.4(f), "Route (T2)"; (48) "Route (T2). Let Ξ and ρ_Ξ be … of EntireCurvesAndGeneralType §4.6(e)"; (25) needs §6.2(b), "Route (T2)". One more instance of the pattern remains (C01 above) |
| C02, gradient | repaired | 18.4, third Check: "whose gradient (y_2², −3y_1², 2y_0y_2) vanishes at (1, 0, 0)" |
| N01, letters | repaired | 19.2: "r = (1 + δ)m − j ≥ 0"; 18.5 and 21.2: "an index r with X_r ∉ I". No new clash: r is a radius only in 17.3 and r_k only in 18.3 |
| N02, Check-only citations | repaired | needs lines of 18.4, 19.3 and 20.1 now end with "(Checks only)" items |
| N03, the Lean file | repaired | Conventions, Formal statements: "a statement one of whose carriers cannot be given such a body at the pins is not stated, and the file's docstring names the statement and the missing carrier" |

## Supplier citations

EntireCurvesAndGeneralType (below "ECGT") was read at the head of its board design (69b1681, unchanged since the first round), EntireCurvesAndGeneralTypePartII ("II") in its accepted design, EntireCurvesAndGeneralTypePartIII ("III") at the present head of its board design (5b44437, one repair later than the head the first round read; that repair changed only the route and a Check of (21), and no label or statement cited here). Rows for the sections the repairs changed come first; the others were opened again and are grouped.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.1(a) | ECGT §1.1(a) | yes | yes | second bullet: S(V) stable under nonzero scalars, S(V) ∪ {0} closed |
| 17.1(a) | ECGT §4.2(a) | yes | yes | FS(cy; cV + ay) = FS(y; V) is one of the pinned clauses that "keep the label (a)" |
| 18.4 | ECGT §1.1(a) | yes | yes | prime ideal containing homogeneous components, some X_b outside |
| 18.4 | ECGT §2.1 | yes | yes | model: nonzero entries, x_0 = 1, generating K |
| 18.4 | ECGT §4.7(g) | yes | yes | pts = {y ≠ 0 : G^ι(y) = 0 for homogeneous G with G(x) = 0}, "any such C is called a cone of x" |
| 18.4 | ECGT §4.3(b)(iv) | yes | yes | T_y has dimension n + 1 (Check only) |
| 18.4 | ECGT §4.3(b)(vii) | yes | yes | T_y from the polynomials vanishing on pts (Check only) |
| 18.5 | ECGT §1.1(a) | yes | yes | third bullet: k(V) generated by the X_i/X_b for one b |
| 18.5 | ECGT §2.1 | yes | yes | |
| 19.2 | ECGT §3.1(b)(i) | yes | yes | the Green formula for C² functions near the closed disc |
| 19.2 | ECGT §§4.2(a), 4.3(b)(iii), 4.3(b)(iv), 4.5, 6.1, 6.5 | yes | yes | u(p)_0 = 1; the two comparison inequalities with B; Φ_(δ,φ) |
| 19.2 | II §8.4(d) | yes | yes | X, B holomorphic near the closed disc, frames on the closed disc, one A for all |
| 19.3 | ECGT §5.1 | yes | yes | domination unchanged under a common nonzero factor |
| 19.3 | ECGT §5.2 | yes | yes | s·x_b^E ≼ ξ̂^j for every b |
| 19.3 | ECGT §§6.1, 6.3 | yes | yes | relations of t are the multiples of P; every element is S(ξ, t)/h(ξ) |
| 19.3 | ECGT §6.4(e) | yes | yes | domination gives a bound on Z.pts |
| 19.3 | ECGT §6.5 | yes | yes | adapted: e = 1, S_i(ξ, t) = Δ(ξ)·x_i |
| 19.3 | II §8.4 | yes | yes | its Checks give levels 2 and 0 on ℂ²; the general δ is this README's own computation, recomputed below (Check only) |
| 20.1 | ECGT §§4.4, 6.1, 6.2(a)(iii), 6.5 | yes | yes | (c) existence of a curvature field; a branch through every point |
| 20.1 | II §§8.2(b), 8.3, 8.4(c), 8.4(d), 11.2 | yes | yes | (43)(i) and (ii) for n ≥ 1; (53) for δ ≥ 0 |
| 20.1 | III §§12.1, 12.6, 16.1(b) | yes | yes | (58): n ≥ 1, bound −D uniform in the supersolution near each t; 16.1(b)(ii) |
| 20.1 | III §16.6 | yes | yes | second Check there: a weight bounded above with local determinant bounds is constant, and a constant has det ≥ c > 0 nowhere (Check only) |
| 21.2 | ECGT §§1.1(a), 1.2(b), 1.4(e), 2.1, 2.4(d), 4.7(g) | yes | yes | §2.4(d): char 0 and a model give a smooth model; §4.7(g) needs transcendence degree n |
| 21.4 | ECGT §§4.6(e), 6.2(b), 6.4(f), 6.4(g) | yes | yes | (e), 6.2(b), (f) T2; (g) T1 resting on (f) |
| 21.4 | ECGT §3.2(c) | yes | partly | (iii) is T1 as listed; (ii), T2, is used by III (25), (28) and is not listed (C01) |
| 17.2, 17.3 | ECGT §4.2(a) | yes | yes | Lev(log abs(·)²; y; V) = FS(y; V); FS(y; cV) = abs(c)²·FS(y; V) by the formula |
| 17.4 | ECGT §§1.2(b), 3.2(c)(iii), 4.2(a) | yes | yes | no entire curve as vanishing 2 × 2 minors of two values; normal families in eventual form, T1 |
| 18.1, 18.2 | ECGT §§4.1, 4.2(a); II §8.4(c) | yes | yes | FS ≤ abs(V)²/abs(y)²; derivative bound over discs in pts with X(0) = x |
| 18.3 | ECGT §§1.2(c), 4.3(b)(i), (iii)–(vi); II §8.4(c) | yes | yes | chains with the scalars c ≠ 0 at each step; scalar invariance, symmetry, triangle inequality of d_S |
| 19.1 | ECGT §§4.1, 4.2(a), 4.3(b)(iii), 4.3(b)(iv), 6.5 | yes | yes | P_l(p) and Gram(MB) = abs(det M)²·Gram(B) |
| 21.1 | ECGT §§1.4(e), 5.2, 5.3(b), 5.4(c), 5.6(e), 6.5(h), 6.5(i) | yes | yes | §5.6(e): char 0, n ≥ 1, (ii) for all E, j, i ≥ 0 with H(E, j) = 0; §6.5(h): model not assumed smooth, data for x, h(x) ≠ 0; §6.5(i): deg_t S_i < deg_t P |
| 21.1 | III §16.6 | yes | yes | (29): n ≥ 1, b ∈ ℕ, a ≥ 0, X_0 = Δ^e, E ∈ ℕ, "τ and E come after C and before m" |
| 21.3 | ECGT §§1.1(a), 1.2(c), 1.4(e), 2.1, 2.4(d), 4.7(g) | yes | yes | hyperbolic modulo Δ: d_S = 0 forces a multiple or both points in Δ |

## Verified sound

**Sources (the fifteen sampled statements, all read at their locators).** The step numbers were counted again in the structure of AH/AnalyticStepProofs/BirationalData.lean (first field at line 13 of the extraction, so step k is at line 12 + k) and each field followed to its statement.

- 17.2: AH/HolomorphicCurveEstimates/SpaceEqBall.lean lines 48–52: 0 ∉ S, 0 < M, 64·M² ≤ FS at 0; a disc of radius M in S with FS = 1 at 0 and FS ≤ 16. The README's form (FS > 4R², bound 16/9) implies it, as it says.
- 17.3: AH/PlurisubharmonicWeights/DifferentiableOnEqBall.lean lines 77–82: 0 < r < R, 0 ≤ B, lower bound e^(−(B+1)r²), upper bound N, Im h(0) = 0.
- 17.4: AH/HyperbolicCones/Brody.lean lines 48–52 (closed homogeneous sets, the statement); step 59 is line 71, whose type (AH/PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean line 99) ends in it; proof at BrodyCondition.lean line 91.
- 18.1, 18.2: Brody.lean lines 54–58 (0 < e, b homogeneous of degree e, a arbitrary, conclusion "a bound D for all x near y"); the derivative bound at AH/HyperbolicCones/Cone.lean line 71 quantifies over discs with X(0) = x, so it is empty off pts, as the README says; step 60 at line 72; proof at AnalyticStepProofs/SpaceMvPolynomial.lean line 256, with the division of 17.1(d) at lines 149–153.
- 18.3: AH/HyperbolicCones/Chain.lean lines 15–30 (chains, hyperbolicity modulo Δ, a homogeneous of degree e′, a(y) ∉ Δ); step 63 at line 75; proof at HyperbolicCones/SpaceMvPolynomial.lean line 321.
- 18.4, 18.5: AH/ModelsAndBlowups/Dominates.lean lines 62–63 and 68–75 (0 < e, both homogeneities, h(x)·G(a(x)) ≠ 0, and that S(V) is closed homogeneous); step 69 at line 81; proof at LogGeneralType/MvPolynomialIsHomogeneousCondition.lean line 310.
- 19.1, 19.2: Brody.lean lines 60–61, 63–75 and 80–85 (0 < m, j ≤ (1 + δ)m, one degree, the two hypotheses, conclusion where (AB)(u(p)) ≠ 0); step 61 at line 73; proof at LogGeneralType/HboundCompare.lean line 281.
- 19.3: Dominates.lean lines 166–170; step 81 at line 93; proof at ModelsAndBlowups/HbmaxHcons.lean line 315.
- 20.1: Brody.lean lines 87–92 (0 < n, 0 ≤ δ, both hypotheses, both conclusions); the branch condition at HyperbolicCones/EqnRoot.lean lines 41–42; step 62 at line 74; proof at AnalyticStepProofs/FrameSpace.lean line 53.
- 21.1: Dominates.lean lines 179–182 (0 < n); step 83 at line 95 with its inputs at HyperbolicFiniteCondition.lean lines 30–31; proof at LogGeneralType/AddSubOfLe.lean line 72.
- 21.2, 21.3: Dominates.lean lines 22–24 and 26–29 (0 < n; G homogeneous, G ∉ I); steps 84 and 85 at lines 96–97 and HyperbolicFiniteCondition.lean lines 33–37; final theorems at AnalyticStepProofs/IntegralFilter.lean lines 185 and 187; route at CharZeroRingHom.lean lines 54 and 68.
- No locator was flagged by the author as unverified. The 85 cached files of P/ArithmeticHyperbolicity at commit 91ea0fd contain no `sorry`, `admit` or `axiom`.

**Library declarations opened at the pins (24, all present with the namespaces written).** `Complex.borelCaratheodory` (`Mathlib/Analysis/Complex/BorelCaratheodory.lean`, needs 0 < M), `InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq`, `AnalyticOnNhd.circleAverage_log_norm` (`Mathlib/Analysis/Complex/JensenFormula.lean`: analytic near the closed disc, f(c) ≠ 0; its right side is a sum of divisor(u)·log(R/abs(c − u)) plus log abs(f(c)), each term ≥ 0 for R = 1, which is the sub-mean value 19.2 uses), `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`, `Complex.differentiableOn_update_limUnder_of_bddAbove`, `DifferentiableOn.hasFPowerSeriesOnBall`, `HasFPowerSeriesOnBall.tendstoUniformlyOn`, `TendstoLocallyUniformlyOn.deriv`, `Complex.differentiableOn_tsum_of_summable_norm`, `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff`, `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`, `MvPolynomial.IsHomogeneous`, `MvPolynomial.homogeneousComponent`, `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv`, `MvPolynomial.funext`, `Matrix.det_mul`, `IsCompact.exists_isMaxOn`, `Real.circleAverage`; Tau Ceti `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (`TauCeti/Analysis/PDE/PoissonIntegral/Ball.lean`), `TauCeti.le_of_laplacian_nonneg_le_frontier` (`TauCeti/Analysis/InnerProductSpace/Laplacian/WeakMaximumPrinciple.lean`: K compact, f continuous on K, C² with Δf ≥ 0 on the interior, f ≤ m on the frontier), `TauCeti.leviForm`, `TauCeti.leviForm_comp_apply` (`TauCeti/Analysis/Complex/LeviForm/Basic.lean`), `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose` (`TauCeti/LinearAlgebra/Matrix/Determinant/Rectangular.lean`), `TauCeti.fubiniStudyHermitian` (`TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean`).

**Adversarial table.** The first round's table carries computed values for every statement; the rows below are this round's, on the repaired passages, the sampled statements and the headlines, with instances other than the README's and the first round's where one was available.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 17.1(a), second bullet (repaired) | empty family; two punctured lines ℂv, ℂw in ℂ²; N = 0 | ⋂∅ = ℂ^N ∋ 0, now excluded; ℂv ∩ ℂw = ∅, which qualifies; in ℂ^0 only ∅ qualifies | holds | none |
| 17.1(a), equivalent form | S closed in ℂ^N ∖ {0} against S ∪ {0} closed, 0 ∉ S | S = F ∖ {0} gives S ∪ {0} = F ∪ {0}, closed; conversely S = (S ∪ {0}) ∩ (ℂ^N ∖ {0}) | equivalent | none |
| 17.1(d) | X = z²·(1, z); X without zero | p = z², X̃ = (1, z), X̃(0) = (1, 0) ≠ 0; empty product p = 1, X̃ = X | holds | none |
| 17.2 | automorphism with z_0 = 1/3 at w = 0; X = (1, Mz), M > 2R | φ′(0) = 8/9 = 1 − 1/9; FS(X; X′) = M²/(1 + M²abs(z)²)², ρ = 2R/M, u = 2R(1 − abs(z)²)/(1 + 4R²abs(z)²), λ = u(0) = 2R, Y = (1, ζ); (1 − 1/4)^(−2) = 16/9 on abs(ζ) < λ/2, and λ/2 ≥ R | holds | none |
| 17.3 | Y = (1, z), Λ = 1, r = 1, r′² = 2; Λ = 0 | Δ(v − H) = Δv ≥ 0 and Δ(H − v − Λ(r′² − abs(z)²)) = 4Λ − Δv ≥ 0, both 0 on the circle; ratio (1 + abs(z)²)/3 ∈ [1/3, 1] ⊆ [e^(−2), 1]; for Λ = 0 any r′ and ratio ≡ 1 | holds | none |
| (59), route, first sentence | S = ∅ (N = 0, or any N) | no disc in S; D = −1 is a bound; −1 ≥ 0 fails | false sentence | R01 |
| (59), statement | S = ∅; N = 1; ℂ² ∖ {0} | D = 0 works; FS ≡ 0; FS((1, 0); (0, R)) = R², no bound, and (1, z) is an entire curve | holds | none |
| (59), step 3 | m = 1, Λ = 16/9 | abs(G_(2,k))² ≥ e^(−25), abs(G_(1,k))² ≥ e^(−100/9); 2·Re ψ ∈ [−25, 100/9], so abs(Re ψ) ≤ 25/2 = (Λ + 1)·3²/2 = A_1 | holds | none |
| (59), step 5 | θ_(m+1) − θ_m | E_m + (ψ_m − E_m) = ψ_m; sum of 2^(−j) converges on abs(z) ≤ m + 1/2 ⊆ abs(z) ≤ j + 1/2 for j ≥ m | holds | none |
| 18.1 | y_1y_2 = 0 in ℂ²; ℂ² | discs stay in one punctured axis, FS = 0, D = 0; x + Rz·v gives R²abs(v)²/abs(x)², no bound | Checks true | none |
| 18.2, step 2 | Veronese maps at x = (1, i), V = (0, 1) | ⟪x, V⟫ = −i, FS(x; V) = (2 − 1)/4 = 1/4; a(x) = (1, i, −1), U = (0, 1, 2i), ⟪a(x), U⟫ = −3i, FS = (15 − 9)/9 = 2/3; κ = 3/2; 1/4 ≤ 1 | inequality holds | none |
| 18.2, step 3 | radius 1/r in 17.1(d) | 1/r > 1 as 17.1(d) asks; FS(a(x); r·Da(x)V) = r²·FS(a(x); Da(x)V) ≤ D_S, then r → 1 | holds | none |
| 18.3, step 1 | ρ = 1, ‖t‖_∞ = 1/4; e′ = 0 | s = 1/2, ‖t/s‖_∞ = 1/2 < ρ, length log 3, and s → 0 with t; scalar c^0 = 1 | holds | none |
| 18.3, step 3 | ε = 1/5, k = 3 | r_k = 2·(1/4)^(1/2)/3 = 1/3; ε/((1 − ε)r_k²) = (1/4)·9 = 9/4 = k²/4 < 9; abs(y + Y)² = abs(y)²/ν ≥ abs(y)² | holds | none |
| 18.3, step 6 | e′ = 0 | h(cy) = h(y)/c on pts, so nonvanishing of h is still scale-invariant; h(q)·q = c^e·h(y)·y | holds | none |
| 18.4 | (1, t, t²); inhomogeneous variant; cusp at (1, 1, 1) | (1, 1, 1) in, (2, 2, 2) out (2 ≠ 4); ∇ = (1, −3, 2) ≠ 0 at (1, 1, 1), (0, 0, 0) at (1, 0, 0) | Checks true | none |
| 18.5 | ℙ¹ and the model (1, t, t²); degrees | a = (Y_0², Y_0Y_1), b = (X_0², X_0X_1, X_1²), h = Y_0³; b(a(Y)) − h·Y = (0, 0, Y_0²(Y_1² − Y_0Y_2)); deg h = (e − 1) + ed = 1 + 2 = 3 = ee′ − 1; b_0(a(Y)) = Y_0^e·T(A^hom) = h·Y_0 identically | holds | none |
| 19.1 | ℂ², c = i, Λ = ((1, 1), (0, 2)) | ΛQ = ((1, ξ + 1), (0, 2)), det 2; P_l(iy; ΛQ) = i·2 = c·det Λ·1 | scaling law holds | none |
| 19.2, steps 4–6 | n = 2, m = 1, δ = 1/2, j = 1 | r = 1/2, E = 4; (j + r)(lG + lX) − E·lX = (3/2)lG − (5/2)lX = m·Φ_(δ,0) | exact | none |
| 19.2, Check | ℂ², disc (1, Rz), frame ((1, Rz), (0, R)), general δ | Gram = R²; mean minus centre = −(2 − δ)·log(1 + R²): unbounded below for δ < 2, ≥ 0 for δ ≥ 2 | true; goes beyond the two levels of II §8.4, Checks, correctly | none |
| 19.3, step 3 | M = 2, E = 2; K = k(t) | (a + b + c)² ≤ 3(a² + b² + c²) = (M + 1)^(E−1)·Σ; sections at (3m, j) are the polynomials of degree ≤ j − 3m | holds | none |
| (62), (W2) | n = 2, δ = 1/2; ℂ² with δ = 2 | (1 + δ) + (n + 1 − δ) = 3/2 + 5/2 = 4 = n + 2; constants are supersolutions iff δ < 2 + e^γ, all of them at δ = 2, so φ_min,2 = −∞ and (W2) reads w ≤ A | holds; (H1) needed | none |
| 21.1, step 6 | a = 2, τ = 1/4, E_1 = 0, m = 8, n = 2, C′ = 1 | j_0 = 15, j_1 = 18, i = 3 ∈ [1, 4), 2mτ = 4; j_1 + 1 = 19 < m(a + 2τ) = 20; ν ≤ 3·19 = 57 ≤ 2·4·(1/4)·64 = 128 < C_1τm² = 9·16 = 144 | contradiction reached | none |
| 21.1, hypotheses of the suppliers | (29), §5.6(e), §6.5(i) | b = n + 2 ∈ ℕ, a ≥ 1 ≥ 0, X_0 = Δ (e = 1); E_1 ∈ ℕ so i ≥ 1; t-degree below deg P | covered | none |
| Theorem A | ℙ¹; cubic; n = 0 with V = (1, (X_1)) | entire curve (1, z); f(0) = (0, −2, 0), f′(0) = (1, 0, 0), FS = 4/16 = 1/4; S(V) one punctured line, k(V) = k | consistent | none |
| Theorem B | h′ = h·G(a); G constant | (G(a))^ι(y) = G^ι(a^ι(y)); zero set empty, hypothesis becomes hyperbolic modulo ∅ | consistent | none |
| 21.4 | T2 clauses of ECGT against the list | 1.5(h) unused; 3.2(c)(ii) used by III (25), (28), not listed; 4.4(c), 4.6(e), 4.6(f), 4.7(g), 5.3(a), 5.6(e)(ii), 6.2(a)(iii), 6.2(b), 6.4(f) listed | one omission | C01 |

Context, generality, vacuity and build order are as the first round recorded them; the repairs changed none of them. No statement gained or lost a hypothesis.

**Duplication audit.** Searched main and the open heads again for Brody's lemma or theorem, "hyperbolic modulo", Kobayashi with pseudo-distance, metric or hyperbolicity, "closed homogeneous", Zalcman, and "entire curve" (its hits are the English phrase "the entire curve" in unrelated roadmaps): no roadmap states a Brody lemma, closed homogeneous sets, the transport of derivative bounds, S_x or the two theorems. The Boundaries hold where they point: BlochLandauAndSchottky lists Zalcman's lemma, the spherical derivative and Kobayashi hyperbolicity under "Not treated"; BallQuotientsAndComplexHyperbolicLattices §10.1 is "Distance-decreasing maps and hyperbolic embedding"; GeometricFreyMazur uses the Kobayashi metric inside "one proof route". The pinned Mathlib and Tau Ceti have nothing on Brody's lemma or entire curves. No open pull request changes this roadmap or drops an id it cites. EffectiveBombieriLangAndLangVojta, named as a planned consumer, is neither on main, nor open, nor on the board; the README says "planned" and gives it no ownership.

Overlap check: read ComplexHessianEquations, OptimalControlAndHamiltonJacobi, SingularHermitianMetricsAndL2Methods, BlochLandauAndSchottky, NewtonianPotentialAndKelvinTransform; nothing shared (SingularHermitianMetricsAndL2Methods owns plurisubharmonic functions and L² estimates, used by EntireCurvesAndGeneralTypePartIII and not here, and has no statement on Brody's lemma or entire curves; ComplexHessianEquations owns the Green representation on a disc with Jensen's formula, which reaches this roadmap only through EntireCurvesAndGeneralType §3.1(b); the viscosity solutions of OptimalControlAndHamiltonJacobi are first-order and unrelated to the determinant bounds of EntireCurvesAndGeneralTypePartIII).

**Supplier order.** Output of the dependency check:

    candidate: EntireCurvesAndGeneralTypePartIV is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartII (the intake inserts it when its design is accepted)
    depcheck: 44 roadmaps, 151 edges, 0 problem(s)

No UPWARD or CYCLE line. No gap is declared or found; the plan's `gaps` is empty and the package adds nothing to a supplier. Every needs line and Dependencies paragraph writes another roadmap with its full name and `§` or `§§`.

**Completeness.** Five layers with their dependencies; 17 targets, each with exact hypotheses and a locator; 37 tests in the plan. Every Check was evaluated again and is true, and each tests something. The organisation is the roadmap's own (no layer named after a file or folder of the development; the order 17 → 21 is forced by the needs lines). No process words, pull-request numbers or machine paths in the README or the plan.

**Headline theorems.** Theorem A (21.2), Theorem B (21.3), Brody's lemma on a cone ((59)), general type from local derivative bounds (21.1). A design has no `Suggested.lean`: nothing was elaborated (this lane does not elaborate), and the padding probe does not apply.

Downstream use: Theorem A, 6 clauses: field k with ι → Mathlib `Algebra k ℂ`; projective variety V → EntireCurvesAndGeneralType §1.1(a); dimension n → §1.1(a); S(V) → §1.1(a); no entire curve → §1.2(b); general type in dimension n → §1.4(e).
Downstream use: Theorem B, 8 clauses: those of Theorem A with the fifth replaced by: G homogeneous → Mathlib `MvPolynomial.IsHomogeneous`; G ∉ I → §1.1(a); hyperbolic modulo the zero set of G^ι → §1.2(c).
Both were taken from the Summary and the plan's consumer. Not written in Lean: the carriers are sections of designs, not declarations.

Source independence: 16 locators and 5 further passages (Conventions; the Remark of 17.1; the routes of 17.2, 19.2 and 21.1) compared with 1 source, none shared (the cited files are Lean code without prose; none of its identifiers occurs in the README or the plan; the route of 17.2 differs from the development's, which halves the disc first); largest share AAC26, 18 of 18 locators; contents compared with AAC26 (its folders and the order of its steps): independent — Layer 18 holds steps 60, 63, 69 before Layer 19's 61, 81 and Layer 20's 62, and no layer corresponds to a folder.

Research link: Theorems A and B are the final theorems of the Alpöge–Anonymous–Claude Lean development (2026; AH/AnalyticStepProofs/IntegralFilter.lean, read). (59) is named in the README as the cone form of Brody's lemma, with no text cited. Planned consumer: the EffectiveBombieriLangAndLangVojta family (README, Downstream consumers). Rests on the README and AAC26.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: all four headlines are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (complex and algebraic geometry). No author match known. Fit: the lowest rung rests on pinned Mathlib and Tau Ceti complex analysis.

## Not verifiable

- The three suppliers are designs on the board, not roadmaps on main. EntireCurvesAndGeneralTypePartII is accepted and in the merge order; EntireCurvesAndGeneralType and EntireCurvesAndGeneralTypePartIII are not in it yet and are still under review. The citations were resolved at the heads named above; later texts were not available to me.
- The proofs of the earlier parts' statements (in particular those marked T2 there) were not reviewed here, only that each cited section exists and states what is used.
- Elaboration: not available in this lane, and a design has no Lean file.
- The development outside P/ArithmeticHyperbolicity was not read, and nothing was compiled.
- Whether the implication of Theorem A is open in the refereed literature: no text was read for it (see the question above).

Automatic checks set aside as false positives: the three cross-roadmap citations reported as found nowhere (EntireCurvesAndGeneralType, EntireCurvesAndGeneralTypePartII, EntireCurvesAndGeneralTypePartIII) are the family's earlier parts, which are board designs and not yet roadmap folders; each citation was resolved by hand in the table above.

## Source issues

- none

## For the human reviewers

- **Scope.** Theorems A and B have one source, the unrefereed Lean development AAC26; the README cites no refereed statement of either, and the reviewer believes, without having read a text, that Theorem A is conjectural in the literature.
- **Licence.** The manifest records AAC26 as `author-page` (raw files of the GitHub repository AndrewVSutherland/alpoge-anon-claude) and its note says Apache-2.0; the repository's licence and NOTICE files were not opened.
- **Not tested.** "No `sorry`, `admit` or `axiom`" was checked only in the 85 files of P/ArithmeticHyperbolicity at commit 91ea0fd; the imported folders were not read and nothing was compiled.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1dd6b1ed39c77e20180accc7601ecb8743a4e1b5", "job": "REV-DESIGN-EntireCurvesAndGeneralTypePartIV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
