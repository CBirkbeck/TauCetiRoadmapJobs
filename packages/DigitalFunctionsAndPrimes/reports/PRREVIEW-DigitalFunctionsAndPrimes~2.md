# Review of DigitalFunctionsAndPrimes (pull request #7214 at 6eaa41f)
**Verdict:** needs changes

**Summary.** This head repairs all five findings of the previous review, and the layers, the Lean file and the numerical claims hold up under a second full pass: every sampled locator matches its source and the eigenvalue bounds, margins and integrals I recomputed agree with the README. One finding blocks (P2): the Summary states the Type I estimate without the hypothesis that `D` contains two consecutive integers, and the README's own example in §3.4 refutes that sentence. There are two small corrections and no format notes; nothing is left for a human to decide.

## R01 (P2) — The Summary's Type I estimate is false without the hypothesis that `D` contains two consecutive integers

A reader of the Summary takes away that an `ℓ¹` exponent `α < 1/2` alone gives equidistribution of `𝒜_k` to moduli coprime to `b` (lines 12–14: "`𝒜_k` is equidistributed in residue classes to moduli coprime to `b` … when the `ℓ¹` exponent `α` is less than `1/2`"). §2.2 and the Lean statement `sum_abs_card_dvd_sub_le` both assume in addition that `D` contains two consecutive integers, and the hypothesis cannot be dropped.

The witness is the example of the Check in §3.4: `b = 10^{10}` and `D = 3ℤ ∩ [0, b)`. By §1.2 the pair has the `ℓ¹` bound `(α_D, 1)` with `α_D ≤ log(2 + 3 log b)/log b ≈ 0.185 < 1/2`. Since `b ≡ 1` modulo `3`, every element of `𝒜_k` is divisible by `3`, and `gcd(3, b) = 1`. So the term `q = 3` of the sum of §2.2 is `|D|^k − |D|^k/3 = (2/3)|D|^k`, which is not `≤ C |D|^k (log X)^{−A}`.

The smallest change: in the Summary write "… when `D` contains two consecutive integers and the `ℓ¹` exponent `α` is less than `1/2`".

## C01 — In the application of the geometry-of-numbers lemma in §5.5 the bound for the count is stated for radius `N`, while the vectors have norm up to `10N`

At lines 878–879 the route says that `δ < 1` "since the count is at most `(2N + 1)²(2δ + 1)`". The vectors counted there are the integer `n` with `|n| ≤ 10N` and `|n₁a₁ + n₂a₂ + n₃X| ≤ δX` (line 855), and for those the bound is `(20N + 1)²(2δ + 1)`: at most `(20N + 1)²` pairs `(n₁, n₂)` and at most `2δ + 1` values of `n₃` for each. The conclusion `δ < 1` is unaffected, because the count is at least `δN²K/log X` with `K ≫ X^ε`. Write `(20N + 1)²(2δ + 1)`.

## C02 — `metadata.toml` does not say that the roadmap is core

`TauCetiRoadmap/DigitalFunctionsAndPrimes/metadata.toml` has the single line `topic = "math.NT"`. A number theory roadmap carries `core = true` after its topic, as the repository's README sets out under "Filing a roadmap" (on main, `TauCetiRoadmap/CircleMethodThreePrimes/metadata.toml` has it); without the key the roadmap is passed over by workers that choose among the core ones. Add the line `core = true`.

## Verified sound

Previous review's findings at this head:

