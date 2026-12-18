# Review of DigitalFunctionsAndPrimes (pull request #7214 at e93baed)
**Verdict:** needs changes

**Summary.** The mathematics holds up: every sampled locator matches its source, every margin and Check I recomputed is right, and an independent computation reproduces the README's eigenvalue enclosures, including its claim that Maynard's Lemma 10.2, printed with a two-sided window, misses both thresholds. Five findings block, all P2: in the Lean file, `digitFamily` has `sorry` in eight proof fields, `gelfond_digitSum` is weaker than the README's Gelfond theorem, and the general Type I estimate, a headline of the Summary, is missing although it can be stated. In the README, §§4.1 and 6.2 contain computational procedures and a record of the author's computation, and §6.2 reproduces Maynard's table of nine numerical bounds. There are seven small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — `digitFamily` is a definition with `sorry` in its body

The base-10 results `digitFamily_sparse`, `digitFamily_typeI`, `digitFamily_typeII` and `digitFamily_primes_ge` are all stated about a definition that depends on `sorryAx`. The eight `Prop` fields of the `ComparisonFamily` instance are all `sorry` (`Suggested.lean`, lines 229–236). If any field were false, those four theorems would be about an inconsistent object.

I checked each field against the structure in PrimeDetectingSieves' `Suggested.lean`, and all eight are true. Tried in a copy of the file, `three_le_X`, `tendsto_X` and `ρ_pos` each close in one or two lines (for example `le_self_pow₀` with `linarith`, `tendsto_pow_atTop_atTop_of_one_lt` composed with `tendsto_add_atTop_nat 1`, and `unfold kappaTen; split_ifs <;> positivity`). `a_nonneg` and `a_le_one` follow by `split_ifs`. `a_support` needs only that the elements of `restrictedDigits 10 D (k+1)` lie below `10^(k+1)` when `D ⊆ range 10`. `tendsto_mass` is the limit `κ_𝒜 9^(k+1)/((k+1) log 10) → ∞`. The fix is to prove the eight fields in place.

## R02 (P2) — `gelfond_digitSum` asserts only some exponent below 1, not Gelfond's exponent

§2.3 (lines 346–358) states the target `gelfond_digitSum` with the explicit exponent `λ(b, m) = log(b sin(π/(2m))/sin(π/(2bm)))/(2 log b)`. Gelfond 1968, Théorème I (p. 263), gives this exponent, and the pull request's description advertises it. The declaration of the same name (`Suggested.lean`, lines 157–162) only claims `∃ lam < 1`. So the acceptance test would pass with any power saving, and a proof that never reaches Gelfond's exponent would discharge it. The explicit form elaborates at the pins as it stands. Replace `∃ lam < (1 : ℝ), ∃ C` by `∃ C` and the exponent `lam` by `Real.log (b * Real.sin (Real.pi / (2 * m)) / Real.sin (Real.pi / (2 * b * m))) / (2 * Real.log b)`. The fact that this is below 1 could stay as a separate conjunct.

## R03 (P2) — The Type I estimate of §2.2, a headline of the Summary, is statable and absent from `Suggested.lean`

The Summary lists the Type I estimate among the headline theorems (lines 12–14), and §2.2 proposes the name `sum_abs_card_dvd_sub_le`. `Suggested.lean` has only its base-10 consequence `digitFamily_typeI`, which is stated through the comparison family. A trial statement over `restrictedDigits`, `HasL1Bound` and `Finset.filter` elaborates at the pins, using only carriers the file already declares. It carries `b ≥ 2`, digits below `b`, two consecutive digits, `HasL1Bound b D α C₀` with `α < 1/2`, and `A > 0`. Its conclusion is that there exists `C` such that for all `k ≥ 2` and `Q ≤ b^((1−α)k) (log b^k)^(−2A−2)` the sum over `q < Q` coprime to `b` of `|#{n ∈ 𝒜_k : q ∣ n, gcd(n, b) = 1} − N_k/q|` is at most `C |D|^k (log b^k)^(−A)`. Add this declaration, together with the variant without `gcd(n, b) = 1` if wanted.

## R04 (P2) — §§4.1 and 6.2 contain computational procedures and a record of the author's computation

