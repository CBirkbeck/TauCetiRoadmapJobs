<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38529#issuecomment-7841859084 -->
Review (claude) of 2eb74c8

Verdict: accepted

**Source independence:** 32 locators and 6 further passages (Conventions, routes of (33), (41), (49), (51), the Remark of 11.2) compared with 1 source, none shared (the cited files are Lean code without prose, and none of their identifiers is used as a name); largest share AAC26, 32 of 32 locators; contents compared with AAC26 (its folders and the order of its steps): independent.

**Research link:** Layers 7–11 prove the analytic estimate (the supersolution bound) inside the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026). Rests on the README's Summary and AAC26, HyperbolicCones/Regular.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: every headline and central notion is carried by the Alpöge–Anonymous–Claude repository (project 04, unrefereed), which meets the published-mathematics test. Field: mathematics (complex analysis). No author match known. Fit: the lowest rung rests on pinned Tau Ceti (disc algebra, Toeplitz operators, Levi form).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: every statement of the fifteen sampled sections and the four headline theorems was recomputed and holds, all step statements agree with the source development, every cited library name resolves at the pins, and the dependency check shows no upward or cyclic edge. There is no finding. There are three small corrections (the planned BanachAlgebras §2.3 does not cite the Tau Ceti declarations that already carry its algebraic half; the route of (49) cites 10.1 for a bound 10.1 does not state; one Check of 8.3 is vacuous) and four format notes, none blocking. The base roadmap EntireCurvesAndGeneralType is itself a design on the board, so its cited clauses were read in that design, not on main.

## C01 — The planned BanachAlgebras §2.3 restates an element and an identity that Tau Ceti already has, and cites neither

