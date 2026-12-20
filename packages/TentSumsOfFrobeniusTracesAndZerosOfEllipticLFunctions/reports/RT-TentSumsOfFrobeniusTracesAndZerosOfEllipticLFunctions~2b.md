<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40489#issuecomment-7894379351 -->
Red team round 2 pass b (claude) of f3c99f6

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: analytic number theory. Published-mathematics test fails for the tent-sum notion and headlines 3.4, 4.2, 6.3: only source OAI26RHE, an unrefereed preprint. Decision 1 is not shown to cover them: the guide `lean/docs/386.md` of openai/math says symmetric powers are not formalised, and the Lean files read define completions and the elliptic hypothesis, no tent sum. Layer 5 rests on Mestre, Compositio Math. 58 (1986), read on Numdam; Bober and Suzuki venues from the manifest. No source author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 4 sources (OAI26RHE pp. 1–3, 6–7, 973, 977–978; OAI26lib `Arithmetic.lean`; Mes86 I.2; Suz22 §2.1), none shared beyond formulas and statements of a dozen words; largest share OAI26RHE, 22 of 33 citations; contents compared with OAI26RHE (Sections 1.1–1.4, 11.1–11.5, 12.1–12.3): independent, Layers 2 and 3 have no counterpart section and the source proves its explicit formula (11.3) before the deduction (11.5).

**Research link:** Layer 5 is Weil's explicit formula in Mestre's form (Mestre 1986) and Suzuki's second-primitive formula (Suzuki 2022) for a triangular test function, which Bober (2013) uses to bound analytic ranks under the Riemann hypothesis for `L(E, s)`; Layers 3, 4 and 6 are the deduction in OpenAI (2026). Rests on the README and the texts read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second bullet of 5.1 claims `d.continuedL = LSeries d.coeff` on `Re s > 1` under `HasDirichletAgreement` alone, and this is false when the completed function is not meromorphic

   An implementer of 5.1 is asked to prove, for every record with `HasDirichletAgreement` and an Euler sum `c`, that `−logDeriv d.continuedL (1/2 + z) = LSeries (n ↦ c(n)/√n) z` for `Re z > 1/2` (second bullet of the "Prove" list of 5.1, line 591). The section's standing hypothesis (line 584) is `HasDirichletAgreement` only, and that predicate constrains `d.completed` only on `Re s > 1`.

   How I know. In the pinned Tau Ceti, `AnalyticLFunctionData.HasDirichletAgreement.continuedL_eq_LSeries` (`TauCeti/NumberTheory/LFunctions/Continued/Basic.lean`) takes the extra hypothesis `hm : Meromorphic d.completed`, and `AnalyticLFunctionData.continuedL_of_not_meromorphic` in the same file proves `d.continuedL = 0` without it. Instance: coefficients `1` at every `n ≥ 1`, conductor `1`, `gammaR = {0}`, `gammaC = ∅`, polar divisor `0`, and `completed s = Γ_ℝ(s) ζ(s)` for `Re s > 1`, `completed s = exp(conj s)` for `Re s ≤ 1`. Then `coeff 1 = 1`, the degree is `1`, and `completed = 1^(s/2) Γ_ℝ(s) LSeries coeff` on `Re s > 1`, so `HasDirichletAgreement` holds; `c = Λ` (von Mangoldt) is an Euler sum, because `IsEulerSum` reads only `d.coeff`. The completed function is meromorphic at no point with `Re s < 1`, so `d.continuedL = 0`. The bullet's left side is `−logDeriv 0 = 0`; its right side at `z = 2` is `−ζ′/ζ(5/2) > 0`. The first clause fails as well: `d.continuedL 2 = 0 ≠ ζ(2)`.

   Smallest repair: in that bullet, add the hypothesis that `d.completed` is meromorphic ("if moreover `d` satisfies `HasMeromorphicContinuation`, then on `Re s > 1` …"), and name `AnalyticLFunctionData.HasDirichletAgreement.continuedL_eq_LSeries` in the needs line of 5.1. Tested on the instance: it has no meromorphic completed function, so the repaired bullet says nothing about it. No other statement changes: 5.2, 5.3 and 5.6 and the three Lean theorems on records already assume `HasMeromorphicContinuation`, and the other two bullets of 5.1 (uniqueness of an Euler sum, the Euler sum of `riemannZetaData`) do not read `continuedL` beyond the zeta record, which is meromorphic.

