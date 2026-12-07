# Review of EulerAndNorlundPolynomials (pull request #4359 at a5f2344)

**Verdict:** needs changes

**Summary.** Needs changes, for two points. Every identity, definition and Check of Layers 1–7 was recomputed and holds, and all 40 DLMF equation locators agree with the text; but the Dirichlet beta evaluation, which the overview, the title of Layer 4 and the scope list name as a result of the roadmap, is statable at the pins and is not in `Suggested.lean`, and the proof route for the closed form `B_n^{(n+1)}(x) = (x − 1) ⋯ (x − n)` does not prove it as written. There are also two small corrections and four format notes, none blocking. For the human reviewers: Roman and Comtet could not be read, and the scope and the licence of one prior formalization are theirs to judge.

## R01 (P2) — The Dirichlet beta evaluation is a headline of the roadmap, is statable at the pins, and is absent from `Suggested.lean`

The overview lists, with its hypotheses, "for `n ≥ 1`, the Dirichlet beta values `∑_{k≥0} (−1)^k/(2k+1)^{2n+1} = (−1)ⁿ E_{2n} π^{2n+1}/(4^{n+1} (2n)!)`"; Layer 4 is named after it, and the scope section lists "the Euler-number form of the Dirichlet beta values" as owned. In `Suggested.lean` Layer 4 states only 4.1 and 4.3, and the README's paragraph on the Lean file (line 48) says the file "is not an exhaustive acceptance test: the other headlines are targets of the same standing". An implementer who closes every `sorry` has then not been asked for the one result of Layer 4 that a reader would look for by name; the growth theorem 4.3 is stated although its route passes through this very evaluation.

It is statable: appended to the file, the following elaborates at the pins with `sorry` as the only warning.

```lean
theorem hasSum_neg_one_pow_div_odd_pow_eq_eulerNumber {n : ℕ} (hn : n ≠ 0) :
    HasSum (fun k : ℕ => (-1 : ℝ) ^ k / (2 * k + 1) ^ (2 * n + 1))
      ((-1) ^ n * eulerNumber (2 * n) * π ^ (2 * n + 1) / (4 ^ (n + 1) * (2 * n)!)) := by
  sorry
```

Values: `n = 1` gives `π³/32 = 0.968946…`, `n = 2` gives `5π⁵/1536 = 0.996157…`, both equal to the series to 12 digits. The smallest change is to state it in Layer 4 of the Lean file, give it its name in 4.2, and reword line 48 accordingly. The same applies, with less weight, to the harmonic-number value of 5.3, which the overview also names ("at `n + 1` … harmonic numbers"): `harmonic n = (-1) ^ (n - 1) / (n - 1)! * (higherOrderBernoulli ℚ ((n + 1 : ℕ) : ℚ) (n - 1)).eval 0` for `n ≠ 0` elaborates as well (checked for `n ≤ 8`).

## R02 (P2) — Neither route given for the closed form `B_n^{(n+1)}(x) = (x − 1) ⋯ (x − n)` proves it

In the proof route of 5.2 (lines 588–590): "The closed form is the recurrence with `a = n + 1` read downwards, or the difference equation of `(x − 1)_n` together with the complementary argument". An implementer who follows either sentence is stuck.

First route. The recurrence `a B_n^{(a+1)} = (a − n) B_n^{(a)} + n(x − a) B_{n−1}^{(a)}` at `a = n + 1` reads `(n + 1) B_n^{(n+2)} = B_n^{(n+1)} + n(x − n − 1) B_{n−1}^{(n+1)}`, which relates three polynomials none of which the induction knows. The step that works is `a = n`, where the coefficient `a − n` vanishes: `n B_n^{(n+1)}(x) = n (x − n) B_{n−1}^{(n)}(x)`, and `n` is invertible in a `ℚ`-algebra. At `n = 2`: `2 B_2^{(3)} = 2(x − 2)(x − 1)`.

Second route. The difference equation determines `B_n^{(n+1)}` up to a constant, and the complementary argument `p(−x) = (−1)ⁿ p(x + n + 1)` fixes that constant only for odd `n`. At `n = 2`, `q(x) = (x − 1)(x − 2) + 1` satisfies both: `q(x + 1) − q(x) = 2(x − 1) = 2 B_1^{(2)}(x)` and `q(−x) = (x + 1)(x + 2) + 1 = q(x + 3)`; yet `B_2^{(3)}(x) = (x − 1)(x − 2)`.

The smallest change: write "the recurrence at `a = n`, where it reads `n B_n^{(n+1)} = n(x − n) B_{n−1}^{(n)}`, and induction on `n`", and either drop the second alternative or add the value that fixes the constant for even `n`.