An implementer of §2.3 and of (36) who reads the supplier contracts (line 632) and 7.4 (lines 87–97) would define u = qp + (1 − q)(1 − p) and prove qu = up again. At the pin, `TauCeti/Algebra/Ring/Idempotent/Pair.lean` defines `TauCeti.intertwiner p q = q * p + (1 - q) * (1 - p)` in any ring and proves `IsIdempotentElem.intertwiner_mul : intertwiner p q * p = q * intertwiner p q` (this is up = qu, the README's direction) and `IsIdempotentElem.intertwiner_self`; `TauCeti/Analysis/Normed/Operator/IdempotentRange.lean` has the qualitative openness of invertibility for continuous families of operators (`TauCeti.isOpen_setOf_isUnit_intertwiner`). What Tau Ceti does not have is the quantitative half: u = 1 − (p − q)(2p − 1), hence invertibility when ‖(p − q)(2p − 1)‖ < 1, and the conjugacy along a path. So the addition stands, with a smaller content.

The smallest change: in the §2.3 contract and in 7.4, name u as `TauCeti.intertwiner p q`, cite `IsIdempotentElem.intertwiner_mul` for qu = up, list both under "From Tau Ceti", and keep as the new statements the identity u = 1 − (p − q)(2p − 1), the invertibility under the norm bound and part (b). The sentence of the Scope paragraph on idempotents can then say that the element is Tau Ceti's.

## C02 — The route of (49) cites 10.1 for the bound |∂_tY_t − V| ≤ C·|t|, which 10.1 does not state

The route is marked T1 (complete), and its last step (line 463) takes from 10.1 a bound on the t-derivative of a deformation. The third bullet of 10.1 (line 433) bounds only |Y_t − X − tV − t²W| ≤ √N·T·|t|³; since R_t depends on t, the derivative bound needs one more step. It is true: for |t| < ρ/2, the Cauchy estimate on the circle of radius |t| about t (inside |τ| < ρ) gives |∂_t(Y_t − X − tV − t²W)| ≤ √N·T·(2|t|)³/|t| = 8√N·T·|t|², and |W| ≤ √N·T, so |∂_tY_t − V| ≤ √N·T·(2 + 8ρ)·|t|. Add this as a bullet of 10.1 (with the restriction |t| < ρ/2), or write the Cauchy step into the route of (49).

## C03 — The Check of (43)(iv) with S = ∅ holds for every η and every statement of this shape, so it tests nothing

A Check that cannot fail does not tell (iv) from a variant with a wrong η (line 284). One that can: C = ℂ², K = 0, δ = 3, φ = 1, S the unit sphere. By the Check of 8.2 the constant ψ = 1 − η satisfies both hypotheses of (iv) and is a supersolution exactly when 1 − η > 0, so η < 1 is forced; with Lev(ψ; y; V) = η·FS(y; V) and ψ(y) = 1 − η the form is (1 + η)·FS and the condition of (e) reads 1 + η < e^(1−η), that is η + log(1 + η) < 1, which holds exactly for η below ≈ 0.557 (0.557 + log 1.557 = 0.9998). So (iv) holds here with any η < 0.557 and fails for η = 0.6.

## N01 — One needs line serves several statements, and 8.2(b) uses (43)(i) from the next section

The needs lines of 7.6, 8.1, 8.2 and 8.4 each cover two or three lettered statements with different needs (8.2(a) needs only the base; (e) needs 8.1). The bullet "φ_min,δ < +∞ by (43)(i)" in 8.2(b) (line 249) uses 8.3, which the needs line of 8.2 does not list; mark it as a forward reference or move the bullet to 8.3.

## N02 — "a section this roadmap adds" and "is planned to use" describe the state of the work

Lines 12, 87, 589, 632 and 569–570. Once the addition is written, BanachAlgebras §2.3 is a supplier section like §3.1 and the README can cite it without saying who added it; the consumers' bullets can say which statements Parts III and IV use.

## N03 — (41) asks k ≥ 1 where the Summary and the source have every k

The source statement (Regular.lean line 85) quantifies over all k, and for k = 0 the empty matrix works. Either drop "k ≥ 1" or say that k = 0 is trivial. In the Mathlib contract, `Units.oneSub` is listed as used in 7.3, whose route does not use it.

## N04 — For the package stage: four statements are statable at the pins with no new definition

(33) (any complex normed space, `MeasureTheory.integral`, `deriv`), (40) and (41) (`AnalyticOnNhd`, `Matrix.PosDef`, `Matrix.conjTranspose`) and (35)(i) (`TauCeti.discAlgebra 0 1`) mention library carriers only. The supersolution bound (53) needs the cone, curvature field, ω and I of the base, so its module docstring should say what it lacks if the base's carriers are not available.

## Questions for the author

- The consumers' bullet for Part III lists "plurisubharmonic functions in disc form, L² estimates". SingularHermitianMetricsAndL2Methods on main owns plurisubharmonic functions and L² estimates for ∂̄. Is Part III meant to cite it? Nothing in this design depends on the answer.
- (43)(iv) is stated for ψ of class C² near y, the source for arbitrary ψ with derivatives read as 0 where they do not exist. Do Parts III and IV apply (iv) only to C² functions?

## Verified sound

**Dependency check.** Output: `candidate: EntireCurvesAndGeneralTypePartII is not in the merge order yet; checked as if placed after ArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)`; `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`. No UPWARD or CYCLE line. The README holds no `gap:` token and no "must provide" line. The two planned statements for suppliers were reviewed as such: BanachAlgebras Layer 2 on main ends with `### 2.2`, no sentence of that README names §2.3 after a bare section sign, so §2.3 is the id the layer takes; the statement is general Banach-algebra theory over ℂ, the supplier's standing generality, and BanachAlgebras does not state it (its §2.1 has Riesz idempotents and their continuity under perturbation only); see C01 for what Tau Ceti has. 8.1(f) is stated in this roadmap in a clause of its own with the sentence saying where it belongs, as the rule for a supplier that is not on main asks.

**Sources.** The statements of steps 33–42, 44–46 and 48–53 were read in Regular.lean (AAC26, Regular.lean lines 53–146), step 43 in Brody.lean (lines 15–20), the definitions in Cone.lean (lines 28–131: Gram, FS, classes at 44–48, derivative bound 71, envelope condition 73–76, T-bounded data 78–83, deformations 85–89, supersolutions 103–106, infimum 108, I and J_ε 110–113, admissible discs 115, maximisers 118, adapted metric 121–131), the norms in HolomorphicPeakFunctions/Space.lean (sup norm on `Fin N → ℂ`, Σ|v_i|² for the Euclidean square), and the projector family in Matrix.lean (line 151). Each README statement agrees with its source statement; the generalisations the README announces ((33) in any normed space with c depending on L only, the identity in (42), uniqueness in (40) and (41), the explicit A in (52)) were proved here (table below). The step numbers were recomputed from the order of the fields in AnalyticStepProofs/BirationalData.lean (field k at line 12 + k): 33–53 are the fields the README says. The proof files were opened and end with the theorem of the right field for steps 33, 34, 35, 36, 37, 38, 41, 42, 43, 44, 45, 46, 48, 49, 50, 51, 52, 53; none of the 24 files opened contains `sorry` or `admit`.

**Library names.** All 55 backticked Mathlib and Tau Ceti names resolve at the pins, and the file paths given in the contracts exist. Opened and compared with the use made of them: `AnalyticOnNhd.exists_complexification_pi` (`TauCeti/Analysis/Analytic/Complexification/Neighborhood.lean`: W open, its real points exactly those of U, F analytic on W); `IsCompact.exists_eqOn_add_tendsto_cocompact` (`TauCeti/Analysis/Complex/SeparationOfSingularities.lean`: K compact in open V, f holomorphic on V ∖ K, f = g + h, h → 0 at infinity); `TauCeti.blockToeplitz`, `TauCeti.norm_blockToeplitz_le`, `TauCeti.inner_blockToeplitz_apply` (`TauCeti/Analysis/Fourier/Hardy/Block/Toeplitz.lean`; `TauCeti.BlockSymbol` is L∞ with values in operators with the operator norm, which is what step 3 of the route of (41) needs); `TauCeti.discAlgebra`, `TauCeti.mem_discAlgebra_iff`, `TauCeti.isClosed_discAlgebra` and the `CompleteSpace` instance (`TauCeti/Analysis/Complex/HolomorphicFunctions/DiscAlgebra.lean`; the file has no character theorem and no Bezout identity); `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection` (`TauCeti/Analysis/InnerProductSpace/Gram/Projection.lean`); `Ideal.toCharacterSpace`, `Ideal.toCharacterSpace_apply_eq_zero_of_mem` (`Mathlib/Analysis/CStarAlgebra/GelfandDuality.lean`); `exists_dual_vector` (no completeness assumed, as the route of (33) says); `Units.oneSub` (`Mathlib/Analysis/SpecificLimits/Normed.lean`).

**Supplier citations.** EntireCurvesAndGeneralType is a design on the board, not on main; its clauses were read in that design (round 1). Its review asked for changes in sections 1.2 and 3.3 and for a relabelling note on 3.1(b)(iii); none changes a clause cited here.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 | BanachAlgebras §3.1 | yes, main | yes | characters of the disk algebra are evaluations on the closed disk; the coordinate has spectrum the closed disk |
| 7.4 | BanachAlgebras §2.3 | planned addition; next free id of Layer 2 | yes, as written in the contracts | see C01 |
| 7.6 | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(iii), 4.3(b)(iv), 4.5(d)(ii) | yes, board design | yes | frames span T_y; scaling; the constant b bounds ω by b·FS |
| 7.7 | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(i), 4.5(d)(ii) | yes, board design | yes | ω(y; ·) is a Hermitian form |
| 7.8 | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iv) | yes, board design | yes | c independent gradients; dim T_y = n + 1 |
| 7.9 | EntireCurvesAndGeneralType §§3.1(b)(iii), 4.3(b)(iii) | yes, board design | yes | ∫_D ∂g = π·m(conj(z)·g) for g of class C¹ near the closed disc |
| 8.1 | EntireCurvesAndGeneralType §§4.2(a), 4.3(b)(ii), 4.3(b)(iv), 4.5(d)(ii) | yes, board design | yes | polynomial fields spanning T_y |
| 8.3 | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(iii), 4.4, 4.5(d)(i), 4.5(d)(ii) | yes, board design | yes | compact unit slice; K continuous on pts |
| 8.4 | EntireCurvesAndGeneralType §§4.2(a), 4.4, 4.5(d)(iv) | yes, board design | yes | Jensen identity for frames on the closed disc |
| 8.6 | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(ii) | yes, board design | yes | |
| 8.7 | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(i) | yes, board design | yes | ∫ Lev_z u = (π/2)·m(∂_r u) follows from (b)(iii) since m(∂_θ u) = 0 |
| 9.1 | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(ii) | yes, board design | yes | FS(cy; cV + ay) = FS(y; V), same for ω |
| 9.2 | EntireCurvesAndGeneralType §§3.2(c)(iii), 4.5(d)(ii), 4.5(d)(iv) | yes, board design | yes | the eventual form of normal families covers the sequence X_k |
| 10.1 | EntireCurvesAndGeneralType §4.1 | yes, board design | yes | |
| 10.2 | EntireCurvesAndGeneralType §§4.3(b)(iv), 4.6(e) | yes, board design | yes | hypotheses ‖y‖_∞ ≤ T′, T′·‖y‖_∞ ≥ 1, ‖B_a‖_∞, ‖L_a‖_∞ ≤ T′ hold with T′ = N·T |
| 10.3 | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(ii), 4.5(d)(i), 4.5(d)(iii) | yes, board design | yes | (d)(iii) on the lines s ↦ (t + sα, z + sβ) |
| 10.5 | EntireCurvesAndGeneralType §§3.1(b)(ii), 3.1(b)(iii), 4.2(a) | yes, board design | yes | |
| 11.1 | EntireCurvesAndGeneralType §§4.2(a), 4.4, 4.5(d)(iv) | yes, board design | yes | Gram ≤ \|y\|^(2(n+1))·(S/n)^n; K ≥ 0 |
| Scope | ToeplitzOperators §2.3; PositiveDefiniteSequencesAndToeplitzForms §4.1; StableHomotopyKTheory §4.29 | yes, main | yes | "Finite block symbols"; scalar Fejér–Riesz, matrix coefficients excluded in its scope; the conjugation of idempotents sits inside a route |

