# Review of BellPolynomialsAndRiordanArrays (pull request #4358 at 9cabed3)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the README and of `Suggested.lean` was recomputed on degenerate and small cases (the values are in the table kept on the board), every Check that gives an explicit value was recomputed with exact rationals and agrees, the file elaborates with `sorry` as its only warning, and every cross-roadmap citation resolves. There are two small corrections (the description still lists a supplier as an open pull request although it is on main; `Suggested.lean` carries statements that ask an implementer for nothing) and four format notes, none blocking. Left to the human reviewers: none of the four cited books could be read from a legal open copy, so no locator and no wording was compared with a source, and the Lean file is adapted from the author's own public formalisation.

## C01 — The description lists ExponentialFormulaAndLabelledStructures as an open pull request, but it is on main

A reader of the description would hold this pull request back behind a dependency that is already met. The description says, under "Open PRs", "ExponentialFormulaAndLabelledStructures (#3561, checked at head 6386894)" and carries the line "depends on: #3561", and under "On main" it says "None is consumed". Main now has `TauCetiRoadmap/ExponentialFormulaAndLabelledStructures/README.md`, with 1.1 (the exponential formula, both conclusions, `c(0) = 0`), 1.2, 2.1 and 2.2 as this README cites them, and with `egf` and `blockProductSum` in its `Suggested.lean` word for word as copied here; the branch point of this pull request predates it.

The text that would be right: move the ExponentialFormulaAndLabelledStructures entry (1.1, 1.2, 2.1, 2.2) under "On main", replace "None is consumed" by it, and drop "depends on: #3561". The other three (FormalLagrangeInversion, StirlingLahAndBellNumbers, MobiusFunctionsOfLattices) are still open and are described correctly.

## C02 — `Suggested.lean` carries 27 proved lemmas and three admitted statements that close in one `simp` call

The file is the roadmap's acceptance test, and these thirty declarations ask an implementer for nothing, so they hide the forty-odd statements that do. The 27 lemmas the README calls "proved API" are each `rfl`, a structure field or a few lines (the module docstring says so). Of the admitted ones, on a copy of the file, `MvPolynomial.map_partialBell` closes by `simp [MvPolynomial.partialBell]`, and `RiordanGroup.toMatrix_mul` and `RiordanGroup.toExpMatrix_mul` close by one `simp` with `d_mul`, `h_mul` and the product theorems of 1.2 and 6.2 (with `x.constantCoeff_h` as the hypothesis). The five boundary values of 4.1 (`B_{0,0}`, `B_{n+1,0}`, `n < k`, `B_{n,1}`, `B_{n,n}`) are degenerate cases of the same kind, though they did not close in one call.

The smallest repair, for each: mark it in its docstring as a sanity check of the definition it accompanies, or keep its fact in the README only (as the API bullet it already is, in prose without a Lean name, or as a Check). Nothing here is false and nothing needs deleting from the README.

## N01 — The import block is not the single line `import Mathlib`

`Suggested.lean` opens with `module`, fourteen `public import Mathlib.<submodule>` lines and `@[expose] public section`. The project's form for this file is `import Mathlib` followed only by the `TauCeti.*` modules used (here the three already named), and its merge checks refuse any other import block. The statements elaborate either way.

## N02 — The trailing `#check` list stands under a section header with no declaration

The 54 `#check` lines after the namespace closes pin library names, which is allowed; the header `## Supplier declarations named in the README` above them heads no declaration. Dropping the header, or folding the sentence into the module docstring (which already announces the list), is enough.

## N03 — Thirty-one Checks end in "(script)"

The word points at a file no reader has. Each of these Checks already says what is computed and on which range, so the parenthesis can go.

## N04 — The `*Needs:*` line of 5.3 lists two suppliers that only the prose corollaries use

