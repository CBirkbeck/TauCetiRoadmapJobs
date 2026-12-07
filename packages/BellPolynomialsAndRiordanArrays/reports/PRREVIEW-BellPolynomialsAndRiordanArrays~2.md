# Review of BellPolynomialsAndRiordanArrays (pull request #4358 at 1735d2d)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the README and of `Suggested.lean` was recomputed on degenerate and small cases, and every Check with an explicit value was recomputed with exact rationals and agrees. The file elaborates with `sorry` as its only warning, no admitted statement closes in one tactic, and every cross-roadmap citation resolves. There is one small correction (the Möbius form of 5.3 does not say `n ≥ 1`, and fails at `n = 0`) and one format note, neither blocking. Left to the human reviewers: none of the four cited books could be read from a legal copy, so no locator, wording or arrangement was compared with a source.

## C01 — The Möbius form of the cumulant formula in 5.3 holds only for `n ≥ 1`, and the sentence does not say so

The prose corollaries of 5.3 are targets, so an implementer who states this one as written, for every `n`, states something false at `n = 0`. The sentence (README line 598) is "So `κₙ = ∑_π Möb(π, ⊤) ∏_{B ∈ π} μ_{|B|}` over the set partitions `π` of `Fin n`". At `n = 0` the only partition of `Fin 0` is the empty one, `⊥ = ⊤`, so `Möb(⊥, ⊤) = 1` and the empty product is `1`: the right side is `1`, while the standing hypothesis is `κ₀ = 0`. The supplier agrees: MobiusFunctionsOfLattices 4.1 states `(−1)^(n−1) (n − 1)!` for `n ≥ 1` only and records the empty case `μ(⊥, ⊤) = 1` in its Checks. The headline above it is correctly restricted to `n ≥ 1`.

The smallest change: "So, for `n ≥ 1`, `κₙ = …`".

## N01 — The powers theorem of 4.4 stands under the Layer 5 header in the Lean file