## C01 — The description lists ExponentialFormulaAndLabelledStructures as an open pull request and a dependency; it is on main

The description's supplier list has, under "Open PRs", "ExponentialFormulaAndLabelledStructures (#3561, checked at head 6386894)" and the line "depends on: #3561". That roadmap is on the base branch of this pull request (its folder is there, and its §2.2 states `k! ∑ₙ S(n, k) Xⁿ/n! = (eˣ − 1)^k` over `ℚ`, as the supplier contract says). The right text moves it to the list "On main" and drops the dependency line; the two remaining dependencies, FormalLagrangeInversion and StirlingLahAndBellNumbers, are correctly open.

## C02 — `Eₙ(0)` is stated for all `n ≥ 0` with a locator that prints `n > 0`

In 3.2 (line 371) the value `Eₙ(0) = −2(2^{n+1} − 1) B_{n+1}/(n+1)` is given "for all `n ≥ 0` (DLMF 24.4.26, p. 590)". DLMF 24.4.26 is printed for `n > 0`. The case `n = 0` is true with `B₁ = −1/2` (`1 = −2 · 1 · (−1/2)`), so the statement stands; say that the source prints `n > 0` and that `n = 0` holds as `1 = 1`, as 1.1 does for 24.5.2 and the neighbouring bullet does for 24.4.31.

## N01 — `Suggested.lean` opens with `module` and thirteen `public import Mathlib.<…>` lines; the house form is the single line `import Mathlib` followed by the Tau Ceti modules used.

## N02 — The section comment `## Supplier contracts` at the end of `Suggested.lean` has only `#check` lines under it; a plain comment would do.

## N03 — `bernoulliFun_ratCast` and `bernoulli_eval_inv_two` are proved in `Suggested.lean`. The file states targets; two helper lemmas with proofs would sit more naturally in the README's route of 3.1–3.2 alone. The author's choice.

