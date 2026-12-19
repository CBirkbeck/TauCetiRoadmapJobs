# Review of PrimeDetectingSieves (pull request #7214 at 87a1a87)
**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: a Check in §3.4 says the four ranges of `d` are disjoint whenever `θ₂ ≤ 1/2`, which fails at `θ₂ = 1/2`, the value §3.5 uses. Every stated theorem, and every `Suggested.lean` declaration, survived the tests below, and all four findings and seven small corrections of the previous review are repaired. There are three small corrections and three format notes, none blocking. Left for a human: five cited sources have no legal open copy and were not compared with the text.

## R01 (P2) — The Check of §3.4 says the four ranges of `d` are disjoint for `θ₂ ≤ 1/2`; at `θ₂ = 1/2` two of them share the point `X^{1/2}`

A reader who splits the sum over `d` into four parts on the word of this Check counts `d = X^{1/2}` twice when `θ₂ = 1/2`, and that is the case §3.5 takes (`θ₁ = 1/3`, `θ₂ = 1/2`). The Check (lines 648–649) reads: "When `θ₂ ≤ 1/2` the four ranges of `d` are disjoint and in increasing order, and they cover `[1, X^{1−θ₁}]`."

The ranges are `d < X^{θ₁}`, `[X^{θ₁}, X^{θ₂}]`, `(X^{θ₂}, X^{1−θ₂})` and `[X^{1−θ₂}, X^{1−θ₁}]`. At `θ₂ = 1/2` the third is empty and the second and fourth are `[X^{θ₁}, X^{1/2}]` and `[X^{1/2}, X^{1−θ₁}]`. Witness: `X = p²` and `d = p`, with `θ₁ = 1/3`, so that `p ≥ X^{1/6}`; then `d = X^{1/2}` lies in both. The route is unaffected, because its step 3 treats the union of the two intervals as one range.

Smallest change: "When `θ₂ < 1/2` the four ranges are disjoint and in increasing order; at `θ₂ = 1/2` the range `(X^{θ₂}, X^{1−θ₂})` is empty and the two intervals of range 3 meet at `X^{1/2}`, which the route treats once. In both cases they cover `[1, X^{1−θ₁}]`."

## C01 — The route of §1.4 applies Brun's estimate at every fixed `u`, below its range `u ≥ 10`

The route (lines 307–311) fixes any `u` and applies Brun's fundamental estimate with level `x/(log x)³` and sifting limit `y = x^{1/u}`. SieveMethodsAndPrimePatterns §1.2 needs its own parameter `log(level)/log y = u(1 − 3 log log x/log x)` to be at least `9κ + 1 = 10`, so the step is available only for `u > 10`. The claim `|ω(u) − e^{−γ}| ≤ C e^{−u}` is not in doubt: for `1 ≤ u ≤ 11` it follows from `1/2 ≤ ω ≤ 1` (§1.1) with a larger `C`. One clause saying so ("for `u ≥ 11`; smaller `u` are covered by `1/2 ≤ ω ≤ 1`") completes the route. The previous review made the same remark about §3.2, which this head repairs.

## C02 — In contribution (3) of the route of §3.3 the bound for a boundary cube lacks its constant `C_η`

Lines 575–577 bound each boundary cube by `(log X)^{−ℓ}(|∑ w Λ_{ℛ_X(t)}| + 2ρ ∑_{n<X} Λ_{ℛ_X(t)}(n))`. Passing from the indicator to `Λ` divides by `(log p₁)⋯(log p_ℓ)`, which on the box is at least `(η/2)^{ℓ−1}(η/4)(log X)^ℓ`, so the bound needs the factor `(2/η)^{ℓ−1}(4/η)`. As an inequality without it the line fails: for the family `a = b` (`w = 0`, `ρ = 1`) the left side is `2∑ 1̃` and `1̃(n) > Λ(n)/(log X)^ℓ`. The total `O(δ M/log X)` is unchanged. Write `C_η (log X)^{−ℓ}(…)`, as contribution (2) does with its factor `1/(t₁⋯t_{ℓ−1}(1 − t₁ − ⋯ − t_{ℓ−1}))`.

## C03 — `metadata.toml` does not say the roadmap is core

`TauCetiRoadmap/PrimeDetectingSieves/metadata.toml` holds only `topic = "math.NT"`. The repository's README asks a number theory roadmap to add the line `core = true` after its topic, as its three suppliers do; without it, workers that choose among core roadmaps pass this one over.

## N01 — The *Needs:* line of §3.5 omits §3.1