- R01 (`digitFamily` with `sorry` fields): repaired. The definition and its four theorems are gone from `Suggested.lean`; the module docstring names (S), (I_γ), (II) for the digit family and the lower bound of 6.3 as not statable.
- R02 (Gelfond's exponent): repaired. `gelfond_digitSum` now has the exponent `Real.log (b * Real.sin (Real.pi / (2 * m)) / Real.sin (Real.pi / (2 * b * m))) / (2 * Real.log b)` and `∃ C` only.
- R03 (Type I absent): repaired. `sum_abs_card_dvd_sub_le` is declared with both variants and elaborates.
- R04 (procedures and computation records): repaired. §4.1 keeps the interpolation bound and the monotonicity of certificates in `G`; §6.2 keeps the exact inner integration and the two box bounds; software, precision, box counts and comparisons are gone.
- R05 (Maynard's table row): repaired. Only the README's own bounds for the `Ī_j` remain, with "concludes … that `I₁ + ⋯ + I₉ < 0.996`" and its locator.
- C01 (interval in Gelfond's one-step bound): repaired, lines 368–373. C02 (§3.4 Check): repaired with `b = 10^{10}`. C03 (Section 9): repaired in §1.2, Layer 3 and the References. C04, C05 (Tau Ceti declarations): repaired; the names on the *Needs:* lines of §§5.3 and 5.5 exist at the pin. C06 (description): repaired, "windows of five digits (`J = 4`, with `10⁴` states)". C07 (window of Proposition 9.3): repaired, line 837.
- N01 (import of another roadmap): repaired. N02 (undeclared names): repaired. N03 (TeX subscripts): repaired.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Summary, Type I sentence | `b = 10^{10}`, `D = 3ℤ ∩ [0, b)`, `q = 3` | `α_D ≤ 0.18517 < 1/2`; count `|D|^k` against `|D|^k/3` | false as written | R01 |
| 0.1 `card_missingDigit_bounds` | `b = 3`, `a₀ = 1`, `X = 1`; `X = b^k`; `a₀ = 0` | `1 ≥ 1/2`, `1 ≤ 4`; `(b−1)^k = X^σ`; `((b−1)^{k+2}−1)/(b−2) < ((b−1)²/(b−2))(b−1)^k` | holds | none |
| 0.1 `mem_restrictedDigits_iff` | `D = {1..9}`, `k = 2`, `n = 5`; `n = 0`, `k = 0, 1` | right side false (length 1 ≠ 2), `5 ∉ 𝒜_2`; `k = 0` true, `k = 1` false, `0 ∉ 𝒜_1` | holds | none |
| 0.2 product formula, Parseval | `D` full; `b = 2`, `α = 1/2` in 0.3 | `b^{2k} = b^k·b^k`; `ψ(1/2) = 0` | holds | none |
| 0.3 digit-sum product | `b = 2`, `θ = 0` | `∑ (−1)^{s_2(n)} = 0` for `k ≥ 1` | holds | none |
| 1.1 `normFourier_le_exp` | `b = 10`, `q = 2`; route step | `φ_D(1/2) = ∓1`, `F_k(1/2) = 1/9` (excluded); `‖b^i(a/q+η)‖ ≥ 1/q − 1/(2q)` | holds; Lemma 10.1, Lemma 5.4 agree | none |
| 1.2 `sum_norm_restrictedFourier_le`, `digitL1_le` | `b = 0, 1`; `b = 2`, `D = {0,1}`; `b = 10`, `a₀ = 4, 0` | `1 ≤ 1`; `L = 2√2`; `L = 25.30318` (`α_D = 0.44893`), `L/9 = 2.20984`; `10(log 10 + 3) = 53.0` | holds | none |
| 1.3 certificate theorem | `b = 2`, `J = 1`, `v = 1`; induction `R_m ≤ λ^m v/min v` | `G = 1, √2/2, √2/2, 1`; value `1.7071 > √2` | holds | none |
| 1.4 large sieve and hybrid | derivative route; Lemmas 10.5, 10.6 | `C₀² b^{−(1−α)(k−1)} = C₀² b^{1−α} Y^{−(1−α)}`; exponents `27/77, 54/77, 50/77` at `b = 10` | matches source | none |
| 2.1 | `b = 10`, all `a₀` | `4·9^{k−1}` or `3·9^{k−1}` | holds | none |
| 2.2 `sum_abs_card_dvd_sub_le` | `q = 1`; `D = {1..9}`, `q = 2`; `k = 0` in `HasL1Bound` | term `0`; `4·9^{k−1} ≠ 9^k/2` (excluded); `C₀ ≥ 1` forced | holds; Lean = README | none |
| 2.3 `gelfond_digitSum` | `λ(10,2)`, `λ(2,3)`; `b = 2` in `1/sin(π/(2b)) ≤ b/√2` | `0.977421`, `0.974992`; `√2 = 2/√2`; bound `≥ 0.9003 b` | holds; exponent of Gelfond (9), p. 261 | none |
| 3.1 | Dirichlet step | `1/(2d|β|) ≤ q ≤ 2/(d|β|)`, `d|β|/(2q) ≤ q^{−2}` | holds; Lemma 4.2 | none |
| 3.2, 3.3 | Lemmas 6.1, 7.1, 7.2 | both error terms and `exp(−c^{1/2}k^{1/2})` identical; `κ_D` at `D` full is `1` | matches | none |
| 3.4 `sum_vonMangoldt_missingDigit` | `b = 2 000 001`; `b = 10`; `b = 10^{10}` | `0.197309 < 1/5`; `0.770245`; `0.185173` | holds | none |
| 4.1 eigenvalues | `a₀ = 4, 0`; one- and two-sided; `t = 1, 235/154` | `a₀ = 4`: `2.2418940429`, `1.3685394739`; two-sided `2.2420822066`, `1.3686546880`; `a₀ = 0`: `2.0412439213`, `1.3328628109`; `max v/min v = 1.4235` | matches README | none |
| 4.1 rational Checks, route | exact arithmetic; `h = 2.5·10^{−6}` | both double inequalities true; `81(18π)² h²/8 = 2.02·10^{−7} ≤ 2.1·10^{−7}` | holds | none |
| 4.2, 4.4 | `27/77` against `9/25`; `κ` | `50/77 − 16/25 = 18/1925`; `(2/5)(10/9) = 4/9`, `(2/5)(5/6) = 1/3` | holds; Prop. 7.1 | none |
| 4.3 | exponents | `27/77 + 10/21 = 191/231 < 5/6`; statement = Lemma 10.7 | holds | none |
| 5.1 | `q ∣ 10`; uniqueness of `r/q` | `(10/4)(4/9) = 10/9`, `(10/4)(3/9) = 5/6`; fractions `(log X)^{−2C}` apart | holds; Prop. 9.1 | none |
| 5.2 | margins, exact | `127/5334560`, `127/10669120 > 10^{−5}`; `ℓ!(1/ℓ)^ℓ ≤ 1` | holds; Lemmas 12.1, 12.2 | none |
| 5.4 | route exponents | `235/77 − 2 = 81/77`; margin `127/2667280`; `57/80 − 23/80 = 17/40`; `(5/2)(23/80) = 23/32` | holds; Prop. 13.4, Lemmas 15.1, 15.2 | none |
| 5.5 lemma and application | constants; count at radius `10N` | `|v₁||v₂||v₃| ∈ [N/(πδ), 9N/(πδ)]`; `π(36/π + 3)³ = 9496.83 < 9500`; `(20N+1)²(2δ+1)` | lemma holds; one slip | C01 |
| 5.6 digit family | (S) at `Y = 10^j`; (I_γ) main term; support of `Λ_ℛ` | `9^j = #𝒜 (Y/X)^c`; `ρφ(10)X/(10q) = κ#𝒜/q`; primes `≥ X^{η/4}` | holds | none |
| 6.1 | `θ₁ ∈ (9/25, 2/5)` | `3θ₁/2 < 1 − θ₁`; `2θ₂ ≤ 0.85 < 1.08 ≤ 3θ₁` | holds | none |
| 6.2 | table sum; `Ī₁, Ī₇, Ī₈` and `I₂` by midpoint rule; box bound | `0.9959160`; `0.0289421`, `0.2187812`, `0.2033759`, `0.3567` against the stated bounds; error `∑ h_i w_i/8` with the midpoint slope | holds; regions = Maynard (6.13)–(6.16) | none |
| 6.3 `maynard_missingDigit` | `a₀ = 2`, `X = 3`; `a₀ = 1`, `X = 100` | count `0`; `25 − 8 = 17` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conv. 10 | PrimeDetectingSieves §§0.1, 3.1 | yes (this pull request) | yes | sifted sums; families, (S), (I_γ), (II), `Λ_ℛ`, boxes |
| Layer 3, 3.1 | CircleMethodThreePrimes §2.1 | yes (main) | yes | `primeExpSum`, `norm_primeExpSum_le` under `|α − a/q| ≤ q^{−2}` |
| 3.3, 5.1 | AnalyticNumberTheoryPartI §0.32 | yes (main) | yes | Siegel–Walfisz |
| 4.1, 6.2 | IntervalArithmeticAndVerifiedEnclosures §§2.2, 4.2 | yes (main) | yes | inclusion theorem; rounded evaluation |
| 4.2, 4.4, 5 intro, 5.1, 5.2, 5.5, 5.6 | PrimeDetectingSieves §§3.1, 3.4 | yes | yes | `Λ_ℛ` normalised by `log X`; main term `ρφ(P)X/(Pq)`; `γ > 1 − θ₁` |
| 6.1 | PrimeDetectingSieves §§0.2, 3.2, 3.4, 3.5 | yes | yes | Buchstab; fundamental lemma; both items of §3.4 with closing remark; reduction, upper bound, discarded terms |
| 6.2 | PrimeDetectingSieves §1.1, §1.3 Checks | yes | yes | `buchstab_le_of_three_le`, integral equation; `log 2` Check |
| Scope | FractalGeometry §5.3 | yes (main) | yes | digit sets of reals |

- Downstream use: `maynard_missingDigit`, 6 clauses: `a₀ < 10` → hypothesis; real `X ≥ 4` → Mathlib `ℝ`; primes below `X` without the digit → `Finset.range ⌈X⌉₊`, `Nat.Prime`, `Nat.digits`; order `X^{log 9/log 10}/log X` → `Real.rpow`, `Real.log`; lower bound → §6.3 ← §§6.1, 6.2, 5.6; upper bound → PrimeDetectingSieves §3.5.
- Downstream use: `sum_vonMangoldt_missingDigit`, 5 clauses: `b > 2·10⁶`, `a₀ < b` → hypotheses; `𝒜_k` → `restrictedDigits` (§0.1); `Λ` → Mathlib `ArithmeticFunction.vonMangoldt`; `κ_D` → `kappa` (§3.3); asymptotic → §3.4 ← §§3.2, 3.3, 1.2.
- Downstream use: Gelfond's theorem, 5 clauses: `b, m ≥ 2`, `gcd(m, b − 1) = 1` → hypotheses; `s_b` → `digitSum` (§0.3); congruences → Mathlib `Int.ModEq`; exponent `λ(b, m)` → `Real.log`, `Real.sin`; uniformity in `k` → §2.3.
- Source locators checked against the text: 30 (Maynard 2019: Theorem 1.1, Section 6 with (6.13)–(6.17), Propositions 7.1, 9.1–9.3, Lemmas 10.1–10.7, 12.1, 12.2, 13.1, 13.2, Propositions 13.3, 13.4, Lemmas 15.1, 15.2; Maynard 2022: Theorems 1.1, 1.3, Lemmas 4.2, 5.1, 5.3, 5.4, 6.1, 7.1, 7.2, Section 9; Gelfond 1968: Lemme I p. 261, Théorème I p. 263).
- Library declarations opened at the pins: `TauCeti.expTwoPiI`, `expTwoPiI_add`, `norm_expTwoPiI`, `expTwoPiI_natCast_mul`, `norm_expTwoPiI_sub_one`, `integral_expTwoPiI_intCast`, `distInt` (`TauCeti/NumberTheory/CircleMethod/AdditiveCharacter.lean`); `ZLattice.successiveMin`, `ZLattice.exists_basis_mem_smul_successiveMin` (`TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`); both halves of Minkowski's second theorem (`TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`); `TauCeti.exists_pos_card_divisors_le_rpow` (`TauCeti/NumberTheory/ArithmeticFunction/DivisorBounds.lean`); `TauCeti.norm_truncatedPerron_LSeries_sub_sum_le` (`TauCeti/NumberTheory/ArithmeticDirichletSeries/Perron/Formula.lean`); Mathlib `Nat.modEq_digits_sum`. No Buchstab function, number-theoretic comparison family, restricted-digit set or digit-sum theorem at the pins.
- Cross-roadmap citations resolved: the 8 rows above. `IntervalExpr.definedAt_and_eval_mem_enclosure` is declared in `TauCetiRoadmap/IntervalArithmeticAndVerifiedEnclosures/Suggested.lean` on main.
- Dependency check: `depcheck: 51 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` warnings only (17). No `variable` block, so no binder is lost; each elaborated type agrees with its README statement. One-tactic probe (`rfl`, `simp`, `norm_num`, `infer_instance`) on a copy: none of the 17 theorems closes.
- Changes outside the pull request's three roadmap folders: none.
- Overlap check: read CircleMethodThreePrimes (main), SieveMethodsAndPrimePatterns (main), ProbabilisticAndMetricNumberTheory (main), DimensionOfMeasuresAndDigitSets (open); `primeExpSum` and Vinogradov's bound are owned by CircleMethodThreePrimes and cited; nothing else shared. FractalGeometry §5.3 owns digit sets of reals, which this roadmap leaves to it. A search of the open roadmaps and main for restricted digits, the sum of digits and Gelfond's theorem found no other owner.

Source independence: 24 passages compared with 3 sources, none shared beyond forced formulas; largest share Maynard2019, 25 of 36 locators; contents compared with Maynard2019 (Sections 1–17): independent (Layers 4, 5, 6 take Section 10, Sections 9 and 11–15, and Section 6, the reverse of the source's order, as the *Needs:* lines of §§4.4, 5.6 and 6.1 force; inside Layer 5 the order is Sections 11, 12, 14, 15, 13).

Research link: Layer 6 is Maynard's theorem on primes with a missing decimal digit (Maynard 2019, Theorem 1.1), Layer 3 his large-base asymptotic (Maynard 2022, Theorem 1.1), Layer 2 Gelfond's 1968 theorem on digit sums in progressions; rests on the README and the three sources read.

Scope: mainstream mathematics — Maynard, Invent. Math. 217 (2019) 127–218 and Maynard, Int. Math. Res. Not. 2022 no. 14, 10626–10648 (both from Crossref records); Gelfond, Acta Arith. 13 (1968) 259–265 (running heads of the journal scan). Analytic number theory; no cited author is the pull request's author.

## Not verifiable

- The stated bounds for `Ī₃, Ī₄, Ī₅, Ī₆, Ī₉` (two- and three-dimensional after the inner integration) and the eigenvalue table for `a₀ ∉ {0, 4}`: not recomputed; every entry recomputed agrees.
- Gelfond 1968, display (13) of Théorème I: the scan was read by OCR and the display is garbled; the hypotheses of the theorem (p. 263) and the exponent in (9) (p. 261) are legible and agree with §2.3.
- Maynard 2022, published numbering: behind the publisher's paywall; checked against arXiv v1, the version the README names.

## Source issues

- **Error** in Maynard2019 at Lemma 10.2 (p. 34), used in Lemma 10.3 (p. 37) and Lemma 10.4 (p. 38): the source says G is a supremum over the two-sided range of γ; with it, for a₀ = 4, the eigenvalues are about 2.2420822 and 1.3686547, above 2.24190 and 1.36854; it should be the one-sided range from 0 to 10^{−J−1}, which gives 2.2418940 and 1.3685395; affects a stated result.
- **Misprint** in Maynard2019 at Section 6, definition of R5 (p. 16): the source says the set of pair sums is not an element of [θ1, θ2]; it should be that the set is disjoint from [θ1, θ2], as written for R4; affects nothing.
- **Misprint** in Maynard2022 (arXiv v1) at Theorem 1.3 (p. 3): the source says the main-term constant has (q − 1)φ(q) in its denominator; it should be (q − s)φ(q), as the replacement of q − 1 by q − s in Section 9 gives; affects a stated result.
- **Error** in Maynard2022 (arXiv v1) at Theorem 1.1 (p. 2): the source says the sum is over all n below q^k with no digit a₀ and has main term a constant times (q − 1)^k; it should be over k-digit strings, since for a₀ = 0 all such n give (q − 1)/(q − 2) times more; affects a stated result.

## For the human reviewers

- none