`PowerSeries.factorial_mul_coeff_pow` carries the docstring "4.4" but sits under `## Layer 5: Faà di Bruno and cumulants`, and the module docstring lists it under "Layer 5"; the README has it in Layer 4. The Lean header also drops "Bell matrices" from the README's Layer 5 title. Listing the theorem under Layer 4 in the module docstring would let a reader match the two files.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 array `(d, h)`, triangularity, diagonal | `(2+t, 3t+t²)`, `n ≤ 4`; `(1, 1+t)` at `(0,3)`; `n = k = 0` | diagonal `2, 6, 18, 54, 162` = `d(0)h'(0)ⁿ`; entry `1 ≠ 0`; `d(0)` | holds; `h(0) = 0` needed | none |
| 1.2 fundamental theorem, product | `d = A = 1`; `h = t+t²`, `g = t+t³` at `(4,1)` | both `δₙ₀`; matrix product `3`, `(1, g(h))` `3`, `(1, h(g))` `2` | holds; order pinned | none |
| 1.3 Pascal | `n, k ≤ 9`; Catalan rows 0–4; `(1/(1−t), t)` at `(2,1)` | all `(n choose k)`; `1; 1 1; 2 2 1; 5 5 3 1; 14 14 9 4 1`; `1 ≠ 2` | holds | none |
| 2.1 group law, inverse, action | `h = t+t²`, `d = 2+t−t²`; `d = 1+t+t²`, `g = t+t³` | `h̄ = t−t²+2t³−5t⁴+14t⁵`; product is identity to `t⁸`; `1/d` variant `−1/2` at `(2,0)`; `[t⁴]`: `6` vs `5` | holds; opposite group right | none |
| 2.2 matrices, truncation, faithfulness | `N = 0`; `(0, h)`; zero ring | empty matrices; sum over `j ≤ n` equals sum over `j < N` by triangularity; `(0, h)` all zero | holds; unit `d(0)` needed | none |
| 2.3 Appell, Lagrange, Bell subgroup | `(1+2t, t+2t²)(1−t², t−t³)`; `(td/h, t)(h/t, h)`; `h ↦ (1, h)` | `h − t·d = 0` to `t¹⁰`; product `(d, h)`; `(1,h)(1,g) = (1, g(h))`, reversed | holds; inverse in `lagrangeHom` needed | none |
| 3.1 `A`-sequence | Pascal, Catalan, `3t+t²`, `d = 2+t−t²`, `h = t+t²` | `A = 1+t`; `1/(1−t)`; `A(0) = 3`; `A h̄ = t`, `h = tA(h)`, recurrence `n, k ≤ 4`; Lagrange entries to `n = 8` | holds | none |
| 3.2 Rogers | `M = e₀₀`, `a = 0`; `a = (1,0,…)`, row 0 `= (1,1,0,…)`; zero ring | recurrence `0 = 0`, diagonal `0`; unit diagonal, recurrence holds, `M₀₁ = 1`: not a group matrix; both sides true | iff holds; both hypotheses needed | none |
| 3.3 `Z`-sequence | Pascal, Catalan, `(2+t−t², t+t²)`; `M = 0` | `z = 1,0,0,…`; `z = 1,1,1,…`; `d(1−tZ(h)) = 2 + 0t + … + 0t⁸`; every `z` works for `M = 0` | holds; unit diagonal needed | none |
| 4.1 `B_{n,k}`, variables | `(0,0)`, `(n+1,0)`, `(0,1)`, `(6,2)`, `n < k` | `1`; `0`; `0`; `x₁x₅, x₂x₄, x₃²`; zero polynomial, `Icc 1 (n+1−k)` still contains its variables | holds | none |
| 4.2 block sizes, multinomial | `{2,2}`, `{1,1,2}`, `m = {0}`, `s = ∅`; `m.sum ≠ |s|` | `3`; `6`; `bell {0} = 0!/(0!·1) = 1` against `0` partitions; count `0` against `bell m ≥ 1` | holds; both hypotheses needed | none |
| 4.3 homogeneity, weight, scaling | `n < k`; `(0,0)`; exponents exchanged at `(5,2)` | zero is homogeneous of every degree; `1 = a⁰b⁰`; `a⁵b² ≠ a²b⁵` | holds | none |
| 4.4 recurrence, powers | `B_{3,2}`; `g = t+t²`, `(3,2)`; `g = 1+t`, `(1,2)`; `g = 2t+t²+7t³`, `n, k ≤ 6` | `3x₁x₂` (variant `4x₁x₂`); `12 = 12`; `2 ≠ 0`; all equal | holds; `g(0) = 0` needed | none |
| 4.5 complete Bell | `Yₙ(1,1,…)`, `n ≤ 7`; `Y₂(x+y)` | `1,1,2,5,15,52,203,877`; `Y₂(x)+2x₁y₁+Y₂(y)` | holds | none |
| 5.1 Faà di Bruno | `f = 5+t+t²+3t³`, `g = 2t+t²+7t³`, `n ≤ 6`; `n = 0` | both sides equal for each `n`; `h₀ = f₀ B_{0,0}` | holds | none |
| 5.2 Bell matrix of a composite | `f = t+t²`, `g = t+t³/2` at `(4,1)`; `f(0) = 5`, `n, k ≤ 6`; `eᵗ−1`, `log(1+t)` | `24 = 24`, other order `36`; all equal; product is identity `n, k ≤ 6` | holds; order pinned | none |
| 5.3 moments and cumulants | normal, exponential, Poisson(1), two-point; `(k−1)!` dropped; `μ₀ = 2`; Möbius form at `n = 0` | `0,1,0,…`; `(n−1)!`; all `1`; `1/2,1/4,0,−1/8,0,1/4`; `1,1,1,−1,−19`; constant term `2`; `1 ≠ κ₀ = 0` | headline holds; prose corollary needs `n ≥ 1` | C01 |
| 5.4 special values | `(5,2)`, `(4,2)`; `1 ≤ k ≤ n ≤ 7`; `B_{6,3}(0,x₂,0,…)` | `15`, `50`, `36`, `24`, `48`; `(n choose k)kⁿ⁻ᵏ` and `(n choose k)k nⁿ⁻ᵏ⁻¹` agree; `15x₂³` | holds | none |
| 6.1 `[g, f]` | `[g, t]` at `(3,1)`, `g = 2+t+5t²`; `(1, eᵗ−1)` at `(3,2)` | `30 = 3·2!·5`; ordinary `1`, `S(3,2) = 3` | holds | none |
| 6.2 fundamental theorem, product | `[1, t/(1−t)]²` at `(3,1)`; row 4 of `[1, eᵗ−1]` | `24 = 24` for `[1, t/(1−2t)]`; `0,1,7,6,1` | holds | none |
| 6.3 exponential group, exponential `A`-sequence | `x = (1+t, t+t²)`, `y = (1−t, t+t³)`; `[1, eᵗ−1]`; `[2+t, t+t²]` | `(4,1)`: `0 = 0`, wrong order `−24`; `A = 1+t/2−t²/12+t³/24−19t⁴/720`, (6.2.16) holds, ordinary recurrence fails; columns `2,1,0` and `0,2,6,6,0` | holds | none |
| 6.4 Pascal, Stirling, Lah, Bell arrays | `n, k ≤ 7` each; Lah rows 0–4; `g = 1+t` at `(1,2)`; `(eᵗ, t)` ordinary at `(2,1)` | `(n choose k)`, `S`, `[n k]`, `s` all agree; Lah row 4 `0 24 36 12 1`; `1 ≠ 0`; `1 ≠ 2` | holds; `g(0) = 0` needed | none |

- Downstream use: the exponential representation of the Riordan group and its row polynomials (FiniteOperatorCalculus, supplier contract "From BellPolynomialsAndRiordanArrays", at its open head), 5 clauses: commutative `ℚ`-algebra → Lean binders; group of pairs with product law → 2.1 on `TauCeti.FormalCoordinate` and `SemidirectProduct`; Appell and Lagrange subgroups with their isomorphisms → 2.3; `[g, f]` and its fundamental theorem and product → 6.1, 6.2; multiplicative and faithful exponential matrix → 6.3.
- Downstream use: the Faà di Bruno formula (SymbolicMethodAndCombinatorialClasses 4.5 names 5.1 as its Bell-polynomial form), 4 clauses: commutative ring → Lean binder; `g(0) = 0` → hypothesis; composite → Mathlib `PowerSeries.subst`; `B_{n,k}(g)` → 4.1 with the evaluation of Conventions; route → 4.4 on ExponentialFormulaAndLabelledStructures 1.1 (main).
- Downstream use: the special values and arrays that StirlingLahAndBellNumbers hands over (its downstream list), 3 clauses: `B_{n,k}` at a sequence → 4.1; column generating functions → StirlingLahAndBellNumbers 4.2, 6.4 and ExponentialFormulaAndLabelledStructures 2.2; powers → 4.4. All three statements are in `Suggested.lean` or are prose targets one step from it; the Lean statements elaborate as written.
- The previous review had no finding. Its two small corrections and four format notes are all taken up: the description now lists ExponentialFormulaAndLabelledStructures under "On main"; the proved lemmas are marked "sanity statements of the definitions … not targets" in the module docstring and in 2.1; the file opens with `import Mathlib` and three `TauCeti.*` lines; the trailing `#check` header is gone; no Check ends in "(script)"; the `*Needs:*` line of 5.3 marks its two suppliers "For the prose corollaries only".
- Source locators checked against the text: 0 of 68 (36 Shapiro et al., 17 Comtet, 9 Pitman, 6 Charalambides); see Not verifiable.
- Library declarations opened at the pin: `Multiset.bell`, `Multiset.bell_eq` and the counting TODO (`Mathlib/Combinatorics/Enumerative/Bell.lean`); `PowerSeries.log`, `coeff_log`, `logOf` (`Mathlib/RingTheory/PowerSeries/Log.lean`); `Nat.stirlingFirst`, `Nat.stirlingSecond` (`Mathlib/Combinatorics/Enumerative/Stirling.lean`); `TauCeti.FormalCoordinate` with `toPowerSeries_mul`, `toPowerSeries_inv`, `subst_subst`, `substAlgEquiv_mul`, `substAlgEquivHom` (`TauCeti/RingTheory/PowerSeries/Coordinate/Basic.lean`); `Finpartition.comap` (`TauCeti/Order/Partition/Finpartition.lean`). The other named library declarations are confirmed by the file's 31 `#check` lines. No Riordan array, partial Bell polynomial, formal Faà di Bruno formula or formal moment–cumulant statement is in the pinned Mathlib or Tau Ceti (searched by object; the hits are the analytic Faà di Bruno formula and free cumulants).
- Cross-roadmap citations resolved: 18 of 18. On main: ExponentialFormulaAndLabelledStructures 1.1, 1.2, 2.1, 2.2 (and `egf`, `blockProductSum` word for word); SpecialFunctionsOrthogonalPolynomialsGeneral 10.3; MathematicalStatisticsHigherOrderAndResampling 4.1; FreeProbability. At open heads: FormalLagrangeInversion 4.1, 4.3, 7.2; StirlingLahAndBellNumbers 1.1, 1.4, 4.1, 4.2, 6.1, 6.4; MobiusFunctionsOfLattices 4.1; SymbolicMethodAndCombinatorialClasses 4.5.
- Dependency check output: `depcheck: 48 roadmaps, 208 edges, 0 problem(s)`; no UPWARD or CYCLE line. The three open suppliers each add a new roadmap folder.
- Elaboration of `Suggested.lean` at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): 30 warnings, all `declaration uses sorry`; no error; no `set_option`, no sorry'd definition. All 87 signatures read against the README: every binder is explicit, the generality agrees (commutative ring; semiring for Bell polynomials; `ℚ`-algebra for 5.3 and Layer 6).
- One-tactic probe on a copy: all 30 admitted statements tried with `rfl`, `simp` and `simp` with the definitions unfolded; none closed. The description's counts (70 theorems: 30 admitted, 37 proved, 3 corollaries; 15 definitions and 2 copies) agree with the file.

