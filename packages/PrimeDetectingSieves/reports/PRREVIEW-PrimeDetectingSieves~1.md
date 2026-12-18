# Review of PrimeDetectingSieves (pull request #7214 at e93baed)
**Verdict:** needs changes

**Summary.** Changes are needed: four findings block acceptance, and the stated headline theorems survived every test below. Two proof routes contain false steps: the admissibility condition in the route of Harman's fundamental theorem (§2.2) counts some terms twice, and the neighbourhood claim in the count bound of §3.1 fails for every η < 1/4. A Check in §0.1 gives a wrong count, and `Suggested.lean` leaves out the §3.4 statements (sieve asymptotic and Type II terms), which are the core of the fourth headline and can be stated at the pins. There are seven small corrections and three format notes, none blocking; the only thing left for a human is that five sources could not be read legally.

## R01 (P2) — The Check of §0.1 on Mathlib's rough numbers gives a wrong count, and with these values the two definitions give the same count

This Check exists to show that a sifted sum built on `Nat.roughNumbersUpTo` would differ from `S`. It claims the difference shows in the count, but that is false here. At the pin, `Nat.roughNumbersUpTo N k` is the set of `n ∈ [1, N]` that are not in `Nat.smoothNumbers k` (NumberTheory/SmoothNumbers.lean). So `Nat.roughNumbersUpTo 6 3 = {3, 5, 6}`, which has 3 elements (confirmed in Lean with `native_decide`). The 3-rough numbers of Conventions 2 in `[1, 6]` are `{1, 3, 5}`, also 3 elements. The Check (lines 96–98) says Mathlib's set "would give `S(1_{[1,6]}; 1, 3) = 4` in place of `3`".

The smallest repair is either to compare the sets, `{3, 5, 6}` against `{1, 3, 5}`, or to take `N = 10`. There `Nat.roughNumbersUpTo 10 3 = {3, 5, 6, 7, 9, 10}` has 6 elements, while `S(1_{[1,10]}; 1, 3) = 5` (the odd `n ≤ 10`).

## R02 (P2) — In the route of Harman's fundamental theorem, the admissibility condition has an extra factor `r`, so the decomposition counts some terms twice

The route of §2.2 is advertised as a complete proof with explicit constants. As written, its regrouping of the terms with `re > U` is not an identity. For `m = r p₁⋯p_j`, the condition that `j` is least with `r p₁⋯p_j > U` is `r p₁⋯p_{j−1} ≤ U`, that is `m/P⁻(m/r) ≤ U`. The README (lines 395–396) asks instead that "`m/(r P⁻(m/r)) ≤ U`", which is `p₁⋯p_{j−1} ≤ U`.

Take `U = 10`, `V = 100`, `m = 30`, `r = 3`. The README's condition admits `r` for `m = 30`, since `30/(3·2) = 5 ≤ 10`. But the terms with `(r, e) = (3, 10)` already belong to `m = 15` (`3·5 > 10`), so they are counted twice.

A brute-force evaluation of both sides, with random `w` and `c` and `(x, U, V) ∈ {(60, 10, 50), (80, 6, 40), (100, 10, 60), (90, 4, 30)}`, gives these errors:
- with the README's condition: 2.25, 0.023, 2.52 and 0.155;
- with `m/P⁻(m/r) ≤ U`: below `2·10⁻¹⁵`.

Repair: replace the condition by `m/P⁻(m/r) ≤ U`. The rest of the route (`j = ω(m/r)`, at most `K` admissible `r`, the constants) then goes through as written.

## R03 (P2) — In the route of the count bound of §3.1, the step from `log n` to `log X` claims a `2δ`-neighbourhood that fails whenever η < 1/4

The bound itself, `∑_{n<X} 1_ℛ(n) ≤ (2η^{−ℓ} vol(ℛ̄_{2δ}) + o(1)) X/log X`, is true. Maynard's count in the proof of Lemma 7.3 gives it with `vol(ℛ̄)` in place of `vol(ℛ̄_{2δ})`. But the route (lines 493–494) says: "discard the `n < X^{1−δ/η}`; for the others `(log p_j/log X)_{j<ℓ} ∈ ℛ̄_{2δ}`". For `n ≥ X^{1−δ/η}` the two normalisations of a coordinate differ by up to `e_j δ/η`, and `e_j` can be as large as `1/2`. That is more than `2δ` as soon as `η < 1/4`, which is the case where the bound is used (`η = τ` small in §3.4).