**Summary.** Possibly out of scope: the tent-sum notion and symmetric-power headline rest on an unrefereed preprint whose Lean guide says symmetric powers are not formalised. One finding (P2): the second bullet of 5.1 asserts an identity for `d.continuedL` under `HasDirichletAgreement` alone, and it fails for a record whose completed function is not meromorphic. One small correction and one format note, neither blocking. The round 1 finding is repaired and its repair introduces no error. Every other identity, Check and route of Layers 1 to 6 was recomputed and holds; every cited supplier section and library declaration exists and states what is used.

## C01 — The scope paragraph says that for a record with a functional equation the formula of 5.2 "is an instance of AnalyticNumberTheoryPartI §1.8"; §1.8 asks for more than a functional equation

A reader who takes the sentence at lines 1036–1038 literally would cite AnalyticNumberTheoryPartI §1.8 for records it does not cover. That section (in `TauCetiRoadmap/AnalyticNumberTheoryPartI/README.md`) assumes gamma parameters `b_i` with non-negative real part, an Euler product `Π_p Π_i (1 − α_i(p) p^(−s))^(−1)` of fixed degree with `|α_i(p)| ≤ p^c`, and boundedness in vertical strips; 5.2 allows any gamma shifts (5.3 allows real part `−1/2`) and only an Euler sum. The same sentence goes on to list these differences, so the content is there; the opening clause would read "for a record with a functional equation, an Euler product of fixed degree and gamma shifts of non-negative real part, the formula of 5.2 is an instance of …". The claim that a shifted tent is admissible there is correct (AnalyticNumberTheoryPartI §1.3: compact support, bounded variation, bounded-variation difference quotient).

## N01 — Five sections use, in their statement or a Check, a section their needs line does not list
5.6 and 5.7 are stated with the ramp sum of 3.1 (and the last Check of 5.6 cites 3.1); 6.3 defines its hypothesis with the tent sum of 3.1 and compares it with 4.1; the Checks of 4.2 cite 3.1 and 3.2, the first Check of 4.3 and the first Check of 6.3 cite 4.2, and the third Check of 3.2 cites 1.2. Each is reachable through a listed section or is a Check-only use; listing 3.1 for 5.6, 5.7 and 6.3, and marking the others as used by a Check only (as Layers 4 and 5 already do for three suppliers), would make the lines complete.

## Round 1 findings at this head

| round 1 remark | state | witness at f3c99f6 |
|---|---|---|
| pass b F01 (P2): the bound `abs(b_m(p^j)) ≤ m + 1` of 6.1 had no cited input at additive primes | repaired | 6.1, first bullet (lines 880–898): "If `E` has potentially good reduction, it has good reduction over a finite extension `L/ℚ_p` (EllipticCurves §4.1) and inertia acts on the Tate module through a finite quotient (EllipticCurves §4.3); so the monodromy is `0` (ArithmeticGaloisRepresentations §2.4) …"; needs line of 6.1 (lines 925–927) and the fourth Check (lines 917–923). All seven cited sections opened; each states its step (table below). Recomputed: potentially good, `φ_L = φ^f σ` with `σ` in inertia gives `abs(μ)^f = p^(fm/2)` on `W_p`, normalised modulus `1`; `v(j) < 0`, kernel line of `Sp(m+1)` with root `η(Fr)^m p^(−m/2)`, which is `(a_p/√p)^m` at multiplicative primes, `p^(−m/2)` for even `m` and absent for odd `m` at a ramified twist. No new error. |
| pass a C01, pass b C02: 2.1 and 2.2 prove again part of RankAndOrderOfVanishingForRationalEllipticCurves §§2.2, 5.2 | not changed; settled as not actionable | The stated reason holds: that roadmap is in the merge order but is neither under `TauCetiRoadmap/` on main nor in an open pull request, so a needs-line citation of it cannot resolve. The Scope paragraph (lines 1077–1087) records the overlap truthfully. Not re-raised. |
| pass a C02, pass b C01: 2.3 belongs in ZerosOfLFunctions Layer 3 | not changed; settled as not actionable | 2.3 keeps the sentence "This section belongs with ZerosOfLFunctions Layer 3, beside ZerosOfLFunctions §3.1" (line 328), and `additions.json` records it as a section of this roadmap. The reason given concerns the worker's checks and I have no evidence against it. Not re-raised. |
| pass a C03: summary misattributed two results | repaired | lines 39–41: "ZerosOfLFunctions, RiemannHypothesisStatementsAndConsequences and Tau Ceti the L-function records, their Riemann hypothesis, Hadamard factorization, Laplace transforms and the growth of strong functional-equation pairs" |
| pass a C04: wrong reason for `R(0) = 0` | repaired | 5.6, third Check (line 820): "`R(0) = 0` (3.1), and `B(0) = 0` termwise" |
| pass a N01, pass b N01: shorthand citations | repaired | lines 1044–1051 and 1069–1075 name the roadmap before every section; 6.2 writes ModularityAndLanglandsExtensions §4.17 each time |
| pass a N02, pass b N04: process wording | repaired | line 1028: "No other roadmap states these" |
| pass a N03, pass b N03: Check-only use of EllipticCurvePeriodsAndModularParametrizations §3.4 | repaired | Layer 5 Dependencies (lines 863–864): "the first Check of 5.5 uses EllipticCurvePeriodsAndModularParametrizations §3.4" |
| pass a N04: 2.3 had no locator | repaired | lines 325–326; verified at OAI26RHE p. 973, proof of Lemma 11.13 (OAI26RHE lines 49474–49478) |
| pass b N02: "EllipticCurves Layers 3 and 4" | repaired | needs line of 1.1 (line 136): "EllipticCurves Layer 3 and EllipticCurves §4.1" |
| pass b N05: `symPowerEulerFactor` without its variable | repaired | 6.1 (line 900); the pinned definition is `∏ j ∈ range (n + 1), (1 − α^j β^(n−j) x)`, roots `e^(i(2j−m)θ)` |