Overlap check: read FiniteOperatorCalculus, StirlingLahAndBellNumbers, EulerAndNorlundPolynomials, FormalLagrangeInversion, SymbolicMethodAndCombinatorialClasses (open) and ExponentialFormulaAndLabelledStructures (main); `egf`, block-product sums and the exponential formula over `ℚ`-algebras: ExponentialFormulaAndLabelledStructures 1.1 (copied verbatim, cited); Riordan group, exponential arrays and the row-polynomial corollary: this roadmap (FiniteOperatorCalculus consumes them and copies the definitions); special values of 5.4 and arrays of 6.4: this roadmap (StirlingLahAndBellNumbers hands them over and owns the numbers and their column generating functions); entries of Lagrange arrays: FormalLagrangeInversion 4.3; the set-partition compositional formula: SymbolicMethodAndCombinatorialClasses 4.5, with the Bell-polynomial form here; EulerAndNorlundPolynomials shares nothing. A search of every open roadmap and of main for Riordan arrays, the formal Faà di Bruno formula and moment–cumulant formulas found no other owner (TotalNonnegativityAndBidiagonalFactorization, open, only mentions a third-party file on Riordan arrays among its prior formalizations; the other hits are the analytic Faà di Bruno formula and free cumulants). Nothing has two owners.

