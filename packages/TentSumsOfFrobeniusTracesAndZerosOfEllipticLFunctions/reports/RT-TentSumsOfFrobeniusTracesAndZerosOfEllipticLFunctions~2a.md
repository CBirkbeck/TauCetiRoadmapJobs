<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40489#issuecomment-7894180048 -->
Red team round 2 pass a (claude) of f3c99f6

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: analytic number theory. The published-mathematics test fails for the tent criterion (3.4, 4.2), the equivalence (5.5) and the symmetric-power statement (6.3): their only source is OAI26RHE, an unrefereed preprint in openai/math; the one Lean file of that collection read here defines completions and the hypothesis but no tent sum, so decision 1 is not shown to cover them. Layer 5 rests on Mestre, Compositio Math. 58 (1986), verified on the Numdam scan; Bober (ANTS X, 2013) and Suzuki (Int. J. Number Theory 21, 2025) as the manifest gives them.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 16 passages compared with 5 sources, none shared beyond formulas and standard names (longest common run four words, in the locator note of 2.3); largest share OAI26RHE, 23 of 34 citations; contents compared with OAI26RHE: independent (the roadmap draws on its Sections 1.1–1.2 and 11.3–11.5 only; Layers 2, 3 and 5 have no counterpart section, and the explicit formula comes after the criterion here, before it there).

**Research link:** Layer 5 is Weil's explicit formula in Mestre's form (Mestre 1986) and Suzuki's second-primitive formula (Suzuki 2022, published 2025) for a triangular test function, which Bober (2013) uses to bound analytic ranks; Layers 3, 4 and 6 are the deduction of Theorems 1.1 and 1.3 of OpenAI (2026) from its bound (1.2). Rests on the README and the texts read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the tent criterion, the equivalence and the symmetric-power statement are carried only by an unrefereed preprint; its Lean file read here holds no tent sum. Round 2. The one finding of round 1 (the bound on the local roots of `Sym^m E` at additive primes, 6.1) is repaired, and the repair is correct: I recomputed each case of the new route and opened each of the seven supplier sections it cites. The eight applied small corrections and format notes are in the text. The two small corrections left open in round 1 are still open, and the reason given for leaving them holds (shown below). The full pass was run again: every line of `README.md` and `Suggested.lean` read, every Check recomputed, every supplier section on a `*Needs:*` line opened on main, every library name looked up at the pins, the definitions the routes rest on read at the pins. No new finding. One small correction and two format notes, none blocking.

## Round 1, finding by finding

**Pass b, F01 (P2), the bound `|b_m(p^j)| ≤ m + 1` at additive primes: repaired.** The first bullet of 6.1 now carries its route by reduction type ("If `E` has potentially good reduction, it has good reduction over a finite extension `L/ℚ_p` … so the monodromy is `0` … and `W_p` is the space of inertia invariants … Otherwise `j(E)` has negative valuation … `W_p` is that line, with root `η(Fr_p)^m p^(−m/2)`, when `η^m` is unramified, and `0` otherwise"), the second bullet gives the additive potentially multiplicative values, and a fourth Check records `y² = x³ − x` at `2` with `m = 4`. Recomputed:

- Potentially good: a Frobenius of `L` is `φ^f σ` with `σ` in inertia, so on `W_p` it equals `φ^f`; its eigenvalues on `Sym^m H¹` have absolute value `p^(fm/2)`, hence those of `φ` have `p^(m/2)`, and `1` after normalisation.
- Negative `v(j)`: `H¹` of the Tate curve has monodromy kernel the trivial line (geometric Frobenius `1`, as `P = 1 − X` at split reduction requires), so on `Sym^m` of the twist the kernel line carries `η^m` with Frobenius `η(Fr)^m`, normalised `η(Fr)^m p^(−m/2)`. At multiplicative reduction this is `(a_p/√p)^m`; at additive reduction `η` is ramified, `η^m` is trivial for even `m` (root `p^(−m/2)`) and ramified for odd `m` (`W_p = 0`). These are the values of the second bullet.
- The Check: for `y² = x³ − x` the Hecke character has order `4` on the local units at `1 + i` (conductor exponent `3`, unit group modulo it cyclic of order `4`), so in `Sym⁴` the summand induced from `ψ⁴` and the trivial middle summand are unramified at `2` and the summand induced from `ψ³ψ^c` is not; `dim W_2 = 2`, both roots of absolute value `1`. The README claims only `W_2 ≠ 0` with the root `1`, which holds.

