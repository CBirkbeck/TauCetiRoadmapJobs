# Review of CyclotomicPolynomialsAndMahlerMeasure (pull request #4761 at ddc7e3e)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route sentence was found false. Every theorem was instantiated at its degenerate cases and every numerical Check was recomputed with exact integer arithmetic or quadrature, and all agree; `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and one format note, none blocking. None of the six cited books could be read from a legal place, so no source locator was checked against its text and the wording and arrangement were not compared with any source: that, the reuse of names from the author's own formalization, and the scope are left to the human reviewers.

## C01 — Six names, not two, differ from pinned names only in the prefix

A reader of the Names paragraph of the Conventions (README line 70) is told that exactly two names of this roadmap collide with pinned names up to the prefix, and so will not expect a clash elsewhere. Four more do: `MvPolynomial.logMahlerMeasure`, `MvPolynomial.mahlerMeasure`, `MvPolynomial.mahlerMeasure_zero` and `MvPolynomial.mahlerMeasure_mul` stand beside Mathlib's `Polynomial.logMahlerMeasure`, `Polynomial.mahlerMeasure`, `Polynomial.mahlerMeasure_zero` and `Polynomial.mahlerMeasure_mul` (`Mathlib/Analysis/Polynomial/MahlerMeasure.lean`), and the first three of these also beside `TauCeti.mahlerMeasure` and `TauCeti.mahlerMeasure_zero` (`TauCeti/NumberTheory/Height/MahlerMeasure.lean`), where the value at `0` is `1`, not `0`.

The smallest change: replace "Two of them differ" by the full list, or by "Several differ from pinned names only in the prefix, among them …", and say in one clause that `TauCeti.mahlerMeasure_zero` is about the algebraic number `0` (value `1`) while the statement of 6.1 is about the zero polynomial (value `0`). The last sentence of the module docstring of `Suggested.lean` has the same count.

## C02 — Three proved statements of 6.1 unfold the definitions

`MvPolynomial.torusPoint_apply` is closed by `rfl`, and `MvPolynomial.mahlerMeasure_of_ne_zero` and `MvPolynomial.mahlerMeasure_zero` by `simp` with the definition (`Suggested.lean` lines 383, 407, 412), so they ask an implementer for nothing. The module docstring already lists them among the statements that are not targets; README 6.1 (line 536) calls them "the lemmas … proved in `Suggested.lean`" without that qualification. Would the author either say there that they are unfolding lemmas kept as sanity checks of the definitions, or keep them in the README only? Either is fine; no statement changes.

## N01 — The additivity of `m` carries a different name and hypothesis from Mathlib's one-variable form