§3.5 uses the family, (S), `S(w; d, z) ≥ −ρ S(b; d, z)` and `S(b; d, z) = Φ′(X/d, z)` of §3.1 directly (line 683 lists §§0.1, 0.2, 1.2, 1.3, 3.4). §3.4 already needs §3.1, so no order changes.

## N02 — Two supplier lists repeat the single sign

Lines 251 and 291 write `AnalyticNumberTheoryPartI §0.26, §0.32` and `§0.21, §0.32`. The house form for a list is `AnalyticNumberTheoryPartI §§0.26 and 0.32`, as the layer's Dependencies paragraph already writes it.

## N03 — `TypeI` and `TypeII` in Lean do not carry the ranges the README gives their parameters

The README defines (I_γ) for `0 < γ ≤ 1` and (II) for `0 < α₁ < α₂ < 1` (lines 476, 479); `TypeI γ` and `TypeII α₁ α₂` are defined for all reals. No statement becomes false: `TypeI γ` is trivially true for `γ ≤ 0` and every theorem using it assumes `γ > 0` or `γ > 1 − θ₁`, and the route of §3.3 does not use `0 < α₁` or `α₂ < 1`. A sentence in §3.1 or in the docstrings saying that the Lean propositions are stated for all real parameters would align the two.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `siftedSum`, Checks | `w = 1_{[1,30]}`, `z = 2, 3, 5, 6`; `d = 5`; Mathlib set at `N = 10` | 30, 15, 10, 8; `S(w;5,5) = 2`; Mathlib `{3,5,6,7,9,10}` (6) against `{1,3,5,7,9}` (5) | sound | none (earlier R01 repaired) |
| 0.1 `siftedSum_eq_sum_moebius` | 5 random complex weights, `d = 1, 2, 3, 6`, `z₂ = 3 … 30`; `z ≤ 0`; `d = 0` | max error 1.2e−14; `z ≤ 0`: `P = 1`, both `∑_{d∣m} w`; Lean has `1 ≤ d` | sound | none |
| 0.1 primes bullet | `x = 200`, `z = 14.2 > √x` | difference 0 | sound | none (earlier C04 repaired) |
| 0.2 `siftedSum_buchstab`, iterated form | same 5 instances incl. `z₁ = −5`, `z₁ = z₂`; Check `8 = 30 − 15 − 5 − 2`; `k = 1, 2` by hand | max error 1.3e−15; `S(w;2,2) = 15`, `S(w;3,3) = 5`; signs `(−1)^j` match | sound | none |
| 0.3 `heathBrown_identity`, μ form | all `K ≤ 4`, `z ≤ 5`, `n ≤ min(300, z^K)`; `K = 2, z = 2, n = 4` by hand; `K = 1, z = 1, n = 6` | max error 3.6e−14 (Λ), 0 (μ); `2 log 2 − log 2 = Λ(4)`; `log 6 ≠ 0` | sound | none |
| 1.1 `buchstab` (method of steps) | Lean body iterated on a grid, `u = 0.5, 1, 1.5, 2, 2.5, 3, 4, 4.5`; `ω_k` against `ω_{k+1}` | 0, 1, 0.6665, 0.5, 0.5621, 0.5643, 0.5614, 0.5614; closed forms 0.6667, 0.5622, 0.5644; iterates agree on `(−∞, k+1]` to grid error, differ beyond | sound | none |
| 1.1 `eq_buchstab_iff` | `u < 1`, `[1, 2)`, induction step | backward integral over a set where `ω = 0`: gives `1/u`; each step fixes `ω` on `[k, k+1]` | sound | none |
| 1.1 `buchstab_le_of_three_le`, Checks | max on `[3, 6]`; `∫₂³ ω`; argmax on `[2, 3]` | max `= ω(3) = 0.5643`; `∫₂³ ω = 0.5526 = 4ω(4) − 3ω(3) < ω(3)`; argmax 2.763, value 0.5671; exceeds `ω(3)` on (2.5615, 3) | sound | none |
| 1.2 `roughCount_sub_mu_le` | Fan Cor. 1.2 at `y = 2`; decay against `(log y)^{−3}`; (1.5) from (1.4) | `4.40·(log 2)^{−3/4}·e^{−0.331} = 4.16 > 2/log 2`; `L^{9/4} e^{−√(L/6.315)}` bounded; `∫_z^∞ dt/(t log³ t) = 1/(2 log² z)` | sound | none (earlier C01 repaired) |
| 1.2 `roughCount_asymptotic` | `(x, y)` = (10⁶, 2), (10⁶, 10), (10⁶, 100), (10⁶, 1000), (3·10⁶, 7), (30, 6), (100, 100), (2, 2) | error over `x/log² y`: −0.149, −0.081, −0.037, 0.291, −0.227, 0.271, 0.213, 0.240; `Φ(30, 6) = 8`; `Φ(x, x) = 1` | sound | none |
| 1.2 integration by parts, two conventions | boundary terms; `|ω′|`; `(log y)²/y` | `ω(u) − y^{1−u}`; `|ω′| ≤ 1` on (1,2), `≤ 1/2` beyond; max `(log y)²/y = 0.54 ≤ 2` | sound | none |
| 1.3 prime-tuple limits, Checks | `ℓ = 1`, `[1/4, 1/2]`, `F = 1`; `[1/3, 1/2]`, `g(u) = u`; `g = 1 − u` | `∫ du/u = log 2`; `∫ du/(u(1−u)) = log 2`; count at `X = 10⁶` gives 0.586 (slow, from below); `Φ′(Y, Y) = 1` | sound | none |
| 1.4 limit of `ω` | `u = 1 … 5`; Brun's parameter | `|ω − e^{−γ}| e^u ≤ 1.2`; Brun needs `u(1 − 3 log log x/log x) ≥ 10` | statement sound; route range | C01 |
| 2.1 sine kernel, `bilinear_crossCondition` | `|γ| < ρ`, `|γ| > ρ`; `x = 2 … 10³⁰`; separation; pair count | error `≤ (2/π)(1/a + 1/b) ≤ 4/(πT·gap)`; kernel norm minus `3 log 2x ≤ −1.73`; truncation `≤ 4.31 W`; gap `≥ 1/(4x)` | sound | none |
| 2.2 `harman_fundamental` | route identity, random `w`, `c`: (60,10,50), (80,6,40), (100,10,60), (90,4,30), (64,3.5,20.2), (50,5,5.5) | errors ≤ 2e−15 with `m/P⁻(m/r) ≤ U`; admissible `r` per `m` ≤ `K` (3 against 6); `KY + K(3Y log 2x + 5W)` | sound | none (earlier R02 repaired) |
| 2.3 reflection | `x = 100, U = 5, V = 10`; `w = 1_{23}`, `U = 2, V = 5` | `n ∈ (5, 10]`; hypothesis sum 0, reflected sum modulus 1 at `m = 23` | sound | none |
| 3.1 family, (S), (I), (II), Checks | residue class mod `k`; `Λ_ℛ(6)`; box against Maynard's `C⁺(a; δ)` | main term `X/(kq)` both sides; `2 log 2 log 3`; box conditions agree field by field | sound | N03 |
| 3.1 count bound | `δ ≤ 1/(2ℓ)`, `ℓ = 1, 2, ∞`; earlier witness `η = 0.1` | `(1−δ)^{−ℓ} ≤ 2, 1.78, 1.65`; `|u_j − e_j| ≤ δ`; `u_j ≥ η(1−δ)` | sound | none (earlier R03 repaired) |
| 3.2 fundamental lemma | `c₀ = min((γ−γ′)/2, 1/4)`; `τ ≤ c₀⁴`, `τ > c₀⁴` | `u ≥ 64 ≥ 10`; `c₀/τ ≥ τ^{−3/4}`; `c₀⁴ < 1 − γ′` so §1.2 applies | sound | none (earlier C03 repaired) |
| 3.3 Type II for polytopes | cube conditions; `ℓ = 1`; contribution (3) with `a = b` | `∑_{j<ℓ} t_j < 1 − e_ℓ ≤ 1 − η`; `ℓ = 1` empty; `1̃ > Λ/(log X)^ℓ` | statement sound; constant missing | C02 |
| 3.4 `sum_siftedSum_typeII_isLittleO` | against Maynard Lemma 7.3; `I = ∅`; `r = ℓ`; `ℓ = 1` | same hypotheses with general `θ`; empty sum when `θ₁ > 0`; `n ≤ X^{1−η}` | sound | none |
| 3.4 `sum_siftedSum_isLittleO` | three ranges; `ℓ = 0`; `θ₁ = 9/25, θ₂ = 17/40`; `θ₂ = 1/2` | `e ∈ (X^{θ₁}, X^{θ₂})`, `e p′ ≤ X^{2θ₂−θ₁}`; `0.85 ≤ 1.08`, `0.64 < 0.6494`; ranges meet at `X^{1/2}` | statement sound; Check false at `θ₂ = 1/2` | R01 |
| 3.5 `sum_primes_asymptotic`, `sum_primes_le` | `θ = (1/3, 1/2)`; family `a = b`; `α₁ ≤ 0` | `2θ₂ = 1 = 3θ₁`, `γ > 2/3`, `pq² < X`; gives `π(X) ∼ X/log X`; route unchanged | sound | N01 |
| 3.5 `sum_siftedSum_ge_neg_integral` | `D = {1/2}`, `g = 1/2`; diagonal `D`; empty `𝓛` | integral 0, one term `≥ −ρ`; `∑ X/(p² log p) = o(X/log X)`; trivial | sound | none |
| 3.6 bilinear → pattern | both cases of `∑_I t_j`; `I = ∅` | `m ∈ (X^{∑t}, X^{∑t+ℓδ}]`; `k ∈ [X^{α₁−ℓδ}, X^{α₂}]`; `0 ∉` either interval | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ExplicitCharacterSumsAndSieves §6.4 | yes (main) | yes: the definition of `roughCount` | same body as its `Suggested.lean` |
| 1.2 | AnalyticNumberTheoryPartI §0.26 | yes | yes, with §0.32 for the rate | |
| 1.2 | AnalyticNumberTheoryPartI §0.32 | yes | yes, at `q = 1` | |
| 1.3 | AnalyticNumberTheoryPartI §0.21 | yes | yes | |
| 1.3 | AnalyticNumberTheoryPartI §0.32 | yes | yes | |
| 1.4 | SieveMethodsAndPrimePatterns §1.2 | yes (`SieveBrun.fundamental_estimate`) | yes for `u > 10` | C01 |
| 1.4 | AnalyticNumberTheoryPartI §0.26 | yes | yes | |
| 3.1 | AnalyticNumberTheoryPartI §0.32 | yes | yes | |
| 3.2 | SieveMethodsAndPrimePatterns §1.2 | yes | yes, `κ = 1`, `u ≥ 64` | |
| 3.2 | AnalyticNumberTheoryPartI §0.26 | yes | yes | |
| 3.3 | AnalyticNumberTheoryPartI §0.32 | yes | yes | |
| 3.5 | AnalyticNumberTheoryPartI §0.32 | yes | yes | |