## Declarations of `Suggested.lean` and README targets

No `variable` or `include` is in force; every binder is in the declaration's own signature. I compared the elaborated type of each of the 18 declarations at this head with its README statement and found no lost binder and no change since round 1 (the file is unchanged). I ran no Lean.

| declaration | README | context | values computed | result |
|---|---|---|---|---|
| `frobeniusPowerSum` | 1.1 | DVR `R`, fraction field `F`, `W` over `F`, `j : ℕ`; real body | 11a1 at 2: `P = 1 + 2X + 2X²`; coefficients of `−XP′/P` for `j = 0..4`: `0, −2, 0, 4, −8` | agrees |
| `ellipticVonMangoldt` | 1.2 | number field `K`; nested finite sum over `(v, j)` with `0 < j`, `N(v)^j = n` | `n = 0, 1`: empty, `0`; 11a1/ℚ: `Λ(2) = −2 log 2`, `Λ(16) = −8 log 2`; ℚ(√5): `Λ(16) = (log 4)(−8)`; ℚ(√17): `Λ(2) = −4 log 2 ≤ 4√2 log 2` | agrees; support finite for every `n` |
| `IsEllipticCompletion` | 2.1 | `E` over ℚ, `N : ℕ` with `0 < N`, `w = ±1`, relation on `Re s > 0` | `N = 0`: excluded by `level_pos` (else `(L, 0)` qualifies); relation at `s = 0` not asked (`Γ(0) = 0` junk); `Λ(0) = wΛ(2) ≠ 0` | agrees |
| `EllipticRiemannHypothesis` | 2.2 | all completions, zeros as positive meromorphic order | `Λ = 0` excluded by `N > 0`; `L` has zeros at `0, −1, …` so the statement must read `Λ` | agrees |
| `tent`, `tentKernel` | 3.1 | real bodies | `K_h(0) = h² = ∫τ_h`; `K_h(it) = (2 sin(ht/2)/t)²`; zeros `2πik/h` | agrees |
| `tentSum`, `rampSum` | 3.1 | `∑'` over `n` with the `n = 0` term `0` | support `e^(x−h) < n < e^(x+h)` and `n ≤ e^x`, finite; `τ_h(x) = (x+h)₊ − 2x₊ + (x−h)₊` checked on the four ranges | agrees |
| `meromorphicOrderAt_eq_zero_of_integrableOn_tentSum` | 3.4 | `a 1 = 0`, `0 < h ≤ log 2`, `0 ≤ σ₁ ≤ σa`, `F` meromorphic on `Re z > σ₁` | `a = 0`: `F` locally constant, order `0`; `a = ±Λ(n)/√n`: hypothesis fails at `σ₁ < 1/2` (growth `K_h(1/2)e^(x/2)`), as the pole or zero at `1/2` requires; values of `F` at isolated points are not read | true as typed |
| `ellipticRiemannHypothesis_of_integrableOn_tentSum` | 4.2 | `E` elliptic over ℚ | `σa = 1/2` from `abs(Λ_E(n)/n) ≤ 2Λ(n)/√n`; `F(z) = L(1+z)` | agrees |
| `…_numberField` | 4.3 | `K` number field, `F` meromorphic on `Re s > 1`, equal to `W.LSeries` on `Re s > 3/2` | summability from the bound with `[K:ℚ]`; `K = ℚ` gives the zero-free half of 4.2 | agrees |
| `IsEulerSum` | 5.1 | structure on `d`, `c` | zeta record: `c = Λ`, `Λ(1) = 0` | agrees |
| `hasSum_tentSum_of_isEulerSum` | 5.2 | `hD`, `hM`, `hO`, `0 < h ≤ x` | zeta: pole `w = 1` gives `+K_h(1/2)e^(x/2)`, `K_{log 2}(1/2) = 16 sinh²(0.17329) = 0.4853`; trivial zeros `−2k`; bound `4/abs(u)²` for `Re u ≤ 0`, `x ≥ h` | agrees |
| `generalizedRiemannHypothesis_of_integrableOn_tentSum` | 5.3 (v)⇒(i) | `hD`, `hM`, `hF`, shifts `≥ −1/2` | gamma poles at `Re s = −Re μ − 2k ≤ 1/2`; pinned `…_iff_zeroFreeRightOf_continuedL_of_shifts` has exactly these hypotheses | agrees |
| `tfae_generalizedRiemannHypothesis_tentSum` | 5.3 | adds `polarOrder = 0`, `hO` | zeta record excluded by `polarOrder = 0` (its tent sums grow like `e^(x/2)`); under (i) every `ord_w ≥ 0`, `Re w ≤ 1/2` | agrees |
| `tfae_ellipticRiemannHypothesis_tentSum` | 5.5 | `E` elliptic over ℚ | follows from the record `d_E`: completed `2N^(−1/4)Λ(s+1/2) = N^(s/2)Γ_ℂ(s+1/2)L(E,s+1/2)` | agrees |
| `exists_norm_tentSum_add_le_…` | 5.5 | completion given, `r = analyticOrderNatAt L 1` | constant `8Σ m_u/u² + π²/6`, independent of `h`; `K_h(−n)e^(−nx) ≤ e^(−n(x−h))/n²` | agrees |
| `exists_norm_neg_rampSum_sub_le_…` | 5.7 | completion of level `N` | `−κ = log 2π − (1/2) log N + γ`; 11a1: `1.837877 − 1.198948 + 0.577216 = 1.216145` | agrees |