6.3 states `m(PQ) = m(P) + m(Q)` as `MvPolynomial.logMahlerMeasure_mul` with `P ≠ 0` and `Q ≠ 0`; Mathlib's one-variable statement is `Polynomial.logMahlerMeasure_mul_eq_add_logMahlerMeasure` with the single hypothesis `p * q ≠ 0`. Aligning the name and the hypothesis would let the two be used interchangeably through 6.3's comparison; a matter of taste.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `Φ₂ₙ = Φₙ(−x)` | odd `n` 3..399; `n=1`; `n=2` | all equal coefficientwise; `n=1`: `x+1` vs `−x−1`; `n=2`: `x²+1` vs `1−x` | true; hypotheses needed | none |
| 2.1 discriminant of `Φₙ` | `n=0,1,2,3,4,5,6,8,12`; `n` 3..60 | formula: `1,1,1,−3,−4,125,−3,256,144`; equals `(−1)^{d(d−1)/2}Res(Φ,Φ′)` for 3..60; `discr_C`, degree-1 value `1` at pin | true | none |
| 2.2 `Res(Φₙ,g) ≥ 0`, `n ≥ 3` | 37 values of `n` × 32 `g`; `g=0`; constant `g`; `n=2`, `n=1` with `g=x−2` | 0 of 1184 negative; `g=0` gives `0`; `c^{φ(n)}` even power; `−3`, `−1` | true; `n ≥ 3` needed | none |
| 2.2 signed corollary | `1 ≤ n < m < 80`; `(2,1)`; `(12,3)` | both orders equal `p^{φ(n)}` or `1` except `(2,1)`: `−2` and `2`; `(12,3)`: `4` | true; agrees with supplier's absolute value | none |
| 3.1 product formula, Migotti | `p=q=3`; `(3,5)`; identity with `a=x^{(r+1)p}`, `b=x^{(s+1)q}`, `ab=x^{pq+1}` | degrees 12 vs 10; `A=1+x³+x⁵+x⁸`, `x^{−15}B=x+x⁴+x⁷`, difference `Φ₁₅`; `(a−1)(b−1)−N⁻¹(N−a)(N−b)=(N−1)(x−1)` | true | none |
| 3.2 at most two odd prime factors | `n=0`; `1 ≤ n < 3000`; 105; 385; radical rule `n=12`, `n=0` | `Φ₀=1`; 2586 such `n`, 0 failures; 105: `−2`; 385: min `−3`, max `2`; `Φ₁₂=[1,0,−1,0,1]`; `Φ₁(1)=0≠1` | true | none |
| 3.3 `n < 105` | all `n < 105` | first `n` with a coefficient outside `{−1,0,1}` is 105 | true | none |
| 3.4 `Φ₁₀₅` | all indices 0..48 | only `(7,−2)` and `(41,−2)` outside; degree 48; proof elaborates without `sorry` | true | none |
| 4.1 Schur primes | `t=0,1,2,3,13`; `{3,5,11}` | `∅`; `{2}`; `{2,3}`: `3<5`; `{3,5,7}`: `7<8`; 13 primes in `(64,128]`; `3+5<11` | true | none |
| 4.2 truncation | `{3,5,7}`, 5, 7 and 9 primes; `{p}`; `{2,3,5}`, `M=4`; even `{7,11,13,17}` | Möbius product mod `x^{M+1}` matches; `Φ₃₀(1−x)≡1−x²−x³` mod `x⁵`; even case: `+1` at `x¹⁷` | true; oddness needed | none |
| 4.3 Schur | same sets; `{2}`; `{p}`; `{3,5,11}` | `(−2,−1)`, `(−4,−3)`, `(−6,−5)`, `(−8,−7)`; `{2}`: `0` at `x²`, `1` at `x⁰`; 165: `−1` at `x¹¹` | true; truncated `M−2=0` harmless | none |
| 4.4 Suzuki | `z=−2,2,0,±1`; `n<2000` | `Φ₁₀₅[7]=−2`; `Φ₂₁₀[7]=2`; `Φ₁₆₅[16]=2`; `Φ₄[1]=0`; `Φ₁=x−1`; range `−4..5`; `M ≤ ∏(p−1)` | true | none |
| 5.1 proved API | `f=1`; `(x−1)²`; `2x−1`; `x(x−1)` | no roots; roots `1,1`; root `1/2` (not monic); root `0` (`f(0)=0`); both proofs elaborate | true | none |
| 5.2 `M(f)=1` iff `±xᵏ∏Φₙ` | `f=0`; `−Φ₃`; `x²Φ₆`; `2x−1`; `x³−x−1` | Mathlib `M(0)=0≠1` and right side nonzero; `1`; `1`; `2`; `1.3247` | true both directions | none |
| 5.3 `2cos(rπ)` | `β=2`, `0`, golden ratio, `1+√2`, `1/2`; non-integral `β` | `r=0`; `r=1/2`; `r=1/5`; conjugate `2.414` outside; `minpoly ℤ (1/2)=0` makes hypothesis vacuous, so `IsIntegral` is needed and present | true | none |
| 5.4 conjugates of `2cos(rπ)` | `r=2/9`, `3/10`, `1/6`, `1` | roots `1.532, 0.347, −1.879`; `±1.1756, ±1.9021`; `±√3`; `−2` attains the bound | true | none |
| 6.1 definitions and convergence | `σ=∅`; `P=0`; constant `2`; `x−1` with `e^{it}`; unnormalised square | `log\|c\|`; integrand `0`; `log 2`; `−1.013957`; `4π²log 2=27.3644`; Mathlib's `M` has the same `if p ≠ 0` shape | true; `2π` and `P≠0` pinned | none |
| 6.2 iterated formula, leading coefficient | `P=0`; `y+(2+y)x`; `xy−3`; `1+3x+x²` | `0=0`; quadrature `0.693147=log 2`; `0 ≤ log 3`; `log 2.618 < log 3` | true | none |
| 6.3 additivity, one variable | `P=0,Q=2`; `(1+x+y)(2+x)`; `P=0` in one variable | `0 ≠ log 2`; `0.3230659+0.6931472=1.0162131`; both sides `0` | true; `≠ 0` needed for `m`, not `M` | none |
| 6.4 changes of variables | non-injective `x,y↦x`; `a=0` | `1+2x`: `log 2 ≠ 0.3231`; `2+y`: `log 2` | true; hypotheses needed | none |
| 6.5 coefficient bounds | `P=0`; `σ=∅`; `(1+x)²(1+y)`; `1+x+y`; `1+x+y−xy`; `νᵢ>dᵢ` | `0≤0≤0`; `\|c\|` throughout; `2=2·1`, `8=2³`; `1.38136 ≤ 1.732 ≤ 3 ≤ 5.525`; `2G/π=0.583122`, `M=1.79162 ≤ 2 ≤ 4`; binomial `0`, coefficient `0` | true | none |
| 6.6 integer polynomials | `σ=∅`; `x−y`; `3+x+y+2xy`; `1/2+x/4` | `\|c\| ≥ 1`; `0`; quadrature `1.098612=log 3`; `log(1/2)<0` | true | none |

