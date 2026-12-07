# Review of EulerAndNorlundPolynomials (pull request #4359 at 3378dfc)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (the Dirichlet beta evaluation and the harmonic-number value are now stated in `Suggested.lean`, and the route for the closed form `B_n^{(n+1)}(x) = (x − 1) ⋯ (x − n)` now runs through the recurrence at `a = n`), and every identity, Check and proof-route identity of Layers 1–7 was recomputed exactly and holds; all 46 DLMF locators agree with the text. There is one small correction and one format note, neither blocking. For the human reviewers: Roman and Comtet could not be read (28 locators), and the scope and the relation to the author's two prior formalizations are theirs to judge.

## C01 — The description records its two open suppliers at heads that have since moved, and lists one neighbour as open that is on main

The description says "FormalLagrangeInversion (#4333, checked at head 316d8b6 …)" and "StirlingLahAndBellNumbers (#4336, checked at head a96f487 …)"; those pull requests are now at 051a80f and ae4c98c. A reader cannot tell from the description whether the contracts still hold. They do: at the present heads FormalLagrangeInversion §1.1 still defines `powOf f a = (exp A).subst (a • logOf f)` with the eight laws the contract lists (each for `f(0) = 1`, `powOf_zero` for every `f`), and StirlingLahAndBellNumbers §§1.1, 1.2, 1.3 and 2.2 still state the signed numbers, the coefficients of both factorial powers, `Xⁿ = ∑ S(n, k) X^(k↓)` over every ring and `[n + 1, 2] = n! Hₙ` in `ℚ`. In the Ownership paragraph, "AnalyticCombinatoricsSingularityAnalysis (#3472)" is now a roadmap on main (its §2.1 is as described). Updating the two hashes and dropping the number would make the text current; nothing in the folder needs to change.

## N01 — In Conventions, "Statements with the other convention `B₁ = +1/2` are false at `n = 1`; the Checks of 3.2 and 7.1 record this": the Check of 3.2 fails at `n = 0` of the statement (it is `B_{n+1} = B₁` that enters, giving `E₀(0) = −1`). "false where `B₁` enters" would cover both.

## Verified sound

