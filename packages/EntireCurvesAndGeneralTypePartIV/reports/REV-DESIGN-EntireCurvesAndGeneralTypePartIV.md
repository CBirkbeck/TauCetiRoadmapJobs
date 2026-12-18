<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38760#issuecomment-7847623841 -->
Review (claude) of 6985cdf

Verdict: needs_changes

**Source independence:** 17 locators and 6 further passages (Conventions; the Remark of 17.1; the routes of 17.2, 18.3, 19.2 and 21.1) compared with 1 source, none shared (the cited files are Lean code without prose, and none of their identifiers is used as a name here or in the plan); largest share AAC26, 17 of 17 locators; contents compared with AAC26 (its folders and the order of its steps): independent — Layer 18 holds steps 60, 63, 69 before Layer 19's 61, 81 and Layer 20's 62, and no layer corresponds to a folder.

**Research link:** Theorems A and B are the final theorems of the Alpöge–Anonymous–Claude Lean development (2026; AH/AnalyticStepProofs/IntegralFilter.lean, read). (59) is named in the README as the cone form of Brody's lemma, with no text cited. Planned consumer: the EffectiveBombieriLangAndLangVojta family (README, Downstream consumers). Rests on the README and AAC26.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: all four headlines are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (complex and algebraic geometry). No author match known. Fit: the lowest rung rests on pinned Mathlib and Tau Ceti complex analysis.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The intersection of the empty family of closed homogeneous sets is ℂ^N, which contains 0, so "arbitrary intersections … are closed homogeneous sets" is false as stated

   The sentence stands among the facts to be proved about the definition (second bullet of 17.1(a), line 41), and the plan records it as an API item of the definition. An implementer who states it for an indexed family `⋂ i, S i` over an arbitrary index type cannot prove it: for the empty index type the intersection is the whole space, and the first condition of the definition, 0 ∉ S, fails. For a nonempty family (S_i) the three conditions do hold: 0 ∉ ⋂ S_i because 0 ∉ S_(i_0); (⋂ S_i) ∪ {0} = ⋂ (S_i ∪ {0}) is closed; and scalar stability passes to intersections. Finite unions are right as written, the empty union included (∅ misses 0, {0} is closed, and stability is vacuous).

   The smallest change: "Intersections of nonempty families and finite unions of closed homogeneous sets are closed homogeneous sets". On the instance that refutes the original, the empty family, the repaired sentence no longer applies; the plan's API line for this bullet takes the same word.

**Summary.** The design needs one change, a single clause: the second bullet of 17.1(a) asserts that arbitrary intersections of closed homogeneous sets are closed homogeneous, which fails for the empty family. Everything else I recomputed holds: all seventeen statements and their routes, every source locator and step number, every cited section of the three earlier parts, and every library declaration at the pins. There are two small corrections and three format notes, none blocking.

## C01 — The assembly remark 21.4 does not list EntireCurvesAndGeneralType §6.4(f), an outline on which both theorems rest

The Conventions say that 21.4 lists the outlines of the earlier parts on which the two theorems rest, and 21.4 does track outlines one step behind a cited statement (it records that §5.3(b) rests on §5.3(a), an outline). The same happens once more and is not recorded: 21.1 step 5 uses EntireCurvesAndGeneralType §6.5(i); the needs line of §6.5(i) there lists §6.4(g); the needs line of §6.4(g) lists §6.4(f); and the route of §6.4(f) (step 78, approximation of a point by points off a hypersurface) is marked T2. A reader who takes 21.4 as the complete list of what is still an outline misses it.

The change: in the second bullet of 21.4 (line 402) write "§6.5(h) and §6.5(i) (the latter resting, through §6.4(g), on §6.4(f), T2)".

## C02 — The gradient in the cuspidal Check of 18.4 has its last two components exchanged

For f = y_0·y_2² − y_1³ in the coordinates (y_0, y_1, y_2), ∂f/∂y_0 = y_2², ∂f/∂y_1 = −3y_1², ∂f/∂y_2 = 2y_0y_2, so the gradient is (y_2², −3y_1², 2y_0y_2); the Check (line 194) writes (y_2², 2y_0y_2, −3y_1²). The conclusion is unaffected, since all three components vanish at (1, 0, 0), but the vector written is not the gradient. Write the components in coordinate order.

