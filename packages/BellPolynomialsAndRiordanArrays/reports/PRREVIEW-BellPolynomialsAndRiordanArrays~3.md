# Review of BellPolynomialsAndRiordanArrays (pull request #4358 at b52ae71)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The one small correction and the one format note of the previous review are both repaired. Every statement of the README and of `Suggested.lean` was recomputed on degenerate and small cases with exact rationals, the file elaborates at the pins with `sorry` as its only warning, no admitted statement closes in one tactic, and every supplier citation resolves on main. Left to the human reviewers: none of the four cited books could be read from a legal copy, so no locator, wording or arrangement was compared with a source.

## Verified sound

Earlier remarks, at this head:

- C01 of the previous review (the Möbius form of 5.3 fails at `n = 0`): repaired. 5.3 now reads "So, for `n ≥ 1`, `κₙ = ∑_π Möb(π, ⊤) ∏_{B ∈ π} μ_{|B|}`" and adds "At `n = 0` the right side is `Möb(⊥, ⊤) = 1`, while `κ₀ = 0`".
- N01 of the previous review (the powers theorem of 4.4 under the Layer 5 header): repaired. `PowerSeries.factorial_mul_coeff_pow` now stands in a section of its own before "## Layer 5: Faà di Bruno, Bell matrices and cumulants", and the module docstring lists it under Layer 4.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 array `(d, h)`, triangularity, diagonal | `(2+t, 3t+t²)`, `n ≤ 4`; `(1, 1+t)` at `(0,3)` | diagonal `2, 6, 18, 54, 162`; entry `1 ≠ 0` | holds; `h(0) = 0` needed | none |
| 1.2 fundamental theorem, product | `d = A = 1`; `h = t+t²`, `g = t+t³` at `(4,1)` | both `δₙ₀`; `[t⁴] g(h) = 3`, `[t⁴] h(g) = 2` | holds; order pinned | none |
| 1.3 Pascal | `(1/(1−t), t)` at `(2,1)`; `tᵏ(1/(1−t))^(k+1)` | `1 ≠ 2`; coefficient `(n choose k)` | holds | none |
| 2.1 group law, inverse, action | `h = t+t²`; `d = 2+t−t²`; `d = 1+t+t²`, `g = t+t³` | `h̄ = t−t²+2t³−5t⁴+14t⁵`; `(2,0)` entry `0`, with `1/d`: `−1/2`; `[t⁴]`: `6` vs `5` | holds; opposite group right | none |
| 2.2 matrices, truncation, faithfulness | `N = 0`; `(0, h)`; sum over `j ≤ n` vs `j < N` | empty matrices; all-zero array; equal by triangularity | holds; unit `d(0)` needed | none |
| 2.3 Appell, Lagrange, Bell subgroup | `(td/h, t)(h/t, h)`; `(1,h̄)(1,ḡ)`; `h ↦ (1,h)` | `(d, h)`; `(1, ḡ(h̄))`, inverse of `h(g)`; `(1, g(h))`, reversed | holds; inverse in the map needed | none |
| 3.1 `A`-sequence | `d = 2+t−t²`, `h = t+t²`; Pascal | `A h̄ = t` to `t⁷`; `h = tA(h)`; recurrence `n, k ≤ 5` true; Pascal `A = 1+t`, `h/t = 1/(1−t)` | holds | none |
| 3.2 Rogers | `M = e₀₀`, `a = 0`; diagonal step; zero ring | recurrence `0 = 0`, diagonal not unit; `M_{n+1,n+1} = a₀ M_{n,n}`; both sides true | iff holds; both hypotheses needed | none |
| 3.3 `Z`-sequence | Pascal, Catalan; `(2+t−t², t+t²)` | `z = 1,0,…`; `z = 1,1,…` (row sums `1,2,5`); `d(1−tZ(h)) = 2 + 0t + … + 0t⁷` | holds; no triangularity needed | none |
| 4.1 `B_{n,k}`, variables | `(0,0)`, `(0,1)`, `(6,2)`, `n < k` | `1`; `0`; `x₁x₅, x₂x₄, x₃²` only; zero polynomial, `vars = ∅` | holds | none |
| 4.2 block sizes, multinomial | `{2,2}`, `{1,1,2}`, `m = {0}`, `m = ∅` | `1·(1·3) = 3`; `6`; `bell {0} = 1` against `0` partitions; `1 = 1` | holds; `0 ∉ m` needed | none |
| 4.3 homogeneity, weight, scaling | term `∏ a b^|B| x_{|B|}`; `(5,2)` | `aᵏ bⁿ`; `a²b⁵ ≠ a⁵b²` | holds | none |
| 4.4 recurrence, powers | random `x`, `n, k ≤ 5`; `B_{3,2}`; `g = 2t+t²+7t³−3t⁵`, `n, k ≤ 6`; `g = 1+t`, `(1,2)` | recurrence true; `3x₁x₂` (variant `4x₁x₂`); all equal; `2 ≠ 0` | holds; `g(0) = 0` needed | none |
| 4.5 complete Bell | random `x, y`, `n ≤ 6`; recurrence against supplier 1.2 at `n+1` | convolution true; `(n+1) (n choose k−1) = (n+1 choose k) k` | holds | none |
| 5.1 Faà di Bruno | `f = 5+t+t²+3t³+2t⁴`, `g` as in 4.4, `n ≤ 6` | both sides equal for each `n` | holds | none |
| 5.2 Bell matrix of a composite | same `f, g`, `n, k ≤ 6`; `f = t+t²`, `g = t+t³/2` at `(4,1)` | all equal; `24`, other order `36` | holds; order pinned | none |
| 5.3 moments and cumulants | two-point; exponential; `(k−1)!` dropped; random `μ` with `μ₀ = 1`; `n = 0` | `1/2,1/4,0,−1/8,0,1/4`; `(n−1)!`; `1,1,1,−1,−19`; `egf μ = exp(egf κ)` to `t⁶`; `1 ≠ κ₀ = 0` | holds; Möbius form now `n ≥ 1` | none |
| 5.4 special values | `(5,2)`, `(4,2)` at each sequence; `B_{6,3}(0,x₂,0,…)` | `50`; `36`, `24`, `48`; `(4 choose 2)·2·4 = 48`; `15x₂³` | holds | none |
| 6.1 `[g, f]` | `(1, eᵗ−1)` at `(3,2)`; `[2+t, t+t²]` columns `0, 1` | ordinary `1`, `S(3,2) = 3`; `2,1,0` and `0,2,6,6,0` | holds | none |
| 6.2 fundamental theorem, product | `[1, t/(1−t)]²` at `(3,1)`; `aₖ = yᵏ` | `3!·4 = 24` for `[1, t/(1−2t)]`; `egf a = e^(yt)` | holds | none |
| 6.3 exponential group, exponential `A`-sequence | `x = (1+t, t+t²)`, `y = (1−t, t+t³)`; `[1, eᵗ−1]` | `(4,1)`: `0 = 0`, wrong order `−24`; `A = 1+t/2−t²/12+t³/24−19t⁴/720`; (6.2.16) true, ordinary recurrence false | holds | none |
| 6.4 Pascal, Stirling, Lah, Bell arrays | `[1, t/(t−1)]`; `(eᵗ, t)` ordinary; `g = 1+t` at `(1,2)`; `logOf (mk 1)` | `(−1)ᵏ L(n,k)`; `1/(n−k)!`; `1 ≠ 0`; Mathlib `log` is `log(1+t)`, so `log(1/(1−t))` | holds; `g(0) = 0` needed | none |

