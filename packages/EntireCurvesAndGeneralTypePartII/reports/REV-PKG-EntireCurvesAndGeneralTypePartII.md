<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38622#issuecomment-7844327315 -->
Review (claude) of 6db0d8d

Verdict: needs_changes

**Source independence:** 32 locators and 7 further passages (Conventions, the routes of (33), (38), (41), (51), (52), the docstrings of `Suggested.lean`) compared with 1 source, no prose shared (the cited files are Lean code without docstrings); largest share AAC26, 32 of 32 locators; contents compared with AAC26 (its folders and the order of its steps): independent. Three statement lines and the names `Cone`, `pts` of `Suggested.lean` coincide with AAC26 (C01 and the last section).

**Research link:** Layers 7–11 prove the analytic estimate (the supersolution bound, step 53) inside the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); (40) and (41) are the additive and the matrix Wiener–Hopf factorisations on the circle. Rests on the README's Summary and on AAC26, HyperbolicCones/Regular.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: every headline and central notion is carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (complex analysis). No author match. Fit: the lowest rung rests on pinned Tau Ceti (disc algebra, block Toeplitz operators, Levi form).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The scope section says the infimum of supersolutions is proved finite; the layers prove only that it is below +∞, and a Check of 8.2 shows it equal to −∞

   The paragraph "The later parts" under Boundaries with neighbours (README line 608) says that φ_min,δ "is defined here (§8(b)) and nothing is proved about it beyond its finiteness". A reader planning the third part takes from this that φ_min,δ is a real-valued function. It is not, and the README says so elsewhere: 8.2(b) (line 253) gives it values in [−∞, +∞]; the route of (43)(i) (line 284) proves only φ_min,δ < +∞ when n ≥ 1; and the second Check of 8.2 (line 268) computes, for C = ℂ², K = 0, δ = 0, that every constant γ is a supersolution (ω_(0,γ) = −2·FS < e^γ·FS), so φ_min,0 = −∞ at every point. I recomputed that Check: by (e) with n = 1 a constant γ is a supersolution at level δ exactly when −(2 − δ) < e^γ, which at δ = 0 holds for every γ. So the sentence asserts a finiteness that the roadmap's own example refutes.

   The smallest change: replace "beyond its finiteness" by "beyond φ_min,δ < +∞ for n ≥ 1 ((43)(i)); it can be −∞ (8.2, Checks)". On the instance above the repaired sentence is true.