## N01 — Three letters carry two meanings inside one section

In 19.2, t is the exponent (1 + δ)m − j and also the last coordinate of p = (ξ, t) (statement (ii), route steps 2, 4, 5); in the route of 18.5, b_0 is an index with X_(b_0) ∉ I while b_0, …, b_M are the polynomials of the statement; in 19.3, t is the element of the presentation and step 1 writes F_t. Another letter for the exponent in 19.2 and for the index in 18.5 would remove the clashes.

## N02 — Three Checks cite supplier sections that their needs lines do not list

The Check of 18.4 uses EntireCurvesAndGeneralType §4.3(b)(iv) and (vii), the Checks of 20.1 use EntireCurvesAndGeneralTypePartII §8.2 and EntireCurvesAndGeneralTypePartIII §16.6 (Checks), and the Checks of 21.1 use the Remark of EntireCurvesAndGeneralType §5.4. Either list them on the needs lines marked "(Checks only)" or leave them; no order problem arises, as all are earlier parts.

## N03 — The Conventions describe a Lean file the design does not contain

The item "Formal statements" (line 30) says what `Suggested.lean` states and that it "restates the carriers of the earlier parts … unchanged". At the package stage each restated carrier has to be a definition with a real body that a headline needs, and the heavy ones (cones with curvature fields, framed maps, the regular pluricanonical forms behind general type) may make some headlines not statable; the sentence is then to be brought in line with what the file contains.

## Questions for the author

- Theorem A is stated for every projective variety over a field embedded in ℂ. To my knowledge the implication "no entire curve ⇒ general type" is, in the refereed literature, a conjecture in dimension at least two (Lang; Green–Griffiths), proved there in special cases. I did not verify this against a text, and the README cites no literature for either theorem. Would the Summary say in one sentence how Theorems A and B stand relative to the published literature, with a locator, so that a reader knows the only source of the general statement is the Lean development?
- EntireCurvesAndGeneralType and EntireCurvesAndGeneralTypePartIII are designs whose first reviews asked for changes. I resolved every citation at the heads their pull requests have now. If their repairs change a label or a hypothesis cited here (in particular §1.2(c), §4.3(b), §6.5, (58), (29)), the citations need to follow.

## Supplier citations