Earlier findings, at this head: R01 (beta values absent from Lean) repaired: `hasSum_neg_one_pow_div_odd_pow_eq_eulerNumber` and `harmonic_eq_higherOrderBernoulli` are stated and elaborate. R02 (route of the closed form) repaired: "the recurrence at `a = n`, where the coefficient `a − n` vanishes, reads `n B_n^{(n+1)}(x) = n (x − n) B_{n−1}^{(n)}(x)`", with the control `q(x) = (x − 1)(x − 2) + 1` now a Check. C01 repaired (ExponentialFormulaAndLabelledStructures listed on main). C02 repaired (3.2 says the online DLMF prints `n > 0`). N01, N02, N04 repaired (single `import Mathlib` plus one Tau Ceti module; no trailing section; "Over `ℚ`" in 5.3); N03 answered by marking the proved statements "not a target".

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 definition, generating function | `n ≤ 13`; `+½` variant | `E₃ = x³ − (3/2)x² + ¼`, `E₅ = x⁵ − (5/2)x⁴ + (5/2)x² − ½`; `∑ C(n,k)E_k + Eₙ = 2xⁿ`; variant `E₁ = x + ½` | holds |
| 1.2 derivative, translation | `n ≤ 13`, `n ≤ 8` symbolic `x, h`; `n = 0` | both sides equal; `n = 0`: `0 = 0` | holds |
| 1.3 difference, reflection, negative argument, value at 1 | `n ≤ 13`; `n = 0` | equal; `E₀(1) = 1`, `−E₀(0) = −1` | holds |
| 1.3 uniqueness | `𝔽₂`; route for reflection | `1 ↦ 0` over `𝔽₂`; `(−1)ⁿEₙ(1 − x)` satisfies `p(x+1) + p(x) = 2xⁿ` | holds |
| 1.4 alternating sums | `n, m ≤ 8`; `(0,0)`, `(0,1)`, `(3,2)` | `2 = 2`; DLMF form at `(0,1)`: `1` against `0`; `14 = 55/4 + 1/4` | holds |
| 1.4 odd multiplication | `m = 1,3,5,7`, `n ≤ 7`; `m = 2`, `m = 0` | equal; `m = 2, n = 0`: `1 ≠ 0`; `m = 0`: `1 ≠ 0` (excluded by `Odd m`) | holds |
| 1.4 product formula | `n ≤ 7`, symbolic `x, h` | equal; route `G² = 2G + 2G′` through `t⁷` | holds |
| 1.5 Sheffer, not orthogonal | three-term attempt | `α = ½`, `β = ¼, ½, ¾`; residual `−1/8`; Bernoulli `β = 1/12, 1/6, 1/4`, residual `−1/120`; `E₅ = (x − ½)(x² − x − 1)²` | holds |
| 2.1 `sech`, sign, recurrences | `n ≤ 20` | zigzag `1,1,1,2,5,16,61,272,1385,7936,50521`; `E₀…E₁₀ = 1,0,−1,0,5,0,−61,0,1385,0,−50521`; 24.5.4 at `n = 0`: `1` | holds |
| 2.2 midpoint, expansion, sums of products | `n ≤ 13`, `≤ 12` | `E₄ = 16 · 5/16`; `n = 2`: `−2 = −8 · ¼`; second form agrees | holds |
| 3.1 difference of Bernoulli, 24.4.22, 24.4.14, Raabe, even multiplication | `n ≤ 10`; `m = 2,4,6`; `m = 3` | all equal; even formula false at `m = 3, n = 1` | holds |
| 3.2 `Eₙ(0)`, Genocchi, tangent, `Bₙ(1/4)` | `n ≤ 13` incl. `n = 0` | `Eₙ(0) = 1,−½,0,¼,0,−½,0,17/8,0,−31/2`; `G = 1,−1,0,1,0,−3,0,17`; `2^{2k+1}E_{2k+1}(0) = −1, 2, −16, 272`; `B₀(¼) = 1`, `B₁(¼) = −¼`, `B₃(¼) = 3/64` | holds |
| 3.3 24.4.17, 24.4.15 | `n ≤ 6` incl. `n = 0` | `n = 0`: `1 = 1`; `n = 1`: `−1`, `1/6` | holds |
| 4.1 Fourier series | `n = 1, 2`; `x = 0, 1/7, ¼, ½, 5/6, 1, 3/2` | agree to 9 digits on `[0,1]` (e.g. `0.474585868`, `0.881214679`); `x = 3/2`: `−0.968946` against `−2.906838` | holds |
| 4.2 beta values, partial sums, odd reciprocal powers | `n = 0,…,5` | `0.7853981634`, `0.9689461463`, `0.9961578281`, `0.9995545079`, `0.9999496842`, `0.9999943750`; `N = 10⁴`: `0.7853731634`; `π²/8 = 1.2337005501` | holds |
| 4.3 growth | `n = 1,…,5` | ratio equals `β(2n+1)`; lower bounds `0.962963`, `0.995885`, `0.9999943550` at `n = 1, 2, 5` | holds |
| 5.1 order `−1`, reflection | through `t⁸`, symbolic `a` | `F⁻¹ = 1, ½, 1/6, 1/24`; `F² = 1, −1, 5/12, −1/12`; `F(−t) = 1 + t/2 + t²/12` | holds |
| 5.2 generating function, orders 0 and 1, derivative, addition, difference, complementary argument, recurrence | `n ≤ 8` symbolic `a, x` (addition `n ≤ 4`, symbolic `a, b, x, y`); `n = 0` | `B₁^{(a)} = x − a/2`, `B₂^{(a)} = x² − ax + a²/4 − a/12`; recurrence at `n = 0`: `a = a`; route `tF′ = F − F²eᵗ` | holds |
| 5.2 closed form and its route | `n ≤ 8`; control `q` | `B₂^{(3)} = (x−1)(x−2)`; `q(x+1) − q(x) = 2B₁^{(2)}`, `q(−x) = q(x+3)`, `q ≠ B₂^{(3)}` | holds |
| 5.3 Nörlund polynomial, special orders | `n ≤ 8`, `k ≤ 6` incl. `k = 0`, `1 ≤ m ≤ n` | `−x/2`, `x²/4 − x/12`, `−x³/8 + x²/8`; leading `(−½)ⁿ`; `3 · 1 = S(3,2)`; `[3,1] = 2`; `H₂ = 3/2`; `n = 0`: `1 ≠ H₀` | holds |
| 6.1 `G`, order `−1`, reflection | through `t⁸` | `G = 1, −½, 0, 1/24, 0`; `G⁻¹ = 1, ½, ¼, 1/12`; `G² = 1, −1, ¼, 1/12` | holds |
| 6.2 all identities, `sech²` | `n ≤ 8`, symbolic `a, x` | `E₂^{(a)}(0) = a²/4 − a/4`, `E₃^{(a)}(0) = −a³/8 + 3a²/8`; order 2: `1, −1, ½, ½, −1`; `2E_n^{(−1)} = xⁿ + (x+1)ⁿ` | holds |
| 7.1, 7.2, 7.3 and their routes | `n ≤ 13` | `n = 1`: `−½`, `−½`, `½`; `L((x)_k) = (−1)^k k!/(k+1)` for `k ≤ 8`; `L(p(x+1)) = L(p) + p′(0)` on `xⁿ`, `n ≤ 9`; signed control `−3/2` | holds |