- Downstream use: the exponential representation of the Riordan group and its row polynomials (FiniteOperatorCalculus, supplier contract "From BellPolynomialsAndRiordanArrays", at its open head), 5 clauses: commutative `ℚ`-algebra → Lean binders; group of pairs with product law → 2.1 on `TauCeti.FormalCoordinate` and `SemidirectProduct`; Appell and Lagrange subgroups → 2.3; `[g, f]`, its fundamental theorem, product and row-polynomial corollary → 6.1, 6.2; multiplicative and faithful exponential matrix → 6.3.
- Downstream use: the Faà di Bruno formula (SymbolicMethodAndCombinatorialClasses, "Nearby owners", names 5.1), 4 clauses: commutative ring → Lean binder; `g(0) = 0` → hypothesis; composite → Mathlib `PowerSeries.subst`; `B_{n,k}(g)` → 4.1 with the evaluation of Conventions, through 4.4 on ExponentialFormulaAndLabelledStructures 1.1.
- Downstream use: the special values and arrays that StirlingLahAndBellNumbers hands over (its downstream list), 3 clauses: `B_{n,k}` at a sequence → 4.1; column generating functions → StirlingLahAndBellNumbers 4.2, 6.4 and ExponentialFormulaAndLabelledStructures 2.2; powers → 4.4. All three are in `Suggested.lean` or are prose targets one step from it.
- Source locators checked against the text: 0 of 68 (36 Shapiro et al., 17 Comtet, 9 Pitman, 6 Charalambides); see Not verifiable.
- Library declarations opened at the pin (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): `Multiset.bell` with its counting TODO and `Nat.bell` (`Mathlib/Combinatorics/Enumerative/Bell.lean`); `PowerSeries.log`, `PowerSeries.logOf` (`Mathlib/RingTheory/PowerSeries/Log.lean`); `Nat.stirlingFirst` (unsigned), `Nat.stirlingSecond` (`Mathlib/Combinatorics/Enumerative/Stirling.lean`); `TauCeti.FormalCoordinate.toPowerSeries_mul`, `toPowerSeries_inv` (`TauCeti/RingTheory/PowerSeries/Coordinate/Basic.lean`); `PowerSeries.subst_eq_iff_eq_subst_substInvOfIsUnit` (`TauCeti/RingTheory/PowerSeries/Subst/Inv.lean`); `PowerSeries.subst_exp_logOf`, `PowerSeries.logOf_subst_exp` (`TauCeti/RingTheory/PowerSeries/Log/Basic.lean`); `Nat.lah` (`TauCeti/Combinatorics/Enumerative/Lah.lean`); `Finpartition.comap` (`TauCeti/Order/Partition/Finpartition.lean`). The file's 28 `#check` lines confirm the other named declarations. A search of both libraries by object finds no Riordan array, partial Bell polynomial, formal Faà di Bruno formula or formal moment–cumulant statement (hits: the analytic Faà di Bruno formula, probabilistic cumulant generating functions, noncrossing partitions).
- Cross-roadmap citations resolved, all on main: 17 of 17. ExponentialFormulaAndLabelledStructures 1.1, 1.2, 2.1, 2.2 (`egf` and `blockProductSum` agree word for word with its `Suggested.lean`); MobiusFunctionsOfLattices 4.1; FormalLagrangeInversion 4.1, 4.3, 7.2; StirlingLahAndBellNumbers 1.1, 1.4, 4.1, 4.2, 6.1, 6.4; SpecialFunctionsOrthogonalPolynomialsGeneral 10.3; SymbolicMethodAndCombinatorialClasses 4.5; MathematicalStatisticsHigherOrderAndResampling 4.1. FiniteOperatorCalculus (open) is named only as a consumer, and its Layers 3, 4 and 6 are as the README describes them.
- Dependency check output: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the roadmap folder is changed.
- Elaboration of `Suggested.lean` at the pins: 29 warnings, all `declaration uses sorry`; no error; no `set_option`, no sorry'd definition, `theorem` throughout. All 87 signatures read against the README: every binder is explicit and the generality agrees (commutative ring; semiring for Bell polynomials; `ℚ`-algebra for 5.3 and Layer 6). The description's counts (70 theorems: 29 admitted, 37 proved, 4 corollaries; 15 definitions and 2 copies) agree with the file.
- One-tactic probe on a copy: all 29 admitted statements tried with `rfl`, `simp` and `simp` with the definitions unfolded; none closed. The 37 proved lemmas are marked in the README and the module docstring as sanity statements of the definitions, not targets.
- The pull request's text read against the head: the title, the supplier list, the pins, the imports and the counts agree with it.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 (remark) | FormalLagrangeInversion 4.1 | yes, main | yes | existence and uniqueness of the solution of `f = X φ(f)` with `f(0) = 0` |
| 3.1 (remark) | FormalLagrangeInversion 4.3 | yes, main | yes | power corollary `n [Xⁿ] fᵏ = k [Xⁿ⁻ᵏ] φⁿ`, `1 ≤ k ≤ n` |
| 4.4 | ExponentialFormulaAndLabelledStructures 1.1 | yes, main | yes | first conclusion, `c 0 = 0`, `ℚ`-algebra |
| 4.5 | ExponentialFormulaAndLabelledStructures 1.1, 1.2 | yes, main | yes | block-product sums; 1.2 at `n + 1` is `(n + 1)` times the recurrence |
| 5.3 (prose) | ExponentialFormulaAndLabelledStructures 1.1 | yes, main | yes | second conclusion, `egf (blockProductSum c) = exp C` |
| 5.3 (prose) | MobiusFunctionsOfLattices 4.1 | yes, main | yes | `μ(⊥, ⊤) = (−1)^(n−1) (n−1)!` for `n ≥ 1`, product over blocks |
| 5.4 | ExponentialFormulaAndLabelledStructures 2.1 | yes, main | yes | partitions of `s` with `k` blocks number `S(#s, k)` |
| 5.4, 6.4 | StirlingLahAndBellNumbers 4.2 | yes, main | yes | both first-kind column series, over a `ℚ`-algebra |
| 5.4, 6.4 (prose) | StirlingLahAndBellNumbers 6.1, 6.4 | yes, main | yes | `Nat.lah`; `k! ∑ₙ L(n,k) Xⁿ/n! = (X/(1−X))ᵏ` |
| 5.4 | FormalLagrangeInversion 7.2 | yes, main | yes | `n [Xⁿ] Tᵏ = k nⁿ⁻ᵏ/(n−k)!` for `k ≤ n` |
| 6.1 | ExponentialFormulaAndLabelledStructures 1.1 | yes, main | yes | the definition of `egf` (copied) |
| 6.4 | ExponentialFormulaAndLabelledStructures 2.2 | yes, main | yes | `k! ∑ₙ S(n,k) Xⁿ/n! = (eˣ−1)ᵏ` over `ℚ` |
| 6.4 (prose) | StirlingLahAndBellNumbers 1.1, 1.4 | yes, main | yes | `s(n,k) = (−1)^(n−k) [n k]`; both orthogonality sums |