MobiusFunctionsOfLattices 4.1 serves only the Möbius-form corollary (the supplier contracts say "prose corollary only"), and ExponentialFormulaAndLabelledStructures 1.1 only the forward formula and the copied `egf`; the equivalence itself needs 4.4, 5.1 and the `exp`/`logOf` pair. Marking them on the `*Needs:*` line as used by the corollaries only would keep an implementer of the headline from waiting on an open roadmap.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 array `(d, h)`, diagonal | `(2+t, 3t+t²)`, `n ≤ 4`; `n = 0`; `(1, 1+t)` at `(0,3)` | diagonal `2, 6, 18, 54, 162` = `d(0)h'(0)ⁿ`; `(0,0)` entry `d(0)`; `[t⁰](1+t)³ = 1 ≠ 0` | holds; `h(0)=0` needed | none |
| 1.2 fundamental theorem, product | `d = A = 1`; `h = t+t²`, `g = t+t³` at `(4,1)` | both sides `δₙ₀`; matrix product `3`, `(1, g(h))` `3`, `(1, h(g))` `2` | holds; order of composite pinned | none |
| 1.3 Pascal | `n, k ≤ 9`; Catalan `(C, tC)` rows 0–4; `(1/(1−t), t)` at `(2,1)` | all `(n choose k)`; rows `1; 1 1; 2 2 1; 5 5 3 1; 14 14 9 4 1`; entry `1 ≠ 2` | holds | none |
| 2.1 group law, inverse | `h = t+t²`; `d = 2+t−t²`; `1/d` in place of `1/d(h̄)` | `h̄ = t−t²+2t³−5t⁴+14t⁵`; product identity to `n = 8`; wrong inverse gives `−1/2` at `(2,0)` | holds | none |
| 2.1 `riordanAction` direction | `1/(1−t)` under `t+t²`; `d = 1+t+t²`, `h = t+t²`, `g = t+t³` | `1,1,2,3,5,8,13`; `[t⁴]d(g(h)) = 6`, `[t⁴]d(h(g)) = 5` | opposite group is right | none |
| 2.2 matrices, truncations, faithfulness | `N = 0`; zero ring; `(0, h)` outside the group | empty matrices equal; sum over `j ≤ n` = sum over `j < N` for `n < N` by triangularity; `(0,h)` all zero | holds; unit `d(0)` needed | none |
| 2.3 Appell, Lagrange, Bell subgroup | `u = 3+t+4t²+t³+5t⁴`; `(1+2t, t+2t²)(1−t², t−t³)`; `(td/h, t)(h/t, h)` | Toeplitz rows `3; 1 3; 4 1 3; …`; product has `h = t·d`; factorisation gives `(d, h)` | holds | none |
| 3.1 `A`-sequence | Pascal, Catalan, `h = 3t+t²`, identity; junk `subst` | `A = 1+t`; `A = 1/(1−t)`; `A(0) = 3`; `A = 1`; `h = X·(anything)` has `h(0) = 0` whatever `subst` returns | holds | none |
| 3.2 Rogers | `M = e₀₀` with `a = 0`; zero ring; diagonal of the recurrence | recurrence `0 = 0` holds, diagonal `0` not a unit; both sides true; `M_{n+1,n+1} = a₀M_{n,n}` so `a₀` unit | iff holds with unit diagonal | none |
| 3.3 `Z`-sequence | Pascal, Catalan, `(2+t−t², t+t²)`; matrix not triangular | `Z = 1`; `Z = 1/(1−t)`; `d(1−tZ(h)) = 2 + 0t + … + 0t⁸`; `zₙ` solved from row `n` since `M_{n,n}` unit | holds for every unit-diagonal matrix | none |
| 4.1 `B_{n,k}` | `(0,0)`, `(n+1,0)`, `(0,1)`, `(4,2)`, `(5,3)`, `(6,2)`; `n+1−k` at `k = 0` | `1`; `0`; `0`; `4x₁x₃+3x₂²`; `10x₁²x₃+15x₁x₂²`; variables `x₁..x₅`; `Icc 1 (n+1)` contains the empty variable set | holds | none |
| 4.2 block sizes, multinomial | `{2,2}`, `{1,1,2}`, `m = {0}` with `s = ∅`, `n = 0` | `4!/(2!2!2!) = 3`; `4!/(2·2!) = 6`; `bell {0} = 1` against `0` partitions; `bell 0 = 1 = B_{0,0}` | holds; `0 ∉ m` needed | none |
| 4.3 homogeneity, weight, scaling | zero polynomial (`n < k`); `(0,0)`; exponents exchanged at `(5,2)` | zero is homogeneous of every degree; `1 = a⁰b⁰·1`; `a⁵b² ≠ a²b⁵` | holds | none |
| 4.4 recurrence, powers | `B_{3,2}`; `(n+1 choose r)` variant; `g = t+t²`, `(3,2)`; `g = 1+t`, `(1,2)` | `x₁x₂+2x₁x₂ = 3x₁x₂`; variant `4x₁x₂`; `3!·2 = 12 = 2!·3·1·2`; `2 ≠ 0` | holds; `g(0)=0` needed | none |
| 4.5 complete Bell | `Yₙ(1,1,…)`, `n ≤ 7`; `Y₂(x+y)` | `1,1,2,5,15,52,203,877`; `Y₂(x)+2x₁y₁+Y₂(y)` | holds | none |
| 5.1 Faà di Bruno | `f = eᵗ`, `g = eᵗ−1`; `n = 0` | Bell numbers `1,1,2,5,15,52,203,877`; `h₀ = f₀·B_{0,0}` | holds | none |
| 5.2 Bell matrix of a composite | `f = t+t²`, `g = t+t³/2` at `(4,1)`; `f(0) ≠ 0`; Stirling pair | `B_{4,1}(f(g)) = 24 = ∑ⱼB_{4,j}(g)B_{j,1}(f)`; other order `36`; `x₀` absent so `f(0)` drops; product identity to `8` | holds; order pinned | none |
| 5.3 moments and cumulants | normal, exponential, Poisson(1), two-point; `(k−1)!` dropped; `μ₀ = 2` | `κ = 0,1,0,…`; `(n−1)!`; all `1`; `1/2,1/4,0,−1/8,0,1/4`; `1,1,1,−1,−19`; formula unchanged but `egf μ(0) = 2` | holds; `μ₀=1` needed | none |
| 5.4 special values | `(5,2)`, `(4,2)`; `n,k ≤ 7`; `B_{6,3}(0,x₂,0,…)` | `15`, `50`, `36`, `24`, `48`; `(n choose k)kⁿ⁻ᵏ` and `(n choose k)k nⁿ⁻ᵏ⁻¹` agree; `15x₂³` | holds | none |
| 6.1 `[g, f]` | `[g, t]` at `(3,1)`, `g = 2+t+5t²`; `(1, eᵗ−1)` at `(3,2)` | `30 = 3·2!·5`; ordinary entry `1`, exponential `3 = S(3,2)` | holds | none |
| 6.2 fundamental theorem, product | `[1, t/(1−t)]²` | equals `[1, t/(1−2t)]` to order 9; `24` at `(3,1)` | holds | none |
| 6.3 exponential group, exponential `A`-sequence | `x = (1+t, t+t²)`, `y = (1−t, t+t³)` at `(4,1)`; `[1, eᵗ−1]`; `[2+t, t+t²]` | `0 = 0`, wrong order `−24` (orders agree at `(3,1)`: `−6`, `(4,2)`: `12`); `A = 1+t/2−t²/12+t³/24−19t⁴/720`, (6.2.16) holds `n,k ≤ 6`, ordinary recurrence fails; columns `2,1,0` and `0,2,6,6,0` | holds | none |
| 6.4 Pascal, Stirling, Lah | `[eᵗ, t]`, `n,k ≤ 9`; Lah rows 0–4; `[1,eᵗ−1][1,log(1+t)]` | `(n choose k)`; `1; 0 1; 0 2 1; 0 6 6 1; 0 24 36 12 1`; identity to `8`; `(eᵗ,t)` ordinary at `(2,1)` is `1 ≠ 2` | holds | none |