Every section of this design is new, so every cross-roadmap item of every needs line was opened: EntireCurvesAndGeneralType (below "ECGT") at the head of its board pull request (69b1681), EntireCurvesAndGeneralTypePartII ("II") in its accepted design in this checkout, EntireCurvesAndGeneralTypePartIII ("III") at the head of its board pull request (1ccf065).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.1(a) | ECGT §1.1(a) | yes | yes | second bullet: S(V) stable under scalars, S(V) ∪ {0} closed; 0 ∉ S(V) by definition |
| 17.1(a) | ECGT §4.2(a) | yes | yes | FS(cy; cV + ay) = FS(y; V) kept under label (a) as a pinned clause |
| 17.2 | ECGT §4.2(a) | yes | yes | FS(y; cV) = abs(c)²·FS(y; V) is the Conventions formula |
| 17.3 | ECGT §4.2(a) | yes | yes | Lev(log abs(·)²; y; V) = FS(y; V) |
| 17.4 | ECGT §1.2(b) | yes | yes | no entire curve: cross products of two values vanish |
| 17.4 | ECGT §3.2(c)(iii) | yes | yes | eventual form, scalar functions on an open set of ℂ^n; used coordinatewise with n = 1 |
| 17.4 | ECGT §4.2(a) | yes | yes | invariance of FS |
| 18.1 | ECGT §4.1 | yes | yes | cones, pts |
| 18.1 | II §8.4(c) | yes | yes | derivative bound D at x; x has it exactly when cx has |
| 18.2 | ECGT §4.1 | yes | yes | |
| 18.2 | ECGT §4.2(a) | yes | yes | FS ≤ abs(V)²/abs(y)² and invariance |
| 18.2 | II §8.4(c) | yes | yes | |
| 18.3 | ECGT §1.2(c) | yes | yes | chains, d_S, scalar invariance, symmetry, triangle inequality, hyperbolic modulo Δ |
| 18.3 | ECGT §4.3(b)(i), (iii), (iv), (v), (vi) | yes | yes | compact unit slice; frame through each point; analytic chart; local surjectivity up to scalars. (iii) is not used by the route |
| 18.3 | II §8.4(c) | yes | yes | |
| 18.4 | ECGT §1.1(a) | yes | yes | projective variety: prime ideal closed under homogeneous components, some X_b outside |
| 18.4 | ECGT §2.1 | yes | yes | model: nonzero entries, x_0 = 1, generating K |
| 18.4 | ECGT §4.7(g) | yes | yes | pts of a cone of a smooth model is exactly the set S_x |
| 18.5 | ECGT §1.1(a) | yes | yes | third bullet: k(V) generated by the X_i/X_b |
| 18.5 | ECGT §2.1 | yes | yes | |
| 19.1 | ECGT §4.1 | yes | yes | frames |
| 19.1 | ECGT §4.2(a) | yes | yes | Gram(MB) = abs(det M)²·Gram(B) |
| 19.1 | ECGT §4.3(b)(iii), (iv) | yes | yes | T_(cy) = T_y; every frame spans T_y |
| 19.1 | ECGT §6.5 | yes | yes | P_l(p), the two comparison inequalities with constant B |
| 19.2 | ECGT §3.1(b)(i) | yes | yes | m(u) − u(0) = ∫ G·Lev for C² functions near the closed disc |
| 19.2 | ECGT §4.2(a) | yes | yes | |
| 19.2 | ECGT §4.3(b)(iii), (iv) | yes | yes | through 19.1 |
| 19.2 | ECGT §4.5 | yes | yes | Φ_(δ,φ) |
| 19.2 | ECGT §6.1 | yes | yes | Z.pts |
| 19.2 | ECGT §6.5 | yes | yes | u(p)_0 = 1 |
| 19.2 | II §8.4(d) | yes | yes | envelope condition: X, B holomorphic near the closed disc, frames on the closed disc |
| 19.3 | ECGT §5.1 | yes | yes | domination, invariance under a common factor |
| 19.3 | ECGT §5.2 | yes | yes | sections at (E, j) for x and ξ |
| 19.3 | ECGT §6.1 | yes | yes | |
| 19.3 | ECGT §6.3 | yes | yes | relations of t are the multiples of P; every element is S(ξ, t)/h(ξ) |
| 19.3 | ECGT §6.4(e) | yes | yes | domination of F by G_1..G_r gives abs(F)² ≤ B·Σ abs(G_j)² on Z.pts |
| 19.3 | ECGT §6.5 | yes | yes | adapted: e = 1, U_(0,i) = S_i^ι, S_i(ξ, t) = Δ(ξ)·x_i |
| 20.1 | ECGT §4.4 | yes | yes | (c): every cone has a curvature field |
| 20.1 | ECGT §6.1 | yes | yes | branches |
| 20.1 | ECGT §6.2(a)(iii) | yes | yes | a branch through every point of Z.pts |
| 20.1 | ECGT §6.5 | yes | yes | derivative condition along branches |
| 20.1 | II §8.2(b) | yes | yes | φ_min,δ with values in [−∞, +∞] |
| 20.1 | II §8.3 | yes | yes | (43)(i) for n ≥ 1; (43)(ii) |
| 20.1 | II §8.4(c), (d) | yes | yes | |
| 20.1 | II §11.2 | yes | yes | (53) with δ ≥ 0 |
| 20.1 | III §12.1 | yes | yes | class P; det ≥ c |
| 20.1 | III §12.6 | yes | yes | (58): n ≥ 1, lower bound −D uniform in the supersolution near each point |
| 20.1 | III §16.1(b) | yes | yes | (ii) is exactly the conclusion (ii), (iii) of (58) along each branch |
| 21.1 | ECGT §1.4(e) | yes | yes | second bullet: algebraic extensions are of general type in dimension 0 |
| 21.1 | ECGT §5.2 | yes | yes | |
| 21.1 | ECGT §5.3(b) | yes | yes | char 0: every model has data |
| 21.1 | ECGT §5.4(c) | yes | yes | m > j ≥ 0, s ≠ 0 at ((n + 2)m, j) |
| 21.1 | ECGT §5.6(e) | yes | yes | n ≥ 1; (i) for every E; (ii) with H(E, j) = 0 |
| 21.1 | ECGT §6.5(h) | yes | yes | model not assumed smooth; cone with the points of §4.7(g); h^ι(u(p)) ≠ 0 |
| 21.1 | ECGT §6.5(i) | yes | yes | deg_t S_i below deg_t P; sections for x and ξ |
| 21.1 | III §16.6 | yes | yes | (29): n ≥ 1, a ≥ 0, X_0 = Δ^e; τ and E after C, before m |
| 21.2 | ECGT §1.1(a), §1.2(b), §1.4(e), §2.1 | yes | yes | |
| 21.2 | ECGT §2.4(d) | yes | yes | char 0 and a model give a smooth model |
| 21.2 | ECGT §4.7(g) | yes | yes | needs transcendence degree n, supplied by dim V = n |
| 21.3 | ECGT §1.1(a), §1.2(c), §1.4(e), §2.1, §2.4(d), §4.7(g) | yes | yes | |