- Downstream use: the Euler polynomials are Sheffer and not orthogonal (the "Beyond" item of SpecialFunctionsOrthogonalPolynomialsGeneral), 3 clauses: the polynomials → 1.1; Sheffer → that roadmap's §10.3; orthogonality measure and system → its §§2.1, 2.3; stated in Lean and elaborates.
- Downstream use: `β(2n+1)` for `n ≥ 1`, 3 clauses: `HasSum` of a real series → Mathlib; `E_{2n}` → ClassicalArithmeticCompletion §2.4 (local copy); `n ≥ 1` → hypothesis `n ≠ 0`; stated in Lean and elaborates.
- Downstream use: `F^a e^{xt} = ∑ B_n^{(a)}(x) tⁿ/n!` over a commutative `ℚ`-algebra, 3 clauses: `F^a` → FormalLagrangeInversion §1.1 (local copy of `powOf`); `F` → Mathlib `bernoulliPowerSeries`; `B_n^{(a)}` → 5.2; stated and proved in Lean.
- Source locators checked against the text: 46 DLMF locators in the layers (37 distinct equations of §§24.2, 24.4, 24.5, 24.8, 24.11, 24.14, 24.15, 24.16, Tables 24.2.2 and 24.15.1, §24.12(iv)), all agreeing in statement and printed range; the sampled targets 1.1–1.4, 2.1, 3.1, 3.2, 4.1, 4.2, 4.3, 7.1–7.3 through DLMF, 5.1 and 6.1 through their computations (they carry no locator of their own).
- Library declarations opened at the pin: the 34 `#check` lines elaborate with the statements the README attributes to them (among them `hasSum_one_div_nat_pow_mul_sin`/`_cos` with `k ≠ 0`, `x ∈ Icc 0 1`; `bernoulliFun_mul` with `m ≠ 0`; `sum_bernoulli`; `Polynomial.fwdDiff_iter_eq_zero_of_degree_lt`); `PowerSeries.subst_exp_logOf` (TauCeti/RingTheory/PowerSeries/Log.lean); `DirichletCharacter.gaussSum_mul_tsum_inv_pow_eq_generalizedBernoulli` (TauCeti/NumberTheory/DirichletCharacter/LValues.lean, primitive `χ`, `2 ≤ k`); `Nat.stirlingFirst`, `Nat.stirlingSecond` (Mathlib/Combinatorics/Enumerative/Stirling.lean); `harmonic`. Neither pinned library has Euler polynomials, zigzag or Euler numbers, Nörlund or higher-order Bernoulli polynomials, nor the two proved Layer 3 lemmas.
- Cross-roadmap citations resolved: 20, all present with the cited content: ClassicalArithmeticCompletion §§2.4, 2.30 and headings 2.25, 2.29, 2.44, 2.48, 2.49; SpecialFunctionsOrthogonalPolynomialsGeneral §§2.1, 2.3, 3.3, 10.3 and its "Beyond" item (the copied definitions agree character for character; its Check gives the Bernoulli residual `−1/24 + 1/30 = −1/120`); ExponentialFormulaAndLabelledStructures §2.2; AsymptoticExpansions §1.4; SpecialFunctionsGamma §4.3; AnalyticCombinatoricsSingularityAnalysis §2.1 (main); FormalLagrangeInversion §1.1 and StirlingLahAndBellNumbers §§1.1, 1.2, 1.3, 2.2 (open heads 051a80f and ae4c98c). Both open suppliers list this roadmap as a consumer and neither cites it as a supplier.
- Dependency check output: `depcheck: 48 roadmaps, 208 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates at the pins with 49 `sorry` warnings and nothing else. The elaborated types of all 72 declarations were compared with the README statements (casts of factorials and of `eulerNumber`, truncated `n − 1`, the hypotheses `n ≠ 0`, `Odd m`, `Even m ∧ m ≠ 0`, `1 ≤ m ≤ n`): no lost binder, no difference of generality.
- One-tactic probe (`rfl`, `simp`, `simp` with all owned definitions unfolded, `infer_instance`) on the 49 admitted theorems: none closes (44 fail, 5 time out). The nine proved statements and the derived one are marked as not targets in the README and in their docstrings.
- Automatic checks: all passed at this head; none set aside.

Overlap check: read FiniteOperatorCalculus, StirlingLahAndBellNumbers, BellPolynomialsAndRiordanArrays, FormalLagrangeInversion, SpecialFunctionsOrthogonalPolynomialsGeneral, SpecialFunctionsGamma, AsymptoticExpansions; shared objects each have one owner: `IsSheffer` and the orthogonality vocabulary (SpecialFunctionsOrthogonalPolynomialsGeneral), Appell sequences in general (FiniteOperatorCalculus §4.2; not defined here), `powOf` (FormalLagrangeInversion), signed Stirling numbers and factorial-power expansions (StirlingLahAndBellNumbers), zigzag and Euler numbers (ClassicalArithmeticCompletion). A search of every roadmap on main and at the open heads for Nörlund, Genocchi, Dirichlet beta, Bernoulli polynomials of order `a` and DLMF 24.15.6–24.15.8 found no other owner. No package on the board was listed to compare against.

Source independence: 8 passages compared with 1 source (DLMF chapter 24: the prose of §24.1, §24.2(ii), §24.4(iii), 24.4.26, §24.8, §24.12(iv), §24.15(iii), §24.16), none shared beyond formulas; largest share DLMF, 46 of 74 locators in the layers; contents compared with DLMF chapter 24 (§§24.1–24.21): independent (Layer 1 draws on §§24.2, 24.4, 24.5, 24.12, 24.14; Layer 3 on §§24.4, 24.15; Layer 7, from §24.15, follows Layer 5, from §24.16, because 7.2 needs 5.3). Roman and Comtet were not readable: wording, and the correspondence of Layers 5 and 6 with Roman's two subsections, were not tested.

Research link: The README names no research article. Its targets are the classical identities of Dilcher's DLMF chapter 24 (2010) and the higher-order polynomials of Nörlund (1924, as DLMF §24.16 cites) and Roman (1984); the named consumer is the "Beyond" item of SpecialFunctionsOrthogonalPolynomialsGeneral. Rests on the README and DLMF §24.16.

## Not verifiable

- Roman, *The Umbral Calculus*, §4.2.2–4.2.3, pp. 93–106 (23 locators, among them (4.2.4), (4.2.6), (4.2.7), (4.2.11) and the Stirling formulas of p. 99): the sources service found no legal copy.
- Comtet, *Advanced Combinatorics*, §1.14 p. 48, Chapter 1 Exercise 37 p. 89, Chapter 5 Exercise 4 p. 220 and Exercise 18 pp. 227–228 (5 locators): resolves only to a paywalled page.
- The printed page numbers of the NIST Handbook (pp. 588–597), and the sentence of 3.2 that the printed Handbook gives no range for 24.4.26: the equations were read in the online DLMF, which has the same numbering and no pages.
- The Check of 4.1 that the series agree "to `7 × 10⁻⁵¹`": recomputed here to 9 digits only.

## Source issues

- **Error** in DLMF at 24.4.8 (§24.4(iii)): the source states the alternating power sum from `k = 1` with no restriction on `n`, and §24.1 lets `n` be any nonnegative integer; it should be restricted to `n ≥ 1` (at `n = 0`, `m = 1` the sides are `1` and `0`); affects nothing.
- **Error** in DLMF at 24.4.7 (§24.4(iii)): the source states the power sum from `k = 1` as a difference of Bernoulli values with no restriction on `n`; it should be restricted to `n ≥ 1` (at `n = 0` the sides are `m` and `m + 1`); affects nothing.

## For the human reviewers

- **Scope.** The README's sources are a handbook chapter (DLMF 24) and two monographs (Roman 1984, Comtet 1974); it names no research article, and its "Downstream consumers" section says no roadmap on main consumes it.
- **Licence.** The README's "Prior formalization" lists lean-COMB and lean-DLMF, both by the pull request's author and stated there as Apache-2.0; several `Suggested.lean` names coincide with names it lists (`bernoulli_eq_sum_stirlingSecond`, `sum_stirlingFirst_mul_bernoulli`, `euler_eq_bernoulli`). The repositories were not opened.
- **Not tested.** Roman's and Comtet's texts could not be read: Layers 5 and 6 carry 23 locators into Roman §4.2.2 and §4.2.3, in that order, and neither their wording nor their arrangement was compared with it.