**Adversarial pass.**

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| Conventions, order of ⟪·,·⟫ | X = (1, 0), V = (i, 1) | ⟪X, V⟫ = i, ⟪V, X⟫ = −i; the source puts the star on the first vector | holds | none |
| 7.1 classes | z^k; (z, z); Σ z^(2^j)/j²; r = 0; T < 0 | πk; sup-norm energy π against 2π; π·Σ 2^j/j⁴ = ∞; f_0 constant, energy 0; class empty | holds | none |
| (33) | a = 0, s = 1 reduction; L = 0; X = (1, z); (1, Rz) | ℓ² ≤ 2πE/(k·log 2) ≤ 1/16; e^(−1/4) − 1/4 = 0.529 > 1/2; ‖X′(0)‖²/‖X(0)‖² ≤ 4ℓ²/ρ² ≤ 4^(k+2)·ℓ²; k = 1 for L = 0; E = π·log 2 and k = 316 (32π² = 315.8); R²/(π·log(1 + R²)) unbounded | holds in every normed space, c depends on L only | none |
| (35) | (z, 1 − z); 1 − z; m = 0 | g = (1, 1); zero at 1; hypothesis false | holds | none |
| (36), §2.3 | idempotents p, q; diag(1, 0) and 1; [[1, z], [0, 0]] | qu = qp = up; u = 1 − p − q + 2qp = 1 − (p − q)(2p − 1); norm 1 and u = p singular; u = [[1, −z], [0, 1]], Pu = uP(0) | holds; direction agrees with `IsIdempotentElem.intertwiner_mul` | C01 |
| (40) | Re z; 1/(z − 1/2); a + conj(b) = 0 | a = b = z/2; b = 2w/(2 − w), conj(b(z)) = 2/(2z − 1) on the circle; a = κ, b = −conj(κ) | holds, uniqueness as stated | none |
| (41) | k = 1, \|1 + z/2\|²; k = 2, [[2, z̄], [z, 1]]; route steps 2, 5, 6, 7; uniqueness | U = 1 + z/2 against z + 1/2 (zero at −1/2); U = [[1, 0], [z, 1]], UU* = [[1, z̄], [z, 2]]; ‖1 − κH‖ ≤ (Λ − λ)/(Λ + λ); zero mode V(0)*; (1 + Y)ξ/(z − z_0) has modes ≤ −1; U*U = κ⁻¹V^(−*)V(0)V⁻¹ = H; Σ\|Q_ij\|² = k forces Q′ = 0 | holds | N03 |
| 7.6 | (1, z), (0, 1), ((1, 0), (−z, 1)); (1, 1/(1 − z)) | pairings 1, 0, 0, 1; T = π; density 1/(ρ²(1 + ρ²)) not integrable | holds | none |
| (34) | ℂ², K = 0, X = (1, z), r = 1/2; r → 1 | I(X_r) = −2·log(1 + r²); 2·log(8/5) = 0.940 ≤ 4·(log 2)² = 1.922; 2(1 − r) against 2.77(1 − r); c_φ = 2b/π from the two pieces | holds | none |
| 7.8(d), (37) | conic, I = {3}, y = (1, 0, 0); c = 0; ℂ², X = (1, z) | JQ = μ(μJ − J_I·adj(J_I)·J) = 0, Q = μ² on ker J, Q = diag(1, 1, 0); Q = 1; P = [[0, 0], [−z, 1]], P² = P, PX = 0, L_1 = (−z, 1) | holds | none |
| (42) | identity; N = 1; X = (1, 1 + z) | conj(∂H)·∂w = ∂(u·∂̄H) − \|∂H\|², so E(e^hX) = E(X) − ∫\|∂H\|²; loss E(X); g² + g⁻² = 3, π·log(g⁴/(g⁴ − 1)) = 0.4954; ∫\|h′\|² ≤ E(X) ≤ N³T³ | holds | none |
| 8.1 | y = 2e_1, V = e_2 | Gram 4 = 16·(1/4) | holds | none |
| 8.2(e) | n = 0; n = 1; W with a zero eigenvalue; ℂ², φ = γ; conic | left false, right φ > 0; ω < e^φ·FS; trace s²·Σλ_j < n with determinant μ_1²·s^(2(n−1)) large; δ < 2 + e^γ; 2 + 5δ < e^γ | holds, n ≥ 1 needed | none |
| (43) | ℂ², δ = 3; γ = 1; S = ∅; ψ = 1 − η | b = 1, γ > 0 exactly; levels δ′ < 2 + e = 4.72; vacuous; fails for η ≥ 1 | holds | C03 |
| 8.4 | ℂ², x + Rzv; level 2; level 0 | FS = R²\|v\|²/\|x\|²; ω_(2,0) = 0, A = 0; I = −2·log(1 + R²) | holds | none |
| (45) | c = 1; c = \|y_1\|²/\|y\|², X = (1, t), η = 1; S = ∅ | Lev = FS(η; η′) ≥ 0; Lev(log f) = −1/(1 + \|z\|²)² = −FS(X; X′); β = 0 | holds, β ≥ 1 needed in the second | none |
| (44), (46) | ℂ², φ = γ, c = e^(−γ); X = (1, z)/√2, b_1 = (0, s), s² = 2e^(−γ) | ω = −2e^(−γ) ≤ 1, Gram = e^(−γ); Gram = s²/2 at every z, FS = 4e^(−γ)/(1 + \|z\|²)² ≥ e^(−γ) with equality on the circle, radial derivative of 2s²r²/(1 + r²)² at 1 is 0 | holds | none |
| 9.1, (38) | X_R = (1, Rz); steps 2–5 | J_ε = R² + (2 − επ)·log(1 + R²) → ∞; I ≥ −A − 2b; ε·E ≤ D + A₁ + 1; Σ ε_k·E(X_k) ≤ 2(D + A₁); I ≤ D | holds | none |
| (39) | (1, log(1 − z)); r ≥ 1/2 | energy finite, unbounded near 1; log(1/r) ≤ 2(1 − r), μ = 6·c·κ | holds | none |
| 10.1 | identity in general; X = (1, z), V = (1, 0); V = izX | ∂∂̄\|V^⊥\|² = \|∂V^⊥\|² − \|∂̄p\|²\|X\|², \|∂w\|² + ∂∂̄w = \|X′\|²/\|X\|²; both sides (1 − s)/(1 + s)³ from (1 − 4s + s²), s, s, 2s(1 − s) over (1 + s)⁴; 0 against 4(Re z)²/(1 + \|z\|²) | holds | none |
| (48) | ℂ^(n+1); z = 0 | Y_t = X + tV for \|t\| < 1/(N^(3/2)T²); Y_t′(0) = X′(0) + tV′(0) because V′(0) ∈ T_(X(0)) when V(0) = 0 | holds | none |
| (49) | X = (1, 0), V = (0, z), Y_t = (1, tz); ∫(2/π)·log(s/\|t\|) | −2·log(1 + s²) ≤ s²(−2 + η) for s² ≤ η, false for η = 0; = s²; v(t, 0) = 0 | holds | C02 |
| (50) | coefficient of t·t̄; same data, a = 0 | \|N₁\|² − 2·Re(conj(p)⟪X′, N₁⟫) + \|X′\|²(2\|p\|² − \|V\|²/\|X\|²) = \|N₁ − pX′\|² − FS·\|X′\|²; π·log(1 + s²) ≤ s²(π + η) | holds | none |
| (51) | route; N = 1; X = (1, z)/√2, V = (1, 0), A = 1/2 | ∫\|∂p − a′\|² = ∫\|∂̄p\|² − ∫\|b′\|²; 2·Re ∫∂F·∂̄w ≤ 2A∫e − 2∫F·e; Q = 0; Q = π/2 = 0 + π/3 + π/6 ≤ π·log 2 = 2.18 | holds, A ≥ 0 automatic | none |
| (52) | steps 4, 5, 7; n = 0; T < 0 | mean of the centre term FS + s²·FS(b_j(0)); S ≤ n + (2n + 1)·max(A₄₆, 0)·ε(1 + E) + η with θ = s²η/(2n) and n(1 + ε)η′ ≤ η/2; n·log(S/n) ≤ S − n; vacuous | holds | none |
| (53) | bookkeeping; ℂ²; local model | loss ≤ min(θ, η/3), A·ε(1 + E) ≤ η/3; no derivative bound on ℂ²; I = 2·log(λ/2) ≤ λ, J_0 = λ − 2 + 2·log(2/λ) ≥ 0, log(2/λ) ≥ −λ | holds | none |
| Summary headlines | each against (33), (41), (38), (53) | same hypotheses | agree | N03 |