## N04 — In 5.3 the two Stirling-number bullets (negative integer order, order `n`) are read under "Throughout, `K` is a commutative `ℚ`-algebra", while the Lean statements are over `ℚ`. They agree through the specialization theorem; "over `ℚ`" in the two bullets would make the prose match. In the Checks of 5.2, "Order `1` holds … with symbolic `a`" has no symbolic `a`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 definition, generating function | `n ≤ 5`; `+½` variant | `E₁ = x − ½`, `E₃ = x³ − (3/2)x² + ¼`, `E₅ = x⁵ − (5/2)x⁴ + (5/2)x² − ½`; DLMF 24.5.2, 24.2.8 match | holds |
| 1.2 derivative, translation | `n ≤ 9`, `n = 0` | both sides equal; `n = 0`: `0 = 0` | holds |
| 1.3 difference, reflection, negative argument, value at 1 | `n ≤ 9`; `n = 0` at `x = 1` | all equal; `E₀(1) = 1 ≠ −E₀(0)`; DLMF 24.4.2, .4, .6, .26 match | holds |
| 1.3 uniqueness | `𝔽₂` | constant `1 ↦ 0`; over `ℚ` leading coefficient doubles | holds |
| 1.4 alternating sums | `n, m ≤ 7`; `(0,0)`, `(0,1)`, `(3,2)` | `2 = 2`; `0 = 0`; `14 = 55/4 + 1/4` | holds |
| 1.4 odd multiplication | `m = 1,3,5,7`, `n ≤ 6`; `m = 2, n = 0` | equal; control `1 ≠ 0` | holds |
| 1.4 product formula | `n ≤ 6`, symbolic `x, h` | equal; route identity `G² = 2G + 2G′` checked | holds |
| 1.5 Sheffer, not orthogonal | three-term attempt; `E₅` | `α = ½`, `β = ¼, ½, ¾`; residual `−1/8`; Bernoulli residual `−1/120`; `E₅ = (x − ½)(x² − x − 1)²` | holds |
| 2.1 `sech`, sign, recurrences | through `t⁸`; `n ≤ 10` | product `= 2`; `E₀…E₁₀ = 1,0,−1,0,5,0,−61,0,1385,0,−50521`; zigzag `1,1,1,2,5,16,61,272` | holds |
| 2.2 midpoint, expansion, sums of products | `n ≤ 11`; `n = 0, 2` | `E₄ = 16 · 5/16`; `n = 0`: `1 = −2E₁(0)`; `n = 2`: `−2 = −2` | holds |
| 3.1 difference of Bernoulli, second forms, even multiplication | `n ≤ 9`; `m = 2,4,6`; `m = 0` | all equal; `m = 0, n = 0`: `1 ≠ 0`, so `m ≠ 0` is needed | holds |
| 3.2 `Eₙ(0)`, Genocchi, tangent, `Bₙ(1/4)` | `n ≤ 12`, `n = 0` | `Eₙ(0) = 1,−½,0,¼,0,−½,0,17/8,0,−31/2`; `G = 1,−1,0,1,0,−3,0,17`; `B₀(¼) = 1`, `B₁(¼) = −¼`, `B₃(¼) = 3/64` | holds |
| 3.3 `E_{2n}` and `B_{2n}` | `n ≤ 6`, `n = 0` | `n = 0`: `1 = 1`; `n = 1`: `−1`, `1/6` | holds |
| 4.1 Fourier series | `n = 1, 2`; `x = 0, 1/7, ½, 5/6, 1, 3/2` | agree to 6 digits on `[0,1]`; `x = 3/2`: `−0.968946` against `−2.906838` | holds |
| 4.2 beta values, odd reciprocal powers | `n = 0, 1, 2, 5` | `0.785398`, `0.968946`, `0.996158`, `0.9999944`; `π²/8 = 1.2337005` | holds; see R01 |
| 4.3 growth | `n = 1, 2, 5` | ratio `0.968946`, `0.996158`, `0.99999437`; lower bounds `0.962963`, `0.995885`, `0.99999435` | holds |
| 5.1 order `−1`, reflection | through `t⁸` | `F⁻¹ = 1, ½, 1/6, 1/24`; `F² = 1, −1, 5/12, −1/12`; `F(−t) = eᵗF(t)` | holds |
| 5.2 all eight identities | `n ≤ 8`, symbolic `a, x` (addition `n ≤ 4`); `a = 0` | `B₂^{(a)} = x² − ax + a²/4 − a/12`; recurrence at `a = 0`: `0 = 0`; closed form `n ≤ 8` | statements hold; route: R02 |
| 5.3 Nörlund polynomial, special orders | `n ≤ 8`, `k ≤ 5`, `1 ≤ m ≤ n` | `−x/2`, `x²/4 − x/12`, `−x³/8 + x²/8`; `S(3,2) = 3`; `[3,1] = 2`; `H₂ = 3/2` | holds |
| 6.1 `G`, order `−1`, reflection | through `t⁸` | `G = 1, −½, 0, 1/24`; `G⁻¹ = 1, ½, ¼, 1/12`; `G² = 1, −1, ¼, 1/12` | holds |
| 6.2 all identities, `sech²` | `n ≤ 8`, symbolic `a, x` | `E₂^{(a)}(0) = a²/4 − a/4`, `E₃^{(a)}(0) = −a³/8 + 3a²/8`; order 2: `1, −1, ½, ½, −1` | holds |
| 7.1, 7.2, 7.3 | `n ≤ 12`, `≤ 10`, `≤ 10` | `n = 1`: `−½`, `−½`, `½`; `n = 2` of 7.1: `1/6`; signed control `−3/2` | holds |