- Downstream use: the matrix representation of the Riordan group (`RiordanGroup.toMatrix_mul`, FiniteOperatorCalculus consumes 2.1 and 2.3), 4 clauses: commutative ring → Lean binder; group of pairs → 2.1 on Tau Ceti `TauCeti.FormalCoordinate` and Mathlib `SemidirectProduct`; array entries → 1.1; finite-sum product → Conventions and 1.2.
- Downstream use: the Faà di Bruno formula (`PowerSeries.factorial_mul_coeff_subst`), 4 clauses: commutative ring → Lean binder; `g(0) = 0` → hypothesis `hg`; composite → Mathlib `PowerSeries.subst`; `B_{n,k}(g)` → 4.1 with the evaluation of Conventions; route → 4.4 (which rests on ExponentialFormulaAndLabelledStructures 1.1, on main).
- Downstream use: the exponential representation (`RiordanGroup.toExpMatrix_mul`, FiniteOperatorCalculus 6.3 at its open head), 3 clauses: commutative `ℚ`-algebra → Lean binders; exponential matrix → 6.1, 6.3; product → 6.2 with 2.1. The statement is in `Suggested.lean` and elaborates as written; no instance or hypothesis beyond the README's was needed.
- Source locators checked against the text: 0 of 67 (32 Shapiro et al., 18 Comtet, 10 Pitman, 7 Charalambides); see Not verifiable.
- Library declarations opened at the pin: `Multiset.bell`, `Multiset.bell_eq`, `Nat.bell` (`Mathlib/Combinatorics/Enumerative/Bell.lean`); `PowerSeries.coeff_subst'`, `PowerSeries.coeff_subst_finite'` (`Mathlib/RingTheory/PowerSeries/Substitution.lean`); `PowerSeries.log`, `coeff_log`, `logOf` (`Mathlib/RingTheory/PowerSeries/Log.lean`); `TauCeti.FormalCoordinate.toPowerSeries_mul`, `toPowerSeries_inv`, `subst_subst` (`TauCeti/RingTheory/PowerSeries/Coordinate/Basic.lean`); `PowerSeries.eq_subst_substInvOfIsUnit_of_subst_eq` (`TauCeti/RingTheory/PowerSeries/SubstInv.lean`); `PowerSeries.subst_exp_logOf`, `logOf_subst_exp` (`TauCeti/RingTheory/PowerSeries/Log.lean`). The other 40 named library declarations are confirmed by the file's own `#check` lines elaborating. No Riordan array, partial Bell polynomial, formal Faà di Bruno formula, count of set partitions by `Multiset.bell` or formal moment–cumulant statement exists in the pinned Mathlib or Tau Ceti (searched by object).
- Cross-roadmap citations resolved: 17 of 17. On main: ExponentialFormulaAndLabelledStructures 1.1, 1.2, 2.1, 2.2; SpecialFunctionsOrthogonalPolynomialsGeneral 10.3; MathematicalStatisticsHigherOrderAndResampling 4.1; FreeProbability. At open heads: FormalLagrangeInversion 4.1, 4.3, 7.2; StirlingLahAndBellNumbers 1.1, 1.4, 4.1, 4.2, 6.1, 6.4; MobiusFunctionsOfLattices 4.1.
- Dependency check output: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: 40 warnings, all `declaration uses sorry`; no error. All 84 signatures read against the README: every binder is explicit in its own signature, none lost; the README's generality equals the Lean's in each (commutative ring, semiring for Bell polynomials, `ℚ`-algebra for 5.3 and Layer 6).
- One-tactic probe on a copy: 12 admitted statements tried, 3 closed (C02); the description's counts (67 theorems, 40 admitted, 27 proved, 15 definitions and 2 copies) agree with the file.