**Summary.** The package needs one change of a few words: the scope section says that the infimum of supersolutions is proved finite, while the layers prove only that it is below +∞ and a Check of 8.2 computes it to be −∞ on ℂ². Everything else held: the fifteen sampled sections and the six Lean statements were recomputed, every step statement agrees with the source development, every library name resolves at the pins, the supplier addition to BanachAlgebras is placed and numbered correctly, and `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections and two format notes, none blocking.

Source independence: 32 locators and 7 further passages (Conventions, the routes of (33), (38), (41), (51), (52), the docstrings of `Suggested.lean`) compared with 1 source, no prose shared (the cited files are Lean code without docstrings); largest share AAC26, 32 of 32 locators; contents compared with AAC26 (its folders and the order of its steps): independent. Three statement lines and the names `Cone`, `pts` of `Suggested.lean` coincide with AAC26 (C01 and the last section).

Research link: Layers 7–11 prove the analytic estimate (the supersolution bound, step 53) inside the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); (40) and (41) are the additive and the matrix Wiener–Hopf factorisations on the circle. Rests on the README's Summary and on AAC26, HyperbolicCones/Regular.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: every headline and central notion is carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (complex analysis). No author match. Fit: the lowest rung rests on pinned Tau Ceti (disc algebra, block Toeplitz operators, Levi form).

## C01 — The manifest says no identifier or line of the source development is reused, and the Conventions say none of its identifiers is used as a name; `Cone`, `pts` and three statement lines coincide

The `version_note` of the AAC26 entry in `packages/EntireCurvesAndGeneralTypePartII/sources.toml` ends "No identifier or line of it is reused", and the Conventions (Sources, README line 25) say "none of the development's identifiers is used as a mathematical name". In `Suggested.lean` the structure `Cone` and the set `Cone.pts` have the names they have in AAC26, HyperbolicCones/Cone.lean (lines 18 and 55), with the fields `eqn` and `smooth` as there, and three lines agree token for token after normalising spaces: the header `structure Cone (N n : ℕ) where`, the ideal clause of `smooth` (Cone.lean line 26) and the hypothesis line of the envelope condition (Cone.lean line 74). The README writes pts for the set of points throughout. The mathematics forces most of this (the statements can hardly be written otherwise, and the base roadmap fixes the notation pts), but the two sentences are then not accurate.

Would the manifest say "the names `Cone` and `pts` and the forced statement lines apart, no identifier or line of it is reused", and the Conventions "pts apart, none of the development's identifiers is used as a mathematical name". The licence side is for the human reviewers (last section).

## C02 — The Summary describes a supersolution by "its Gram determinant exceeds e^(−φ)", without the factor |y|^(2(n+1)) of 8.2(a)

The opening paragraph (line 3) says the supersolutions are "the φ for which at every point some frame makes the trace of the form ω_(δ,φ) less than n while its Gram determinant exceeds e^(−φ)". 8.2(a) asks Gram(y, V_1, …, V_n) > e^(−φ(y))·|y|^(2(n+1)). The two differ off the unit sphere. Take C = ℂ², K = 0, δ = 3, φ = 1/2: by the Check of 8.2 the constant 1/2 is a supersolution at level 3 (3 < 2 + e^(1/2) ≈ 3.65). At a point y with |y| = 1/2 the Summary's wording asks for V with FS(y; V) < 1 and Gram(y, V) = |y|⁴·FS(y; V) = FS(y; V)/16 > e^(−1/2) ≈ 0.607, that is FS(y; V) > 9.7: impossible. The headline (53) stays true under either reading (the unnormalised class is smaller), so nothing stated breaks, but the Summary does not describe the object of 8.2.

Would the Summary say "while its Gram determinant, divided by |y|^(2(n+1)), exceeds e^(−φ(y))".

## C03 — The third and fourth parts are cited as roadmaps that use and own statements, but neither exists as a text yet

Downstream consumers (lines 580–582), the Summary (line 12) and "The later parts" (line 608) say that EntireCurvesAndGeneralTypePartIII and EntireCurvesAndGeneralTypePartIV "use" named clauses and that the Monge–Ampère bound of φ_min,δ and the derivation of the two conditions "are the subject of" those roadmaps. Neither is on main or an open pull request; on the board the third part has a triaged target and no design, and the fourth part has no folder. A reader who looks for the consumer of (43)(iv) finds nothing. Say that these are planned parts of the family ("the planned third part, §§12–16 of the family, is to use …"), and that the statements about φ_min,δ and about the derivation of the two conditions are outside this roadmap and not yet owned by a written roadmap.

## C04 — The third Check of 8.3 applies (e) to a function that is not scale-invariant, and (e) is stated for scale-invariant φ

The Check (line 292) takes ψ(w) = 1 − η + η·log(|w|²/|y|²) and decides by (e) whether ψ is a supersolution at y. (e) (line 259) assumes φ scale-invariant, because its route needs ω_(δ,φ)(y; ·) to descend to 𝒯_y; ψ is not scale-invariant. The computation is right: Lev(ψ; y; ·) = η·FS(y; ·) vanishes on ℂy, so ω_(3,ψ)(y; ·) = (1 + η)·FS(y; ·) descends and the route of (e) applies word for word; directly, a witness V ⊥ y with FS(y; V) = t exists exactly when e^(η−1) < t < 1/(1 + η), that is η + log(1 + η) < 1 (0.557 gives 0.9998, 0.6 gives 1.070). Add the clause "(e) applies to ψ at y because Lev(ψ; y; ·) = η·FS(y; ·) vanishes on ℂy", or state (e) for functions of class C² near y whose form ω_(δ,φ)(y; ·) vanishes on ℂy.

## N01 — `Cone.IsAdmissible` (7.6(c)) stands under the section comment of Layer 9 in `Suggested.lean`, and the restated carriers under a comment that names no layer; a reader matching the file to the README by layer looks for the definition in Layer 7.

## N02 — (33) in `Suggested.lean` carries the integrability of ‖X′‖²/‖X‖² on the disc as a hypothesis; the README's statement leaves it inside "E(X; B(a, s)) ≤ L". A half-sentence in 7.2 ("with the energy finite") would make the two read alike.

## Verified sound

**Elaboration.** `lake env lean` on `packages/EntireCurvesAndGeneralTypePartII/Suggested.lean` from the content repository: six warnings "declaration uses `sorry`" (lines 57, 69, 77, 89, 262, 276), no error, no other warning. The file has no `set_option`, no sorried data (20 definitions and one structure, all with real bodies), imports only Mathlib and Tau Ceti modules, and stays in `TauCetiRoadmap.EntireCurvesAndGeneralTypePartII`.

**Padding probe.** On a copy, each of the six `sorry` was replaced by `first | rfl | (simp; done) | infer_instance | trivial | (intros; simp_all; done) | sorry`: all six still fall through to `sorry`. None restates a definition, mirrors a Check or treats a boundary case. The elaborated types of all 27 declarations were compared with their README statements: no section binder is lost (every declaration carries its binders in its own signature), and the generalities agree ((33) over every complex normed space in one universe with c independent of the space; (38) and (53) with `IsCurvatureField`, `IsScaleInvariant` or `IsSupersolution`, x ∈ pts, as in the README).

**Headline theorems.** The Summary lists four: (33), (41), (38), (53). All four are stated in `Suggested.lean`, with (35)(i) and (40) besides; the module docstring says every headline is statable. Every backticked name the README attributes to this roadmap (27) is declared in the file.

**Downstream use.** Statements taken from the Summary, the consumers' section and the target: (53) and (38).

- Downstream use: (53), 8 clauses: cone C → EntireCurvesAndGeneralType §4.1 (restated `Cone`, `Cone.pts`); curvature field K → §4.4 (`Cone.IsCurvatureField`); δ ≥ 0 → hypothesis; φ supersolution → 8.2(a) with ω of §4.5, `Matrix.gram`, frames of §4.1 (`Cone.IsSupersolution`); x ∈ pts → §4.1; derivative bound D → 8.4(c) with FS of §4.2(a); envelope condition → 8.4(d) with Φ of §4.5 and `Real.circleAverage`; conclusion φ(x) ≥ −D → real inequality. The Lean statement elaborates as written; no further hypothesis was needed.
- Downstream use: (38), 7 clauses: (C, K), φ scale-invariant → §§4.1, 4.4, 4.5; x with the two conditions → 8.4(c), 8.4(d); admissible discs → 7.6(c); J_ε and maximisers → 9.1 with E and I of §4.5; ε·(1 + E(X)) ≤ η and I(X) ≤ D → real inequalities. Elaborates as written.

**Dependency check.** Output: `depcheck: 42 roadmaps, 144 edges, 0 problem(s)`. No UPWARD or CYCLE line. The README holds no `gap:` token and no "must provide" line; both planned statements for suppliers have a record: BanachAlgebras §2.3 as an addition, 8.1(f) as a clause of this roadmap with the sentence saying where it belongs.

**The supplier addition (BanachAlgebras §2.3).** BanachAlgebras on main: Layer 2 "Holomorphic functional calculus" ends with `### 2.2`, whose form is a `###` heading with a `*Needs:*` line first; the unit follows that form. The README of BanachAlgebras mentions "2.3" only after a source's name (Dales §§2.1–2.3, Runde Theorem 2.3.7), so 2.3 is the id the layer takes. The statement is general Banach-algebra theory, not shaped by this consumer; it cites no source and derives its statement visibly (u = 1 − p − q + 2qp = 1 − (p − q)(2p − 1), recomputed; Neumann series; uniform continuity on [0, 1]; telescoping); it has no record line and no gap. Neither BanachAlgebras, StableHomotopyKTheory §4.29 (which uses the conjugation inside a route), Mathlib nor Tau Ceti states it: Tau Ceti has the element and up = qu (`TauCeti.intertwiner`, `IsIdempotentElem.intertwiner_mul`, `TauCeti/Algebra/Ring/Idempotent/Pair.lean`) and the qualitative openness for families of operators (`TauCeti.isOpen_setOf_isUnit_intertwiner`), which the unit cites or goes beyond. Its three Checks were recomputed (values in the table).