## Verified sound

**Sources (17 statement locators, all read).** Step numbers were counted in the structure of AH/AnalyticStepProofs/BirationalData.lean (step k is the k-th field) and each field's type was followed to its statement:

- 17.1(a): AH/HyperbolicCones/Brody.lean, extraction lines 48–49 (0 ∉ S, the union with 0 closed, scalar stability). (59): lines 51–52; step 59 is the field at line 71 of BirationalData.lean, whose type is defined in AH/PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean line 99 and ends in that statement. Proof file BrodyCondition.lean line 91 and the gluing SpaceNeDeriv.lean line 47 exist.
- 17.1(d): AH/AnalyticStepProofs/SpaceMvPolynomial.lean lines 149–153 (a private statement inside the proof of step 60, on the disc of radius 1/2, as the README says).
- 17.2: AH/HolomorphicCurveEstimates/SpaceEqBall.lean lines 48–52: hypothesis 64·M² ≤ FS, conclusions FS = 1 at 0 and FS ≤ 16 on the disc of radius M. The README's form (hypothesis FS > 4R², bound 16/9) implies it.
- 17.3: AH/PlurisubharmonicWeights/DifferentiableOnEqBall.lean lines 77–82: lower bound e^(−(B+1)r²), upper bound N, Im h(0) = 0, as described.
- 18.1 and 18.2: Brody.lean lines 54–58 (e > 0, b homogeneous of degree e, a not assumed homogeneous; conclusion "a derivative bound eventually near y"); step 60 at BirationalData.lean line 72. 18.3: Chain.lean lines 24–30 (a homogeneous of degree e′, a(y) ∉ Δ); step 63 at line 75; proof at HyperbolicCones/SpaceMvPolynomial.lean line 321.
- 18.4: ModelsAndBlowups/Dominates.lean lines 62–63. 18.5: lines 68–75 (step 69, line 81 of BirationalData.lean), including that the statement also records that S(V) is closed homogeneous; proof at LogGeneralType/MvPolynomialIsHomogeneousCondition.lean line 310.
- 19.1: Brody.lean lines 60–61 and the structure at 63–75 (the two comparison inequalities). 19.2: lines 80–85 (0 < m, j ≤ (1 + δ)m, homogeneous of one degree, the two hypotheses, conclusion where (AB)(u(p)) ≠ 0); step 61; proof at HboundCompare.lean line 281. 19.3: Dominates.lean lines 166–170; step 81; proof at HbmaxHcons.lean line 315.
- (62): Brody.lean lines 87–92 (0 < n, 0 ≤ δ, both hypotheses, both conclusions); the branch condition at EqnRoot.lean lines 41–42; proof at FrameSpace.lean line 53.
- 21.1: Dominates.lean lines 179–182 (0 < n); step 83 with its inputs at HyperbolicFiniteCondition.lean lines 30–31; proof at AddSubOfLe.lean line 72. Theorems A and B: Dominates.lean lines 22–24 and 26–29 (0 < n); steps 84 and 85 at HyperbolicFiniteCondition.lean lines 33–37; final theorems at IntegralFilter.lean lines 185 and 187; routes at CharZeroRingHom.lean lines 54 and 68; the model at RelevantCoord.lean line 11.
- The 83 files of P/ArithmeticHyperbolicity read at commit 91ea0fd contain no `sorry`, `admit` or `axiom`.

