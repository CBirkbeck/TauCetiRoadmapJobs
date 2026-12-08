# Review of ExplicitExpLogBounds (pull request #4798 at b381954)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine statements were recomputed (degenerate cases, grids, every Check value) and every proof route was followed step by step; none fails, none is already at the pins, and none closes with one tactic. There are three small corrections (one sentence in 4.1 about what Mathlib has on `ℂ`, one pinned Mathlib limit missing from "Already available", and a description that still speaks of a section 2.2) and two format notes, none blocking. Two questions are left for the human reviewers: the scope (an elementary toolbox whose targets cite no refereed source) and the restatement of results from an Apache-2.0 formalisation.

## C01 — On `ℂ`, Mathlib has the first bound of 4.1 but not the second: its second bound has no `1/n!`

The remark after the theorem of 4.1 (README line 267) says "On `ℂ` both bounds are pinned in Mathlib". A reader would conclude that the case `𝔸 = ℂ` of 4.1 asks for nothing. At the pin, `Complex.norm_exp_sub_sum_le_exp_norm_sub_sum` (`Mathlib/Analysis/Complex/Exponential.lean`) is the first bound, but `Complex.norm_exp_sub_sum_le_norm_mul_exp` concludes `≤ ‖x‖ ^ n * Real.exp ‖x‖`, without the factorial; the README says so itself in the remark of 1.2 (line 141) and in "Already available" (line 102, `≤ |z|ⁿ e^|z|`). At `z = 1`, `n = 3` the two differ: `e/6 = 0.453…` against `e = 2.718…`.

The smallest change: "On `ℂ` the first bound is pinned in Mathlib, and the second without the factor `1/n!` (see "Already available")."

## C02 — The scalar case of the limit of 4.3 is pinned in Mathlib and is not listed

"Already available" exists so that a user finds the pinned forms first, but it omits `Real.tendsto_one_add_div_pow_exp` and `Complex.tendsto_one_add_div_pow_exp` (`Mathlib/Analysis/SpecialFunctions/Complex/LogBounds.lean`): `(1 + t/n)ⁿ → eᵗ` for real and for complex `t`. These are the cases `𝔸 = ℝ` and `𝔸 = ℂ` of `tendsto_one_add_inv_smul_pow_exp`. The target stays (a normed algebra is strictly more); one line in "Already available", or in the remark after the theorems of 4.3, would say that the scalar limit is pinned and the target is its extension to `𝔸`.

## C03 — The description still refers to a section 2.2, which the head does not have

The description's paragraph on AI use says "`exact?` on 3.1, 2.2, 1.3, 1.2 and 4.2" and "2.2 first fails at `x = 0.68380…`". Layer 2 at the head has the single section 2.1; the bound `−log(1 − x) ≤ x + x²` that these sentences mean now stands in "Already available" (README lines 90–94), as the same description says in its first paragraph. Text that would be right: "`exact?` on 3.1, 1.3, 1.2, 4.2 and the bound `−log(1 − x) ≤ x + x²` (now in "Already available")", and "that bound first fails at `x = 0.68380…`".

## N01 — None of the eight targets carries a source locator

Every target is marked "(Proved here.)" with a complete route, and the routes are correct, so nothing is unsupported; but a reader cannot place the statements in the literature. One locator that was read and fits: DLMF 4.5.13 (`e^(xy/(x+y)) < (1 + x/y)^y < eˣ` for `x, y > 0`) at `y = n` gives, for `x > 0`, a lower bound sharper than 1.3, since `e^(−x²/(n+x)) ≥ 1 − x²/n`; the case `−n ≤ x < 0` of 1.3 is not covered by it. A textbook locator for the Lagrange remainder (1.2) and for the alternating bounds (1.1, 2.1) would complete the set.

## N02 — The survey counts in "Prior formalization" will date

"The name `abs_sin_nat_mul_le` has 40 owners in that survey" and the similar counts (README lines 396–451) describe a survey taken on one day, which a reader a year from now cannot reproduce. The credits by repository, commit, file and declaration are timeless and can stay; the counts would sit better in the pull request's description, where they already are.

## Questions for the author

