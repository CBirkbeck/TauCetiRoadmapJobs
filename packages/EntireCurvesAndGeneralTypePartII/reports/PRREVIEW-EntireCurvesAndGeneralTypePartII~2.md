# Review of EntireCurvesAndGeneralTypePartII (pull request #7261 at dee4234)
**Verdict:** accepted

**Summary.** Accepted: this review raises no new finding. The folder is unchanged since the previous review, and its one finding (the base roadmap EntireCurvesAndGeneralType is not in the repository) is on record as deferred and still stands, so the pull request cannot merge before that roadmap does. The mathematics was recomputed: the 15 sampled statements agree with the source, every Check recomputes, the six Lean theorems elaborate at the README's generality and none closes in one tactic. There is one small correction, to a sentence of the description, and no format note. A licence question and the order of merging are left to the human reviewers.

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 — repaired: the description now reads "That roadmap is not yet in the repository, neither on main nor in an open pull request, and it is not in the merge order; it must merge before this pull request", and names Parts III and IV as "consumers, not prerequisites".

## C01 — The description says the diff outside the folder has no path, while the pull request adds a section to BanachAlgebras

A reader of the validation paragraph concludes that nothing but the roadmap's own folder changes. Its sentence on the diff outside the folder says that this diff "has 0 path(s)". A pull request may change only its roadmap's folder and the sections it adds to a supplier, so a reader relies on this sentence to know which other roadmaps are touched. The pull request changes four files, and one of them is `TauCetiRoadmap/BanachAlgebras/README.md` (30 added lines, the new §2.3), as the description's own paragraph on supplier additions says.