The project plans mathematics, not computations: a roadmap may state the numerical targets and the lemmas that prove them, but not an executable procedure or a log of one run. Several passages fall on the wrong side of that line. The "Route for the computation" of §4.1 (lines 556–566) says to find `v` numerically as an approximate Perron eigenvector and check the inequalities in exact rational arithmetic. The one in §6.2 (lines 1062–1090) prescribes adaptive partitions into boxes and reports the box counts the certificate used. Line 1049 names the software and its precision ("Arb, 80 bits"). Two Checks of §6.2 (lines 1106–1111) report floating-point estimates and an agreement with mpmath to `10^{−10}`.

The targets themselves (`exists_windowCertificate_*`, `buchstabIntegrals_*`) are mathematical statements and should stay. So should the lemmas a formal proof of them uses: the interpolation bound `sup f ≤ max(f(x), f(x+h)) + h² sup|f″|/8`, the Collatz–Wielandt bounds, the exact inner integration through `Ω̄`, and the second-order box bound. Remove the procedural and implementation text (numerical eigenvector search, adaptive partitioning, box counts, software and precision, floating-point and mpmath comparisons). If the author wants to keep the numerical margins as facts, they could stay as Checks stated without the method. I recomputed them for `a₀ = 4` and `a₀ = 0` and they are right (see Verified sound).

## R05 (P2) — §6.2 reproduces Maynard's table of the nine numerical bounds

The project's own texts may not take over a source's numerical data as it stands, even with a citation. The row "Maynard" of the table in §6.2 (lines 1051–1053) is the list of nine bounds `I₁ ≤ 0.02895, …, I₉ ≤ 0.00924` of Maynard 2019, Section 6, p. 17 (Maynard2019 lines 1029–1033), copied value for value. Only the sum enters the roadmap, and line 1048 already says that Maynard concludes `I₁ + ⋯ + I₉ < 0.996` there. Drop the row and keep that sentence with its locator. The sentence at lines 1057–1058 comparing `Ī₆` with "the reported value" would then compare against Maynard's bound for `I₆` without quoting it.

## C01 — The justification in Gelfond's one-step bound uses the wrong interval

In §2.3 (lines 368–370), the bound `|ψ(y)| ≤ sin(π/(2m))/sin(π/(2bm))` on `1/(2bm) ≤ ‖y‖ ≤ 1/2` is justified by saying that `|ψ|` "is decreasing on `[0, 1/(2bm)]`" and that `|ψ(y)| ≤ 1/sin(π‖y‖)` elsewhere. Neither fact controls `y` just above `1/(2bm)`: at `‖y‖ = 1/(2bm)` the second bound is `1/sin(π/(2bm))`, which exceeds the target. What the argument needs is the following. First, `|ψ|` is decreasing on `[0, 1/(2b)]`, because `sin(bx)/sin x` decreases while `tan(bx) > b tan x`. Second, on `[1/(2b), 1/2]` one has `1/sin(π‖y‖) ≤ 1/sin(π/(2b)) ≤ 0.71b`, which is below the target, since the target is at least `0.9b`. Replace `[0, 1/(2bm)]` by `[0, 1/(2b)]` and add the second comparison.

## C02 — The Check "Two consecutive digits are needed" in §3.4 uses an example that also fails `α_D < 1/5`

At lines 499–501, `b = 10` with `D = {0, 3, 6, 9}` has `α_D ≥ 1 − log 4/log 10 ≈ 0.398`. So it violates the other hypothesis as well and shows nothing about the consecutive-digit one. The intended example works with `b = 10^{10}`, which is `≡ 1 (mod 3)`, and `D = 3ℤ ∩ [0, b)`. Every element of `𝒜_k` is then divisible by 3. Moreover `L(D) ≤ 2|D| + b(log b + 1)`, because the points `3(θ + t/b)` are again `b` equally spaced points. This gives `α_D ≤ log(3(log b + 2))/log b ≈ 0.188 < 1/5`, and `κ_D > 0` because `3 ∈ D`.

## C03 — The general-digit-set modifications are in Section 9 of Maynard 2022, not Section 8

