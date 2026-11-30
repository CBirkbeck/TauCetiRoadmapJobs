# Review of BackwardErrorAnalysisOfMatrixAlgorithms (pull request #3319 at 866510d)

**Verdict:** needs changes

**Summary.** Incremental re-review of the 124 lines changed since `8c95a2b`. The earlier finding (the negative control of §1.1) is repaired, and the new route for Demmel's success criterion in §3.2 is sound as I recomputed it. One sentence added by the repair is false: in the Cholesky Check of §3.2, the right-hand side `b = Ae₅` at `n = 6` does not limit a single rounding function to `7.00u`; under the roadmap's own predicates it reaches `14.99u`. That is the only finding. There are two small corrections (two Higham–Mary theorem numbers, carried over; the description still lists FloatingPointArithmetic as an open pull request) and no format note. The questions for the humans who approve are unchanged.

## R01 (P2) — With `b = Ae₅` the Cholesky counterexample of §3.2 still reaches `14.99u`, not "at most 7.00u"

The last sentence of the Cholesky Check (README line 482) reads: "With b = Ae₅ at n = 6 a single rounding function gives at most 7.00u." A reader concludes that, as for LU, the factor 1.7 is what makes the counterexample attainable by one rounding function, and that the unscaled data stay below `2γ₇ = 14u`. Neither holds for the model the Check names ("as in §3.1", where "divisions are rounded independently") or for the predicates, in which a quotient is any value with `HasRelativeError u (s / d) y`.

The LU argument does not transfer because the Cholesky forward substitution divides. `r̂₀₅ = a₀₅/r̂₀₀` and `ŷ₀ = b₀/r̂₀₀` are two divisions of `1` by `r̂₀₀`; give one the error `+u` and the other `−u`. Then `r̂₀₅ ≠ ŷ₀`, the products `r̂₀₅·r̂₀₅` (in the argument of `r̂₅₅`) and `r̂₀₅·ŷ₀` (in `ŷ₅`) have different arguments, and the two chains of five roundings are independent, exactly as with the factor 1.7. To first order the residual of row 5 is `g − σ + σ′`, with `|g|, |σ|, |σ′| ≤ 5u` the accumulated errors of the three chains, so `15u` is approached.

Recomputed (one function `rnd` keyed by its argument for products and sums, independent errors `±u` for divisions and square roots, index 0 deepest and the right-hand side last, hill climbing over the signs, `u = 10⁻⁹`): `b = Ae₅`, `n = 6` gives `14.9918u`; `b = 1.7·Ae₅` gives `14.9918u` (`n = 6`) and `17.989u` (`n = 7`), as printed. If the two quotients by `r̂₀₀` are also forced equal (divisions a function of their arguments), `b = Ae₅` gives `5.00u`. The value `7.00u` is neither. The LU sentences of §3.1 reproduce (`8.976u`, `11.95u`, `14.92u`; `3.00u` with `b = Ae₃`), because there `ŷ₀ = b₀` and `û₀₃ = a₀₃` involve no division.

Smallest change: replace the sentence, for example by "With `b = Ae₅` the two chains coincide only if the quotients `a₀₅/r̂₀₀` and `b₀/r̂₀₀` are rounded equally (then at most `5.00u`); with independent division errors, as the predicates allow, `b = Ae₅` already gives `14.99u`."

## C01 — Two theorem numbers cited from Higham–Mary are those of algorithms (carried over)

README lines 565 and 590 still cite "[HM, … Theorem 6.1, p. 369]" for the limiting accuracy, and line 801 "[HM, Theorems 4.1–4.2, pp. 361–363]". In the text read (HM lines 925–957, 631–692), 6.1 and 4.1 are algorithms; the limiting accuracy is Theorem 6.2 with (6.4), and the theorems of §4 are 4.2 and 4.3. Write Theorem 6.2 and Theorems 4.2–4.3, or cite the version whose numbering is used.

## C02 — The description lists FloatingPointArithmetic among the suppliers in open pull requests

The description's paragraph "Suppliers in open PRs of the numerical-analysis family" begins with "#3233 FloatingPointArithmetic". That roadmap is now on main, with §§1.1, 2.1, 3.2, Layers 3 and 5 and §6.1 as cited and the same bodies for the copied definitions. Move the bullet to "Suppliers, on main". The description also does not say what this head changed (the pivoting bullet of §3.1 became a remark; the forward bound in an absolute norm is a new prose target; the route for Demmel's criterion); one sentence would do.