Overlap check: read FiniteOperatorCalculus, StirlingLahAndBellNumbers, FormalLagrangeInversion (open) and ExponentialFormulaAndLabelledStructures (main); `egf`, block-product sums and the exponential formula over `ℚ`-algebras: ExponentialFormulaAndLabelledStructures 1.1 (copied verbatim, cited); Riordan group, exponential arrays and their row-polynomial corollary: this roadmap (FiniteOperatorCalculus consumes them); special values of 5.4 and arrays of 6.4: this roadmap (StirlingLahAndBellNumbers hands them over and owns the numbers); entries of Lagrange arrays: FormalLagrangeInversion 4.3; Sheffer sequences: SpecialFunctionsOrthogonalPolynomialsGeneral 10.3. Nothing has two owners.

Source independence: 0 passages compared with 0 sources (none of the four texts could be read); largest share Shapiro et al., 32 of 67 locators; contents not compared with Shapiro et al. (text and contents page not read). By the README alone, Layers 1–3 and 6 draw on its Ch. 3, 4 and 6 with Layers 4–5 (Comtet, Charalambides, Pitman) between them, and the order 1 → 2 → 3 is forced by the `*Needs:*` lines of 2.1, 2.2 and 3.1.

Research link: Layers 1–3 and 6 state the Riordan group theory of Shapiro, Sprugnoli, Barry, Cheon, He, Merlini and Wang (2022), with Rogers' `A`-sequence characterization; Layers 4–5 the Bell-polynomial calculus of Comtet (1974) and the moment–cumulant inversion as in Pitman (2006). FiniteOperatorCalculus (open) consumes Layer 6 for the Sheffer correspondence. Rests on the README.