Witness: `η = 0.1`, `δ = 0.01`, `ℓ = 2`, `ℛ = {(1/2, 1/2)}`, and `n = p²` with `p = X^{0.46}`. Then `n = X^{0.92} ≥ X^{0.9}` and `1_ℛ(n) = 1`, but `log p/log X = 0.46` lies outside `ℛ̄_{0.02} = [0.48, 0.52]`. The later step that bounds `1/u_j` by `1/η` on `ℛ̄_{2δ}` fails for the same reason.

Repair, either of:
- discard the `n < X^{1−δ}`. Each coordinate then moves by at most `δ/2`, so the point lies in the sup-norm `2δ`-neighbourhood, and every `u_j ≥ η(1 − δ)`; adjust the constant to `2(η(1 − δ))^{−(ℓ−1)}η^{−1}` or absorb it for `δ ≤ 1/ℓ`.
- cite Maynard's asymptotic count, `(X/log X)∫_ℛ de₁⋯de_{ℓ−1}/(e₁⋯e_ℓ) + O_ℛ(X/(log X)²)`, and bound the integral by `η^{−ℓ} vol(ℛ̄)`.

## R04 (P2) — `Suggested.lean` leaves out the §3.4 statements, which are the main clause of the fourth headline theorem and can be stated at the pins

Without them, the acceptance test does not cover the result that DigitalFunctionsAndPrimes §6.1 consumes: both items of §3.4. It tests only two corollaries, `sum_primes_asymptotic` and `sum_primes_le`. The Summary names the fourth headline as the statement that every Buchstab term in the ranges reached by the estimates is `o(M/log X)` on average over prime tuples. The module docstring does not say this is unstatable, and it is statable. The following, appended to a copy of this file, elaborates at the pins with only a `sorry` warning:

```lean
def weightFinsupp (i : ι) : ℕ →₀ ℂ :=
  Finsupp.onFinset (Finset.range ⌈F.X i⌉₊) (fun n => (F.weight i n : ℂ)) (by
    intro n hn; by_contra h
    simp only [Finset.mem_range, not_lt, Nat.ceil_le] at h
    apply hn
    have ha : F.a i n = 0 := by
      by_contra ha'; have := (F.a_support i n ha').2.1; linarith
    simp [weight, ha]; intro _ h2; linarith)

theorem sum_siftedSum_isLittleO … (hS : F.Sparse) (hI : F.TypeI γ) (hII : F.TypeII α₁ α₂)
    (ℓ : ℕ) (L : Finset ((Fin ℓ → ℝ) →ᵃ[ℝ] ℝ)) :
    (fun i => ∑ p ∈ (Fintype.piFinset fun _ : Fin ℓ => Finset.range ⌈F.X i⌉₊).filter
        (fun p : Fin ℓ → ℕ => (∀ j, (p j).Prime ∧ F.X i ^ (θ₂ - θ₁) ≤ (p j : ℝ)) ∧ Monotone p ∧
          (∏ j, (p j : ℝ)) ≤ F.X i ^ (1 - θ₁) ∧
          ∀ f ∈ L, 0 ≤ f (fun j => Real.log (p j : ℝ) / Real.log (F.X i))),
      siftedSum (F.weightFinsupp i) (∏ j, p j) (F.X i ^ (θ₂ - θ₁)))
    =o[F.l] fun i => ((F.mass i / Real.log (F.X i) : ℝ) : ℂ)
```

The hypotheses elided as `…` are those of `sum_primes_le`.

Repair: add `sum_siftedSum_isLittleO` and `sum_siftedSum_typeII_isLittleO` to `Suggested.lean`, with the one small definition that turns the family's weight into a finitely supported function (or a sifted sum over `n < X` written directly). The discarded-terms bound of §3.5 is the other clause of the same headline; state it as well, or name it in the docstring with what it lacks.