The seven new supplier sections state what is used (table below). The repair introduced no error. The source's own paragraph (OAI26RHE p. 977, OAI26RHE line 49675) states the three cases in seven lines; the README's route is longer, cites suppliers the source does not, and shares no run of words with it.

**Pass a, C01 and pass b, C02 (the existence clause of 2.1 and the equivalence of 2.2 are also stated by RankAndOrderOfVanishingForRationalEllipticCurves §§2.2 and 5.2): not repaired; settled, and the reason holds.** That roadmap has a design on the board and no README; a `*Needs:*` citation of it does not resolve (`UNRESOLVED: … RankAndOrderOfVanishingForRationalEllipticCurves §5.2: no roadmap has that name`, obtained on a copy of the README with the citation added). The scope paragraph "Stated by RankAndOrderOfVanishingForRationalEllipticCurves, and not used above" records the overlap accurately. Not raised again.

**Pass a, C02 and pass b, C01 (2.3 belongs in ZerosOfLFunctions Layer 3): not repaired; settled, and the reason holds.** A citation `ZerosOfLFunctions §3.6` does not resolve against main (`UNRESOLVED: … ZerosOfLFunctions §3.6: not in the README`, same probe), and a planned supplier statement may be recorded as a section of this roadmap: `additions.json` holds exactly that record (id `2.3`, the title of the heading, this roadmap as supplier), and 2.3 carries the sentence naming ZerosOfLFunctions Layer 3. Layer 3 of ZerosOfLFunctions on main still ends with `### 3.5`, so §3.6 is free when the move is made. Not raised again.

**Pass a, C03: repaired.** "ZerosOfLFunctions, RiemannHypothesisStatementsAndConsequences and Tau Ceti the L-function records, their Riemann hypothesis, Hadamard factorization, Laplace transforms and the growth of strong functional-equation pairs" (summary, lines 39–41).

**Pass a, C04: repaired.** "`R(0) = 0` (3.1), and `B(0) = 0` termwise" (5.6, third Check).

**Pass a, N01 and pass b, N01: repaired.** No citation by "there" or by a bare section sign remains outside the `### From …` lists; the one bare `§2.4` (line 745) is the continuation of "ZerosOfLFunctions" on the line before.

**Pass a, N02 and pass b, N04: repaired.** "No other roadmap states these" (line 1028).

**Pass a, N03 and pass b, N03: repaired.** "and the first Check of 5.5 uses EllipticCurvePeriodsAndModularParametrizations §3.4" (Layer 5 Dependencies).

**Pass a, N04: repaired.** 2.3 cites "OAI26RHE, proof of Lemma 11.13, p. 973"; the passage is there (OAI26RHE line 49474), on the page whose running head prints 973.

**Pass b, N02: repaired.** "EllipticCurves Layer 3 and EllipticCurves §4.1" in 1.1, its Dependencies paragraph and the supplier list.

**Pass b, N05: repaired.** "`P_(m,p)(X) = TauCeti.symPowerEulerFactor m (e^(iθ_p)) (e^(−iθ_p)) X`"; the pinned definition is `∏ j ∈ range (n + 1), (1 - α ^ j * β ^ (n - j) * x)`.

## C01 — The scope paragraph calls the formula of 5.2 an instance of AnalyticNumberTheoryPartI §1.8 for every record with a functional equation; §1.8 asks for more than that

