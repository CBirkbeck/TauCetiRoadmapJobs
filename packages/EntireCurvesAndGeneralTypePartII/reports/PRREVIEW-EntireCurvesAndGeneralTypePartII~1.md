# Review of EntireCurvesAndGeneralTypePartII (pull request #7261 at dee4234)
**Verdict:** needs changes

**Summary.** Changes are needed for one structural reason, not a mathematical one. This roadmap is a Part II whose base, EntireCurvesAndGeneralType, is not on main, is not a roadmap pull request and is not in the merge order. Every layer's supplier citations therefore point at a roadmap that does not exist in the repository, and the pull request cannot merge first, although its description says it can. The mathematics checked out: all 15 sampled locators match the source, every Check and worked example recomputes, `Suggested.lean` elaborates with the six headline results at the README's generality, and the BanachAlgebras §2.3 addition is correct. There is one small correction (the description's dependency sentence), no format notes, and one licence question for the human reviewers.

## R01 (P1) — Every layer rests on EntireCurvesAndGeneralType, which is neither on main, nor a roadmap pull request, nor in the merge order, so the roadmap's supplier citations resolve nowhere in the repository

If this pull request merges as its description allows ("can merge as soon as it is approved"), main gains a Part II whose prerequisites are in no roadmap a reader or implementer can open. Those prerequisites are cones and frames, curvature fields, ω_(δ,φ), Φ_(δ,φ), the Green integral and Jensen identity, normal families and uniform charts. The merge order cannot place the edge either. The dependency check reports "0 problem(s)" only because it finds no roadmap of that name to compare against.

How I know: EntireCurvesAndGeneralType is absent from the content repository's main (f08197e) and from the heads of the 416 open roadmap pull requests. The merge order lists EntireCurvesAndGeneralTypePartII, PartIII and PartIV but not Part I. Its only text is a design submitted on the project's job board, whose design review asked for changes. I read that design at its head. Every section cited here exists there and states what is used: §§3.1(b), 3.2(c)(iii), 4.1, 4.2(a), 4.3(b)(i)–(iv), 4.4, 4.5(d)(i)–(iv) and 4.6(e). So the content is sound, but it is owned by nothing in the repository. The citations run through all five layers: the needs lines of 7.6(b) (line 147), (38) (line 405) and (52) (line 551), the Dependencies of every layer (for example line 217), the Summary (line 14) and the supplier contracts (line 635). The restated carriers of `Suggested.lean` cite them too (its module docstring, "the base roadmap EntireCurvesAndGeneralType defines").

Smallest change: merge the base first. Open EntireCurvesAndGeneralType as a roadmap pull request once its design is accepted, and place it before this roadmap in the merge order. Name it in this pull request's description as a pull request that must merge first, and hold this one until then. No README edit is needed if the base keeps the section numbers its design gives them. Recheck these citations against the base as it is opened.

## C01 — The description says everything named in the README other than roadmaps on main is a consumer, while the README's main supplier is not on main

The dependency paragraph says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." EntireCurvesAndGeneralType is named throughout as the supplier of Layers 7–11 and is not on main (R01). Text that would be right: "Roadmaps on main are cited by name, and so is EntireCurvesAndGeneralType, the first part of the family. It is not yet in the repository and must merge before this pull request. EntireCurvesAndGeneralTypePartIII and EntireCurvesAndGeneralTypePartIV are consumers." The merge-order paragraph will follow once the base is in the merge order.

## Verified sound

| statement | instances tried | values computed (README / recomputed) | result | change |
| --- | --- | --- | --- | --- |
| 7.1 classes 𝒟, 𝒜_T | z^k; (z, z) ∈ ℂ²; Σ z^(2^j)/j² | ∫\|kz^(k−1)\|² = πk; ‖·‖_∞ gives π, Euclidean 2π; π·Σ 2^j/j⁴ = ∞ | true | none |
| (33) 7.2 | X = (1, z); X_R = (1, Rz); the constant c(L) | E = π·log 2, 1 ≤ c·E; R²/(π·log(1 + R²)) → ∞; ℓ² ≤ 1/16 so 4^(k+2)ℓ² ≤ c(L)·E | true | none |
| (35) 7.3 | (z, 1 − z); 1 − z at z = 1; z − λ | g = (1, 1); fails on 𝕋; invertible iff \|λ\| > 1 (BanachAlgebras §3.1) | true | none |
| (36) 7.4 | P(z) = [[1, z], [0, 0]] | u = [[1, −z], [0, 1]]; P·u = u·P(0) = [[1, 0], [0, 0]]; u = 1 − (p − q)(2p − 1) | true | none |
| (40) 7.5 | Re z; 1/(z − 1/2); uniqueness | a = b = z/2; b = 2w/(2 − w) gives 2/(2z − 1) on 𝕋; α + β ∈ iℝ, α − β ∈ ℝ give (a + κ, b − conj κ) | true | none |
| (41) 7.5 | k = 1, \|1 + z/2\|²; k = 2, [[1 + \|z\|², z̄], [z, 1]]; k = 0 | U = 1 + z/2 (z + 1/2 vanishes at −1/2); U*U = H, UU* = [[1, z̄], [z, 2]] ≠ H on 𝕋 | true | none |
| 7.6(b), (c) | ℂ², (1, z), (0, 1), (1, 0), (−z, 1); (1, 1/(1 − z)) | duality holds, T = π, \|X\| ≥ 1 ≥ 1/(2π); density 1/(\|1 − z\|²(1 + \|1 − z\|²)) not integrable at 1 | true | none |
| (34) 7.7 | ℂ², K = δ = φ = 0, X = (1, z), r = 1/2 | I(X_r) = −2·log(1 + r²); 2·log 1.6 ≈ 0.940 ≤ 4(log 2)² ≈ 1.922 | true | none |
| 7.8 (d), (37) | conic y_1y_3 − y_2² at (1, 0, 0); ℂ², X = (1, z) | Q = diag(1, 1, 0); P = [[0, 0], [−z, 1]], U = [[1, 0], [z, 1]], L_1 = (−z, 1) | true | none |
| (42) 7.9 | N = 1; ℂ², X = (1, 1 + z) | E(e^h·X) = 0; \|X\|² = \|g + z/g\|² on 𝕋; ∫\|∂H\|² = π·log(g⁴/(g⁴ − 1)) ≈ 0.4955 | true | none |
| 8.1 | ℂ², y = 2e_1, V = e_2; conic at (1, 0, 0) | Gram = 4 = 16·(1/4); FS(y; e_2) = 1, π_y = diag(1, 1, 0) | true | none |
| 8.2(a), (e) | ℂ², K = 0, φ = γ; n = 0; conic | supersolution iff δ < 2 + e^γ; n = 0 impossible (Lean probe proves it); (1 + δ)·4 − (2 − δ) = 2 + 5δ | true | none |
| (43) 8.3 | δ = 3, γ = 1; (iv) with ψ = 1 − η + η·log(\|w\|²/\|y\|²) | b = 1, bound sharp; levels δ′ < 2 + e; η + log(1 + η): 0.9998 at 0.557, 1.070 at 0.6 | true | none |
| (45) 8.5 | c = 1; c = \|y_1\|²/\|y\|², X = (1, t), η = 1 | Lev log\|η\|² = FS(η; η′) ≥ 0; Lev log f = −1/(1 + \|z\|²)² = −FS, so β ≥ 1 | true | none |
| (44) 8.6 | ℂ², δ = 0, φ = γ, c = e^(−γ)·1 | condition gives \|det(y, b_1)\|² = Gram = e^(−γ); ω = −2e^(−γ) ≤ 1 | true | none |
| (46) 8.7, Examples | X = (1, z)/√2, b_1 = (0, s), s² = 2e^(−γ) | Gram = s²/2 = e^(−γ) on 𝔻̄; FS = e^(−γ) on 𝕋; d/dr of 2s²r²/(1 + r²)² at 1 is 0 | true | none |
| 9.1 | ℂ², x = e_1, X_R | J_ε(X_R) = R² + (2 − επ)·log(1 + R²) → ∞ | true | none |
| (38) 9.2 | ε_k = η·2^(−k−1) | Σ (ε_k/2)·E(X_k) ≤ D + A₁ forces ε_k·E(X_k) → 0; ε_k ≤ η/2 | true | none |
| (39) 9.3 | (1, log(1 − z)) | density ≤ 1/(ρ²(1 + log²ρ)), ∫ dρ/(ρ(1 + log²ρ)) < ∞; X unbounded near 1 | true | none |
| 10.1 | X = (1, z), V = (1, 0), a = 0; reversed p | both sides (1 − s)/(1 + s)³; reversed order gives 4(Re z)²/(1 + \|z\|²) | true | none |
| (48) 10.2 | ℂ^(n+1), Y_t = X + tV | \|tV\| < 1/(NT) ≤ \|X\| for \|t\| < 1/(N^(3/2)T²) | true | none |
| (49) 10.3 | Y_t = (1, tz) | −2·log(1 + s²) ≤ s²(−2 + η) for s² ≤ η; fails for η = 0 | true | none |
| (51) 10.5 | X = (1, z)/√2, V = (1, 0) | Q = π/2 = 0 + π/3 + π/6 ≤ π·log 2 ≈ 2.18 | true | none |
| (52) 11.1 | S = n; constant A | (S/n)^n = 1, n·log 1 = 0; A₄₆(1 + E) + 2n·max(A₄₆, 0)·E ≤ (2n + 1)·max(A₄₆, 0)(1 + E) | true | none |
| (53) 11.2 | ℂ², K = δ = 0; local model λ > 2 | every constant a supersolution, no point has D; I = 2·log(λ/2) ≤ λ, φ(0) = log(2/λ) ≥ −λ | true | none |
| BanachAlgebras §2.3 | p = [[1, 0], [0, 0]], q = [[1, z], [0, 0]]; q = 1 | norm \|z\|, u invertible for all z; norm 1, u = p singular, traces 1 ≠ 2 | true | none |
| R01 citations | main, 416 open heads, merge order, board | absent from main, open heads and order; present only in an unaccepted board design | finding | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.3 (35) | BanachAlgebras §3.1 | main | yes: disc-algebra characters are evaluations on 𝔻̄; coordinate spectrum 𝔻̄ | |
| 7.4 (36) | BanachAlgebras §2.3 | this pull request (supplier addition) | yes: invertible intertwiner under ‖(p − q)(2p − 1)‖ < 1; path version | |
| 7.6(b) | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iii), 4.3(b)(iv) | board design only | yes | R01 |
| 7.6(c) | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.5(d)(ii) | board design only | yes | R01 |
| 7.7 (34) | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(i), 4.5(d)(ii) | board design only | yes | R01 |
| 7.8(d) | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iv) | board design only | yes | R01 |
| 7.8 (37) | EntireCurvesAndGeneralType §4.3(b)(iv) | board design only | yes | R01 |
| 7.9 (42) | EntireCurvesAndGeneralType §§3.1(b)(iii), 4.3(b)(iii) | board design only | yes | R01 |
| 8.1 | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(ii) | board design only | yes | R01 |
| 8.1(f) | EntireCurvesAndGeneralType §§4.3(b)(ii), 4.3(b)(iv) | board design only | yes | R01 |
| 8.2(a) | EntireCurvesAndGeneralType §§4.1, 4.5 | board design only | yes | R01 |
| 8.3 (43) | EntireCurvesAndGeneralType §§4.2(a), 4.3(b)(i), 4.3(b)(iii), 4.4, 4.5(d)(i), 4.5(d)(ii) | board design only | yes | R01 |
| 8.4(c) | EntireCurvesAndGeneralType §4.2(a) | board design only | yes | R01 |
| 8.4(d) | EntireCurvesAndGeneralType §§4.4, 4.5(d)(iv) | board design only | yes | R01 |
| 8.6 (44) | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(ii) | board design only | yes | R01 |
| 8.7 (46) | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(i) | board design only | yes | R01 |
| 9.1 | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(ii) | board design only | yes | R01 |
| 9.2 (38) | EntireCurvesAndGeneralType §§3.2(c)(iii), 4.5(d)(i), 4.5(d)(ii), 4.5(d)(iv) | board design only | yes | R01 |
| 10.1 | EntireCurvesAndGeneralType §4.1 | board design only | yes | R01 |
| 10.2 (48) | EntireCurvesAndGeneralType §§4.3(b)(iv), 4.6(e) | board design only | yes | R01 |
| 10.3 (49) | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(ii), 4.5(d)(i), 4.5(d)(iii) | board design only | yes | R01 |
| 10.5 (51) | EntireCurvesAndGeneralType §§3.1(b)(ii), 3.1(b)(iii), 4.2(a) | board design only | yes | R01 |
| 11.1 (52) | EntireCurvesAndGeneralType §§4.2(a), 4.4, 4.5(d)(iv) | board design only | yes | R01 |