## C01 — §1.2 describes Fan's argument with one of its two hypotheses on `R`

Lines 221–224 say that Fan's argument assumes `|π(z) − li(z)| ≤ z R(z)/log z`. Fan also assumes his (1.5): `∫_z^∞ |π(t) − li(t)| t^{−2} dt ≤ C₀ R(z)`. For the `R(z) = (log z)^{−2}` used here, (1.5) follows from (1.4), because `∫_z^∞ dt/(t (log t)³) = 1/(2 (log z)²)`. One clause saying so makes the application complete.

## C02 — The Dirichlet integral that §2.1 needs is in the pinned Tau Ceti, not in Mathlib

The *Needs:* line of §2.1 (lines 362–363) lists Mathlib items and then "the Dirichlet integral" with no owner. Mathlib has no Dirichlet integral at the pin. Tau Ceti has it: `TauCeti.Contour.tendsto_integral_sinc_atTop`. It also has the sine integral, `Real.sineIntegral`, with `Real.integral_sin_mul_div_eq_sub` and the tail bound `|π/2 − Si x| ≤ 2/x` (`Real.abs_pi_div_two_sub_sineIntegral_le`), which the route derives again by integration by parts. Cite these declarations on the *Needs:* line and in a `### From Tau Ceti` contract.

## C03 — The route of §3.2 applies Brun's estimate below its range `u ≥ 10`

SieveMethodsAndPrimePatterns §1.2 needs `u ≥ 9κ + 1 = 10`. With `u = c₀/τ` and `τ ≤ c₀⁴`, that holds only when `c₀ ≤ 10^{−1/3}`. For `γ = 1`, `γ′ = 0.05` one gets `c₀ = 0.475` and `u = 9.33` at `τ = c₀⁴`. Taking `c₀ = min((γ − γ′)/2, 1/4)` repairs it. The large-τ case already covers the rest.

## C04 — The prime-detection bullet of §0.1 admits negative `z`

The bullet at lines 87–88 states the identity for `w` supported in `[1, x]` with "`z² > x`". That hypothesis also holds for `z = −10`, `x = 50`. There every `n` is `z`-rough, so the composites below 50 are counted and the identity fails. Write `z > √x`.

## C05 — Conventions 3 calls this roadmap's own convention a different one

Sifting by `gcd(n, ∏_{p<z} p) = 1` is exactly sifting by `p ≥ z`. The convention that differs at `p = z` is `gcd(n, ∏_{p≤z} p) = 1` (lines 53–55).

## C06 — The Summary's lower bound "in general" is not a statement any layer makes

Lines 26–28 say the primes "in general are bounded below by the expected count times one minus an integral of `ω` over the region of discarded terms". §3.5 bounds each family of discarded terms. The lower bound for primes follows only once a Buchstab decomposition into Type II, sieve-asymptotic and discarded terms is fixed, as DigitalFunctionsAndPrimes §6.1 does. Saying "for any Buchstab decomposition whose remaining terms are discarded" would match the layers.

## C07 — The description gives Heath-Brown's identity as an identity for sifted sums

The description says the roadmap "states Buchstab's and Heath-Brown's identities for sifted sums". §0.3 states Heath-Brown's identity for `Λ` and `μ`. Suggested text: "It states Buchstab's identity for sifted sums and Heath-Brown's identity for `Λ` and `μ`".

## N01 — TeX subscript braces in prose

`(II_{α₁,α₂})` appears outside code spans at lines 442, 457, 465, 535, 565, 653 and 679. Put it in a code span, or write "(II) on `[α₁, α₂]`".

## N02 — Eight backticked theorem names are not declared in `Suggested.lean`

The names are `mu_eq`, `tendsto_sum_primeTuples`, `tendsto_sum_roughCount`, `tendsto_buchstab`, `sineKernel_approx`, `sum_primePatternIndicator_isLittleO`, `sum_siftedSum_typeII_isLittleO` and `sum_siftedSum_isLittleO`. Conventions 8 explains the practice. House style writes an undeclared proposed name in prose, so that a reader can tell it from a declaration. Two of these names disappear if R04 is repaired by declaring them.