A reader comparing the two would take 5.2 to be covered by the earlier section whenever a functional equation is present. In `TauCetiRoadmap/AnalyticNumberTheoryPartI/README.md`, §1.8 assumes, besides the functional equation, an Euler product of fixed degree with `|α_i(p)| ≤ p^c`, gamma factors `Γ(a_i s + b_i)` with `Re b_i ≥ 0`, finitely many poles and boundedness in vertical strips; a record with an Euler sum, a gamma shift of real part in `[−1/2, 0)` and a functional equation is within 5.2 and outside §1.8. The same sentence then lists two of these as differences, so it does not mislead for long, and the shifted tent is indeed admissible in the sense of AnalyticNumberTheoryPartI §1.3 (real, compactly supported, continuous, with `(F(x) − F(0))/x` of bounded variation). In the sentence at lines 1036–1038, write "so for a record with a functional equation that also satisfies the hypotheses (ii)–(iv) of AnalyticNumberTheoryPartI §1.8, the formula of 5.2 is an instance of it".

## N01 — "its Lemma 3.20", "its Proposition 9.40" (lines 1092–1093) read as lemmas of the roadmaps named just before

The possessive follows "RiemannHypothesisStatementsAndConsequences §9.5" and "SatoTateGroups §§10.6–10.7" but means the manuscript. "Lemma 3.20 of OAI26RHE" would remove the doubt.

## N02 — Four `*Needs:*` lines reach a section they use only through another section

5.6 states a ramp sum (3.1) and its route opens with the bilateral transform of the ramp sum, the ramp analogue of 3.2, which 3.2 states for tents only (it holds by the same argument, since `Σ |a(n)| ∫ (x − log n)₊ e^(−σx) dx = σ^(−2) Σ |a(n)| n^(−σ)`); 5.7 uses 1.2 and 3.1; the record of 6.2 is stated with the Euler sums of 5.1; the definition in 6.3 names 4.1. Each is reachable through the sections listed, so no edge is missing from the order; listing them would let a reader see it. The ramp transform would sit naturally as one more sentence of 3.2.

## Declarations of `Suggested.lean`

I ran no Lean in this pass (it is read-only). Each declaration was read with its binders and set beside the elaborated type supplied with the review and beside its README statement; no declaration relies on a section `variable`, and nothing differs.