- Downstream use: Suzuki's theorem (Summary), 4 clauses: `Φₙ` over `ℤ` → Mathlib `Polynomial.cyclotomic`; `n ≥ 1` and index within the degree → Mathlib `natDegree`; every integer → 4.4 from 1.1, 4.1, 4.3. Elaborates as stated.
- Downstream use: integer polynomials of Mahler measure one (Summary), 5 clauses: `M` of the image in `ℂ[X]` → Mathlib `Polynomial.mahlerMeasure`; `ε=±1`, `xᵏ` → 5.2; product of `Φₙ`, `n ≥ 1` → 5.1; roots on the circle give such a product → CurvesOverFiniteFields 1.1 (on main); closed disc to circle → 5.1, proved. Elaborates as stated.
- Downstream use: the Mahler measure in several variables (Summary), 4 clauses: torus point → 6.1 definition; integral over `[0,1]^σ` → Mathlib product volume; convergence → 6.1 with Tau Ceti `MvPolynomial.measure_pi_setOfPred_eval_eq_zero`; `M(0)=0` → 6.1 definition. Elaborates with `[Fintype σ]` only.
- Source locators checked against the text: 0 of 40 (see `## Not verifiable`).
- Library declarations opened at the pin: 14, among them `IsCyclotomicExtension.Rat.discr` (`Mathlib/NumberTheory/NumberField/Cyclotomic/Basic.lean`), `Polynomial.discr`, `discr_C`, `discr_of_degree_eq_one`, `resultant_eq_prod_eval` (`Mathlib/RingTheory/Polynomial/Resultant/Basic.lean`; `Res(f,g)=a^n∏g(α)`), `Polynomial.mahlerMeasure`, `cyclotomic_mahlerMeasure_eq_one`, `pow_eq_one_of_mahlerMeasure_eq_one`, `Chebyshev.pi_ge`, `Algebra.discr_powerBasis_eq_minpoly_discr`, `MvPolynomial.measure_pi_setOfPred_eval_eq_zero`, `TauCeti.cyclotomicCoeffs`, `TauCeti.ofCoeffList_reverse_cyclotomicCoeffs`, `TauCeti.mahlerMeasure_eq_one_iff`. The 20 route tools pinned by `#check` all resolve.
- Cross-roadmap citations resolved on main: CurvesOverFiniteFields 1.1 (the equivalence is an API bullet of the predicate at `q = 1`), HabiroCyclotomicCompletions 4.1 (the absolute value for `m > n`), ClassicalArithmeticCompletion 6.2, 6.5, 6.16, 6.48, 6.49, 6.59, 6.60, 6.63, 6.70, 6.73, 6.75, DiophantineApproximationAndTranscendence §0.2, HeightsAndUnits 1.3: 15 of 15 exist with the stated subject.
- Duplication by object: the pinned Mathlib and Tau Ceti have no `Φ₂ₙ` rule, no discriminant or resultant of `Φₙ`, no coefficient theorem for `Φₙ`, no Mahler measure of `MvPolynomial`; Mathlib's Kronecker statement is for the roots, not the factorization of 5.2. No open pull request or roadmap on main states Migotti's, Schur's or Suzuki's theorem, the characterization of `2cos(rπ)` or the several-variable measure.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates at the pins with 24 `sorry` warnings and nothing else; the 40 elaborated signatures were compared with the README statements (no lost binder, the casts of `s.card` and of the binomials are the intended ones). One-tactic probe (`rfl`, `simp`, `omega`, `norm_num`) on a copy of the file: 0 of the 24 admitted statements close.
- Pull request text: the counts (37 theorems: 24 admitted, 8 proved, 5 derived; by layer 1, 2, 2, 4, 3, 12; 3 definitions), the layer list and the supplier list agree with the head; no sentence is contradicted.
- Overlap check: read IrreducibilityCriteriaAndPrimeDivisors, SolvingPolynomialEquationsByRadicals, PolynomialRemainderSequencesAndResultants, PolynomialDecompositionAndRittTheory, FactorizationOfPolynomials, PeriodicPointsOfHyperbolicToralAutomorphisms; nothing shared (the last two consume Mathlib's one-variable Mahler measure only).

Source independence: 0 passages compared with 0 sources, since none of the six cited texts could be read; largest share Brunault–Zudilin, 16 of 40 locators (Prasolov 14); contents not compared: neither table of contents was read. By the README's own locators, 2.1, 2.2 and Layer 4 cite Prasolov §3.3.5, §3.3.6, §3.3.7 in that order, and Layer 6 cites Brunault–Zudilin pp. 30–35.

Research link: Layer 6 is the several-variable Mahler measure of Brunault–Zudilin (2020, Chapter 3), the prerequisite of Smyth's value of `m(1+x+y)`, the Boyd–Lawton theorem and the conjectures of Deninger and Boyd; Layer 5 borders the Lehmer and Dobrowolski items of ClassicalArithmeticCompletion. Rests on the README ("Beyond this roadmap", "Scope and ownership") only.

## Not verifiable

- Prasolov, *Polynomials* (Theorems 3.3.1, 3.3.5, §§3.3.5–3.3.7, Example p. 174, Theorems 4.5.4, 4.5.6): no legal copy found by the sources service; sampled targets 1.1, 2.1, 2.2, 3.2, 4.2, 4.3, 4.4, 5.3 unchecked against the text.
- Brunault–Zudilin, *Many Variations of Mahler Measures* (p. 8, (3.1), Propositions 3.1, 3.2, 3.4, Exercises 3.2, 3.3, Theorem 3.5, (8.5)): publisher page only; sampled targets 5.2, 6.1, 6.3, 6.5, 6.6 unchecked.
- Stewart, *Galois Theory*, 4th ed. (Exercises 21.9–21.12, p. 264): publisher page only; sampled targets 3.1, 3.2, 3.3 unchecked.
- Bourbaki, *Algebra II* (Chapter V, §11, Exercise 19(b), p. A.V.165): paywalled; 4.2, 4.3 unchecked.
- Lang, *Algebra* (p. 281) and Borwein, *Computational Excursions* (pp. 15, 43): no legal copy found; 3.4, 5.1, 5.2 unchecked.
- The description's list of Tau Ceti declarations added after the pin: not checked, the review reads the pinned library only.

## Source issues

- none

## For the human reviewers

- **Not tested.** No cited text could be read legally (Brunault–Zudilin 16 and Prasolov 14 of the README's 40 locators), so no locator, wording or table of contents was compared; the description says the author checked the locators in local copies.
- **Licence.** README "Prior formalization" says many Lean names coincide with lean-POLY (github.com/bjbraams/lean-POLY, Apache-2.0, commit `ee86ee8`, `POLY/Cyclotomic/*.lean`, `POLY/IntegerPolynomial/*.lean`), a repository of the pull request's author.
- **Scope.** Layers 3 and 4.2–4.3 cite only textbook exercises (Stewart, Exercises 21.9–21.12; Bourbaki, Chapter V, §11, Exercise 19(b)), 6.5 and 6.6 two exercises of Brunault–Zudilin; no primary paper is cited, and no roadmap on main consumes this one.