Overlap check: read FiniteOperatorCalculus, EulerAndNorlundPolynomials (open) and StirlingLahAndBellNumbers, ExponentialFormulaAndLabelledStructures, FormalLagrangeInversion, SymbolicMethodAndCombinatorialClasses (main); `egf`, block-product sums and the exponential formula over `ℚ`-algebras: ExponentialFormulaAndLabelledStructures 1.1 (copied verbatim, cited); the Riordan group, exponential arrays and the row-polynomial corollary: this roadmap (FiniteOperatorCalculus consumes them and copies the definitions in its own namespace); special values of 5.4 and arrays of 6.4: this roadmap (StirlingLahAndBellNumbers hands them over and owns the numbers and their column series); entries of Lagrange arrays: FormalLagrangeInversion 4.3; the set-partition compositional formula: SymbolicMethodAndCombinatorialClasses 4.5, with the Bell-polynomial form here; EulerAndNorlundPolynomials shares nothing. A search of every open roadmap and of main for Riordan arrays, Bell polynomials and moment–cumulant formulas finds no other owner (the remaining hits are free cumulants in FreeProbability and RandomMatrices and a mention of a third-party file in TotalNonnegativityAndBidiagonalFactorization).

Source independence: 0 passages compared with 0 sources (none of the four texts could be read); largest share Shapiro et al., 36 of 68 locators; contents not compared with Shapiro et al. (neither the text nor its contents page was read). By the README's locators alone, Layers 1–2 draw on its Ch. 3, Layer 3 on Ch. 4 and Layer 6 on Ch. 6, with Layers 4–5 (Comtet, Charalambides, Pitman) between them; the order 1 → 2 → 3 is forced by the `*Needs:*` lines of 2.1, 2.2 and 3.1.