**Sources.** Step k is the k-th field of the structure in AnalyticStepProofs/BirationalData.lean; I recomputed the numbering for k = 33, …, 53 from that file and matched each field to the statement it produces. The statements of steps 33–42, 44–46 and 48–53 were read in AAC26, Regular.lean lines 53–146, step 43 in Brody.lean lines 15–20, the definitions in Cone.lean lines 18–131 (classes at 44–48, derivative bound 71, envelope condition 73–76, T-bounded data 78–83, deformations 85–89, supersolutions 103–106, infimum 108, Green integral and J_ε 110–113, admissible discs 115, maximisers 118, adapted metric 121–131), the projector family of (d) in Matrix.lean line 151, the norms in HolomorphicPeakFunctions/Space.lean (sup norm on `Fin N → ℂ`, Σ|v_i|² for the Euclidean square). For each sampled target the proof file the README names was opened and its closing theorem proves that step: (36) NormedRingMatrix.lean, (34) MaxHdiff.lean, (37) HyperbolicCones/ClosedBallEqnCondition.lean, (42) SqrtMax.lean, (43) LogGeneralType/PtsCondition.lean, (45) UnfoldContDiffOn.lean, (46) WeightBoundToCone.lean, (38) HlowerEqExistsHXCDistinct.lean, (48) HyperbolicCones/SpaceField.lean, (50) MaxMulPos.lean, (52) FormHeightMax.lean, (53) LeOfForallPosLeAdd.lean; none of the 19 proof files opened contains `sorry`, `admit` or an axiom. Hypotheses agree in each case; where the README says it differs from the source ((33) for every normed space with c depending on L only; the energy identity in (42); uniqueness in (40), (41); c_φ = 2b/π in (34); the explicit constant in (43)(i) and A in (52); ψ of class C² in (43)(iv)) the difference is announced and the stronger form was proved here (table).