- Downstream use: the lower bound for primes with a missing digit (DigitalFunctionsAndPrimes §6.1, named as consumer in the Summary), 9 clauses: family → `ComparisonFamily`; (S) → `Sparse`; (I) → `TypeI`; (II) → `TypeII`; weight as a sifted-sum argument → `weightFinsupp`; Type II terms → `sum_siftedSum_typeII_isLittleO`; sieve asymptotic terms → `sum_siftedSum_isLittleO`; discarded terms → `sum_siftedSum_ge_neg_integral`; `ω ≤ ω(3)` → `buchstab_le_of_three_le`. The reduction to `S(w; 1, X^{1/2})` is §3.5 in prose.
- Downstream use: Harman's fundamental theorem (Summary), 8 clauses: support and `W` → hypotheses; Type I on `m ≤ U` → hypothesis; Type II on `(U, V]` → hypothesis; `c` bounded and supported → hypotheses; `K` → divisor-count hypothesis; sifted sum → `siftedSum`; constant → conclusion. All in `harman_fundamental`.
- Downstream use: de Bruijn's count (Summary), 4 clauses: `Φ` → `roughCount` (ExplicitCharacterSumsAndSieves §6.4); `ω` → `buchstab`; `μ_y` → `buchstabMu`; range `2 ≤ y ≤ x` → hypotheses. In `roughCount_sub_mu_le` and `roughCount_asymptotic`.
- Earlier findings: R01–R04, C01–C07 and N01–N03 of the previous review are all repaired at this head (quoted in the rows above for R01–R03 and C01, C03, C04; R04 by the three new theorems and `weightFinsupp`; C02 by the *Needs:* line of §2.1 and the Tau Ceti contract; C05, C06, C07, N01–N03 read at lines 55–56, 26–29, the description, and Layer 3).
- Source locators checked against the text: 24. Maynard (arXiv v2): Props 6.1, 6.2, 7.1, 7.2, Lemmas 7.3, 7.4 and the proofs of 7.3 and 7.4, (9.1), Prop 9.1, the proof of Prop 7.2 in Section 9 (maynard2019 lines 379–423, 1053–1375, 1811–2075). Fan (arXiv v6): Section 1, (1.2), (1.4)–(1.6), Theorem 1.1, Corollary 1.2, (3.3), (3.6), (3.9), (3.11) (fan2023 lines 63–175, 664–765). Maier–Rassias Section 2, (3.3.1)–(3.3.4). Baier Theorem 3.1.
- Library declarations opened at the pin: Mathlib `Nat.roughNumbersUpTo` (NumberTheory/SmoothNumbers.lean), `ArithmeticFunction.vonMangoldt_mul_zeta`, `ArithmeticFunction.coe_zeta_mul_coe_moebius`; Tau Ceti `Real.sineIntegral`, `Real.abs_pi_div_two_sub_sineIntegral_le`, `Real.integral_sin_mul_div_eq_sub` (Analysis/SpecialFunctions/SineIntegral.lean), `TauCeti.Contour.tendsto_integral_sinc_atTop`; no Buchstab function, Heath-Brown identity or complex-weight sifted sum in either library.
- Cross-roadmap citations resolved: 13 (the 12 rows above and the scope citations ExplicitCharacterSumsAndSieves §5.6, AnalyticNumberTheoryPartI §§3.20, 3.21, 3.34, CircleMethodThreePrimes Layer 1, AnalyticNumberTheoryPartIII; all on main).
- Lean: `Suggested.lean` elaborates with `sorry` as its only warning, on 14 theorems. Every declaration's elaborated type was compared with its README statement: no binder lost, no change of generality beyond N03. One-tactic probe (`rfl`, `simp`, `norm_num`, `infer_instance`): 14 of 14 left open; nothing is padding. Every headline of the Summary is stated.
- Automatic checks: all passed. Dependency check: `depcheck: 48 roadmaps, 160 edges, 0 problem(s)` (no UPWARD, no CYCLE). Section check: `sections: 0 finding(s)`. No change outside the three folders of the pull request.
- Overlap check: read ExplicitCharacterSumsAndSieves, CircleMethodThreePrimes, SieveMethodsAndPrimePatterns (main), AnalyticNumberTheoryPartI and QuadraticTwistSelectionOverPrimes; `roughCount` is owned by ExplicitCharacterSumsAndSieves §6.4 (cited), Brun's estimate by SieveMethodsAndPrimePatterns §1.2 (cited), Type I/II bounds for additive twists by CircleMethodThreePrimes Layer 1 (left there); nothing else shared. No other roadmap on main or at an open head states the Buchstab function, Buchstab's identity for sifted sums, Heath-Brown's identity or Harman's theorem.