**Library declarations opened at the pins (20).** Mathlib: `Complex.borelCaratheodory` (`Mathlib/Analysis/Complex/BorelCaratheodory.lean`; needs 0 < M and Re f ≤ M on the ball), `InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq` (`…/Complex/Harmonic/Analytic.lean`), `AnalyticOnNhd.circleAverage_log_norm` (`…/Complex/JensenFormula.lean`; analytic on the closed ball, f(c) ≠ 0; the divisor of an analytic function is nonnegative and log(R/abs(c − u)) ≥ 0 in the closed ball, which gives the sub-mean value used in 19.2), `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le` (`…/Complex/Liouville.lean`, vector-valued), `Complex.differentiableOn_update_limUnder_of_bddAbove` (`…/Complex/RemovableSingularity.lean`, vector-valued), `DifferentiableOn.hasFPowerSeriesOnBall`, `HasFPowerSeriesOnBall.tendstoUniformlyOn`, `TendstoLocallyUniformlyOn.deriv`, `Complex.differentiableOn_tsum_of_summable_norm`, `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff`, `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`, `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv`, `MvPolynomial.funext`, `IsCompact.exists_isMaxOn`. Tau Ceti: `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (`TauCeti/Analysis/PDE/PoissonIntegral/Ball.lean`), `TauCeti.le_of_laplacian_nonneg_le_frontier` (`TauCeti/Analysis/InnerProductSpace/Laplacian/WeakMaximumPrinciple.lean`: continuous on compact K, C² with Δ ≥ 0 on the interior), `TauCeti.leviForm`, `TauCeti.leviForm_comp_apply`, `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose`, `TauCeti.fubiniStudyHermitian` (its formula divides by π·‖z‖⁴, so the value at (e_1; e_2, e_2) is 1/π, as the Conventions say). All exist with the namespaces written.

**Adversarial table.** Values are mine; where the README has a Check on the same point I used another instance or recomputed its numbers.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, FS | e_1, e_2 in ℂ²; Tau Ceti's form | (1·1 − 0)/1 = 1; (1·1 − 0)/(π·1) = 1/π | agree with the text | none |
| 17.1(a), bullet 2 | empty family; a nonempty family; empty union | ℂ^N ∋ 0: fails; 0 ∉ ⋂, (⋂S_i) ∪ {0} = ⋂(S_i ∪ {0}) closed; ∅ qualifies | false for the empty family | R01 |
| 17.1(a), closedness reading | S∪{0} closed versus S closed in ℂ^N∖{0}, with 0 ∉ S | S = (S∪{0}) ∩ (ℂ^N∖{0}); closure of S in ℂ^N ⊆ S∪{0} | equivalent | none |
| 17.1(a), cubic Check | f = σ³·(℘, ℘′, 1) near 0 | σ³℘ = z + O(z⁵), σ³℘′ = −2 + O(z⁴), σ³ = z³ + …; f(0) = (0, −2, 0), f′(0) = (1, 0, 0); FS = (4·1 − 0)/16 = 1/4; ℘′² − 4℘³ + g₂℘ + g₃ = 0 | holds | none |
| 17.1(d) | z²·(1, z) in ℂ²∖{0}; (z − 1/2)·(1, z) | p = z², X̃ = (1, z), nonzero at 0; X(0) = (−1/2, 0), X′(0) = (1, −1/2): (1/4·5/4 − 1/4)/(1/16) = 1 = FS((1, 0); (0, 1)) | holds | none |
| 17.2 | automorphism with z_0 = 1/2 at w = 0; X = (1, Mz) | φ′(0) = 3/4 = 1 − abs(φ(0))²; FS(X(z); X′(z)) = M²/(1 + M²abs(z)²)², u = 2R(1 − abs(z)²)/(1 + 4R²abs(z)²), λ = 2R, Y = (1, ζ); bound (1 − 1/4)^(−2) = 16/9 on abs(ζ) < λ/2 ⊇ disc of radius R | holds | none |
| 17.3 | Y = (1, z), Λ = 1, r = 1, r′² = 2; signs of the two comparison functions | Δ(v − H) = Δv ≥ 0; Δ(H − v − Λ(r′² − abs(z)²)) = 4Λ − Δv ≥ 0; ratio in [1/3, 1] ⊆ [e^(−2), 1] | holds | none |
| (59), step 3 | m = 0, Λ = 16/9 | abs(G_(0,k))² ≥ e^(−25/9), abs(G_(1,k))² ≥ e^(−100/9): 2·Re ψ ∈ [−100/9, 25/9], so abs(Re ψ) ≤ 50/9 = A_0 > 0 | Borel–Carathéodory applies | none |
| (59), step 5 | θ_(m+1) − θ_m | E_m + (ψ_m − E_m) = ψ_m; e^(−θ_(m+1))·G_(m+1) = e^(−θ_m − ψ_m)·e^(ψ_m)·G_m | gluing consistent | none |
| (59), statement | N = 0, N = 1; ℂ²∖{0}; a punctured line | S = ∅, vacuous; FS ≡ 0; FS((1, 0); (0, R)) = R² unbounded; FS(λv; λ′v) = 0 | holds; hypothesis needed | none |
| 18.1 | ℂ²; the cone y_1y_2 = 0 | FS(x; Rv) = R²abs(v)²/abs(x)², no bound; discs stay in one axis, FS = 0 | Checks true | none |
| 18.2, step 2 | Veronese maps at x = (1, 2), V = (0, 1) | FS(x; V) = (5 − 4)/25 = 1/25; a(x) = (1, 2, 4), Da(x)V = (0, 1, 4), FS = (21·17 − 18²)/21² = 11/147; κ = 21/5; 1/25 ≤ 11/35 | inequality holds | none |
| 18.2, step 1 | b of degree e = 0 | b(0) need not vanish, a(x) = 0 not excluded | e ≥ 1 is used | none |
| 18.3, step 3 | ε = 1/2, k = 4 | r_k = 1/2; bound ε/((1 − ε)r_k²) = 4 = k²/4 < k²; abs(y + Y)² = abs(y)²/ν ≥ abs(y)² | Cauchy step valid | none |
| 18.3, steps 1, 6 | e′ = 0; x′ = c·q | a constant, chain of length 0 with scalar c^0 = 1; b(a(q)) = c^e·b(a(y)) gives h(q)·q = c^e·h(y)·y | holds also for e′ = 0 | none |
| 18.4 | (1, t); (1, t, t²); non-homogeneous variant; cusp | ℂ²∖{0}; conic; (1, 1, 1) in and (2, 2, 2) out (2 ≠ 4); gradient (y_2², −3y_1², 2y_0y_2) = 0 at (1, 0, 0), tangent space of dimension 3 ≠ 2 | Checks true; components misordered in the text | C02 |
| 18.5 | ℙ¹ with the model (1, t, t²) | a = (Y_0², Y_0Y_1), b = (X_0², X_0X_1, X_1²), h = Y_0³; b(a(Y)) − h·Y = (0, 0, Y_0²(Y_1² − Y_0Y_2)); degrees e = e′ = 2, deg h = 3 = ee′ − 1 | holds | none |
| 19.1 | ℂ², c = 2, Λ = diag(1, 3) | P_l = 1; P_l(2y; ΛQ) = 2·3 = 6 | scaling law holds | none |
| 19.2, steps 4–6 | n = 1, m = 2, δ = 1, j = 3 | t = 1, E = 6; (j + t)(lG + lX) − E·lX = 4lG − 2lX = m·Φ_(δ,0); centre: A_1 = j·log(B(1 + abs(ξ)²)) − log abs(f)² + log abs(g)² − E·log abs(x)² | both inequalities exact; t ≥ 0 and j ≥ 0 used | none |
| 19.2, Check | ℂ², trivial cover, g = y_0^d | Gram = 1, B = 1; (ii) forces j ≥ 3m + deg f(1, ·), so δ ≥ 2; disc (1, Rz): mean minus centre = −(2 − δ)·log(1 + R²) | consistent with II §8.4, Checks | none |
| 19.3, step 3 | M = 1, E = 2; homogeneity | (a + b)² ≤ 2(a² + b²); s·x_b^E·g(x)·Δ^(e+1+E) = f(S)·S_b^E | bound (ii) obtained | none |
| (62), (W2) | exponents | (1 + δ) + (n + 1 − δ) = n + 2; A = (1 + δ)·log B + γ uses 1 + δ ≥ 0 | holds | none |
| (62), step 2 | order of quantifiers | D and U′ from (H1) before φ; δ′ from (43)(ii) and q from (H2) after φ; density of q ≠ 0 and continuity remove them | bound uniform in φ, as (58) needs | none |
| (62), Check | ℂ², K = 0, δ = 2 | every constant is a supersolution (2 < 2 + e^γ), φ_min,2 = −∞; (W2) reads w ≤ A | (H1) cannot be dropped | none |
| 21.1, step 6 | a = 3/2, τ = 1/3, E_1 = 1, m = 9 | j_0 = 13 (13/9 < 3/2), j_1 = 17 + 1 = 18, i = 5 ∈ [2, 6), 2mτ = 6, j_1 + 1 = 19 < m(a + 2τ) = 19.5 | arithmetic holds | none |
| 21.1, count | n = 1; C′ = 0 | ν_m ≤ C′·i ≤ 2C′τm < C_1τm; ν_m ≤ 0 < τm^n | contradiction reached | none |
| 21.1, classical Checks | cubic; genus 2, degree d | degree 9(j − m); 2j − 3d(m − j) ≥ 0 iff j/m ≥ 3d/(3d + 2) | agree with the Remark of ECGT §5.4 | none |
| Theorem A | ℙ¹; n = 0, V = (1, (X_1)); G = 1 in 18.5 | entire curve (1, z); S(V) one punctured line, k(V) = k; 1 ∉ I as I is proper | consistent; stated for all n | none |
| Theorem B | h′ = h·G(a); ℙ¹ | h′(x) = h(x)·G(a(x)) ≠ 0; d_S ≡ 0 on ℂ²∖{0} | consistent | none |
| 21.4 | transitive outlines of ECGT §6.5(i) | §6.5(i) ← §6.4(g) ← §6.4(f), T2 | omitted from the list | C01 |

Context and generality: every statement carries its hypotheses in its own sentence; where the development has 0 < n (21.1, Theorems A and B) the README covers n = 0 separately through ECGT §1.4(e), and says so at the locators. Vacuity: no statement quantifies over data unrelated to its construction; hypothesis (i) of 19.2 ties f, g to the framed map. Build order: Layer 18 needs 17.1 and (59); 19.3 needs 18.4; (62) needs 18.1 and 19.1; 21.1 needs 18.1, 18.4, 19.3, (62); no target needs a later one.

**Duplication audit.** Searched main and the open heads for Brody, "entire curve", "hyperbolic modulo", Kobayashi with pseudo-distance, metric or hyperbolicity, "closed homogeneous", Zalcman: no roadmap states a Brody lemma, closed homogeneous sets, transport of derivative bounds, the set S_x or the two theorems. The three sentences of the Boundaries hold where they point (BlochLandauAndSchottky's exclusions; BallQuotientsAndComplexHyperbolicLattices §10.1; the route in GeometricFreyMazur). The pinned Mathlib and Tau Ceti have no declaration on Brody's lemma, entire curves or chains; the library hits for "Kobayashi" are authors' names. No open pull request changes this roadmap, none drops an id it cites, and none of the 45 listed is a member of the family.

Overlap check: read ComplexHessianEquations, SingularHermitianMetricsAndL2Methods, BlochLandauAndSchottky; nothing shared (the Jensen formula of ComplexHessianEquations §7.1 is used by ECGT §3.1(b), not owned here; plurisubharmonic functions and L² estimates are not used here; Zalcman's lemma and Kobayashi hyperbolicity are excluded by BlochLandauAndSchottky).

**Supplier order.** Output of the dependency check:

    candidate: EntireCurvesAndGeneralTypePartIV is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartII (the intake inserts it when its design is accepted)
    depcheck: 43 roadmaps, 145 edges, 0 problem(s)

No UPWARD or CYCLE line. No gap is declared and none was found; the plan's `gaps` is empty and there are no supplier additions. All needs lines write other roadmaps with the full name and `§`/`§§`.

**Completeness.** Five layers, each with Examples and Dependencies; 17 targets, each with exact hypotheses and a locator; every Check recomputed true, and each tests something (non-examples for all three conditions of 17.1(a), negative controls for (59), (62) and both theorems). The organisation is the roadmap's own: no layer is named after a file or folder of the development, and the order 17 → 18 → 19 → 20 → 21 is forced by the dependency lines above.

**Headline theorems.** Theorem A (21.2), Theorem B (21.3), Brody's lemma on a cone ((59)), general type from local derivative bounds (21.1). A design has no `Suggested.lean`; nothing was elaborated (this lane does not elaborate), and the padding probe does not apply.

Downstream use: Theorem A, 6 clauses: field k with ι → Mathlib `Algebra k ℂ`; projective variety V → ECGT §1.1(a); dimension n → ECGT §1.1(a); S(V) → ECGT §1.1(a); no entire curve → ECGT §1.2(b); general type in dimension n → ECGT §1.4(e) with the forms of §1.3.
Downstream use: Theorem B, 8 clauses: the six of Theorem A with the fifth replaced by: G homogeneous → Mathlib `MvPolynomial.IsHomogeneous`; G ∉ I → ECGT §1.1(a); hyperbolic modulo the zero set of G^ι → ECGT §1.2(c).
Both were taken from the README's Summary and the plan's consumer. Not written in Lean: the carriers are sections of a design, not declarations.

Source independence: 17 locators and 6 further passages (Conventions; the Remark of 17.1; the routes of 17.2, 18.3, 19.2 and 21.1) compared with 1 source, none shared (the cited files are Lean code without prose, and none of their identifiers is used as a name here or in the plan); largest share AAC26, 17 of 17 locators; contents compared with AAC26 (its folders and the order of its steps): independent — Layer 18 holds steps 60, 63, 69 before Layer 19's 61, 81 and Layer 20's 62, and no layer corresponds to a folder.

Research link: Theorems A and B are the final theorems of the Alpöge–Anonymous–Claude Lean development (2026; AH/AnalyticStepProofs/IntegralFilter.lean, read). (59) is named in the README as the cone form of Brody's lemma, with no text cited. Planned consumer: the EffectiveBombieriLangAndLangVojta family (README, Downstream consumers). Rests on the README and AAC26.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: all four headlines are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (complex and algebraic geometry). No author match known. Fit: the lowest rung rests on pinned Mathlib and Tau Ceti complex analysis.

## Not verifiable

- The three suppliers are designs on the board, not roadmaps on main. EntireCurvesAndGeneralTypePartII is accepted and in the merge order; EntireCurvesAndGeneralType and EntireCurvesAndGeneralTypePartIII are not in it yet and their first reviews asked for changes. The citations were resolved at the heads named above; texts later than those heads were not available to me.
- The proofs of the earlier parts' statements (in particular those marked T2 there) were not reviewed here; only that each cited section exists and states what is used.
- Elaboration: not available in this lane, and a design has no Lean file.
- R. Brody's paper (Trans. Amer. Math. Soc. 235, 1978) was not read; the README does not cite it and no statement depends on it.
- The development outside P/ArithmeticHyperbolicity (the folders it imports) was not read, and it was not rebuilt.

Automatic checks set aside as false positives: the three "citations found nowhere" (EntireCurvesAndGeneralType, EntireCurvesAndGeneralTypePartII, EntireCurvesAndGeneralTypePartIII) are the family's earlier parts, which are board designs and not yet roadmap folders; each citation was resolved by hand in the table above.

## Source issues

- none

## For the human reviewers

- **Licence.** The manifest records AAC26 as `author-page` (raw files of the GitHub repository AndrewVSutherland/alpoge-anon-claude) and its note says Apache-2.0; I did not open the repository's licence or NOTICE file.
- **Not tested.** "No `sorry`, `admit` or `axiom`" was checked only in the 83 files of P/ArithmeticHyperbolicity read at commit 91ea0fd; the imported folders (P/BombieriLangHeights, P/AbcPolynomialMethod, R/BlowupsOfSchemes) were not read and nothing was compiled.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6985cdf41a88c592444669e0804e89bdf538f9ec", "job": "REV-DESIGN-EntireCurvesAndGeneralTypePartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