**Library names.** All 55 Mathlib and Tau Ceti names of the README and of the addition resolve at the pins, and the 18 file paths given in the contracts exist. Opened and compared with their use: `TauCeti.intertwiner`, `IsIdempotentElem.intertwiner_mul` (`TauCeti/Algebra/Ring/Idempotent/Pair.lean`: `intertwiner p q = q * p + (1 - q) * (1 - p)`, `intertwiner p q * p = q * intertwiner p q`, the README's direction); `TauCeti.discAlgebra`, `TauCeti.mem_discAlgebra_iff`, `TauCeti.isClosed_discAlgebra` and the `CompleteSpace` instance (`TauCeti/Analysis/Complex/HolomorphicFunctions/DiscAlgebra.lean`); `AnalyticOnNhd.exists_complexification_pi` (`TauCeti/Analysis/Analytic/Complexification/Neighborhood.lean`: W open with real points exactly those of U); `IsCompact.exists_eqOn_add_tendsto_cocompact` (`TauCeti/Analysis/Complex/SeparationOfSingularities.lean`: K compact in open V, f holomorphic on V ∖ K); `TauCeti.blockToeplitz`, `TauCeti.norm_blockToeplitz_le`, `TauCeti.inner_blockToeplitz_apply` (`TauCeti/Analysis/Fourier/Hardy/Block/Toeplitz.lean`); `TauCeti.re_leviForm_apply` (`TauCeti/Analysis/Complex/LeviForm/Basic.lean`: the formula with `fderiv ℝ (fderiv ℝ f)`, no smoothness hypothesis, as the contract says); `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection` (`TauCeti/Analysis/InnerProductSpace/Gram/Projection.lean`); `Ideal.toCharacterSpace` with `Ideal.toCharacterSpace_apply_eq_zero_of_mem` (`Mathlib/Analysis/CStarAlgebra/GelfandDuality.lean`, for a maximal ideal); `Units.oneSub` (`Mathlib/Analysis/SpecificLimits/Normed.lean`); `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le` (`Mathlib/Analysis/Complex/Liouville.lean`); `DiffContOnCl.circleAverage` (`Mathlib/Analysis/Complex/MeanValue.lean`); `exists_dual_vector` (`Mathlib/Analysis/Normed/Module/HahnBanach.lean`). No pinned declaration states any of the six theorems of `Suggested.lean` (searched by object: the disc algebra has no Bezout or character statement at the pin; no splitting or factorisation on the circle for real-analytic data).

**Duplication and ownership.** Searched the roadmaps on main and the open roadmap pull requests for the objects: Wiener–Hopf and spectral factorisation of matrix functions, supersolutions, Dirichlet-class functions on the disc, conjugacy of nearby idempotents, the envelope condition, extremal discs. PositiveDefiniteSequencesAndToeplitzForms §4.1 has the scalar Fejér–Riesz theorem and lists matrix coefficients as outside its scope; ToeplitzOperators §2.3 owns block symbols, which (41) uses in its route only; the supersolutions of ComplexHessianEquations, OptimalControlAndHamiltonJacobi and HamiltonJacobiAndConservationLaws are other notions (subsolutions of a Laplacian, viscosity solutions of Hamilton–Jacobi equations). No declaration of `Suggested.lean` has the fully qualified name of a declaration of a roadmap I could read.

Overlap check: read ComplexHessianEquations, SingularHermitianMetricsAndL2Methods, OptimalControlAndHamiltonJacobi; nothing shared.

**Organisation.** The layers are named by their mathematics; within Layer 7 the steps stand in the order 33, 35, 36, 40, 41, 34, 37, 42 and Layer 9 (steps 38, 39) comes after Layer 8 (43–46), so neither the step order nor the folders of the source are the plan. No layer is named after a part of the source.

**Supplier citations.** EntireCurvesAndGeneralType is a design on the board (round 1, under review with changes asked in its sections 1.2 and 3.3 only); its clauses were read in that design.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 | BanachAlgebras §3.1 | yes, main | yes | characters of the disk algebra are evaluations on the closed disk; the coordinate has spectrum the closed disk |
| 7.4 | BanachAlgebras §2.3 | the addition of this package | yes | invertibility under ‖(p − q)(2p − 1)‖ < 1; path version with u in the generated subalgebra |
| 7.6 | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(iii), 4.3(b)(iv), 4.5(d)(ii) | yes, board design | yes | frames span T_y; \|ω\| ≤ b·FS |
| 7.7 | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(i), 4.5(d)(ii) | yes, board design | yes | ω(y; ·) is a Hermitian form |
| 7.8 | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iv) | yes, board design | yes | dim T_y = n + 1 |
| 7.9 | EntireCurvesAndGeneralType §§3.1(b)(iii), 4.3(b)(iii) | yes, board design | yes | ∫_D ∂g = π·m(conj(z)·g) |
| 8.1 | EntireCurvesAndGeneralType §§4.2(a), 4.3(b)(ii), 4.3(b)(iv), 4.5(d)(ii) | yes, board design | yes | polynomial fields spanning T_y |
| 8.2 | EntireCurvesAndGeneralType §§4.1, 4.5 | yes, board design | yes | |
| 8.3 | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(iii), 4.4, 4.5(d)(i), 4.5(d)(ii) | yes, board design | yes | compact unit slice; K continuous on pts |
| 8.4 | EntireCurvesAndGeneralType §§4.2(a), 4.4, 4.5(d)(iv) | yes, board design | yes | Jensen identity for frames on the closed disc |
| 8.6, 8.7 | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(i), 4.3(b)(ii) | yes, board design | yes | |
| 9.1, 9.2 | EntireCurvesAndGeneralType §§3.2(c)(iii), 4.2(a), 4.5(d)(ii), 4.5(d)(iv) | yes, board design | yes | the eventual form of normal families covers the sequence X_k |
| 10.1, 10.2 | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iv), 4.6(e) | yes, board design | yes | the hypotheses of (e) hold with the bound N·T |
| 10.3 | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(ii), 4.5(d)(i), 4.5(d)(iii) | yes, board design | yes | |
| 10.5 | EntireCurvesAndGeneralType §§3.1(b)(ii), 3.1(b)(iii), 4.2(a) | yes, board design | yes | |
| 11.1 | EntireCurvesAndGeneralType §§4.2(a), 4.4, 4.5(d)(iv) | yes, board design | yes | Gram ≤ \|y\|^(2(n+1))·(S/n)^n; K ≥ 0 |
| Scope | StableHomotopyKTheory §4.29; ToeplitzOperators §2.3; PositiveDefiniteSequencesAndToeplitzForms §4.1 | yes, main | yes | boundaries only, nothing consumed |

