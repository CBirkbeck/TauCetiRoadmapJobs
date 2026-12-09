# Review of ExplicitExpLogBounds (pull request #4798 at 51c9cfb)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 91 lines changed since `b381954`: every declaration the change newly cites exists at the new pins with the hypotheses the README gives, the four new Source lines were read against DLMF 1.4.35–1.4.36 and 4.5.13 and recomputed, and no target is proved at the new pins (none of the nine closes with one tactic). There are two small corrections (DLMF states the Lagrange remainder only to the right of the expansion point, while 1.1 lives on `x ≤ 0`; the description's list of sources omits DLMF §1.4) and three format notes, none blocking. The scope and the restatement of results from an Apache-2.0 formalisation remain for the human reviewers.

## C01 — DLMF 1.4.36 is stated for `x` to the right of the expansion point, so it does not reach `x ≤ 0` as cited in 1.1 and 1.2

The Source line of 1.1 (README line 120) says "DLMF 1.4.36, applied to `exp` at `a = 0`: the remainder is `e^c xⁿ/n!` with `c` between `x` and `0`", and 1.2 (line 149) repeats it "as in 1.1". A reader who opens DLMF finds the theorem for `f ∈ Cⁿ⁺¹[a, b]` with the intermediate point restricted to `a < c < x`: the expansion point is the left endpoint. Theorem 1.1 is entirely on `x ≤ 0`, the side the cited statement does not cover. The mathematics is unaffected (the two-sided form is standard, and the route of 1.1 does not use it), and 2.1 and the case `x ≥ 0` of 1.2 are covered as cited.

The smallest change: "applied to `t ↦ e^(−t)` at `a = 0` and the point `−x ≥ 0`: the remainder is `(−1)ⁿ e^(−c) |x|ⁿ/n!` with `0 < c < −x`". It would also help to say that the README's remainder after the terms `i < n` is DLMF's `R_{n−1}` (so `n ≥ 1`; the case `n = 0` is `0 < eˣ ≤ 1`).

## C02 — The description's list of sources omits DLMF §1.4, which the head now cites for three targets