## Previous findings

- R01 — repaired: "at the singular A = diag(1, 0) … the forward error bound fails … the bound reads 1 ≤ 0. The componentwise condition number at x = (1, 0) is ⊤"; the three surviving claims are named.
- C01 — repaired for LU, with a new false sentence for Cholesky (R01 above): "b = 1.7 · Ae₃ … The rounding errors are those of one rounding function, as the predicates require".
- C02 — not repaired: lines 565, 590 and 801 unchanged (C01 above).
- C03 — repaired: "Pivoting is a remark, not a separate target … |l̂ᵢⱼ| ≤ 1 stays a hypothesis".
- C04 — repaired: "The forward error bound in an absolute norm (stated in prose, no Lean name)", with its route.
- C05 — repaired: "an auxiliary step, not a headline", in the README, the docstring and the module docstring.
- N01 — repaired where it matters: explicit instances added in §§1.1, 1.4, 2.1, 2.2, 4.1, 4.2, 6.3, each recomputed below.
- N02 — repaired: "‖r − s‖₂ = 0.0995 is below (1 + 2κ₂)ε‖b‖₂ = 0.297 (relative to ‖b‖₂, 0.0704 against 0.21)".
- N03 — repaired: "§3.2 uses §§2.1, 2.3 and 3.1".
- Earlier questions — answered: the underflow hypothesis of §2.2 is now stated with [M, p. 172] (not readable here); the route for Demmel's criterion is written out and checks.

## Verified sound

| Statement or passage | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 negative control | `A = diag(1,0)`, `x=(1,0)`, `y=(1,1)`; `E = abs A`, `f = abs b` | forward bound `1 ≤ 0`; sensitivity `⊤` vs `0`; `2·skeelCond = 0`; comparison, scalings `0 = 0` | true as rewritten | none |
| 1.1 explicit instance | `A=[[2,1],[1,1]]`, `x=(1,0)`, `D=diag(1/3,1/2)` | `abs(A⁻¹)·abs(A) = [[3,2],[4,3]]`; `4, 7, 9`; `(3,4)+(3,4) → 8`; `‖DA‖=1`, `‖(DA)⁻¹‖=7` | true | none |
| 1.1 absolute-norm bound (prose) | route | entrywise bound of the route, with `c = ‖abs(A⁻¹)E‖`; a monotone norm gives `(1−εc)‖x−y‖ ≤ εN` | true | none |
| 1.3 Check | `η=0.1`, `δ=0.01` | `‖b‖₂=1.4142`; `0.21·1.4142=0.297`; `0.0995/1.4142=0.0704` | true | none |
| 1.4 explicit instance | `A=e₀e₀ᵀ`, `B=wwᵀ`, `a=0`, `δ=1`, `φ=0.3` | eigenvalues of `B−A`: `±sin φ`; both sides `0.29552` | true, equality | none |
| 2.1 explicit instance | `k=2`, `c` first | `1+θ₀ = 1/((1+δ₃)(1+δ₄))`; factors: 2 on `c`, 1 on `a₀b₀`, 2 on `a₁b₁` | true | none |
| 2.2 explicit instance | 3 bits, ties to even | `9/4→2` (tie), `21/8→5/2`, `9/2→4` (tie); error `7/8`; bound `39/32`; ratio `0.718` | true | none |
| 2.2 underflow sentence | sums of two format numbers below `β^emin` | multiples of the subnormal spacing, representable: exact; Lean hypothesis: products `0` or normal, sums `≤ Ω` | consistent; [M] unread | none |
| 3.1 Check, one rounding function | `n=4,5,6`, `b=1.7Ae_(n−1)`; `b=Ae₃` | `8.9761u, 11.951u, 14.918u`; `3.0000u` | true | none |
| 3.1 pivoting remark | quotient of equal entries | `HasRelativeError u 1 (1+u)` holds, so the bound 1 on the multipliers is a hypothesis | true | none |
| 3.2 Demmel route | `t=0`, `t=1`, `t*` | `λ_min(H(t)) ≥ tλ_min(H_k)+(1−t)min(λ_min(H_(k−1)),1) ≥ λ_min(H)`; `abs(E_kk) ≤ γ t*²Σr̂²`; `‖R̃D⁻¹‖_F² ≤ (k+1)/(1−γ)`; `R̃` has a zero row | sound | none |
| 3.2 Check, `b = 1.7Ae₅` | `n=6,7`, `u=10⁻⁹` | `14.9918u`, `17.989u` | true | none |
| 3.2 Check, `b = Ae₅` | independent divisions; divisions as a function | `14.9918u`; `5.0000u`; README: "at most 7.00u" | false | R01 |
| 4.1 explicit instance | `m=1`, `a=b=x=1` | `abs ŷ ≤ (2u+u²)(1+u)`; bound `2γ₄ = 8u/(1−4u)` | true | none |
| 4.2 explicit instance | `r=1`, `P₀=I`, `E₀=ηB₀` | column norm `η‖b_j‖ = ((1+η)¹−1)‖b_j‖` | true, equality | none |
| 5.2 auxiliary step | `c<0`; `x_i` constant | `c<0` contradicts `q<1`; statement and signature unchanged, docstring only | true | none |
| 6.3 explicit instance | `A=diag(1,−1)`, `N=1`, `E₀=ζA` | `‖E₀‖_F=ζ‖A‖_F`; eigenvalue shift `ζ`; bound `√2ζ` | true | none |