**Duplication audit.** By object in the pinned libraries: no Dirichlet class, no Bezout identity or character theorem for the disc algebra, no matrix factorisation on the circle (Tau Ceti has the scalar Fejér–Riesz theorem only), no supersolutions, admissible discs or deformations; the idempotent intertwiner is the one object already present (C01). In the roadmaps on main and at the open heads: OrthogonalPolynomialsOnTheUnitCircle §4.3 has the Szegő function of a weight with integrable logarithm, a scalar outer function on the open disc, not the factor of (41), which is holomorphic and invertible on a neighbourhood of the closed disc for a real-analytic matrix weight; ComplexHessianEquations §7.1 has the Green representation that the base cites; "supersolution" elsewhere means elliptic or viscosity supersolutions on domains. Ownership against open pull requests was checked by searching their heads for these objects, not by reading every open roadmap.

Overlap check: read ComplexHessianEquations, SingularHermitianMetricsAndL2Methods, OrthogonalPolynomialsOnTheUnitCircle (and GlobalHolomorphicFunctions, BanachAlgebras, PositiveDefiniteSequencesAndToeplitzForms, ToeplitzOperators); nothing shared: plurisubharmonic functions and L² estimates stay with SingularHermitianMetricsAndL2Methods and no statement here uses them; scalar Fejér–Riesz stays with PositiveDefiniteSequencesAndToeplitzForms; block Toeplitz operators with ToeplitzOperators; the similarity of nearby idempotents goes to BanachAlgebras §2.3.