The description says "**Sources** … DLMF §4.5, https://dlmf.nist.gov/4.5: inequalities 4.5.1, 4.5.2, 4.5.4, 4.5.7, 4.5.9–4.5.13 and 4.5.16", and its paragraph on the new pins lists the newly cited library forms only. The head also adds Source lines to 1.1, 1.2 and 2.1 citing DLMF 1.4.36 (Taylor's theorem, §1.4(vi)) and to 1.3 citing 4.5.13, and it removes the survey counts from "Prior formalization". Text that would be right, added to the Sources list: "DLMF §1.4(vi), https://dlmf.nist.gov/1.4: 1.4.35–1.4.36 (Lagrange remainder), cited for 1.1, 1.2 and 2.1; 4.5.13 is now also the source of 1.3 for `x > 0`."

## N01 — The References section lists only DLMF §4.5

The README's References (line 556) should also carry DLMF §1.4(vi), equations 1.4.35–1.4.36, now cited in 1.1, 1.2 and 2.1.

## N02 — Four targets still carry no source locator

3.1, 4.1, 4.2 and 4.3 are "(Proved here.)" with complete, correct routes, so nothing is unsupported; a textbook locator for each (for example for the power-series majorant argument of Layer 4) would complete what the Source lines of Layers 1 and 2 began.

## N03 — The case `n = 2` of the upper half of 2.1 is pinned in Tau Ceti and is not named

The remark of 2.1 (line 220) says "At `n = 2` it adds `log(1 + x) ≤ x − x²/2 + x³/3`". At the pin this is `Real.log_one_add_le_cubic` (`TauCeti/Analysis/SpecialFunctions/Log/Bounds.lean`, for `0 ≤ x`). Naming it there, as 1.1 now names `Real.sum_le_exp_of_even`, would match the description, which lists it among the newly pinned forms.

## Questions for the author

- "Prior formalization" (README line 486) names a declaration `TauCeti.RiemannSurface.MeromorphicFunction.norm_exp_sub_exp_le` inside PaperLib's `PaperLib/Analysis/MeromorphicDifference/DiskApproximation.lean`. Is a `TauCeti.` namespace in that repository right? The name occurs nowhere in the pinned Tau Ceti; the third-party repository was not opened in this review.

## Previous findings

The previous report (of `b381954`) had no finding; its small corrections and format notes are accounted for here.

- C01 (previous) — repaired: "On `ℂ` the first bound is pinned in Mathlib, and the second without the factor `1/n!`".
- C02 (previous) — repaired: "Already available" now lists `Real.tendsto_one_add_div_pow_exp` and `Complex.tendsto_one_add_div_pow_exp`, with "The limit of 4.3 extends them to `𝔸`".
- C03 (previous) — repaired: the description now reads "`exact?` on 3.1, 1.3, 1.2, 4.2 and the bound `−log(1 − x) ≤ x + x²` (now in "Already available")".
- N01 (previous) — partly repaired: 1.1, 1.2, 1.3 and 2.1 carry a Source line (DLMF 1.4.36, 4.5.13); 3.1 and 4.1–4.3 do not. Written again as N02; the side condition of 1.4.36 is C01.
- N02 (previous) — repaired: the owner counts are gone from "Prior formalization"; the credits by repository, commit, file and declaration stay.

## Verified sound

| Statement or changed passage | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Source line (DLMF 1.4.36 for `exp`) | `x=−1,n=3`; side condition | Lagrange: `(−1)³R = e^c/6 ∈ (0.0613, 0.1667)`; actual `0.13212`. DLMF has `a<c<x` only | value agrees; side not covered as cited | C01 |
| 1.1 remark: even `n` is `Real.sum_le_exp_of_even` | `x=−3,n=2`; odd control `n=3` | `−2 ≤ 0.04979`; odd: `2.5 > 0.04979` | true; needs `Even n` as stated | none |
| 1.2 Source line (`e^c ≤ max(1,eˣ)`) | `x=−2,n=2`; `x=1,n=1` | `1.13534 ≤ 2·1`; `1.71828 ≤ 1·e` | true | C01 (the `x<0` side) |
| 1.3 Source line (DLMF 4.5.13 at `y=n`) | `n=2,x=1`; grid `n∈{1,2,5}`, `x∈{0.1,1,3,10}` | `1.35914 ≤ 1.94773 < 2.25`; grid 0 failures; `xn/(x+n) = x − x²/(n+x)` | true for `x>0` as said | none |
| 2.1 Source line (Lagrange for `log(1+x)`) | `x=1,n=2`; derivative | `f⁽ⁿ⁺¹⁾ = (−1)ⁿ n!/(1+t)ⁿ⁺¹`; `1/(3(1+c)³) ∈ (0.0417, 0.3333)`; actual `0.19315` | true; `x≥0` is DLMF's side | none |
| "Already available": `Real.exp_bound` with `n ≥ 1` | `x=1,n=2`; `n=0` | `0.71828 ≤ 0.75`; at `n=0` Lean's constant is `1/0 = 0`, false | true; `n ≥ 1` needed, now stated | none |
| "Already available": three `x ≥ 0` forms | `x=−1,n=1`; `x=−10,n=2`; `x=−1` | `1 > 0.36788`; `50 > 0.0000454`; `0.5 > 0.36788` | each fails for `x<0`; hypothesis now stated | none |
| "Already available": `−log(1−x) ≤ x+2x²`, `x ≤ 1/2` | `x=−3`; `x=1/2`; consequence `≤ 2x` at `x=−3` | `−1.38629 ≤ 15`; `0.69315 ≤ 1`; `−1.38629 > −6` | true; `2x` form rightly kept to `[0,1/2]` | none |
| "Already available": `(1+x/n)ⁿ ≤ eˣ`, `x ≥ −n` | `n=0`; `n=1,x=−1` | `1 ≤ eˣ` with `x ≥ 0`; `0 ≤ 0.36788` | true; is `Real.one_add_div_pow_le_exp` | none |
| 4.1 remark on `ℂ` | `z=1,n=3` | first bound `0.21828`; pinned second `2.71828`, target `0.45305` | true | none |
| 4.2 remark (`Real.abs_exp_sub_exp_le` at `M=max(a,b)`) | `a=−1,b=−2` | `0.23254 ≤ 0.36788 ≤ 7.38906` | true, sharper as said | none |
| 4.2 route: `TauCeti.norm_pow_sub_pow_le` | `k=0`; `k=1` | `0 ≤ 0`; equality `‖a−b‖` | same statement, seminormed ring, `‖a‖,‖b‖ ≤ M` | none |
| Examples: 4.1 at `n=1` is `TauCeti.norm_exp_sub_one_le` | nilpotent `N`, `‖N‖=1` | `1 ≤ e−1 = 1.71828` | true; ℚ-algebra, complete, no `‖1‖` condition | none |

The rows for the nine statements themselves stand as in the previous review, of `b381954`: the change touches no statement and no line of `Suggested.lean`.

- Source locators checked against the text: DLMF 1.4.35–1.4.36 (DLMF14 lines 1637–1670: hypothesis `Cⁿ⁺¹[a,b]`, remainder with `a<c<x`); DLMF 4.5.13 as read in the previous review. Seeded sample: 1.1, 1.2, 1.3, 2.1 checked at these locators; 3.1, 4.1, 4.2, 4.3 carry no locator (N02).
- Library declarations opened at the new pins: 13 newly cited or re-cited (`Real.exp_natCast_mul`, `Real.one_add_div_pow_le_exp`, `Real.sum_le_exp_of_even`, `Real.exp_bound`, `Real.neg_log_one_sub_le_add_two_mul_sq`, the two `tendsto_one_add_div_pow_exp`, `TauCeti.norm_exp_sub_one_le`, `TauCeti.norm_exp_le_exp_norm`, `Real.abs_exp_sub_exp_le`, `TauCeti.norm_pow_sub_pow_le`, `TauCeti.abs_prod_sub_prod_le_sum_abs_sub` in `TauCeti/Analysis/Normed/Ring/ProdSubProd.lean`, `tendsto_iff_norm_sub_tendsto_zero`); all 62 library names of "Already available", the `*Needs:*` lines and the supplier contracts were found at the new pins.
- No target is at the new pins: searched Mathlib and Tau Ceti by object (`sin (n * x)`, remainders of `exp` and of `log (1 + x)`, `exp a − exp b` in an algebra, `(1 + n⁻¹ • x) ^ n`); nearest are `Real.sum_le_exp_of_even`, `Real.log_one_add_le_cubic` (N03), `TauCeti.norm_exp_sub_one_le` and Tau Ceti's integral form of the remainder, each a special case or an ingredient.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (9). One-tactic probe on a copy (`simp`, `norm_num`, `positivity`, `exact?`, with three Tau Ceti modules imported): closes none of the 9.
- Automatic checks: all passed; no change outside the folder against the base. Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no cross-roadmap supplier.
- Cross-roadmap citations: 1, unchanged (MatrixFunctionsAndMatrixEquations 3.3, named as a neighbour, not used).
- Overlap check: read ElementaryProductInequalities, LambertWFunction, GeneralizedInversesOfMatrices; nothing shared. ElementaryProductInequalities lists single-variable `exp` and `log` bounds as not owned; no open or main roadmap declares one of the nine names.

Source independence: changed passages only; 4 passages compared with 1 source (DLMF §1.4(vi) and §4.5), none shared beyond formulas; largest share DLMF, 6 of 6 locators; contents not compared again (no layer added, removed or reordered).

Research link: none found. The README motivates the targets by repeated re-proofs in public Lean projects and cites only DLMF for neighbouring inequalities; it names no published result or consumer roadmap that uses a target.

## Not verifiable

- The third-party repositories, commits, files and declaration names of "Prior formalization" (README lines 417–468): not opened; a survey only the author holds.
- The PaperLib declarations and their carriers (README lines 472–512): repository not opened.
- The description's claims about Mathlib master after the pin: outside the pins this review reads.

## Source issues

- none

## For the human reviewers

- **Scope.** The targets are elementary calculus inequalities (Taylor remainders of `exp` and `log(1+x)`, `|sin(nx)| ≤ n|sin x|`, three normed-algebra bounds). The only source is DLMF (§1.4, §4.5); no target cites a refereed source, and the README names no consumer roadmap.
- **Licence.** The README (lines 472–512) says 4.2, the second bound of 4.1 and the limit of 4.3 restate declarations of google-deepmind/formal-papers (Apache-2.0), two under the same declaration names (`norm_exp_sub_exp_le`, `tendsto_one_add_inv_smul_pow_exp`). That repository was not opened here.
- **Not tested.** Nothing: the DLMF passages cited were read in full.