- "Prior formalization" (README line 469) names a declaration `TauCeti.RiemannSurface.MeromorphicFunction.norm_exp_sub_exp_le` inside PaperLib's `PaperLib/Analysis/MeromorphicDifference/DiskApproximation.lean`. Is a `TauCeti.` namespace in that repository right? The name occurs nowhere in the pinned Tau Ceti, and the third-party repository was not opened in this review.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 sign and size of the remainder of `exp`, `x ≤ 0` | `x=−1,n=3`; `n=0`; `x=0`; grid `x∈[−14,0]`, `n≤8`; control `x=1,n=1` | `0.13212 ∈ [0, 0.16667]`; `n=0`: `0<eˣ≤1`; `x=0`: `0 ∈ [0,0]` (n≥1); grid 0 failures; control `−1.718 < 0` | true; route's two derivative signs checked | none |
| 1.2 Lagrange bound, all `x`, all `n` | `x=−2,n=2`; `n=0`; grid `x∈[−14,14]`, `n≤8`; control with `1` for the max | `1.13534 ≤ 2`; `eˣ ≤ max(1,eˣ)`; grid 0 failures; control `1.718 > 1` | true; `k′ ≥ 0` uses the induction hypothesis as stated | none |
| 1.3 `eˣ(1−x²/n) ≤ (1+x/n)ⁿ`, `n≥1`, `x≥−n` | `n=1,x=1/2`; `x=−n`; grid `n≤11`; controls `n=1,x=−2` and `n=0` | `1.23654 ≤ 1.5`; `x=−n`: `e⁻ⁿ(1−n) ≤ 0 = 0ⁿ`; grid 0 failures; `−0.40601 > −1`; `n=0` reads `eˣ ≤ 1`, false at `x=1` | true; Lean has `n ≠ 0` and `−n ≤ x` | none |
| 2.1 alternating bounds for `log(1+x)`, `x ≥ 0` | `x=1,n=2`; `n=0`; `n=1`; `x=0`; grid `x∈[0,14]`, `n≤8`; control `x=−1/2,n=2` | `0.19315 ∈ [0, 0.33333]`; `0≤log(1+x)≤x`; `x−x²/2≤log(1+x)≤x`; grid 0 failures; control `−0.06815 < 0` | true; `g′ = xⁿ/(1+x)` and `(xⁿ⁺¹/(n+1) − g)′ = xⁿ⁺¹/(1+x)` | none |
| 3.1 `|sin(nx)| ≤ n|sin x|` | `n=0`; `n=2,x=π/3`; grid `n≤11`; complex control `z=i,n=2` | `0≤0`; `0.86603 ≤ 1.73205`; grid 0 failures; `sinh 2 = 3.62686 > 2 sinh 1 = 2.35040` | true | none |
| 4.1 Taylor remainder in `𝔸`, `n ≥ 1` | zero ring; nilpotent `N` (row-sum norm), `n=1,2`; Frobenius control `n=0` | zero ring: `0 ≤ e⁰−1 = 0`; `‖N‖=1 ≤ e−1=1.718`, `n≥2`: `0`; control `√2 > 1` | true; tail starts at `k ≥ 1`, so `‖1‖` never enters | C01 (remark only) |
| 4.2 Lipschitz bound | `𝔸=ℝ,a=1,b=0`; `a=N,b=Nᵀ`; `a=b`; zero ring | `1.718 ≤ 2.718`; `‖N−Nᵀ‖=1 ≤ e·1`; `0≤0`; `0≤0` | true; identity `aᵏ⁺¹−bᵏ⁺¹ = a(aᵏ−bᵏ)+(a−b)bᵏ` needs no commutation | none |
| 4.3 compound-interest bounds, `n ≥ 1` | `c₂,c₃` at `n=2`; `𝔸=ℝ,x=1,n=2`; `N`; real grid `n≤11,x∈[0,29]`; `n=0` control | `c₂=1/4=bound`, `c₃=1/6≤1/4`; `0.46828 ≤ 0.46828 ≤ 0.67957`; `0`; grid 0 failures; `n=0`: `‖exp x−1‖ ≤ 0` false | true; `k>n`: `k(k−1) ≥ (n+1)n ≥ 2n` | none |
| 4.3 limit | `x=0` (constant `1`); `n=0` term is `1` (junk `0⁻¹=0`), harmless at `atTop` | bound `‖x‖²e^‖x‖/(2n) → 0` | true; scalar cases pinned | C02 |
| "Already available": `−log(1−x) ≤ x+x²` for `x ≤ 1/2` | `x=1/2`, `x=0.3`, `x=−3`; first failure | differences `−0.05685`, `−0.03333`, `−7.386`; root `0.6838026…` | true as derived | none |