**Organisation.** The layers are named by their mathematics. The source's steps appear in the order 33, 35, 36, 40, 41, 34, 37, 42 (Layer 7), 43, 45, 44, 46 (Layer 8), 38, 39 (Layer 9), 48–51, 52–53, and its folders are split across layers; the order of the layers is forced by their dependency lines (8 needs 7.6 and (41); 9 needs (33), (34), (37) and 8.4; 11 needs 7–10), Layer 10 being free relative to 8 and 9.

Downstream use: the supersolution bound (53) (Summary; consumers' bullet for Part IV), 7 clauses: δ ≥ 0 → Conventions; cone with curvature field → EntireCurvesAndGeneralType §§4.1 and 4.4; φ scale-invariant → EntireCurvesAndGeneralType §4.5; supersolution at level δ → 8.2(a) with ω of §4.5; x ∈ pts → §4.1; derivative bound D → 8.4(c); envelope condition at level δ → 8.4(d) with Φ_(δ,0) of §4.5 and `Real.circleAverage`.
Downstream use: stability (43)(iv) (consumers' bullet for Part III), 5 clauses: S ⊆ pts compact → §4.1; supersolution at a point for a function of class C² near it → 8.2(a); Lev → the base's Conventions (`TauCeti.leviForm`); FS → the base's Conventions; open U ⊇ S and η > 0 → the statement itself.
Downstream use: the infimum φ_min,δ (Parts III and IV), 2 clauses: supersolution at level δ → 8.2(a); values in [−∞, +∞] → 8.2(b), finiteness from above by (43)(i).

Source independence: 32 locators and 6 further passages (Conventions, routes of (33), (41), (49), (51), the Remark of 11.2) compared with 1 source, none shared (the cited files are Lean code without prose, and none of their identifiers is used as a name); largest share AAC26, 32 of 32 locators; contents compared with AAC26 (its folders and the order of its steps): independent.

Research link: Layers 7–11 prove the analytic estimate (the supersolution bound) inside the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026). Rests on the README's Summary and AAC26, HyperbolicCones/Regular.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: every headline and central notion is carried by the Alpöge–Anonymous–Claude repository (project 04, unrefereed), which meets the published-mathematics test. Field: mathematics (complex analysis). No author match known. Fit: the lowest rung rests on pinned Tau Ceti (disc algebra, Toeplitz operators, Levi form).

## Not verifiable

- Elaboration: not available in this lane and not applicable to a design (there is no `Suggested.lean`); nothing was elaborated, and the one-tactic probe has nothing to run on.
- EntireCurvesAndGeneralType: only its round-1 design on the board could be read. The repaired design the author says they used was not available; the cited clauses exist and state what is used in the round-1 text.
- AnalyticStepProofs/SphereContinuousOn.lean (the proof file cited at (40)) and AnalyticStepProofs/IsClosedSpace.lean (cited at (39)): the sources service refuses both, as the manifest records. The statements of steps 39 and 40 were read in Regular.lean and the field types in BirationalData.lean; that these two files prove them was not checked.
- The further files named at (46), (49) and (52) (DetIdentityBound.lean, BallBound2.lean, SpaceLeAdd.lean, SphereEqAnalyticOnNhd.lean, SpaceIdentity.lean, SphereLeAdd.lean, SpaceLeBallLog.lean, CircleAverageLeN.lean, PowLeAdd.lean) were not opened; the main proof file of each step was.
- The outlined (T2) routes of (44), (45), (46), (48) and the remainder estimate of (50) were read for consistency and tested on the instances of the table, not reproved; their statements agree with the machine-checked source statements.

## Source issues

- none

## For the human reviewers

- The base EntireCurvesAndGeneralType is a design on the board whose first review asked for changes; it is neither on main nor in the merge order. This design can be ported only after the base, and its citations were resolved against the base's round-1 design.
- Licence: the manifest records AAC26 as Apache-2.0 (GitHub repository of the readable edition, commit 91ea0fd); statements are restated in prose and no code or identifier of it is reused.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2eb74c85afc3286aacbba9bfebd465572282f524", "job": "REV-DESIGN-EntireCurvesAndGeneralTypePartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