Three places cite Section 8 for the changes needed for a general `D`: the introduction to Layer 3 (lines 404–405), §1.2 (line 192) and the References (line 1256). The README says it uses the arXiv numbering, and arXiv:1510.07711 has only v1. There, Section 8 is the proof of Theorems 1.1 and 1.2, and the modifications are "9. Modifications for Theorem 1.3" (Maynard2022 lines 1081, 1194). Write Section 9.

## C04 — The lower half of Minkowski's second theorem is already in the pinned Tau Ceti

§5.5 (line 864 and its *Needs:* line), the Scope section (line 1172) and the supplier contracts (lines 1239–1242) take the lower inequality from SuccessiveMinima §2.1. They list only the upper half under Tau Ceti. The pin has the lower half as `ZLattice.two_pow_div_factorial_mul_covolume_le_prod_successiveMin_mul_measureReal` (`TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`), with the hypotheses §5.5 uses. Cite the declaration; the supplier edge to SuccessiveMinima can then go.

## C05 — Two inputs of the Type II routes are named only in prose

The route of §5.3 uses "the divisor bound" (line 753), and the route of §5.5 removes `n₁n₂p < X` "by Perron's formula" (line 840). Neither appears on a *Needs:* line. Both are in the pinned Tau Ceti: `TauCeti.exists_pos_card_divisors_le_rpow` (`TauCeti/NumberTheory/ArithmeticFunction/DivisorBounds.lean`) and the truncated Perron formula `TauCeti.exists_norm_truncatedPerron_LSeries_sub_sum_Ioc_floor_le` (`TauCeti/NumberTheory/ArithmeticDirichletSeries/Perron/RealCutoff.lean`). Add them to the *Needs:* lines of §§5.3 and 5.5.

## C06 — The description gives the window length wrongly

The description speaks of "window certificates for windows of `4` digits". The head takes `J = 4`, so the windows have five digits and the states four (§4.1, lines 515–516). Something like "windows of five digits (`J = 4`), with `10⁴` states" would be right.

## C07 — The window attributed to Maynard's Proposition 9.3 is off by a factor in `ε`

§5.5 (line 834) says that the source states Proposition 9.3 for the window `[9/25 + ε, 17/40 − ε]`. The source has `[9/25 + ε/2, 17/40 − ε/2] ∪ [23/40 + ε/2, 16/25 − ε/2]` (Maynard2019 line 1935).

## N01 — `Suggested.lean` imports another roadmap's module

Line 5 imports `TauCetiRoadmap.PrimeDetectingSieves.Suggested`, but the project's files import only Mathlib and individual Tau Ceti modules. The statements that use it are `digitFamily` with its four theorems, which rely on `ComparisonFamily`, and the integrals of §6.2, which rely on `buchstab`. Under that rule they would either be named in the module docstring as not statable at the pins, or have their carriers defined in this file under this roadmap's namespace.

## N02 — Two backticked theorem names of this roadmap are declared nowhere

`sum_abs_card_dvd_sub_le` (line 319) and `siftedSum_digitFamily_ge` (line 941) are not in `Suggested.lean`. R03 would declare the first. The second could be written as a proposed name in prose.

## N03 — Some formulas use TeX subscript syntax outside code spans