Headline theorems of the README: the zero criterion (3.4), the elliptic statement from tent sums over ℚ and over number fields (4.2, 4.3), the explicit formula and equivalence for records (5.2, 5.3), the elliptic equivalence with its centre term (5.5), the weighted count (5.7), and the symmetric-power statement (6.3). All but 6.3 are stated; the module docstring names 6.3 and the missing carrier. Nothing is padding: no declaration follows by one tactic or restates a definition.

## The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 power sums, recurrence, Newton | 11a1 at 2 (`a = −2`, `q = 2`) | `a_j = −2, 0, 4, −8`; `b_j = −√2, 0, √2, −2`; `c = 1, −2, 2, 0, −4`; point counts `5, 5, 5, 25` | holds | none |
| 1.1 over an inert prime | 11a1 over ℚ(√5) at 2 | `P = 1 + 4X²`, `a_2 = −8`, `b_2 = −2 = b_4` over ℚ | holds | none |
| 1.2 bound with `[K:ℚ]` | ℚ(√17), `n = 2` | `abs(Λ_W(2)) = 4 log 2`; bound `4√2 log 2`; without the degree `2√2 log 2 < 4 log 2` | holds, degree needed | none |
| 1.2 base-change Check | ℚ(√5), `n = 2, 16`; primes 5 (ramified) and 11 (split) | `0 = −2 log 2 + 2 log 2`; `−16 log 2 = −8 log 2 − 8 log 2`; at 5: `Λ_E + 0`; at 11: `2 log 11 = log 11 + log 11` | holds | none |
| 2.1 uniqueness | `N = 11`, `N′ = 44` | `(N′/N)^(s−1)`: `1` at `s = 1`, `4` at `s = 2` | holds | none |
| 2.1 trivial zeros | `s = −n` | `Λ(−n) = wΛ(2+n) ≠ 0`, `1/Γ` simple zero | holds | none |
| 2.3 growth | 11a1 on the real axis; weight `k ≤ 0` | `Λ(σ) ~ 11^(σ/2)(2π)^(−σ)Γ(σ)`, order exactly one; zero form | holds | none |
| 3.1 vanishing on `d ≤ 0` | `h = log 2`, `h = 1`, `a = δ_2` | `T(0) = 0`; `T(0) = 1 − log 2 > 0` | holds, `h ≤ log 2` needed | none |
| 3.2 one-sided transform | `a = δ_1`, `z = 0` | one-sided `h²/2`, bilateral `h² = K_h(0)` | holds, `a(1) = 0` needed | none |
| 3.4 two-sidedness | `a = ∓Λ(n)/√n` | `T ~ ∓K_h(1/2)e^(d/2)`; zero or pole of `F` at `1/2` | holds | none |
| 4.1 squares | `d ≥ 0` | `≤ 2h θ(e^((d+h)/2)) e^(−(d−h)/2) ≤ 2h (log 4) e^h` | holds | none |
| 4.2 Check on width | `y² = x³ − x` | `a_3 = 0`, `#E(𝔽_5) = 8`, `a_5 = −2`, first weight `−(2/5) log 5` at `n = 5` | holds | none |
| 5.1 second bullet | non-meromorphic completed function | `continuedL = 0` against `ζ`; `0` against `−ζ′/ζ(5/2)` | fails | S01 |
| 5.2 sign and terms | zeta record; pair `1/2 ± it`; centre | `+K_h(1/2)e^(x/2)`; `−2K_h(it) cos tx`; `−rh²` | holds | none |
| 5.3 centre order | real shift `−1/2` | `Γ_ℝ(s − 1/2)` pole at `1/2`, order of `continuedL` is `r₀ + 1` | holds | none |
| 5.4 record | 11a1 | root number `w` from `Λ(2−s) = wΛ(s)` and reality; conductor `11·4·5 = 220`, with shift `0` `11·3.5·4.5 = 173.25`; matches `NormalizationTranslation.completed_eq` (`N^(−w/4)` factor) at weight 1 | holds | none |
| 5.5 formula | pair `1 ± iu`; trivial zeros | `(4/u²)(1 − cos uh) cos ux`, modulus `≤ 8/u²`; `Σ 1/n² = π²/6` | holds | none |
| 5.6 identity and constants | pair `1/2 ± it`; trivial zero; `x = 0` | `2m(1 − cos tx)/t²`; `−(1 − e^(−nx))/n²`; both sides `0`; `(1/(z−u) + 1/u)/z² = 1/(uz(z−u))`; `A₀ = −conj A₀` | holds | none |
| 5.7 linear coefficient | `d_E` | `logDeriv Γ_ℂ(1) = −log 2π − γ`, so `−κ = log(2π/√N) + γ`; agrees with OAI26RHE (1.1) | holds | none |
| 6.1 bound | good (11a1, `m = 2`, `p = 2`), multiplicative, ramified twist, potentially good (`y² = x³ − x` at 2, `m = 4`) | `b_2(2) = 1`; `(a_p/√p)^(mj)`; `p^(−mj/2)` or `0`; root `1` on `W_2` | holds | none |
| 6.1 CM Check | `y² = x³ − x` at 3 | `#E(𝔽_3) = 4`, `a_3 = 0`, `b_4(3) = 1 = e_4` | holds | none |
| 6.2 normalisation | `m = 1`, 11a1 | `Q_1 = 2Λ(E, u + 1/2)`; `N^(−1/4)Q_1` is the completed function of `d_E`; `11^(1/4) = 1.821` | holds | none |
| 6.3 poles | `e_m = 1` | `Q_m(0) = ε_m Q_m(1) ≠ 0`, simple poles of `Λ_0` at `u = 0, 1`, i.e. `s = m/2, m/2 + 1` | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EllipticCurves Layer 3 | yes | yes | Hasse bound; zeta function of `E/𝔽_q` with counts over extensions |
| 1.1 | EllipticCurves §4.1 | yes | yes | reduction predicates |
| 1.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | Euler product and nonvanishing on `Re s > 3/2`, every number field |
| 1.2 | EllipticCurveModularity Layer R29.6 | yes | yes | coefficient summability; quadratic base change factorisation (Check) |
| 1.3 | EllipticCurveModularity Layer R29.4 | yes | yes | local polynomial over the completion at `v` equals that over `ℤ_[p]` |
| 2.1 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | nonvanishing of `E.LSeries` |
| 2.1 | EllipticCurveModularity Layers R29.3, R29.4, R29.6 | yes | yes | attached newform, exact level, entire completed function with functional equation |
| 2.2 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | `ZeroFreeRightOf`, value form at analytic points |
| 4.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | as 1.2 |
| 4.2 | EllipticCurveModularity Layer R29.6 | yes | yes | completed function |
| 4.3 | EllipticCurvePeriodsAndModularParametrizations §§3.2, 3.3 | yes | yes | `IsContinuation`; a continuation with `U ⊇ {Re s > 1}` is meromorphic there |
| 4.3 (Check) | EllipticCurveModularity Layer R29.6 | yes | yes | base change factorisation |
| 5.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes | uncompleted form under shifts `≥ −1/2` |
| 5.4 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | translation clause |
| 5.4 | LFunctions Layer 0 | yes | yes | normalisation translation |
| 5.4 (Check) | ZerosOfLFunctions §2.4 | yes | yes | `N(‖s + (k−1)/2‖ + 3)(‖s + (k+1)/2‖ + 3)` |
| 5.5 | EllipticCurveModularity Layer R29.6 | yes | yes | completed function |
| 5.5 (Check) | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes | ranks of 11a1 and 37a1 |
| 6.1 | ModularityAndLanglandsExtensions §4.17 | yes | yes | Weil–Deligne factors at all primes |
| 6.1 | EllipticCurves §§1.12, 4.1, 4.3 and Layer 3 | yes | yes | Frobenius quadratic; potential good reduction and `j`-integrality; Néron–Ogg–Shafarevich (ii); Hasse |
| 6.1 | ArithmeticGaloisRepresentations §§2.4, 6.1, 6.3 | yes | yes | unique monodromy; Frobenius on the Tate module at good reduction; `Sp(2)` for a Tate curve |
| 6.1 | PadicHodgeTheory §9.3 | yes | yes | `E = E_q ⊗ η`, `η` ramified exactly at additive reduction, every `p` |
| 6.2 | ModularityAndLanglandsExtensions §4.17 | yes | yes | completed function, conductor, gamma factor; `n = 1` and `n = 2` Checks |
| 6.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes | as 5.3 |
| 6.3 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes | states `RiemannHypothesis` as a theorem of its formal source |