Text that would be right: "outside the roadmap folder the diff changes only `TauCetiRoadmap/BanachAlgebras/README.md`, where it adds §2.3".

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed (README / recomputed) | result | change |
| --- | --- | --- | --- | --- |
| (33) 7.2 | X = (1, z); X_R = (1, Rz); the route's constant; L < 0 in Lean | E = π·log 2, 1 ≤ c·E; R²/(π·log(1 + R²)) → ∞; ℓ² ≤ 1/16, e^(−1/4) − 1/4 = 0.529 > 1/2; vacuous | true | none |
| (35) 7.3 | (z, 1 − z); 1 − z at 1; z − λ; m = 0 in Lean | g = (1, 1); fails on 𝕋; invertible iff \|λ\| > 1; hypothesis empty, the closed disc has points | true | none |
| (36) 7.4 | P(z) = [[1, z], [0, 0]] | u = [[1, −z], [0, 1]]; P·u = u·P(0) = [[1, 0], [0, 0]]; u = 1 − (p − q)(2p − 1) | true | none |
| (40) 7.5 | Re z; 1/(z − 1/2); a + conj b = 0 | a = b = z/2; conj b = 2/(2z − 1) on 𝕋; a + b ∈ iℝ, a − b ∈ ℝ give (κ, −conj κ) | true | none |
| (41) 7.5 | k = 1, \|1 + z/2\|²; k = 2; route steps 2, 5, 7; uniqueness | z + 1/2 vanishes at −1/2; UU* = [[1, z̄], [z, 2]] ≠ H; norm (Λ − λ)/(Λ + λ); Σ\|Q_ij\|² = k forces Q′ = 0 | true | none |
| 7.6(b), (c) | ℂ², (1, z), (0, 1), (1, 0), (−z, 1); (1, 1/(1 − z)) | duality holds, T = π, \|X\| ≥ 1 ≥ 1/(2π); density 1/(\|1 − z\|²(1 + \|1 − z\|²)) not integrable | true | none |
| (34) 7.7 | ℂ², K = δ = φ = 0, X = (1, z), r = 1/2 | I(X) = −8·(log 2)/4 = −2·log 2; 2·log 1.6 = 0.940 ≤ 4(log 2)² = 1.922 | true | none |
| 7.8 (d), (37) | conic at (1, 0, 0); ℂ², X = (1, z) | J·Q = 0, Q = diag(1, 1, 0); P² = P, P·X = 0, U = [[1, 0], [z, 1]], L_1 = (−z, 1) | true | none |
| (42) 7.9 | N = 1; ℂ², X = (1, 1 + z) | E(e^h·X) = 0; g² + g⁻² = 3; π·log(g⁴/(g⁴ − 1)) = 0.4955; E ≤ N³T³ | true | none |
| 8.2(a), (e) | ℂ², K = 0, φ = γ; n = 0; conic | supersolution iff δ < 2 + e^γ; sum over no index is 0, not < 0; (1 + δ)·4 − (2 − δ) = 2 + 5δ | true | none |
| (43) 8.3 | δ = 3, γ = 1; (iv) with ψ = 1 − η + η·log(\|w\|²/\|y\|²) | b = 1, bound sharp; levels δ′ < 2 + e; η + log(1 + η): 0.9998 at 0.557, 1.070 at 0.6 | true | none |
| (44) 8.6 | ℂ², δ = 0, φ = γ, c = e^(−γ)·1 | condition gives \|det(y, b_1)\|² = e^(−γ) = Gram; ω = −2e^(−γ) ≤ 1 | true | none |
| (38) 9.2 | ε_k = η·2^(−k−1); J_ε(X_k) ≥ −1 | Σ (ε_k/2)·E(X_k) ≤ D + A₁; ε_k ≤ η/2; ε·E ≤ D + A₁ + 1; I ≥ −A − 2b | true | none |
| (48) 10.2 | ℂ^(n+1), Y_t = X + tV; chart bound N·T | \|tV\| < 1/(NT) ≤ \|X\| for \|t\| < 1/(N^(3/2)T²); \|L_a·V\| ≤ N·T² | true | none |
| (49) 10.3 | Y_t = (1, tz) | ∫ (2/π)·log(s/\|t\|) dA = s²; −2·log(1 + s²) ≤ s²(−2 + η) for s² ≤ η; fails for η = 0 | true | none |
| (51) 10.5 | X = (1, z)/√2, V = (1, 0) | Q = π/2 = 0 + π/3 + π/6 ≤ π·log 2 = 2.18; ∫\|∂p − a′\|² = ∫\|∂̄p\|² − ∫\|b′\|² | true | none |
| (52) 11.1 | S = n; the constant A; step 4 mean | (S/n)^n = 1; (2n + 1)·max(A₄₆, 0) bounds the sum; cross terms of the Hermitian form average to 0 | true | none |
| (53) 11.2 | ℂ², K = δ = 0; local model λ > 2; n = 0 in Lean | no point has D; I = 2·log(λ/2) ≤ λ, φ(0) = log(2/λ) ≥ −λ; hypothesis false, vacuous | true | none |
| 10.1 identity | X = (1, z), V = (1, 0), a = 0 | both sides (1 − s)/(1 + s)³; right side sums to (1 − s²)/(1 + s)⁴ | true | none |
| BanachAlgebras §2.3 | p = diag(1, 0), q = [[1, z], [0, 0]]; q = 1 | norm \|z\|, u = [[1, −z], [0, 1]]; norm 1, u = p singular | true | none |
| C01, description | files changed against main | description: 0 paths outside the folder / 1 path, BanachAlgebras/README.md | false sentence | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.3 (35) | BanachAlgebras §3.1 | main | yes: characters of the disc algebra are evaluations on the closed disc | |
| 7.4 (36) | BanachAlgebras §2.3 | this pull request (supplier addition) | yes: invertible intertwiner under ‖(p − q)(2p − 1)‖ < 1; path version | |
| 7.6(b) | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iii), 4.3(b)(iv) | board design only | yes | D01 |
| 7.6(c) | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.5(d)(ii) | board design only | yes | D01 |
| 7.7 (34) | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(i), 4.5(d)(ii) | board design only | yes | D01 |
| 7.8(d) | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iv) | board design only | yes | D01 |
| 7.8 (37) | EntireCurvesAndGeneralType §4.3(b)(iv) | board design only | yes | D01 |
| 7.9 (42) | EntireCurvesAndGeneralType §§3.1(b)(iii), 4.3(b)(iii) | board design only | yes | D01 |
| 8.1 | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(ii) | board design only | yes | D01 |
| 8.1(f) | EntireCurvesAndGeneralType §§4.3(b)(ii), 4.3(b)(iv) | board design only | yes | D01 |
| 8.2(a) | EntireCurvesAndGeneralType §§4.1, 4.5 | board design only | yes | D01 |
| 8.3 (43) | EntireCurvesAndGeneralType §§4.2(a), 4.3(b)(i), 4.3(b)(iii), 4.4, 4.5(d)(i), 4.5(d)(ii) | board design only | yes | D01 |
| 8.4(c) | EntireCurvesAndGeneralType §4.2(a) | board design only | yes | D01 |
| 8.4(d) | EntireCurvesAndGeneralType §§4.4, 4.5(d)(iv) | board design only | yes | D01 |
| 8.6 (44) | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(ii) | board design only | yes | D01 |
| 8.7 (46) | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(i) | board design only | yes | D01 |
| 9.1 | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(ii) | board design only | yes | D01 |
| 9.2 (38) | EntireCurvesAndGeneralType §§3.2(c)(iii), 4.5(d)(i), 4.5(d)(ii), 4.5(d)(iv) | board design only | yes | D01 |
| 10.1 | EntireCurvesAndGeneralType §4.1 | board design only | yes | D01 |
| 10.2 (48) | EntireCurvesAndGeneralType §§4.3(b)(iv), 4.6(e) | board design only | yes: chart bounds ‖y‖_∞ ≤ T, T·‖y‖_∞ ≥ 1 cover the bound N·T | D01 |
| 10.3 (49) | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(ii), 4.5(d)(i), 4.5(d)(iii) | board design only | yes | D01 |
| 10.5 (51) | EntireCurvesAndGeneralType §§3.1(b)(ii), 3.1(b)(iii), 4.2(a) | board design only | yes | D01 |
| 11.1 (52) | EntireCurvesAndGeneralType §§4.2(a), 4.4, 4.5(d)(iv) | board design only | yes | D01 |