`(II_{α₁,α₂})` appears outside code spans at lines 29, 72, 887, 899 and 1221. Put it in a code span or write it in Unicode.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 counts, `𝒩(X)` | b=10, D=∁{1}, k=2; a₀=0, X=100; X=1 | `#𝒩(100)=1+9+81=91=(9³−1)/8`; X=1: 1 ≥ 1/9 | holds | none |
| 0.1 `card_missingDigit_bounds` | `b^k ≤ X < b^{k+1}`, a₀=0 and a₀≠0 | lower `(b−1)^k ≥ X^σ/(b−1)`; upper `Σ_{j≤k+1}(b−1)^j ≤ ((b−1)²/(b−2))X^σ` | holds | none |
| 0.2 product formula, Parseval | D full; D={0,3,6,9}, θ=1/3 | `S_k(a/b^k)=0` for 0<a; `b^{2k}=b^k·b^k`; `φ_D(1/3)=4`, `F_k(1/3)=1` | holds | none |
| 1.1 `normFourier_le_exp` | b=10, q=2; D={0,3,6,9}, q=3 | `F_k(1/2)=1/9` for all k; `F_k(1/3)=1`; both excluded by hypotheses | holds | none |
| 1.2 L(D) | b=2 D={0,1}; b=10, a₀=0,4, full D (my grid search) | L=2√2, α=1/2; L/9=2.2098, 2.8115 (α 0.4489); full α=0.3854 | matches README | none |
| 1.3 certificate theorem | b=2, D={0,1}, J=1, v=1 | G=1,√2/2,√2/2,1; value 1.7071 > √2 | holds | none |
| 2.1 | b=10, every a₀ | coprime count 4·9^{k−1} (a₀∈{0,2,4,5,6,8}), 3·9^{k−1} otherwise | holds | none |
| 2.2 Type I | trial statement | elaborates against `restrictedDigits`, `HasL1Bound`; README level `X^{1−α}(log X)^{−2A−2}` ≤ route's `X^{1−α}(log X)^{−A−2}` | statable, absent | R03 |
| 2.3 `gelfond_digitSum` | b=10,m=3; b=2,m=2; λ(10,2), λ(2,3) | count 0 vs N/9 (excluded); 2^{r−1}; 0.977421, 0.974992; Gelfond p.263 exponent identical | README true; Lean weaker | R02 |
| 2.3 route, one-step bound | y=1/(2bm) | `1/sin(π/(2bm))` > `sin(π/(2m))/sin(π/(2bm))`; with [0,1/(2b)]: 0.71b < 0.9b | gap in wording only | C01 |
| 3.1 (Maynard 2022, L. 4.2) | Dirichlet step, β≠0 | `q ∈ [1/(2d|β|), 2/(d|β|)]`, `d|β|/(2q) ≤ q^{−2}`; source bound identical | holds | none |
| 3.2 (L. 6.1) | both η ranges | `(ΔB)^{−(1/5−α)}+X^αΔ₀^{−1/2}`; `Δ^{−(1/5−α)}+Δ₀^{1/2+2α}X^{−1/2}` = source | matches | none |
| 3.3 κ_D | D=∁{a₀}, D full | b/(b−1); b(φ(b)−1)/((b−1)φ(b)); 1 | matches Thm 1.1 | none |
| 3.4 `sum_vonMangoldt_*` | b=2000001; b=10; a₀=0; D⊆3ℤ | 0.197309<1/5; 0.770245; factor (b−1)/(b−2); b=10 example α_D≥0.398 | holds; Check example inert | C02, C03 |
| 4.1 eigenvalues, a₀=4 | one-/two-sided, t=1 and 235/154 | 2.2418940430 / 2.2420822066 (>2.2420709); 1.3685394740 / 1.3686546880 (>1.3685437) | matches README enclosures | R04 (text only) |
| 4.1 a₀=0, eigenvector | t=1, 235/154 | 2.0412439212 ≤ 2.04124396; 1.3328628108 ≤ 1.33286283; max v/min v 1.4235 (a₀=4) < 1.43 | matches | none |
| 4.1 rational Checks | exact arithmetic | `(224207/10⁵)^77<10^27<(224208/10⁵)^77`; same for 1368543/10⁶, 433, 59: true; λ₂ limit 1.3686187 | holds | none |
| 4.2 | 27/77 vs 9/25 | 50/77 − 16/25 = 18/1925 = 9/25 − 27/77 | holds | none |
| 4.3 (L. 10.7) | exponents | 10^20 < 9^21; 191/231 < 5/6; 31/21 < 3/2; statement = source (ΔE ≤ Y special case of DE ≪ Y) | holds | none |
| 4.4 (Prop. 7.1) | κ both cases | (2/5)(10/9)=4/9, (2/5)(5/6)=1/3 = φ(10)/9, (φ(10)−1)/9 | matches | none |
| 5.1 (Prop. 9.1) | κ_𝒜 | (10/4)(4/9)=10/9, (10/4)(3/9)=5/6 | holds | none |
| 5.2 (L. 12.1, 12.2, Prop. 9.2) | margins, exact | 23/40 − (23/80)(235/154) − 59/433 = 127/5334560; (23/80)(73/308) − 59/866 = 127/10669120 > 10^{−5} | holds | none |
| 5.3 (Prop. 13.3, L. 14.1–14.4) | margins | 31/660, 3/160, 1/80; 17/40 = 1 − 46/80 | holds | C05 |
| 5.4 (Prop. 13.4, L. 15.1–15.2) | margins; worst B = X^{23/80} | 127/2667280; 1/800, 57/400, 1/1600; term ratios (X^{17/40}/NK)^{1,2} ≤ 1 | holds | none |
| 5.5 Lemma 13.2 route | constants | covolume N/δ; |v₁||v₂||v₃| ∈ [N/(πδ), 9N/(πδ)]; π(36/π+3)³ = 9496.8 < 9500 | holds | C04, C07 |
| 5.6 digit family | (S) a₀=0; Y=10^j; (I_γ) main term | 0 for Y ≤ X/10; ≤ 9^j; ρφ(10)X/(10q) = κ#𝒜/q | holds | R01 |
| 6.1 decomposition | θ₁ ∈ (9/25, 2/5) | 3θ₁/2 < 1−θ₁ ⟺ θ₁ < 2/5; 5θ₁/2 ≤ 1; 2θ₂ ≤ 0.85 < 1.08 ≤ 3θ₁ | holds | none |
| 6.2 regions and integrals | (9/25,17/40); ε = 10^{−3} | regions = Maynard (6.7)–(6.16); my Ī₁,Ī₂,Ī₇,Ī₈ = 0.02894233, 0.35717088, 0.21878129, 0.20338830 ≤ certified; at ε: 0.03117, 0.36464, 0.22383, 0.22100 | matches | R04, R05 |
| 6.3 `maynard_missingDigit` | a₀=2, X=3, 4; a₀=1, X=100 | count 0 at X=3; ≥1 at X=4; 25 − 8 = 17 | holds | none |
| `infinite_primes_missingDigit` | d ≥ 10 | closes from Euclid in one line; d < 10 needs 6.3 | not padding | none |
| `digitFamily` fields | three_le_X, tendsto_X, ρ_pos | each closed in ≤ 2 lines in a trial copy | true | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conv. 10 | PrimeDetectingSieves §§0.1, 3.1 | yes (this PR) | yes | sifted sums, families, (S), (I_γ), (II) |
| Layer 3, 3.1 | CircleMethodThreePrimes §2.1 | yes (main) | yes | `primeExpSum`, `norm_primeExpSum_le` with \|α−a/q\| ≤ q⁻² |
| 3.3, 5.1, 5.6 deps | AnalyticNumberTheoryPartI §0.32 | yes (main) | yes | q ≤ (log x)^B; short intervals by differencing |
| 4.1, 6.2 | IntervalArithmeticAndVerifiedEnclosures §§2.2, 4.2 | yes (main) | yes | inclusion theorem; rounded evaluation |
| 4.2 Check | PrimeDetectingSieves §3.4 | yes | yes | γ > 1 − θ₁ |
| 4.4 Check | PrimeDetectingSieves §3.1 | yes | yes | main term ρφ(P)X/(Pq) |
| 5 intro, 5.1, 5.2, 5.5 | PrimeDetectingSieves §3.1 | yes | yes | Λ_ℛ normalised by log X; boxes ℛ_X(t) |
| 5.5 | SuccessiveMinima §2.1 | yes (main) | yes | `minkowski_second_lower`; also in Tau Ceti (C04) |
| 5.6 | PrimeDetectingSieves §3.1 | yes | yes | `ComparisonFamily`, `Sparse`, `TypeI`, `TypeII` |
| 6.1 | PrimeDetectingSieves §§0.2, 3.1, 3.2, 3.4, 3.5 | yes | yes | Buchstab; τ=(log X)^{−1/2}; fundamental lemma; strict-inequality remark; discarded terms |
| 6.2 | PrimeDetectingSieves §1.1, §1.3 Checks | yes | yes | `buchstab`, `buchstab_le_of_three_le`, integral equation; ∫₁²ω = log 2 |
| Scope | FractalGeometry §5.3 | yes (main) | yes | digit sets of reals, deferred |