- Source locators: 15 sampled targets checked against AAC26 at commit 91ea0fd: HyperbolicCones/Regular.lean (steps 33, 35, 37, 39, 42, 44–46, 48, 49), HyperbolicCones/Cone.lean (the classes, the framed and admissible discs, Gram and FS, supersolutions and their infimum, J_ε and maximisers, the adapted metric, deformations) and HyperbolicCones/Matrix.lean (the projector family). Step numbers 30–53 were confirmed against the field order of AnalyticStepProofs/BirationalData.lean. Each statement and its "stated there for ℂ^N", "which states existence" and "which states the inequality" notes hold.
- Library declarations opened at the pins: `TauCeti.intertwiner` and `IsIdempotentElem.intertwiner_mul` (TauCeti/Algebra/Ring/Idempotent/Pair.lean); `TauCeti.discAlgebra` with its completeness instance (DiscAlgebra.lean); `TauCeti.fubiniStudyHermitian` (FubiniStudy.lean, normalised (‖z‖²⟪v, w⟫ − ⟪v, z⟫⟪z, w⟫)/(π‖z‖⁴)); `TauCeti.re_leviForm_apply` (LeviForm/Basic.lean); `TauCeti.isOpen_setOf_isUnit_intertwiner` and `TauCeti.continuousOn_inverse_intertwiner` (Operator/IdempotentRange.lean); and Mathlib `Units.oneSub` (SpecificLimits/Normed.lean). The block Toeplitz, separation-of-singularities and complexification declarations exist in the files named.
- Cross-roadmap citations resolved: BanachAlgebras §3.1 (main) and §2.3 (this addition, no duplicate in BanachAlgebras, Tau Ceti or another roadmap). There are 15 EntireCurvesAndGeneralType sections at its board design head (R01). The boundary citations PositiveDefiniteSequencesAndToeplitzForms §4.1, ToeplitzOperators §2.3, StableHomotopyKTheory §4.29, NoncommutativeGeometry N2 and OperatorKTheory §1.1 all exist on main.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. A scratch copy with `#check @` on 11 declarations matches the README. `(n + 1 − δ)` elaborates in ℝ. A probe proves that no function is a supersolution at a point when n = 0, as 8.2(a) says. The one-tactic probe found no padding: all six theorems are deep.
- Automatic checks: all passed. The dependency check prints `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`, with no UPWARD or CYCLE line. It does not see the EntireCurvesAndGeneralType edge, because that roadmap is in no checkout (R01).
- Overlap check: read ComplexHessianEquations (main, and the open bulk revisions #5417 and #5447) and SingularHermitianMetricsAndL2Methods (main); nothing shared. A search by object found no other owner of the circle factorisation of matrix functions, the disc-algebra Bezout identity, nearby idempotents or supersolutions on a cone, on main, at the open heads or in Tau Ceti.
- Downstream use: (53), the supersolution bound (Summary; EntireCurvesAndGeneralTypePartIV uses it), 8 clauses. Cone C → EntireCurvesAndGeneralType §4.1, restated as `Cone`. Curvature field K → §4.4, `Cone.IsCurvatureField`. δ ≥ 0 → hypothesis. φ a supersolution → 8.2(a) `Cone.IsSupersolution`, with ω from §4.5 (`omega`). x ∈ pts → `Cone.pts`. Derivative bound → 8.4(c) `Cone.HasDerivativeBound`, with FS = π·Re `TauCeti.fubiniStudyHermitian`. Envelope condition → 8.4(d) `Cone.EnvelopeCondition`, with `potential` and `Real.circleAverage`. Conclusion → `Cone.supersolution_bound`.
- Downstream use: 8.2(b) with (43)(i) (Parts III and IV), 3 clauses. Supersolutions → 8.2(a). The infimum in [−∞, +∞] → 8.2(b), README only. Finiteness for n ≥ 1 → (43)(i). Downstream use: (41), as used by (46), 5 clauses. Real-analyticity on 𝕋 → `AnalyticOnNhd ℝ`. Positivity → `Matrix.PosDef`. Holomorphy near 𝔻̄ → `AnalyticOnNhd ℂ … (closedBall 0 1)`. det U ≠ 0 → `Matrix.det`. Uniqueness → `Matrix.unitaryGroup`.

Source independence: 20 passages compared with 1 source (AAC26: Regular.lean, Cone.lean, Matrix.lean, BirationalData.lean): the 15 sampled locators, the Sources convention, the routes of (35) and (41), the Remark of 8.2 and the module docstring of `Suggested.lean`. None is shared; the source is Lean code without prose. Largest share AAC26, 32 of 32 locators. Contents compared with AAC26's step order (fields 33–53 of BirationalData): independent. Layer 9 (steps 38–39) follows Layer 8 (43–46), and Layer 7 groups 40–41 with 33–37 and 42.

Research link: Layers 7–11 state steps 33–53 of the Alpöge–Anonymous–Claude development (2026). They are the analytic estimate in its proof that a projective variety over k ⊆ ℂ has function field of general type when its punctured cone carries only entire curves with pairwise proportional values. This rests on the README Summary and on AAC26 Regular.lean and BirationalData.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), by source: the headlines (33), (38), (41), (53) and all central notions are steps 33–53 and definitions of project 04 of the Alpöge–Anonymous–Claude repository, read at commit 91ea0fd; this meets the published-mathematics, personal-mathematics and importance tests. Field: complex analysis. No author match. Lowest rung: pinned Tau Ceti.

## Not verifiable

- The proof-file locators (for example AH/AnalyticStepProofs/LogLogPos.lean, EvalSumGt.lean) were not opened. The statements they prove were verified in Regular.lean, Cone.lean and Matrix.lean.
- AH/HyperbolicCones/Brody.lean (step 43, outside the sample) was not opened.
- EntireCurvesAndGeneralType was read at the head of its design submission on the job board, not in the repository, so that text can still change.

## Source issues

- none

## For the human reviewers

- Licence: `Cone` (fields `eqn`, `smooth`), `Cone.pts`, and the statement shapes and binder names of `exists_sq_mul_norm_deriv_sq_div_le`, `Cone.exists_isMaximiser` and `Cone.supersolution_bound` follow AAC26 HyperbolicCones/Cone.lean and Regular.lean (AndrewVSutherland/alpoge-anon-claude, 91ea0fd). The manifest records the licence as Apache-2.0.