**Adversarial table.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.1 classes | z^k; (z, z); Σ z^(2^j)/j²; T < 0 | ∫\|kz^(k−1)\|² = πk; sup-norm π against Euclidean 2π; π·Σ 2^j/j⁴ = ∞; ‖f‖ ≤ T < 0 impossible | holds | none |
| (33) | route with a = 0, s = 1; L = 0; X = (1, z); X = (1, Rz) | ℓ² ≤ 2πE/(k·log 2) ≤ 1/16; ‖X(0)‖ ≥ m(e^(−1/4) − 1/4) = 0.529m; ratio ≤ 4^(k+2)ℓ²; L = 0 gives k = 1, X constant; E = π·log 2, left side 1 ≤ c·π·log 2 with c ≥ 128π/log 2; R²/(π·log(1 + R²)) unbounded | holds, no dimension enters | none |
| (35)(i), Lean | m = 0; m = 1, f = z − λ | hypothesis false on the nonempty disc, vacuous; unit iff \|λ\| > 1 | holds | none |
| (36)(ii), 7.4 Checks | P = [[1, z], [0, 0]] | u = [[1, −z], [0, 1]], P·u = diag(1, 0) = u·P(0); u = 1 − p − q + 2qp = 1 − (p − q)(2p − 1) | holds | none |
| BanachAlgebras §2.3 Checks | p = diag(1, 0), q = [[1, z], [0, 0]]; q = 1 | (p − q)(2p − 1) = [[0, z], [0, 0]], norm \|z\|; for q = 1 it is diag(0, 1), norm 1, u = p singular | holds, bound sharp | none |
| (40) | Re z; 1/(z − 1/2); uniqueness | a = b = z/2; b = 2w/(2 − w), conj(b(z)) = 2/(2z − 1) on the circle; a + conj(b) = 0 forces a + b imaginary constant and a − b real constant | holds | none |
| (41) | k = 0; k = 1, H = \|1 + z/2\|²; k = 2, H = [[2, z̄], [z, 1]] | empty matrix, det = 1; U = 1 + z/2, the factor z + 1/2 vanishes at −1/2; U = [[1, 0], [z, 1]], U*U = [[1 + \|z\|², z̄], [z, 1]], UU* = [[1, z̄], [z, 2]] ≠ H | holds; route steps 3–7 followed (V*κHV = V(0)*, U*U = H) | none |
| 7.6(b), (c) | X = (1, z) in ℂ²; X = (1, 1/(1 − z)) | L·F = identity, T = π, \|X\| ≥ 1/(2π); density 1/(ρ²(1 + ρ²)) not integrable at 1 | holds | none |
| (34) | C = ℂ², K = 0, δ = φ = 0, X = (1, z), r = 1/2 | I(X_r) = −2·log(1 + r²); 2·log(8/5) = 0.940 ≤ 4(log 2)² = 1.922; c_φ = 2b/π from the two pieces of the split integral | holds | none |
| 7.8(d), (37) | conic cone, I = {3}; ℂ², X = (1, z) | J·Q = μ(μJ − J_I·adj(J_I)·J) = 0, Q = diag(1, 1, 0) at (1, 0, 0); P = [[0, 0], [−z, 1]], P² = P, U = [[1, 0], [z, 1]], B_1 = (0, 1), L_1 = (−z, 1), L·F = identity | holds | none |
| (42) | N = 1; X = (1, 1 + z) | energy 0 after normalising, loss E(X); \|X\|² = \|g + z/g\|² with g² + g⁻² = 3, loss π·log(g⁴/(g⁴ − 1)) = 0.4955; cross term ∫∂(u∂̄H) = 0; E(X) ≤ N³T³ | holds | none |
| 8.1 | y = 2e_1, V = e_2; conic at (1, 0, 0) | Gram = 4 = \|y\|⁴·FS = 16·(1/4); π_y = diag(1, 1, 0) | holds | none |
| 8.2(a), (e) | n = 0; ℂ², constants; conic | 0 < 0 false; supersolution iff δ < 2 + e^γ; iff 2 + 5δ < e^γ; three cases of the converse of (e) checked (trace nκ < n, det κ^n/∏λ_j > e^(−φ)) | holds | none |
| 8.2(b), scope sentence | ℂ², K = 0, δ = 0 | every constant is a supersolution, φ_min,0 = −∞ | "finiteness" false | R01 |
| (43) | δ = 3 on ℂ²; ψ = 1 − η + η·log(\|w\|²/\|y\|²) | b = 1, constants γ > 0, sharp; constant 1 a supersolution for δ′ < 2 + e = 4.72; η + log(1 + η): 0.9998 at 0.557, 1.070 at 0.6 | holds | C04 (wording) |
| 8.4(c), (d) | ℂ²; ℂ² at levels 2 and 0; N = 1 | FS(x; Rv) = R²\|v\|²/\|x\|² unbounded; ω_(2,0) = 0, A = 0; I = −2·log(1 + R²) unbounded below; for N = 1, Φ harmonic, A = 0, D = 0 | holds | none |
| (45) | c = 1; c = \|y_1\|²/\|y\|², X = (1, t) | Lev = FS(η; η′) ≥ 0; Lev(log f) = −1/(1 + \|z\|²)² = −FS(X; X′), so β ≥ 1 | holds | none |
| (44), (46) | ℂ², δ = 0, φ = γ; X = (1, z)/√2 | \|b_1^⊥\|² = e^(−γ), ω = −2e^(−γ) ≤ 1, Gram = e^(−γ); Gram(X, b_1) = s²/2 at every z, FS(X; zb_1) = 2s²\|z\|²/(1 + \|z\|²)², radial derivative 0 at 1 | holds | none |
| 9.1, (38) | X_R = (1, Rz); steps 2–5; N = 1 | J_ε = R² + (2 − επ)·log(1 + R²) → ∞; I ≥ −A − 2b; E(X_k) ≤ (D + A₁ + 1)/ε; Σ ε_k·E(X_k) ≤ 2(D + A₁); on ℂ the constant disc is a maximiser with I = 0 ≤ D | holds | none |
| (39) | route; X = (1, log(1 − z)) | log(1/r) ≤ 2(1 − r) on [1/2, 1); B(a, (1 − \|a\|)/2) ⊆ {\|z\| > (3\|a\| − 1)/2}; μ = 6cκ; ∫dρ/(ρ(1 + log²ρ)) < ∞ and X unbounded | holds | none |
| 10.1 | X = (1, z), V = (1, 0); V = gX; Cauchy bound | integrand (1 − s)/(1 + s)³ = [(1 − 4s + s²) + 2s + 2s(1 − s)]/(1 + s)⁴; wrong order of ⟪·,·⟫ gives 4(Re z)²/(1 + \|z\|²) ≠ 0; 8√N·T\|t\|² ≤ 4ρ√N·T\|t\| for \|t\| < ρ/2 | holds | none |
| (48) | ℂ^(n+1); derivative at z = 0 | \|tV\| < 1/(NT) ≤ \|X\|; V′(0) tangent because V(0) = 0, so Y_t′(0) = X′(0) + tV′(0) | holds | none |
| (49), (50) | X = (1, 0), V = (0, z) | I(Y_t) = −2·log(1 + \|t\|²), m(ω(X; V)) = −2, holds for s² ≤ η and fails for η = 0; E(Y_t) = π·log(1 + \|t\|²) ≤ s²(π + η) | holds | none |
| (51) | X = (1, z)/√2, V = (1, 0); N = 1 | Q = π/2 = 0 + π/3 + π/6 ≤ π·log 2 = 2.18; ∫\|∂p − a′\|² = ∫\|∂̄p\|² − ∫\|b′\|²; Q = 0 for a = V/X | holds | none |
| (52) | steps 4–7 | mean of FS(u + tv) over \|t\| = s is FS(u) + s²FS(v); S ≤ n + ε(A₄₆(1 + E) + 2nA₄₆⁺E) + η; n·log(S/n) ≤ S − n; n = 0 excluded since X(0) ∈ pts | holds | none |
| (53), Lean | pts empty; n = 0; ℂ², δ = 0 | hypothesis x ∈ pts false; no supersolution when pts is nonempty; no point of ℂ² has a derivative bound, consistent with constants → −∞ | holds | none |
| Summary, supersolutions | ℂ², δ = 3, φ = 1/2, \|y\| = 1/2 | 8.2(a) holds (3 < 3.65); the Summary's wording needs FS > 9.7 and FS < 1 | wording differs from 8.2(a) | C02 |