Source independence: 0 passages compared with 0 sources (none of the four texts could be read); largest share Shapiro et al., 36 of 68 locators; contents not compared with Shapiro et al. (neither the text nor its contents page was read). By the README's locators alone, Layers 1–2 draw on its Ch. 3, Layer 3 on Ch. 4 and Layer 6 on Ch. 6, with Layers 4–5 (Comtet, Charalambides, Pitman) between them; the order 1 → 2 → 3 is forced by the `*Needs:*` lines of 2.1, 2.2 and 3.1.

Research link: Layers 1–3 and 6 state the Riordan group theory of Shapiro, Sprugnoli, Barry, Cheon, He, Merlini and Wang (2022), with Rogers' `A`-sequence characterization; Layers 4–5 the Bell-polynomial calculus of Comtet (1974) and the moment–cumulant inversion as in Pitman (2006). FiniteOperatorCalculus (open) consumes Layer 6 for the Sheffer correspondence. Rests on the README.

## Not verifiable

- Shapiro et al., *The Riordan Group and Applications* (Springer, 2022), all 36 locators, including the sampled 1.1, 1.3, 2.1, 2.3, 3.2, 3.3, 6.2, 6.3, 6.4: the citation resolves only to a paywalled page; the publisher's contents page redirected to a sign-in and was not followed.
- Comtet, *Advanced Combinatorics* (Reidel, 1974), all 17 locators, including the sampled 4.2, 4.3, 4.4, 4.5, 5.2: the citation resolves only to a paywalled page.
- Charalambides, *Enumerative Combinatorics* (CRC, 2002), all 6 locators, including the sampled 4.2, 4.4, 5.3: no legal copy found.
- Pitman, *Combinatorial Stochastic Processes* (LNM 1875, 2006), all 9 locators, including the sampled 4.4, 5.2, 5.3: no legal source found by title; a request for the copy on the author's Berkeley page was stopped after five minutes without text.
- The mathematics of every sampled target was checked by computation instead (table above); what is unverified is the theorem numbers, the pages and the sources' own hypotheses.

Automatic checks set aside as false positives: two names ending in a prime, `PowerSeries.coeff_subst'` and `PowerSeries.coeff_subst_finite'`, were read as declarations this roadmap claims to make; they are Mathlib's (`Mathlib/RingTheory/PowerSeries/Substitution.lean`), the README cites them as such, and the Lean file pins both with `#check`.

## Source issues

- none

## For the human reviewers

- Not tested: Shapiro et al. (Springer, 2022) has the largest share of the locators (36 of 68); neither its text nor its contents page was read, so wording and arrangement were not compared with it, nor with Comtet, Charalambides or Pitman.
- Licence: by the README's section "Prior formalization", `Suggested.lean` shares names and statements with the author's own public repository `bjbraams/lean-COMB` at commit 8341dcc (`COMB/RiordanArray/`, `COMB/Bell/`), described there as Apache-2.0; the repository itself was not opened.