Research link: Layers 1–3 and 6 state the Riordan group theory of Shapiro, Sprugnoli, Barry, Cheon, He, Merlini and Wang (2022), with Rogers' `A`-sequence characterization; Layers 4–5 the Bell-polynomial calculus of Comtet (1974) and the moment–cumulant inversion as in Pitman (2006). FiniteOperatorCalculus (open) consumes Layer 6 for the Sheffer correspondence. Rests on the README.

## Not verifiable

- Shapiro et al., *The Riordan Group and Applications* (Springer, 2022), all 36 locators, including the sampled 1.1, 1.2, 1.3, 2.2, 2.3, 3.2, 6.2, 6.4: not in the local texts; the publisher's page for the book redirects to a sign-in, which was not followed.
- Comtet, *Advanced Combinatorics* (Reidel, 1974), all 17 locators, including the sampled 4.3, 4.5, 5.1, 5.2, 5.4: not in the local texts; no open copy known.
- Charalambides, *Enumerative Combinatorics* (CRC, 2002), all 6 locators, including the sampled 5.1 and 5.3: not in the local texts; no legal copy found.
- Pitman, *Combinatorial Stochastic Processes* (LNM 1875, 2006), all 9 locators, including the sampled 4.1, 5.1, 5.2, 5.3, 5.4: a request for the lecture notes on the author's Berkeley page was stopped after nine minutes without text; the README cites the Springer pages, which differ from those notes.
- The mathematics of every sampled target was checked by computation instead (table above); what is unverified is the theorem numbers, the pages and the sources' own hypotheses.

Automatic checks set aside as false positives: two names ending in a prime, `PowerSeries.coeff_subst'` and `PowerSeries.coeff_subst_finite'`, were read as declarations this roadmap claims to make; they are Mathlib's (`Mathlib/RingTheory/PowerSeries/Substitution.lean`), the README cites them as such, and the Lean file pins both with `#check`.

## Source issues

- none

## For the human reviewers

- Not tested: Shapiro et al. (Springer, 2022) has the largest share of the locators (36 of 68); neither its text nor its contents page was read, so wording and arrangement were not compared with it, nor with Comtet, Charalambides or Pitman.
- Licence: by the README's section "Prior formalization", `Suggested.lean` shares names and statements with the author's own public repository `bjbraams/lean-COMB` at commit 8341dcc (`COMB/RiordanArray/`, `COMB/Bell/`), described there as Apache-2.0; the repository itself was not opened.