The dependency check at this head:

```
depcheck: 53 roadmaps, 184 edges, 0 problem(s)
```

The check of the needs of the sections:

```
sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- 18 declarations read (9 definitions, 9 theorems) and compared with the README; no `sorry` in a definition, no `set_option`, no `lemma`, no process wording or machine path in either file.
- 23 numbered sections read in full; every Check recomputed (table above); none false, none vacuous.
- 69 library declarations named in the supplier contracts found at the pins in the files given (Mathlib and Tau Ceti); definitions read in full: `AnalyticLFunctionData` with its three predicates and `dual`, `continuedL`, `entireCompletion`, `GeneralizedRiemannHypothesis`, `ZeroFreeRightOf`, `NormalizationTranslation`, `HasLaplace`, `frickeCompletedL`, `WeierstrassCurve.localPolynomial`, `LFunction`, `symPowerEulerFactor`. No pinned declaration states the order of `frickeCompletedL` (the nearest, `CuspForm.analyticOrderAt_frickeCompletedL_eq_L`, concerns vanishing orders), so 2.3 duplicates nothing.
- 25 supplier citations in needs lines and Checks opened (table above); the sections named only in the Scope section resolve to headings of that number and subject.
- Source locators: OAI26RHE pp. 1–4, 6–7, 973, 976–978 read; the statement numbers of Lemma 3.20, Proposition 9.40, Lemma 11.11, Definition 11.12, Lemma 11.13, Lemma 11.15 and Definition 11.16 found on the printed pages the README gives; OAI26lib `RankCircuits/Arithmetic.lean` (`HW.localFactor`, `HW.IsLFunction`, `HW.IsCompletion`, `HW.EllipticRH`, `CompletionExistence`) and `RankCircuits/Analytic/HW/Radial.lean` (`IsLFunction.unique`, `IsCompletion.zero_iff`) read; Mes86 Section I.2 on printed p. 212 and Section II on p. 215; Bob13 Section 2.1, (1), Lemma 2.1, (2), (3); Suz22 (S5′), Theorem 4.1, (4.2)–(4.6).
- Ownership by object: no roadmap on main and no open pull request states tent sums, Euler sums of a record, the Frobenius power sums, the elliptic von Mangoldt coefficients, completions of `L(E, s)` as a predicate, or the order of the completed function of a cusp form. The nearest sections (PositivityOfDirichletSeriesWithKernels Layer 6, GeneralizedRiemannHypothesisFromWindowBounds Layers 1–3, AnalyticNumberTheoryPartI §1.8) are as the Scope section describes them, up to C01.
- The package changes only its own folder; `additions.json` holds one record, section 2.3 of this roadmap.

## Not verifiable

- The remaining files of the OAI26lib route (`RankCircuits/Window/…`, on which its `HW.Tests` rests) are not among the texts held, so whether that library formalises a tent sum under another name was not checked.
- The venues of Bob13 and Suz22: the arXiv texts carry no journal reference; the venues are as the manifest gives them.
- Whether the file elaborates: no Lean was run in this pass.

## Source issues

- none

Source independence: 14 passages compared with 4 sources (OAI26RHE pp. 1–3, 6–7, 973, 977–978; OAI26lib `Arithmetic.lean`; Mes86 I.2; Suz22 §2.1), none shared beyond formulas and statements of a dozen words; largest share OAI26RHE, 22 of 33 citations; contents compared with OAI26RHE (Sections 1.1–1.4, 11.1–11.5, 12.1–12.3): independent, Layers 2 and 3 have no counterpart section and the source proves its explicit formula (11.3) before the deduction (11.5).

Research link: Layer 5 is Weil's explicit formula in Mestre's form (Mestre 1986) and Suzuki's second-primitive formula (Suzuki 2022) for a triangular test function, which Bober (2013) uses to bound analytic ranks under the Riemann hypothesis for `L(E, s)`; Layers 3, 4 and 6 are the deduction in OpenAI (2026). Rests on the README and the texts read.

Scope: POSSIBLY OUT OF SCOPE — field: analytic number theory. Published-mathematics test fails for the tent-sum notion and headlines 3.4, 4.2, 6.3: only source OAI26RHE, an unrefereed preprint. Decision 1 is not shown to cover them: the guide `lean/docs/386.md` of openai/math says symmetric powers are not formalised, and the Lean files read define completions and the elliptic hypothesis, no tent sum. Layer 5 rests on Mestre, Compositio Math. 58 (1986), read on Numdam; Bober and Suzuki venues from the manifest. No source author matches the pull request's author.

## For the human reviewers

- Scope: headline 6.3 has OAI26RHE as its only source, and OAI26lib `lean/docs/386.md` (line 20 of its text) says the extension to symmetric powers is not part of the formalisation. Does decision 1 cover it?
- Scope: the Lean files of OAI26lib read (`Arithmetic.lean`, `Radial.lean`, `HW.lean`) define completions and `HW.EllipticRH` but no tent sum; the route there goes through window tests whose files were not read.
- Scope: the equivalence of 5.5 is this roadmap's own derivation from Mes86, Suz22 and OAI26RHE Lemma 11.13; no refereed source states it.
- Scope: the second bullet of 6.3 uses `RiemannHypothesis` as a theorem of GeneralizedRiemannHypothesisFromWindowBounds §5.2, a roadmap on main whose source is a formal proof.
- Licence: `IsEllipticCompletion.completed_eq` and `EllipticRiemannHypothesis` in `Suggested.lean` agree in expression and binder names with `HW.IsCompletion` and `HW.EllipticRH` of openai/math, `lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean`; the manifest records Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f3c99f68c859d6d606de743d63fdef93322eea07", "job": "RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