## Not verifiable

- AAC26, AnalyticStepProofs/SphereContinuousOn.lean (proof of step 40) and AnalyticStepProofs/IsClosedSpace.lean (proof of step 39): the manifest records that the sources service refused both files as not a document. The statements of the two steps were read in Regular.lean (lines 78–83), and the README's routes for (39) and (40) were checked in full here, so no statement rests on the unread files.
- EntireCurvesAndGeneralType: not on main, not an open pull request, not in the merge order; its only text is a board design at its first round. Its cited clauses were read there and each states what is used, but they can still change before that roadmap is accepted.
- The routes marked T2 ((41) for k ≥ 2, (44), (45), (46), (48), (50)) were followed as outlines; the computations they leave to the source development were not redone beyond the worked examples in the table.

## Source issues

- none

## For the human reviewers

- Order: every layer consumes EntireCurvesAndGeneralType §§3.1–4.6, a roadmap that exists only as a board design under review (changes asked in its sections 1.2 and 3.3); this package cannot be ported before that roadmap has a text on main or an open pull request.
- Licence: `Suggested.lean` restates `Cone` and `Cone.pts` with the names and statements of AAC26, HyperbolicCones/Cone.lean (Apache-2.0, repository AndrewVSutherland/alpoge-anon-claude), and three lines coincide; the manifest says no line is reused (C01).
- Not tested: two proof files of AAC26 (steps 39 and 40) could not be read through the sources service; their statements were read elsewhere.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6db0d8dbf8165b70e18e814f0ed7af3ce5c2857a", "job": "REV-PKG-EntireCurvesAndGeneralTypePartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