- Downstream use: `maynard_missingDigit`, 7 clauses: a₀ < 10 → hypothesis; real X ≥ 4 → Mathlib ℝ; primes below X → `Finset.range ⌈X⌉₊`, `Nat.Prime`; no digit a₀ → Mathlib `Nat.digits`; `X^{log 9/log 10}/log X` → `Real.rpow`, `Real.log`; lower bound → §6.3 ← §6.1 (PrimeDetectingSieves §§0.2, 3.2, 3.4, 3.5; §5.6) and §6.2; upper bound → PrimeDetectingSieves §3.5 `sum_primes_le`.
- Downstream use: `sum_vonMangoldt_missingDigit`, 6 clauses: b > 2·10⁶, a₀ < b → hypotheses; `𝒜_k` → `restrictedDigits` (§0.1); Λ → Mathlib `ArithmeticFunction.vonMangoldt`; κ_D → `kappa` (§3.3); α_D < 1/5 → `digitL1_le` (§1.2); asymptotic → §3.4 ← §3.2 (§1.4, §3.1 ← CircleMethodThreePrimes §2.1), §3.3 (§1.1, §2.1, AnalyticNumberTheoryPartI §0.32).
- Downstream use: Gelfond's theorem, 5 clauses: b ≥ 2, m ≥ 2, gcd(m, b−1) = 1 → hypotheses; s_b → `digitSum` (§0.3); the two congruences → Mathlib `Int.ModEq`, `Finset.filter`; error `C N^λ` uniform in k → §2.3; exponent λ(b, m) → `Real.log`, `Real.sin`, which the Lean statement replaces by `∃ lam < 1` (R02).
- Source locators checked against the text: 31 (Maynard 2019: Thm 1.1, Prop. 6.1–6.2, §6 integrals (6.7)–(6.16) and p. 17 values, Prop. 7.1, 9.1–9.3, L. 10.1–10.7, 12.1–12.2, 13.1–13.2, Prop. 13.3–13.4, L. 14.1–14.4, 15.1–15.2; Maynard 2022: Thm 1.1, 1.3, L. 4.2, 5.1, 5.3, 5.4, 6.1, 7.1, 7.2, §§8–9; Gelfond 1968: Lemme I p. 261, Théorème I p. 263).
- Library declarations opened at the pins: Tau Ceti `expTwoPiI`, `expTwoPiI_add`, `integral_expTwoPiI_intCast`, `norm_expTwoPiI`, `expTwoPiI_natCast_mul`, `norm_expTwoPiI_sub_one`, `distInt` (`NumberTheory/CircleMethod/AdditiveCharacter.lean`); `ZLattice.successiveMin`, `ZLattice.exists_basis_mem_smul_successiveMin` (`Algebra/Module/ZLattice/SuccessiveMinima.lean`); `ZLattice.prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume` and the lower-bound counterpart (`NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`); `exists_pos_card_divisors_le_rpow`; truncated Perron (`NumberTheory/ArithmeticDirichletSeries/Perron`); Mathlib `Nat.modEq_digits_sum`, `Nat.digits_lt_base`, `Nat.ofDigits_digits`, `Nat.digits_ofDigits`, `Real.cos_bound`, `Real.sin_bound`, `MeasureTheory.tendsto_integral_of_dominated_convergence`.
- Cross-roadmap citations resolved: 12 rows above. `IntervalExpr.definedAt_and_eval_mem_enclosure`, absent from the pinned libraries, is declared in IntervalArithmeticAndVerifiedEnclosures' `Suggested.lean` on main.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with only `sorry` warnings (one of them on the definition `digitFamily`, R01). `#check @` of all 51 declarations in one trial file elaborates with no errors; there is no `variable` block, so no binder is lost; each type agrees with its README statement except `gelfond_digitSum` (R02). One-tactic probes: `card_restrictedDigits` and `restrictedFourier_eq_prod` do not close by `simp`; the numerical conjunct of `exists_windowCertificate_one` closes by `norm_num` (it is part of a non-trivial statement).
- Independent computations: Perron eigenvalues of the 10⁴-state window matrices (a₀ = 4 and 0, one- and two-sided, t = 1 and 235/154); L(D) for every a₀; Ī₁, Ī₂, Ī₇, Ī₈ by exact inner integration; all exact rational margins of Layers 4–6.
- Overlap check: read CircleMethodThreePrimes (main), SieveMethodsAndPrimePatterns (main), DimensionOfMeasuresAndDigitSets (open); `primeExpSum` and Vinogradov's bound are owned by CircleMethodThreePrimes and cited; DimensionOfMeasuresAndDigitSets concerns digit expansions of reals and shares nothing; SieveMethodsAndPrimePatterns' Maynard theorem is on prime clusters and shares nothing; FractalGeometry §5.3 owns dimension of digit sets of reals, which this roadmap defers to. Ownership was also searched in the 45 open roadmap checkouts and the board's packages: no other owner of restricted-digit sets, the digit Fourier transform or Gelfond's theorem.