- Source locators checked against the text: DLMF §4.5, equations 4.5.1, 4.5.2, 4.5.4, 4.5.7, 4.5.9–4.5.13, 4.5.16 (DLMF45 lines 67–543); 4.5.16 is the `ℂ` case of 4.1 at `n = 1` as the README says.
- Library declarations opened at the pins: 54 (all of "Already available" and both supplier lists), every one present with the stated hypotheses; `tendsto_iff_norm_sub_tendsto_zero` is the additive form generated from `tendsto_iff_norm_div_tendsto_zero` in `Mathlib/Analysis/Normed/Group/Continuity.lean`; `NormedSpace.exp` takes no scalar field at the pin and elaborates under `NormedAlgebra ℝ 𝔸`.
- No target is at the pins: searched Mathlib and Tau Ceti by object (`sin (n * x)`, remainders of `exp` and `log (1 + x)`, `exp a − exp b`, `(1 + n⁻¹ • x) ^ n`); nearest are the scalar limits of C02 and the `ℂ` bounds of C01.
- Cross-roadmap citations resolved: 1 (MatrixFunctionsAndMatrixEquations 3.3, on main, owns the derivative of a power series in a complete normed ℂ-algebra and its norm bound, as cited).
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (9); the 9 elaborated types were compared with the README statements, no binder lost, generality equal. One-tactic probe (`simp`, `rfl`, `norm_num`, `positivity`, `exact?`): closes none of the 9.
- Automatic checks: all passed; no change outside the folder. Dependency check: `depcheck: 49 roadmaps, 186 edges, 0 problem(s)`; no cross-roadmap supplier.
- Downstream use: 1.2, 4 clauses: real `x` → `ℝ`; partial sum → `Finset.range`, `Nat.factorial`; `eˣ` → `Real.exp`; bound → target 1.2. Downstream use: 2.1, 3 clauses: `x ≥ 0` → hypothesis; `log(1+x)` → `Real.log`; alternating bound → target 2.1. Downstream use: 4.2, 3 clauses: carrier → `NormedRing`, `NormedAlgebra ℝ`, `CompleteSpace`; `exp` → `NormedSpace.exp`; bound → target 4.2. (Statements taken from the Summary's headline list; the README names no consumer roadmap.)
- Overlap check: read ElementaryProductInequalities and LambertWFunction (scope sections), searched GeneralizedInversesOfMatrices for the objects; nothing shared. ElementaryProductInequalities disclaims single-variable `exp` and `log` bounds; this roadmap disclaims finite products.

Source independence: 10 passages compared with 1 source (DLMF §4.5), none shared beyond formulas; largest share DLMF, 2 of 2 locators; contents compared with DLMF §4.5 (logarithms, then exponentials): independent.

Research link: none found. The README motivates the targets by repeated re-proofs in public Lean projects and cites only DLMF §4.5 for neighbouring inequalities; it names no published result or consumer roadmap that uses a target.

## Not verifiable

- The third-party repositories, commits, files, declaration names and owner counts of "Prior formalization" (README lines 396–451): not opened; a survey only the author holds.
- The PaperLib declarations and their carriers (README lines 455–495): repository not opened.
- The description's claims about Mathlib master and Tau Ceti main after the pin: outside the pins this review reads.

## Source issues

- none

## For the human reviewers

- **Scope.** The targets are elementary calculus inequalities (Taylor remainders of `exp` and `log(1+x)`, `|sin(nx)| ≤ n|sin x|`, three normed-algebra bounds). The only source is DLMF §4.5; no target cites a refereed source, and the README names no consumer roadmap.
- **Licence.** The README (lines 455–495) says 4.2, the second bound of 4.1 and the limit of 4.3 restate declarations of google-deepmind/formal-papers (Apache-2.0), two under the same declaration names (`norm_exp_sub_exp_le`, `tendsto_one_add_inv_smul_pow_exp`). That repository was not opened here.
- **Not tested.** Nothing: DLMF §4.5 was read in full.