| declaration (README) | context | instances and values computed | result |
|---|---|---|---|
| `frobeniusPowerSum` (1.1) | DVR `R`, fraction field `F`, explicit binders | `−XP′/P = Σ_(j≥1)(α^j + β^j)X^j`, coefficient `0` at `j = 0`; 11a1 at `2`: `P = 1 + 2X + 2X²`, `(−2, 0, 4, −8)`; pinned `localPowerSeries = invOfUnit P 1` | matches |
| `ellipticVonMangoldt` (1.2) | number field `K` | for fixed `v` at most one `j`, finitely many `v`; `n = 0, 1`: empty; `ℚ(√17)`, `n = 2`: `2·(log 2)(−2) = −4 log 2`; `ℚ(√5)`, `n = 16`: `(log 4)(−8)`; same local data as the pinned `LFunction` | matches |
| `IsEllipticCompletion` (2.1) | `N : ℕ`, `w : ℂ` | `N = 0` gives the pair `(L, 0)` unless `level_pos`; relation on all of `ℂ` forces `Λ(0) = 0 ≠ wN(2π)^(−2)L(E, 2)` | both guards present |
| `EllipticRiemannHypothesis` (2.2) | — | read on `Λ`; on `L` it would fail at `0, −1, …` (simple zeros, `Λ(−n) = wΛ(2 + n) ≠ 0`) | matches |
| `tent`, `tentKernel`, `tentSum`, `rampSum` (3.1) | — | `∫τ_h e^(−zx) = (e^(hz) + e^(−hz) − 2)/z²`; `K_h(0) = h²`; `K_h(iu) = 2(1 − cos uh)/u²`; index `0` excluded; `R[a](0) = 0` for every `a` | match |
| `meromorphicOrderAt_eq_zero_of_integrableOn_tentSum` (3.4) | `0 ≤ σ₁ ≤ σa` | `a = ∓Λ(n)/√n`: `T ~ ∓K_h(1/2)e^(d/2)`, hypothesis fails below `1/2`, `ζ(z + 1/2)^(∓1)` has a zero or pole at `1/2`; `a = 0`: constant `F` | true as typed |
| `ellipticRiemannHypothesis_of_integrableOn_tentSum` (4.2) | `[E.IsElliptic]` | `|Λ_E(n)/n| ≤ 2Λ(n)/√n`, summable for `σ > 1/2`; `a(1) = 0`; true (vacuously) if no completion exists | follows from 3.4 per completion |
| `…_numberField` (4.3) | `[W.IsElliptic]` | `|Λ_W(n)/n| ≤ 2[K:ℚ]Λ(n)/√n`; `F = W.LSeries` on an open half-plane where it is analytic and nonzero | hypotheses of 3.4 met |
| `IsEulerSum` (5.1) | — | `ζ`: `c = Λ`, `Λ(1) = 0`; `ne_zero` forces summability of `d.coeff` (a non-summable `LSeries` is `0`) | not vacuous |
| `hasSum_tentSum_of_isEulerSum` (5.2) | `0 < h ≤ x` | `g_u(x) = K_h(u)e^(ux)` for `x ≥ h`; `|K_h(u)e^(ux)| ≤ 4/|u|²` for `Re u ≤ 0` (three exponentials of modulus `≤ 1`); `ζ`: pole gives `+K_h(1/2)e^(x/2)`; pinned `riemannZetaData.continuedL = riemannZeta` | sign and range right |
| `generalizedRiemannHypothesis_of_integrableOn_tentSum` (5.3) | shifts `≥ −1/2` | pinned `…_of_shifts` asks `hfe`, `Meromorphic d.completed`, `hR`, `hC`: all in the signature | covered |
| `tfae_generalizedRiemannHypothesis_tentSum` (5.3) | `polarOrder = 0`, `OrderLE … 1` | `ζ`: (i) is RH, (ii) fails (pole); under (i) every zero of `continuedL` has `Re ≤ 1/2`, bound `4Σ ord_w/|w − 1/2|²`; list order (i)–(v) | hypotheses needed and present |
| `tfae_ellipticRiemannHypothesis_tentSum` (5.5) | — | item order as in the README; the direction to boundedness needs a completion to exist (EllipticCurveModularity Layer R29.6, cited) | matches |
| `exists_norm_tentSum_add_le_of_ellipticRiemannHypothesis` (5.5) | `∃ C, ∀ h, ∀ x ≥ h` | pair `1 ± iu`: `(4/u²)(1 − cos uh)cos ux`, `≤ 8/u²`; trivial: `≤ e^(−n(x−h))/n²`; total `8Σm_u/u² + π²/6` | constant independent of `h` |
| `exists_norm_neg_rampSum_sub_le_of_ellipticRiemannHypothesis` (5.7) | `x ≥ 0` | `−κ = −½ log N + log 2π + γ`; 11a1: `1.837877 − 1.198948 + 0.577216 = 1.216145`; heuristic `Σ_(n ≤ e^t) Λ_E(n)/n ≈ −rt` gives `−R ≈ (r/2)x²` | matches |