- Source locators checked against the text: 40 DLMF equations, 2 tables and 6 section headings (§§24.2–24.17); all agree in statement and range, except the range noted in C02.
- Library declarations opened at the pin: `hasSum_one_div_nat_pow_mul_sin`, `hasSum_one_div_nat_pow_mul_cos`, `bernoulliFun_mul`, `bernoulliFun_eval_half` (Mathlib/NumberTheory/ZetaValues.lean), `sum_bernoulli` (Mathlib/NumberTheory/Bernoulli.lean), `Polynomial.eq_of_infinite_eval_eq` (Mathlib/Algebra/Polynomial/Roots.lean), `Polynomial.fwdDiff_iter_eq_zero_of_degree_lt` (Mathlib/Algebra/Group/ForwardDiff.lean), `PowerSeries.logOf_exp`, `PowerSeries.map_log` (Mathlib/RingTheory/PowerSeries/Log.lean), `DirichletCharacter.gaussSum_mul_tsum_inv_pow_eq_generalizedBernoulli` (TauCeti/NumberTheory/DirichletCharacter/LValues.lean); the 51 names of the `#check` block elaborate. No Euler polynomial, zigzag or Euler number, Nörlund or higher-order Bernoulli polynomial exists in either pinned library.
- Cross-roadmap citations resolved: 13, all present with the cited content: ClassicalArithmeticCompletion §§2.4, 2.30 (and headings 2.25, 2.29, 2.44, 2.48, 2.49); SpecialFunctionsOrthogonalPolynomialsGeneral §§2.1, 2.3, 3.3, 10.3 and its Beyond item; ExponentialFormulaAndLabelledStructures §2.2 (on main); FormalLagrangeInversion §1.1 and StirlingLahAndBellNumbers §§1.1, 1.2, 1.3, 2.2 (open heads). The five copied definitions agree with their owners' text.
- Dependency check output: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 54 `sorry` warnings and nothing else. Elaborated signatures compared with the README for all 69 declarations: no lost binder; one difference of generality (N04).
- One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded) on all 54 admitted theorems: none closes.
- Automatic checks: four form checks failed (three on the import header, one on the last section comment); all are real and are N01 and N02.
- Downstream use: Euler polynomials are Sheffer and not orthogonal (the Beyond item of SpecialFunctionsOrthogonalPolynomialsGeneral), 3 clauses: the polynomials → 1.1; Sheffer → that roadmap's §10.3; orthogonality measure and system → its §§2.1, 2.3; stated in Lean.
- Downstream use: `β(2n+1)` for `n ≥ 1`, 3 clauses: `HasSum` of a real series → Mathlib; `E_{2n}` → ClassicalArithmeticCompletion §2.4; `n ≥ 1` → hypothesis; not stated in Lean (R01).
- Downstream use: `F^a e^{xt} = ∑ B_n^{(a)}(x) tⁿ/n!` over a commutative `ℚ`-algebra, 3 clauses: `F^a` → FormalLagrangeInversion §1.1; `F` → Mathlib `bernoulliPowerSeries`; `B_n^{(a)}` → 5.2; stated in Lean.

Overlap check: read FiniteOperatorCalculus, StirlingLahAndBellNumbers, BellPolynomialsAndRiordanArrays, FormalLagrangeInversion, SpecialFunctionsOrthogonalPolynomialsGeneral, SpecialFunctionsGamma, AsymptoticExpansions; shared objects each have one owner: `IsSheffer` and the orthogonality vocabulary (SpecialFunctionsOrthogonalPolynomialsGeneral), `IsAppell` (FiniteOperatorCalculus; not defined here), `powOf` (FormalLagrangeInversion), signed Stirling numbers and factorial-power expansions (StirlingLahAndBellNumbers), zigzag and Euler numbers (ClassicalArithmeticCompletion). No package on the board was listed to compare against.

Source independence: 46 locators and 6 prose passages compared with 1 source (DLMF chapter 24), none shared beyond formulas; largest share DLMF, 48 of 75 locators in the layers; contents compared with DLMF chapter 24 (§§24.1–24.21): independent (Layer 1 draws on §§24.2, 24.4, 24.5, 24.12, 24.14; Layer 7, from §24.15, follows Layer 5, from §24.16). Roman and Comtet were not readable: wording and the correspondence of Layers 5–6 with Roman's two subsections were not tested.

Research link: The README names no research article. Its targets are the classical identities of Dilcher's DLMF chapter 24 (2010) and the higher-order polynomials of Nörlund (1924, as DLMF §24.16 cites) and Roman (1984); the one consumer named is the Beyond item of SpecialFunctionsOrthogonalPolynomialsGeneral. Rests on the README and DLMF §24.16.

## Not verifiable

- Roman, *The Umbral Calculus*, §4.2.2–4.2.3, pp. 93–106 (22 locators, among them (4.2.4), (4.2.6), (4.2.7), (4.2.11) and the Stirling formulas of p. 99): no legal copy found; the sources service found none and the publisher's page is paywalled.
- Comtet, *Advanced Combinatorics*, §1.14 p. 48, Exercise 1.37 p. 89, Exercise 5.4 p. 220, Exercise 5.18 pp. 227–228 (5 locators): resolves only to a paywalled page.
- The printed page numbers of the NIST Handbook (pp. 588–597): the equations were read in the online DLMF, which carries the same numbering and no page numbers.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's sources are a handbook chapter (DLMF 24) and two monographs (Roman 1984, Comtet 1974); it names no research article, and its "Downstream consumers" section says no roadmap on main consumes it.
- **Licence.** The README's "Prior formalization" section lists lean-DLMF, by the author of the pull request, with no licence stated; several `Suggested.lean` names coincide with names it lists (for example `bernoulli_eq_sum_stirlingSecond`, `sum_stirlingFirst_mul_bernoulli`). The repositories were not opened.
- **Not tested.** Roman's text could not be read: Layers 5 and 6 carry 22 locators into its §4.2.2 and §4.2.3, and neither their wording nor their arrangement was compared with it.