- Source locators: the 15 sampled targets read in AAC26 at commit 91ea0fd. Regular.lean: step 33 (AAC26 line 53), 34 (line 58), 35 (line 63), 36 (line 66), 37 (line 71), 42 (line 90), 44 (line 94), 48 (line 116), 49 (line 119), 51 (line 135), 52 (line 140), 53 (line 145). Cone.lean: the two classes, framed and admissible discs, supersolutions and their infimum, deformations, the adapted metric. Brody.lean: step 43. Matrix.lean: the projector family. The step numbers are the field order of BirationalData.lean (field 33 to field 53). The notes "stated there for ℂ^N", "which states existence", "which states the inequality" and "with A existential" all hold. The source's vectors carry the supremum norm, as the README's ‖·‖_∞.
- Library declarations opened at the pins: `TauCeti.fubiniStudyHermitian` with its value on (v, v) and its positivity (FubiniStudy.lean, factor 1/(π‖z‖⁴)); `TauCeti.re_leviForm_apply` and `TauCeti.leviForm_comp_apply` (LeviForm/Basic.lean); `TauCeti.intertwiner` and `IsIdempotentElem.intertwiner_mul` (Idempotent/Pair.lean); `TauCeti.discAlgebra`, `TauCeti.mem_discAlgebra_iff`, `TauCeti.isClosed_discAlgebra` and the completeness instance (DiscAlgebra.lean); `TauCeti.norm_blockToeplitz_le`, `TauCeti.inner_blockToeplitz_apply` (Hardy/Block/Toeplitz.lean); `AnalyticOnNhd.exists_complexification_pi` (Complexification/Neighborhood.lean). Each of the 64 library names in the README is declared at the pins. No pinned declaration states any of the six theorems.
- Cross-roadmap citations resolved: BanachAlgebras §3.1 on main and §2.3 in this pull request; the 15 sections of EntireCurvesAndGeneralType in its design on the job board (D01); the boundary citations PositiveDefiniteSequencesAndToeplitzForms §4.1, ToeplitzOperators §2.3, StableHomotopyKTheory §4.29, NoncommutativeGeometry N2 and OperatorKTheory §1.1 on main.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. Copies with `simp`, `rfl` and `infer_instance` in place of each `sorry` leave all six theorems open. The elaborated types of the three theorems on cones and of (33) were compared with the README: no binder lost, `(n + 1 − δ)` is real.
- Automatic checks: all pass on this head. Dependency check output: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`, no UPWARD or CYCLE line; it does not see the edge to EntireCurvesAndGeneralType, which is in no checkout (D01).
- Overlap check: read ComplexHessianEquations (main and its two open revisions) and SingularHermitianMetricsAndL2Methods (main); nothing shared. A search by object over main and the open heads found no other owner of the matrix factorisation on the circle, the Bezout identity of the disc algebra, similar nearby idempotents (StableHomotopyKTheory §4.29 uses them inside a route only) or supersolutions on a cone.
- Downstream use: (53), the supersolution bound (Summary; EntireCurvesAndGeneralTypePartIV), 8 clauses: cone → EntireCurvesAndGeneralType §4.1, restated as `Cone`; curvature field → §4.4, `Cone.IsCurvatureField`; δ ≥ 0 → hypothesis; supersolution → 8.2(a) `Cone.IsSupersolution` with `omega`; x ∈ pts → `Cone.pts`; derivative bound → 8.4(c) `Cone.HasDerivativeBound`; envelope condition → 8.4(d) `Cone.EnvelopeCondition` with `potential` and `Real.circleAverage`; conclusion → `Cone.supersolution_bound`.
- Downstream use: 8.2(b) with (43)(i) (Parts III and IV), 3 clauses: supersolutions → 8.2(a); the infimum in [−∞, +∞] → 8.2(b), README only; finiteness for n ≥ 1 → (43)(i). Downstream use: (41) as (46) uses it, 5 clauses: real-analyticity on 𝕋 → `AnalyticOnNhd ℝ`; positivity → `Matrix.PosDef`; holomorphy near 𝔻̄ → `AnalyticOnNhd ℂ`; det U ≠ 0 → `Matrix.det`; uniqueness → `Matrix.unitaryGroup`.

Source independence: 20 passages compared with 1 source (AAC26: Regular.lean, Cone.lean, Brody.lean, Matrix.lean, BirationalData.lean): the 15 sampled locators, the Sources convention, the routes of (35) and (41), the Remark of 8.2 and the module docstring of `Suggested.lean`; none shared, the source being Lean code without prose. Largest share AAC26, 32 of 32 locators. Contents compared with AAC26's step order: independent (Layer 9, steps 38–39, follows Layer 8, steps 43–46; Layer 7 groups 40–41 with 33–37 and 42).

Research link: Layers 7–11 state steps 33–53 of the Alpöge–Anonymous–Claude development (2026), the analytic estimate in its proof that a projective variety over k ⊆ ℂ has function field of general type when its punctured cone carries only entire curves with pairwise proportional values. This rests on the README Summary and on AAC26 Regular.lean and BirationalData.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), by source: the headlines (33), (38), (41), (53) and all central notions are steps 33–53 and definitions of project 04 of the Alpöge–Anonymous–Claude repository, read at commit 91ea0fd; this meets the published-mathematics, personal-mathematics and importance tests. Field: complex analysis. No author match. Lowest rung: pinned Tau Ceti.

## Not verifiable

- The proof files the README names beside each step (for example AH/AnalyticStepProofs/LogLogPos.lean) were not read through; the statements they prove were read in Regular.lean, Cone.lean, Brody.lean and Matrix.lean.
- EntireCurvesAndGeneralType was read in its design on the job board, not in the repository; that text can still change.

## Source issues

- none

## For the human reviewers

- Merge order: every layer cites EntireCurvesAndGeneralType, which is not on main, not an open pull request and not in the merge order (deferred finding D01). This folder is ready, and the pull request must wait for that roadmap.
- Licence: `Cone` (fields `eqn`, `smooth`), `Cone.pts` and the statement shapes of `exists_sq_mul_norm_deriv_sq_div_le`, `Cone.exists_isMaximiser` and `Cone.supersolution_bound` follow AAC26 HyperbolicCones/Cone.lean and Regular.lean (AndrewVSutherland/alpoge-anon-claude, 91ea0fd). The README records Apache-2.0.