Headline theorems of the README: the zero criterion (3.4), the elliptic Riemann hypothesis from tent sums (4.2) with its number-field form (4.3), the explicit formula (5.2), the equivalence for records (5.3), the elliptic equivalence with its centre term (5.5), the weighted count (5.7), the critical line for symmetric powers (6.3). All but 6.3 are stated; 6.3 is named in the module docstring with the missing carrier, and the pins have only `TauCeti.symPowerEulerFactor`. No declaration is padding: each definition is used by a stated theorem, and no theorem follows from the pins or from another by one lemma (the implication of 5.3 has strictly weaker hypotheses than the equivalence).

## The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 Newton, point counts | 11a1 at `2` | `c = (1, −2, 2, 0, −4)`: `4c₄ = 0 + 0 − 8 − 8`; counts `5, 5, 5, 25` | holds | none |
| 1.1 over `ℚ(√5)` | prime of norm `4` | `P = 1 + 4X²`, `a₂ = −8`, `b₂ = −2 = b₄` over `ℚ` | holds | none |
| 1.2 bound | `ℚ(√17)`, `n = 2` | `4 log 2 ≤ 4√2 log 2`; without the degree `2√2 log 2 < 4 log 2` | degree needed | none |
| 1.2 base change | `ℚ(√5)`, `n = 2, 16` | `0 = −2 log 2 + 2 log 2`; `−16 log 2 = −8 log 2 − 8 log 2` | holds | none |
| 1.3 | 11a1 at `2`; 37a1 at `37` | `θ = 3π/4`; root number `−1` at prime conductor forces nonsplit, `a₃₇ = −1` | holds | none |
| 2.1 uniqueness | `N′ = 44`, `N = 11` | `w′(N′/N)^(s/2) = w(N′/N)^(1−s/2)`; `4^(s−1)` is `1` at `1`, `4` at `2` | holds | none |
| 2.3 | `k ≤ 0`; 11a1 on the real axis | form `0`; `Λ(σ) ~ 11^(σ/2)(2π)^(−σ)Γ(σ)`, not `O(exp σ^A)` for `A < 1`; `|N^(s/2)| ≤ exp(½|s| log N)` fits the stated bound | holds | none |
| 3.1 | `x = 0`; `h = 1`, `a = 1_(n=2)` | `h − 0 + 0 = τ_h(0)`; `T(0) = 1 − log 2 > 0` | holds; `h ≤ log 2` needed | none |
| 3.2 | `a = 1_(n=1)`, `z = 0` | one-sided `h²/2`, bilateral `h² = K_h(0)` | `a(1) = 0` needed | none |
| 3.4 | `a = −Λ/√n`, `F = 1/ζ(z + ½)` | `T ≤ 0`, unbounded below; zero at `½` | two-sided bound needed | none |
| 4.1 squares | any `d ≥ 0` | `≤ 2h·θ(e^((d+h)/2))·e^(−(d−h)/2) ≤ 2h(log 4)e^h` | holds | none |
| 4.2 Check | `y² = x³ − x` | `#E(𝔽₅) = 8`, `a₅ = −2`, weight `−(2/5) log 5`; weights at `2, 3, 4` are `0` | holds | none |
| 5.2 sign | `ζ` | pole of order `−1` at `1`: `+K_h(½)e^(x/2)`; `K_(log 2)(½) = 16 sinh²(0.17329) = 0.4853` | holds | none |
| 5.3 centre | shift `−½` | order of `continuedL` at `½` is `r₀ + 1` | holds | none |
| 5.4 | 11a1 | `N^(s/2)Γ_ℂ(s+½)L(E, s+½) = 2N^(−1/4)Λ(s+½)`; root number `w` from the pinned functional equation `Λ(s) = ε conj Λ(1 − conj s)`; `11·4·5 = 220`, `11·3.5·4.5 = 173.25` | holds | none |
| 5.6 | one zero `u`; functional equation | `(1/(z−u) + 1/u)/z² = 1/(uz(z−u))`, transform of `(e^(ux) − 1)/u²`; `A₀ = −conj A₀` from the pinned dual | holds | none |
| 5.7 | `d_E` | `−κ = −½ log N − (−log 2π + ψ(1))`; rectangle form of OAI26RHE (11.9) gives `−T = rh² + O(1)` | holds | none |
| 6.1 | 11a1, `m = 2`, `p = 2`; `y² = x³ − x`, `m = 4`, `p = 3` | `1 + 2cos(3π/2) = 1 = a₂²/2 − 1`; `1 − 1 + 1 − 1 + 1 = 1 = e₄` | holds | none |
| 6.1 bad primes | the three cases above | roots `1` in absolute value; `η(Fr)^m p^(−m/2)`; `0` | holds | none |
| 6.2 | `m = 1`, 11a1; `m = 2, 4` gamma factors | `Q₁ = 11^(1/4)·(2·11^(−1/4)Λ)`, `11^(1/4) = 1.821`; `Γ_ℝ(u + 1) = Γ_ℝ(s)` at `m = 2`, `Γ_ℝ(u)` at `4 ∣ m` | holds | none |
| 6.3 poles | `e_m = 1` | `Q_m(0) = ε_m Q_m(1) ≠ 0`; poles of `Λ₀` at `0, 1` simple | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EllipticCurves Layer 3 | yes | yes | Hasse bound; zeta function with the counts over `𝔽_(qⁿ)` |
| 1.1 | EllipticCurves §4.1 | yes | yes | the reduction predicates |
| 1.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | Euler product and nonvanishing on `Re s > 3/2`, every number field |
| 1.2 | EllipticCurveModularity Layer R29.6 | yes | yes | coefficient summability; quadratic base change (Check) |
| 1.3 | EllipticCurveModularity Layer R29.4 | yes | yes | local polynomial over the completion equals the one over `ℤ_[ℓ]` |
| 2.1 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | nonvanishing |
| 2.1 | EllipticCurveModularity Layer R29.3 | yes | yes | the selected newform |
| 2.1 | EllipticCurveModularity Layer R29.4 | yes | yes | the level is the conductor |
| 2.1 | EllipticCurveModularity Layer R29.6 | yes | yes | entire `N_E^(s/2)(2π)^(−s)Γ(s)L(E, s)`, `Λ(E, s) = w_E Λ(E, 2 − s)`; 11a1 sign `+1` |
| 2.2 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | the predicate, conjugation and translation clauses |
| 4.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | |
| 4.2 | EllipticCurveModularity Layer R29.6 | yes | yes | |
| 4.3 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | |
| 4.3 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes | yes | `IsContinuation` on open convex domains |
| 5.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes | uncompleted form under shifts of real part `≥ −1/2` |
| 5.4 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | translation clause |
| 5.4 | LFunctions Layer 0 | yes | yes | analytic completed function `N^(−w/4)Λ(s + w/2)` |
| 5.4 (Check) | ZerosOfLFunctions §2.4 | yes | yes | `N(‖s + (k−1)/2‖ + 3)(‖s + (k+1)/2‖ + 3)` |
| 5.5 | EllipticCurveModularity Layer R29.6 | yes | yes | |
| 5.5 (Check) | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes | orders `0` and `1` for 11a1 and 37a1 |
| 6.1 | ModularityAndLanglandsExtensions §4.17 | yes | yes | Weil–Deligne factors at all primes (the bound is this roadmap's) |
| 6.1 | EllipticCurves §1.12 | yes | yes | every endomorphism is a root of `X² − tX + deg f` |
| 6.1 | EllipticCurves §4.1 | yes | yes | `HasPotentialGoodReduction`; the `j`-integrality theorem |
| 6.1 | EllipticCurves §4.3 | yes | yes | (ii): potential good reduction exactly when the inertia image is finite |
| 6.1 | EllipticCurves Layer 3 | yes | yes | Hasse bound |
| 6.1 | ArithmeticGaloisRepresentations §2.4 | yes | yes | unique `N`; finite inertia image exactly when `N = 0` |
| 6.1 | ArithmeticGaloisRepresentations §6.1 | yes | yes | arithmetic Frobenius is the `q`-power Frobenius of the reduction |
| 6.1 | ArithmeticGaloisRepresentations §6.3 | yes | yes | `WD(V_ℓ E_q) ≅ Sp(2)`, `(V_ℓ E_q)^I = ℚ_ℓ(1)` |
| 6.1 | PadicHodgeTheory §9.3 | yes | yes | `E = E_q ⊗ η` for `v(j) < 0`, any `p`; `η` ramified exactly at additive reduction |
| 6.2 | ModularityAndLanglandsExtensions §4.17 | yes | yes | the `n = 1` and `n = 2` Checks as quoted |
| 6.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes | |
| 6.3 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes | states `RiemannHypothesis` as a theorem (see the human reviewers) |

The sections named only in the scope paragraphs were opened too and exist with the subject described: ZerosOfLFunctions §§0.1, 3.1, 5.5, 8.4 and its Layer 0; AnalyticNumberTheoryPartI §1.8 (read, see C01); ArithmeticDirichletSeriesPartII §0.1; RiemannHypothesisStatementsAndConsequences §§8.4a and 9.5; PositivityOfDirichletSeriesWithKernels Layer 6; GeneralizedRiemannHypothesisFromWindowBounds Layers 1–3; ModularityAndLanglandsExtensions §4.13; ModularityAndLanglandsExtensionsPartII §§13.13 and 14.6 (read); SatoTateGroups §§10.6–10.7; EllipticCurves §7.2 (read: it names the isogeny invariance of the L-function).

## The mechanical checks

The dependency check printed `depcheck: 52 roadmaps, 181 edges, 0 problem(s)`: no UPWARD and no CYCLE line. The section check printed `sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Verified sound

- 18 declarations read, each against its elaborated type and its README statement; 9 theorems with `sorry`, 9 definitions with real bodies; no `set_option`, no `lemma`, one module docstring.
- 23 numbered sections read in full; 61 Check bullets evaluated, every numerical one recomputed; none false, none vacuous.
- 66 library names of the supplier lists found at the pins in the files given; the few not searched one by one are basic Mathlib notions (`MeromorphicOn`, `logDeriv`, `Polynomial.derivative`, `PowerSeries`, `intervalIntegral`). Read in full at the pins: `WeierstrassCurve.localPolynomial`, `localPowerSeries`, `LFunction`; `CuspForm.frickeCompletedL`, `frickeCompletedL_eq_cpow_mul_Λ`, `differentiable_frickeCompletedL`; Mathlib's `weakFEPair` and `CuspForm.isStrongFEPair`; `IsStrongFEPair.orderLE_Λ` (it asks stretched-exponential decay of both kernels, as the route of 2.3 supplies); `OrderLE`; `ZeroFreeRightOf`; `HasLaplace`; `AnalyticLFunctionData` with `HasDirichletAgreement`, `HasMeromorphicContinuation`, `HasFunctionalEquation`, `dual`; `continuedL`, `meromorphicOrderAt_continuedL`, `orderLE_poleClearedContinuedL`, `entireCompletion`, `GeneralizedRiemannHypothesis`, `…_iff_zeroFreeRightOf_continuedL_of_shifts`, `riemannZetaData`.
- No pinned declaration states a target of this roadmap: `TauCeti/NumberTheory/ModularForms/LFunction/Order.lean` is about vanishing orders, not growth; no file states the growth order of `frickeCompletedL`, a tent or ramp sum, an Euler sum of a record, or power sums of the local polynomial.
- 32 supplier citations on `*Needs:*` lines and in Checks opened on main (table above), 17 further ones in the scope paragraphs.
- 30 source locators opened: OAI26RHE 18 (pp. 1–4, 6, 7, 15, 121, 923, 970, 972–978, each page number read from the running head), OAI26lib 5 (the names of `Arithmetic.lean`), Mes86 2 (Section I.2 begins on printed p. 212, Section II on p. 215), Bob13 3, Suz22 2. The sign of the linear term of 5.7 agrees with Suz22 (4.2) at `Q = √N/(2π)`, `λ = 1`, `μ = 1/2`, and with the proof of Corollary 1.4 in OAI26RHE.
- Ownership by object: no roadmap on main, no open head searched and neither board package nearest in subject (SelbergClassZeros, read; RankAndOrderOfVanishingForRationalEllipticCurves, a design only) states tent sums, the zero criterion, Euler sums of records, or the elliptic logarithmic derivative. "Ramp sum" occurs in one roadmap on main with an unrelated meaning.
- `additions.json`: one record, this roadmap's own section 2.3, id and title as in the heading.

## Not verifiable

- OAI26lib `RankCircuits/Analytic/HW/Radial.lean` (`IsLFunction.unique`, `IsCompletion.zero_iff`), cited in 2.1 and 2.2: only `Arithmetic.lean` is among the texts held.
- The venues of Bob13 and Suz22: the arXiv texts carry no journal reference; OAI26RHE p. 3 cites Bober's published pages 138–139, consistent with the manifest. The numbering of the published Suz22 was not compared with arXiv v2, which is the version cited.
- That the file elaborates: no Lean was run in this pass.

## Source issues

- none

Source independence: 16 passages compared with 5 sources, none shared beyond formulas and standard names (longest common run four words, in the locator note of 2.3); largest share OAI26RHE, 23 of 34 citations; contents compared with OAI26RHE: independent (the roadmap draws on its Sections 1.1–1.2 and 11.3–11.5 only; Layers 2, 3 and 5 have no counterpart section, and the explicit formula comes after the criterion here, before it there).

Research link: Layer 5 is Weil's explicit formula in Mestre's form (Mestre 1986) and Suzuki's second-primitive formula (Suzuki 2022, published 2025) for a triangular test function, which Bober (2013) uses to bound analytic ranks; Layers 3, 4 and 6 are the deduction of Theorems 1.1 and 1.3 of OpenAI (2026) from its bound (1.2). Rests on the README and the texts read.

Scope: POSSIBLY OUT OF SCOPE — field: analytic number theory. The published-mathematics test fails for the tent criterion (3.4, 4.2), the equivalence (5.5) and the symmetric-power statement (6.3): their only source is OAI26RHE, an unrefereed preprint in openai/math; the one Lean file of that collection read here defines completions and the hypothesis but no tent sum, so decision 1 is not shown to cover them. Layer 5 rests on Mestre, Compositio Math. 58 (1986), verified on the Numdam scan; Bober (ANTS X, 2013) and Suzuki (Int. J. Number Theory 21, 2025) as the manifest gives them.

## For the human reviewers

- **Scope.** Headlines 3.4, 4.2, 5.5 and 6.3 have OAI26RHE (OpenAI, 2026, not refereed) as their only source; `RankCircuits/Arithmetic.lean` of openai/math defines `HW.IsCompletion` and `HW.EllipticRH` and no tent sum. Whether decision 1 covers them is yours.
- **Scope.** No author or repository owner of a cited source matches the pull request's author; the equivalence of 5.5 is the roadmap's own derivation from Mes86, Suz22 and OAI26RHE Lemma 11.13.
- **Scope.** The second bullet of 6.3 uses `RiemannHypothesis` as a theorem of GeneralizedRiemannHypothesisFromWindowBounds §5.2, a roadmap on main whose source is a formal proof; the first bullet does not use it.
- **Licence.** The fields `completed_eq`, `sign` and `functional_equation` of `IsEllipticCompletion` in `Suggested.lean` agree in expression and binder names with `HW.IsCompletion` of openai/math, `lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean`; the manifest records Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f3c99f68c859d6d606de743d63fdef93322eea07", "job": "RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