## Not verifiable

- Harman, *Prime-Detecting Sieves*, Theorem 3.1: Princeton University Press, no open copy; read through the restatements of Maier–Rassias Section 2 and Baier Theorem 3.1.
- Heath-Brown 1982, Lemma 1, and Iwaniec–Kowalski, Proposition 13.3: no legal open copy; the identity was verified by computation instead.
- Tenenbaum, Chapter III.6: no open copy; Fan's Section 1 places the Buchstab function and identity there (his references to Theorems III.6.3, III.6.4 and Corollary III.6.5).
- de Bruijn 1950: no legal open copy found; its estimate was read in Fan's Section 1.
- "The published version and arXiv:1604.01041v2 number the statements alike": the published text is paywalled.

Source independence: 12 passages compared with 4 sources (Maynard, Fan, Maier–Rassias, Baier), and a scan of the README and `Suggested.lean` against each text for runs of 7 shared words: none shared beyond formulas and reference titles; largest share maynard2019, 13 of 28 locators; contents compared with maynard2019: independent (Layers 0–2 take nothing from it; §§3.2–3.5 run Lemma 7.4, Section 9, Lemma 7.3, Proposition 6.1, the order the *Needs:* lines of §§3.3–3.5 force, against his Sections 6, 7, 9).

Research link: Layer 3 generalises the sieve of Maynard (2019, Sections 6, 7, 9), which DigitalFunctionsAndPrimes uses for primes with a missing digit; Layer 2 is Harman's fundamental theorem (Harman 2007, Theorem 3.1); Layer 1 is de Bruijn's 1950 estimate in Fan's 2023 form. Rests on the README and the texts read.

Scope: mainstream mathematics — Harman, *Prime-Detecting Sieves*, LMS Monographs 33, Princeton UP 2007; Maynard, Invent. Math. 217 (2019); Heath-Brown, Canad. J. Math. 34 (1982); de Bruijn, Indag. Math. 12 (1950). Venues as verified from publisher and DOI records in the previous round; no cited author matches the pull request's.

## Source issues

- **Misprint** in maynard2019 at Proposition 6.2 and Lemma 7.3, second display (arXiv v2, pp. 9 and 18): the subproduct condition is written as a product over `i ∈ I` of `p_j`; it should be the product over `i ∈ I` of `p_i`; affects nothing.

## For the human reviewers

- Not tested: Harman's monograph, Heath-Brown 1982, Iwaniec–Kowalski, Tenenbaum and de Bruijn 1950 have no legal open copy; wording and locators citing them were not compared with their text (README References).