## Not verifiable

- Shapiro et al., *The Riordan Group and Applications* (Springer, 2022), all 32 locators, including the sampled 1.1, 1.3, 2.2, 2.3, 3.1, 3.3, 6.1, 6.3, 6.4: a paywalled monograph, not in the sources cache, no open copy known.
- Comtet, *Advanced Combinatorics* (Reidel, 1974), all 18 locators, including the sampled 4.2, 4.3, 4.5, 5.2: not in the sources cache, no legal open copy known.
- Charalambides, *Enumerative Combinatorics* (CRC, 2002), all 7 locators, including the sampled 4.2: not in the sources cache, no legal open copy known.
- Pitman, *Combinatorial Stochastic Processes* (LNM 1875, 2006), all 10 locators, including the sampled 4.1, 5.2, 5.3: the copy on the author's Berkeley page was requested twice through the sources service; both runs (10 and 25 minutes) were stopped before any text was produced.
- The mathematics of every sampled target was checked by computation instead (table above); what is unverified is the theorem numbers, pages and the sources' hypotheses.

Automatic checks set aside as false positives: two names with a trailing prime, `PowerSeries.coeff_subst'` and `PowerSeries.coeff_subst_finite'`, were read as declarations this roadmap claims to make; they are Mathlib's (`Mathlib/RingTheory/PowerSeries/Substitution.lean`) and the README cites them as such.

## Source issues

- none

## For the human reviewers

- Not tested: Shapiro et al. (Springer, 2022) has the largest share of the locators (32 of 67); neither its text nor its contents page was read, so wording and arrangement were not compared with it, nor with Comtet, Charalambides or Pitman.
- Licence: `Suggested.lean` agrees in names, binder names and statements with the author's own public repository `bjbraams/lean-COMB` at commit 8341dcc (`COMB/RiordanArray/Basic.lean`, `COMB/Bell/FaaDiBruno.lean`), which the README (section "Prior formalization") describes as Apache-2.0.