## N03 — "follow the proofs … step by step" (lines 440–442)

The order of §§3.2–3.5 is the roadmap's own, forced by the *Needs:* lines. The sentence would read better as "the routes of §§3.2–3.5 adapt Maynard's arguments for Lemma 7.4, Proposition 7.2, Lemma 7.3 and Proposition 6.1, with …".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `siftedSum`, Checks | `w = 1_{[1,30]}`; `z = 2, 3, 5, 6`; `d = 5` | 30, 15, 10, 8 and `S(w;5,5) = 2` computed; all match | sound | none |
| 0.1 Check, `roughNumbersUpTo` | `N = 6, k = 3`; `N = 10` | Mathlib {3,5,6}: 3 elements; roadmap {1,3,5}: 3; `N = 10`: 6 against 5 | false | R01 |
| 0.1 Legendre, `siftedSum_eq_sum_moebius` | `d = 0`; `z ≤ 0`; generic | `z ≤ 0`: `P = 1`, both sides `∑_{d∣m} w`; `d = 0`: both 0; gcd criterion equals roughness | sound | none |
| 0.1 primes bullet | `z = −10, x = 50` | LHS counts composites; RHS has primes only | missing `z > 0` | C04 |
| 0.2 `siftedSum_buchstab`, iterated form | Check `30 = 15+5+2+8`; `d = 0`; `z₁ ≤ z₂ < 0` | 8 = 30−15−5−2; `d = 0` gives 0 = 0; empty prime range | sound | none |
| 0.3 `heathBrown_identity` and μ form | all `K ≤ 4, z ≤ 5, n ≤ min(200, z^K)`; Check `K = 2, z = 2, n = 4` | max error 1.4e−14 (Λ), 0 (μ); `2 log 2 − log 2 = Λ(4)` | sound | none |
| 0.3 Check, bound needed | `K = 1, z = 1, n = 6` | RHS `log 6 = 1.79`, `Λ(6) = 0` | sound | none |
| 1.1 `existsUnique_buchstab` | `u ∈ [1,2]`, `[2,3]`, `[3,4]` | `ω(1)=1, ω(2)=0.5, ω(3)=0.564382, ω(4)=0.561458` | sound | none |
| 1.1 `buchstab_le_of_three_le` | max on `[3,4]`; `∫₂³ω` | max = ω(3) = 0.564382; `∫₂³ω = 0.552686 < ω(3)` | sound | none |
| 1.1 Check, non-monotone | argmax on `[2,3]`; crossing point | `u = 2.763223`, value `0.567143 = Ω`; `ω = ω(3)` at 2.5617 | sound (bound fails on (2.56,3) ⊇ (2.57,3)) | none |
| 1.2 `roughCount_sub_mu_le` | `x = y = 2`; `u ∈ [1,2]`; Fan Cor 1.2 | `Φ − μx = 1 − 0`; `μx = li(x) − li(y)`; Fan bound decays faster than `(log y)^{−3}` | sound | C01 |
| 1.2 `roughCount_asymptotic` | `x = y`; `y = 2`; `(log y)² ≤ 2y` | `Φ(x,x) = 1`, main term 0; `e^{−γ}/log 2 = 0.810`; max `(log y)²/y = 0.54` | sound | none |
| 1.2 `mu_eq` | integration by parts at `t = 1, u` | boundary term `ω(u) − y^{1−u}`; `|ω′| ≤ 1/(2u)` on `(2,∞)` | sound | none |
| 1.3 prime-tuple limits | `ℓ = 1`, `𝒫 = [1/4,1/2]`; `g(u) = u` on `[1/3,1/2]` | log 2 both; `∫ du/(u(1−u)) = log 2` | sound | none |
| 1.4 `ω → e^{−γ}` | `u = 4, 5` | `ω(4) − e^{−γ} = −1.2e−6`, `ω(5) = 0.561454`; Brun `u_Brun → u` | sound | none |
| 2.1 `sineKernel_approx` | `|γ| < ρ`, `|γ| > ρ` | errors `≤ (2/π)(1/((ρ±γ)T))`, sum `≤ 4/(πT||γ|−ρ|)` | sound | C02 |
| 2.1 `bilinear_crossCondition` | `x = 2…10¹⁴`; separation | kernel `L¹` minus `3 log(2x)` at most −1.73; truncation `4.31W ≤ 5W` at `x = 2`; gap `≥ 1/(4x)` | sound | none |
| 2.2 `harman_fundamental` statement | `U = 1`; `V/U < 2`; `(10, 2, 5)` hand case | Type I part `≤ KY`; `log(2x) > 1` gives `K(4Y log 2x + 5W)` | statement sound | none |
| 2.2 route, admissibility | 4 random instances | README condition: errors 2.25, 0.023, 2.52, 0.155; corrected: `< 2e−15` | false step | R02 |
| 2.3 reflection | Checks `x=100,U=5,V=10` and `{23}` | `5 < n ≤ 10`; sum modulus 1 with `Y = 0` | sound | none |
| 3.1 `ComparisonFamily`, (S), (I), (II) | residue class `k`; `P = 1` control; Maynard Props 7.1, 9.1 | main term `X/(kq)` both sides; box matches Maynard's `R_X` field by field | sound | none |
| 3.1 (S) consequence | `τ = (log log X)^{−2}`, `(log X)^{−1/2}`, fixed | `τ log X/log log X → ∞` in each; bound `(C+1)MX^{−min(c,1)τ}` | sound | none |
| 3.1 count bound route | `η = 0.1, δ = 0.01, ℛ = {(½,½)}, p = X^{0.46}` | coordinate 0.46 against neighbourhood [0.48, 0.52] | false step; bound true | R03 |
| 3.2 fundamental lemma | `τ ≤ c₀⁴`, `τ > c₀⁴`; `γ = 1, γ′ = 0.05` | `(γ+γ′)/2 < γ ≤ 1`; `u = 9.33 < 10` at edge | sound except edge | C03 |
| 3.4 Type II terms | `ℓ = 1`; against Maynard Lemma 7.3 | hypotheses identical with `θ`'s general; `r = ℓ` terms `≤ X^{1−η}` | sound | R04 |
| 3.4 sieve asymptotic terms | `θ₁ = 9/25, θ₂ = 17/40`; four ranges of `d` | `0.85 ≤ 1.08`; `0.64 < 0.649`; `dp² ≤ X^{1−θ₁+2θ} ≤ X` | sound | R04 |
| 3.5 `sum_primes_asymptotic` | `θ = (1/3,1/2)`, `pq ∈ [X^{1/3},X^{2/3})`; family `a = b` | `2θ₂ = 1 = 3θ₁`; `pq² < X`; gives `π(X) ∼ X/log X` | sound | C06 |
| 3.5 `sum_primes_le` | `θ₁ ≤ 0` | forced `θ₁ > 0` by `2θ₂ ≤ 3θ₁ < 3θ₂` | sound | none |
| 3.6 bilinear → pattern | both cases of `∑_I t_j` | `m ∈ (X^{∑t}, X^{∑t+ℓδ}]`; `k ∈ [X^{α₁−ℓδ}, X^{α₂}]` | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ExplicitCharacterSumsAndSieves §6.4 | yes (main) | yes: definition of `roughCount` | same body as its `Suggested.lean` |
| 1.2 | AnalyticNumberTheoryPartI §0.26 | yes | yes, with §0.32 for the `R(y)` error | |
| 1.2 | AnalyticNumberTheoryPartI §0.32 | yes | yes, at `q = 1` | |
| 1.3 | AnalyticNumberTheoryPartI §0.21 | yes | yes | |
| 1.3 | AnalyticNumberTheoryPartI §0.32 | yes | yes | |
| 1.4 | SieveMethodsAndPrimePatterns §1.2 | yes (`SieveBrun.fundamental_estimate`) | yes, `κ = 1`, `u ≥ 10` | |
| 1.4 | AnalyticNumberTheoryPartI §0.26 | yes | yes | |
| 3.1 | AnalyticNumberTheoryPartI §0.32 | yes | yes | |
| 3.2 | SieveMethodsAndPrimePatterns §1.2 | yes | yes when `c₀/τ ≥ 10` | C03 |
| 3.2 | AnalyticNumberTheoryPartI §0.26 | yes | yes | |
| 3.3 | AnalyticNumberTheoryPartI §0.32 | yes | yes | |
| 3.5 | AnalyticNumberTheoryPartI §0.32 | yes | yes | |