Source independence: 9 passages compared with 3 sources (Lemma 13.2 statement and proof, Lemma 10.1 proof, §6 decomposition steps, Lemma 10.7, Proposition 7.1, Theorem 1.1 and Lemma 6.1 of Maynard 2022, Gelfond's Lemme I and Théorème I), none shared beyond forced formulas; largest share Maynard2019, 25 of 36 author–year citations; contents compared with Maynard2019 (Sections 1–17): independent (Layers 4–6 take §10, §§9 and 11–15, and §6 in the reverse order that the *Needs:* lines force: the sieve uses Types I and II, which use the Fourier bounds; Layers 0–3 rest on Maynard 2022 and Gelfond 1968). Reuse: the §6.2 table row of Maynard's values (R05).

Research link: Layer 6 is Maynard's theorem on primes with a missing decimal digit (Maynard 2019, Invent. Math., Theorem 1.1), Layer 3 his large-base asymptotic (Maynard 2022, IMRN, Theorem 1.1), and Layer 2 Gelfond's 1968 theorem on digit sums in progressions, the starting point of the Mauduit–Rivat line; README and the three sources read.

Scope: mainstream mathematics — headline targets are Maynard, Invent. Math. 217(1) (2019) 127–218 (Crossref record), Maynard, Int. Math. Res. Not. 2022 no. 14, 10626–10648 (publisher page), Gelfond, Acta Arith. 13 (1968) 259–265 (journal scan); analytic number theory; no cited author is the pull request's author.

## Not verifiable

- The certified bounds for Ī₃, Ī₄, Ī₅, Ī₆, Ī₉ (three- and four-dimensional integrals) and the eigenvalue table entries for a₀ ∉ {0, 4}: not recomputed; the recomputed entries all agree.
- Maynard 2022 published numbering (IMRN): behind the publisher's paywall; checked against arXiv v1, the version the README names.

Automatic checks set aside as false positives: the TeX-syntax hit on line 1123 of the README is inside a fenced code block.

## Source issues

- **Error** in Maynard2019 at Lemma 10.2 (p. 34) with (10.5) of Lemma 10.3 (p. 37) and Lemma 10.4 (p. 38): the source says G is a supremum over the two-sided range |γ| ≤ 10^{−J−1}; with that G, for a₀ = 4, λ_{1,4} ≈ 2.2420822 and λ_{235/154,4} ≈ 1.3686547, above 2.24190 and 1.36854; it should be the one-sided range γ ∈ [0, 10^{−J−1}], which the proof uses and which gives 2.2418940 and 1.3685395; affects a stated result.
- **Misprint** in Maynard2019 at Section 6, definition of R5 (p. 16): the source says the set of pair sums is "∉ [θ1, θ2]"; it should be that the set is disjoint from [θ1, θ2], as written for R3; affects nothing.
- **Misprint** in Maynard2022 (arXiv v1) at Theorem 1.3 (p. 3): the source says the main-term constant has (q − 1)φ(q) in its denominator; it should be (q − s)φ(q), as Section 9's replacement of q − 1 by q − s gives; affects a stated result.
- **Misprint** in Maynard2022 (arXiv v1) at Theorem 1.1 (p. 2): the source says A is the set of numbers with no base-q digit a₀; for a₀ = 0 the main term (q − 1)^k counts k-digit strings with no zero, as the proof's product formula does, while all n < q^k without a zero give (q − 1)/(q − 2) times more; affects a stated result.

## For the human reviewers

- none