The rows for the untouched statements stand as in the previous review, of `8c95a2b`.

- Source locators checked against the text: 4 into HM (Algorithm 6.1 at line 925, Theorem 6.2 at 949, Theorems 4.2 and 4.3 at 653 and 692); 0 into H and M, cited by the changed passages (no legal copy).
- Library and supplier declarations opened: FloatingPointArithmetic on main (`HasRelativeError`, `roundingGamma`, `SumTree`, `IsRoundToNearest`: same bodies as the local copies; sections 1.1, 2.1, 3.2, 6.1 and Layers 3, 5 present).
- Cross-roadmap citations: none unresolved; FloatingPointArithmetic moved from an open pull request to main since the previous review.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: exit 0, 44 `sorry` warnings and the output of the `#check` lines, nothing else. The diff changes two docstrings and no signature, so the signature comparison and the one-tactic probe of the previous review stand.
- Changes outside the folder: none. No machine path or pull-request number in the two files.
- Pull request text against the head: 43 named headlines, 44 `sorry`, three proved Checks agree; C02.
- Overlap check: read FloatingPointArithmetic, ConditioningAndPerturbation, MatrixFactorizationsAndSparseElimination, DenseEigenvalueAlgorithms, MatrixFunctionsAndMatrixEquations, IntervalArithmeticAndVerifiedEnclosures (as in the previous review; the change adds no object); nothing shared.

Source independence: changed passages only; the 14 added passages cite H and M, neither readable, so 0 passages could be set beside a source; they are computations and a proof route of the roadmap's own. Largest share H, 58 of 84 citation groups, text and table of contents not read; no layer added, removed or reordered.

Research link: Layer 5 is the residual-and-solver model behind the limiting accuracy of mixed precision refinement (Carson and Higham 2018, as stated by Higham and Mary 2022); §2.2 states the Jeannerod–Rump bound `nu`; Layer 1 states Wedin's two theorems. Rests on the README and HM lines 947–956.

## Not verifiable

- [M, p. 172] for the sentence added to §2.2 (what the source excludes, and that its summation bounds hold with underflow): no legal copy; the exactness of an addition below the normal range was checked by computation only.
- The sentence added to §3.2 on what the induction of [H, Theorem 10.7, pp. 208–209] does: no legal copy of H; the route given in its place was checked.
- Every other locator into H, D, TB, SS and M, as in the previous review.

Automatic checks set aside as false positives: a section comment with no declaration under it, where the comment heads the `#check` lines that pin the library names cited in the README, which the form rules allow.

## Source issues

- none

## For the human reviewers

- Not tested: H carries 58 of 84 citation groups and neither its text nor its table of contents could be read; wording and arrangement were not compared with it.
- Licence: the README says `Suggested.lean` shares names with the author's own repository lean-NASC (Apache-2.0 per the README's section on prior formalization), for example `limsup_norm_le_of_refinement_bound`; the repository was not opened.
- Scope: the README corrects four statements of H's first edition and now also says its induction for Theorem 10.7 is incomplete (README lines 448–462); the mathematics was recomputed, the book was not seen.