- Downstream use: DigitalFunctionsAndPrimes §6.1 (Maynard's base-10 theorem), 9 clauses: family → `ComparisonFamily`; (S) → `Sparse`; (I) → `TypeI`; (II) → `TypeII`; Type II terms → §3.4 item 1 (README only); sieve asymptotic terms → §3.4 item 2 (README only, R04); reduction and discarded terms → §3.5 (README only); upper bound → `sum_primes_le`; `ω ≤ ω(3)` → `buchstab_le_of_three_le`. In Lean, the weight needs a conversion to `ℕ →₀ ℂ` (the `weightFinsupp` of R04).
- Downstream use: Harman's fundamental theorem, 8 clauses: support and `W` → `hw`, `hW`; Type I → hypothesis; Type II → hypothesis; `c` bounded and supported → hypotheses; `K` → divisor-count hypothesis; sifted sum → `siftedSum`; constant → conclusion. All in `harman_fundamental`.
- Downstream use: de Bruijn's count, 4 clauses: `Φ` → `roughCount` (ExplicitCharacterSumsAndSieves §6.4, repeated); `ω` → `buchstab`; `μ_y` → `buchstabMu`; range `2 ≤ y ≤ x` → hypotheses. All in `roughCount_asymptotic`, `roughCount_sub_mu_le`.
- Source locators checked against the text: 26, as follows.
  - Fan 2023 (arXiv v6): §1 lines 63–92, (1.4)–(1.6), Cor. 1.2, §3 (3.3)–(3.6), (3.9)–(3.11).
  - Maynard 2019 (arXiv v2): Props 6.1, 6.2, 7.1, 7.2, 9.1–9.3; Lemmas 7.3, 7.4 and their proofs; proof of Prop 6.1; §9 proof of Prop 7.2.
  - Maier–Rassias §2, (3.3.1)–(3.3.4).
  - Baier Thm 3.1.
- Library declarations opened at the pin.
  - Mathlib: `ArithmeticFunction.vonMangoldt_mul_zeta` (NumberTheory/ArithmeticFunction/VonMangoldt.lean:119), `ArithmeticFunction.coe_zeta_mul_coe_moebius` (Moebius.lean:201), `Nat.roughNumbersUpTo` (NumberTheory/SmoothNumbers.lean:399), `Nat.smoothNumbers` (:241), `Nat.primesBelow` (NumberTheory/PrimeCounting.lean:129), `Real.eulerMascheroniConstant` (NumberTheory/Harmonic/EulerMascheroni.lean:134), `Real.sinc` (Analysis/SpecialFunctions/Trigonometric/Sinc.lean:42).
  - Tau Ceti: `Real.sineIntegral` (Analysis/SpecialFunctions/SineIntegral.lean:62), `Real.abs_pi_div_two_sub_sineIntegral_le` (:210), `Real.integral_sin_mul_div_eq_sub` (:269), `TauCeti.Contour.tendsto_integral_sinc_atTop` (Analysis/Contour/WorkedExamples/HalfDisc/SineIntegral.lean:358), `siftedSum_eq_sum_moebius_mul_multSum` (NumberTheory/SelbergSieve/Legendre.lean:77; nonnegative real weights only, so not this roadmap's object).
- Cross-roadmap citations resolved: 13. They are SieveMethodsAndPrimePatterns §1.2 and §2.4; ExplicitCharacterSumsAndSieves §§5.6, 6.4; AnalyticNumberTheoryPartI §§0.21, 0.26, 0.32, 3.20, 3.21, 3.34; CircleMethodThreePrimes Layer 1; AnalyticNumberTheoryPartIII; DigitalFunctionsAndPrimes §6.1 as consumer.
- Lean checks.
  - Elaboration: only `sorry` warnings, on the 11 theorems.
  - `#check @` of every declaration compared with the README: no binder lost, no change of generality.
  - One-tactic probes (`rfl | simp | norm_num | decide | infer_instance`): 11 of 11 left goals.
  - The §3.4 statement probe elaborates (R04).
- Automatic checks: the dependency check ran with 0 problems, so there is no UPWARD and no CYCLE line. The citation-sign check found 0 problems.
- Overlap check: I read the scope of ExplicitCharacterSumsAndSieves, CircleMethodThreePrimes, SieveMethodsAndPrimePatterns (main) and QuadraticTwistSelectionOverPrimes (#3027). Owners of the shared objects:
  - `roughCount` is owned by ExplicitCharacterSumsAndSieves §6.4; it is cited, and its body is repeated under this roadmap's namespace.
  - Brun's estimate is owned by SieveMethodsAndPrimePatterns §1.2 (cited).
  - Type I/II bounds for additive twists are owned by CircleMethodThreePrimes Layer 1 (deferred).
  - Nothing else is shared. The 45 checked-out open heads contain no Buchstab, Harman or Heath-Brown identity statement. The open revisions #5417 and #5447 were not checked out, and drop no cited id per the overlap listing.

## Not verifiable

- Harman, *Prime-Detecting Sieves*, Theorem 3.1: Princeton University Press, no open copy. Checked through the restatements of Maier–Rassias §2 and Baier Thm 3.1.
- Heath-Brown 1982, Lemma 1: the DOI resolves to Cambridge Core, a host with no licence class.
- Iwaniec–Kowalski, Proposition 13.3: AMS, no open copy.
- Tenenbaum, Chapter III.6: AMS, no open copy. Fan's references to Corollary III.6.5 and Theorem III.6.3–6.4 place the Buchstab function there.
- de Bruijn 1950: no legal open copy found.
- "The published version and arXiv:1604.01041v2 number the statements alike": the published Invent. Math. text is paywalled.

Automatic checks set aside as false positives:
- The TeX-syntax flags on README lines 227–228: the text there sits inside one code span that runs across a line break.
- The flag that `buchstab` chooses its value: `Classical.choose` picks the unique function that `existsUnique_buchstab` asserts, so no statement depends on which witness is chosen.

Source independence: 14 passages compared with 4 sources (Fan, Maynard, Maier–Rassias, Baier), plus a whole-text scan for runs of 7 or more shared words against each. Nothing is shared beyond formulas, generic phrases and reference titles. The largest share of locators is Maynard 2019, about 20 of 44. Contents compared with Maynard 2019: independent. Layers 0–2 draw nothing from it, and the order 3.2 → 3.5 is forced by the *Needs:* lines and runs against Maynard's Sections 6 → 7 → 9.

Research link: Layer 3 is the sieve of Maynard (Invent. Math. 2019, Sections 6, 7 and 9) for general comparison families, which DigitalFunctionsAndPrimes uses for primes with a missing digit. Layer 2 is Harman's fundamental theorem (Harman 2007, Theorem 3.1), and Layer 1 is de Bruijn's 1950 estimate in Fan's 2023 explicit form (README and texts read).

Scope: mainstream mathematics — Harman, *Prime-Detecting Sieves*, LMS Monographs 33, Princeton UP 2007 (publisher listing); Maynard, Invent. Math. 217 (2019) 127–218 (DOI record); Heath-Brown, Canad. J. Math. 34 (1982) (DOI resolves to the journal); de Bruijn, Indag. Math. 12 (1950) (not checked online). No author matches the pull request's.

## Source issues

- **Misprint** in maynard2019 at Proposition 6.2 and Lemma 7.3, second display (arXiv v2, pp. 9 and 18): the subproduct condition is written as a product over `i ∈ I` of `p_j`; it should be the product over `i ∈ I` of `p_i`; affects nothing.

## For the human reviewers

- Not tested: Harman's *Prime-Detecting Sieves*, Iwaniec–Kowalski, Tenenbaum, Heath-Brown 1982 and de Bruijn 1950 have no legal open copy. The wording and locators that cite them were not compared with their text; Harman's Theorem 3.1 was compared through two arXiv restatements.
