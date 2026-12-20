<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40337#issuecomment-7890518673 -->
Review (claude) of 01b8947

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails for two headlines: the tent criterion and the symmetric-power statement are carried only by OAI26RHE, an unrefereed preprint; its Lean guide, read again, says the symmetric powers are not formalised, and the Lean file read holds no tent sum, so maintainers' decision 1 is not shown to cover them. Layer 5 rests on refereed work: Mestre, Compositio Math. 58 (1986), read on Numdam; Suzuki, Int. J. Number Theory 21 (2025), and Bober, ANTS X (2013), venues from the manifest.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 5 sources (OAI26RHE, OAI26lib, Mes86, Bob13, Suz22), none shared beyond formulas, standard names and runs of four words; largest share OAI26RHE, 20 of 31 locators; contents compared with OAI26RHE: independent (the roadmap uses its Sections 1.1–1.2 and 11.3–11.5; the source puts its explicit formula before the deduction, the roadmap after it, and Layers 2, 3 and 5 have no section of the source as counterpart).

**Research link:** Layers 4 and 6 are the deduction of Theorems 1.1 and 1.3 of OpenAI (2026) from its bound (1.2); Layer 5 is the explicit formula of Mestre (1986) and the second primitive of Suzuki (2022, published 2025), used by Bober (2013) to bound analytic ranks. Rests on the README and on the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) A test of the plan for 1.2 asserts `−4 log 2 > 2√2 log 2`, which is false

   The package stage turns the plan's tests into Checks, and this one would say that a negative number exceeds a positive one. In `design/plan.json`, target 1.2, the third test reads "Over `ℚ(√17)`: `Λ_W(2) = −4 log 2 > 2√2 log 2`, so the bound needs `[K:ℚ]`". Numerically `−4 log 2 ≈ −2.7726` and `2√2 log 2 ≈ 1.9605`. What is meant is the absolute value: `|Λ_W(2)| = 4 log 2 ≈ 2.7726 > 1.9605`, which is what the README's Check of 1.2 says correctly ("The bound without the factor `[K : ℚ]` would be `2√2 log 2 < 4 log 2`").

   The smallest change: "`|Λ_W(2)| = 4 log 2 > 2√2 log 2`". With it the test agrees with the bound of 1.2 at `[K : ℚ] = 2`: `4 log 2 ≤ 4√2 log 2 ≈ 3.9210`.

**Summary.** Possibly out of scope: the tent criterion and the symmetric-power statement rest on an unrefereed preprint; its Lean guide says the symmetric powers are not formalised. All eleven remarks of the first round are repaired, and the repaired passages, recomputed here, are correct. The design still needs one change: a test of `design/plan.json` for 1.2 asserts the false inequality `−4 log 2 > 2√2 log 2` (the absolute value was dropped; the README's Check of the same fact is right). Everything else I computed is sound: the sampled locators, the library names at the pins, the supplier citations and both mechanical checks. There are one small correction and three format notes, none blocking.

## Repairs of the first round

| remark | state | the repaired passage |
|---|---|---|
| F01 (weight of `Λ_W(n)/n`) | repaired | 1.2, third bullet: "each pair `(𝔭, j)` with `N𝔭^j = n` contributes `(log N𝔭) N𝔭^(−j/2) b(𝔭^j)` to the weight `Λ_W(n)/n`; over `ℚ` the norm `p^j` determines the pair", with the new Check over `ℚ(√17)` (two contributions `−log 2`, sum `−2 log 2`) |
| F02 (`Q_1`) | repaired | 6.2, second Check: "`Q_1(u) = Λ(Sym¹E, u + 1/2) = 2 Λ(E, u + 1/2)` … the completed function `N^(−1/4) Q_1` of `d_1` is `2 N^(−1/4) Λ(E, u + 1/2)`, that of `d_E`" |
| C01 (uniform error) | repaired | 5.3: "`\|T_h[d](x) + r h²\| ≤ 4 Σ_(w ≠ 1/2) ord_w/\|w − 1/2\|²` for every `h > 0` and every `x ≥ h`", `r` read on `d.continuedL`; 5.5: "`≤ 8 Σ_(u > 0) m_u/u² + π²/6`"; Summary: "uniformly in the width `h`" |
| C02 (bilateral transform) | repaired | 3.2: "The bilateral form needs neither `a(1) = 0` nor `h ≤ log 2` …"; route of 5.2: "the bilateral form of 3.2 for the left side, valid for every `h > 0`" |
| C03 (transport) | repaired | 1.3, first bullet: "by EllipticCurveModularity Layer R29.4 that polynomial equals the local polynomial over the completion at `v`, so `a_j` may be computed over `ℚ_p`" |
| C04 (nearest statements) | repaired | Scope: "… and AnalyticNumberTheoryPartI §1.8 (Weil's explicit formula in Mestre's formalism …). A shifted tent `y ↦ τ_h(x − y)` is admissible there … 5.2 differs in assuming no functional equation …" |
| C05 (two locator notes) | repaired | 5.3 locator: "which is `−T_(E,h)(x)` when `h ≤ log 2` (the source takes `2h < log 2` …); Suz22 Theorem 4.1, the formula for the second primitive … which holds with no hypothesis on the zeros" |
| C06 (identity in the Check of 4.3) | repaired | 4.3, second Check: "the identity `Λ_W = Λ_E + Λ_(E⊗χ)`, the logarithmic derivative of the quadratic base change factorisation … of EllipticCurveModularity Layer R29.6 (computed at `n = 2` and `16` in the Checks of 1.2)" |
| N01 (dated wording, action wording) | repaired | "An unrefereed manuscript (OpenAI, 2026)"; the finite-order unit is named by its title. It is not cited by an id because the unit does not exist yet; see "Verified sound" |
| N02 (locator of 6.2) | repaired | 6.2: "(OAI26RHE Definition 1.2 and the paragraph after Theorem 1.3, p. 2 …; Theorem 11.17 and the start of its proof, p. 976 …)" |
| N03 (remarks on `*Needs:*` lines) | repaired | the parentheses are gone from 1.1, 1.2, 1.3, 2.2, 4.1 and 6.3; 5.4 keeps the title that identifies the unit |

The repaired patterns were looked for in the rest of the design (a weight read as one term where several primes share a norm; a constant `N^(−1/4)` on the wrong function; an error term that hides a dependence on the width; a one-sided input used at every width): no further instance in the README. The plan mirrors each repair; its one defect is R01.

## C01 — The first Check of 4.2 says the one-sided Laplace identity fails for every width above `log 2`; it fails only when a prime power below `e^h` carries a nonzero weight

The Check stands under "Let `E` be an elliptic curve over `ℚ`", so a reader takes it for every `E`. For `y² = x³ − x` (additive reduction at `2`, the curve of the Checks of 6.1) every `Λ_E(2^j)` is `0`, the first nonzero weight can only sit at `n = 3`, and for `log 2 < h ≤ log 3` every tent that carries weight lies in `[0, ∞)`: the one-sided identity of 3.2 still holds. For 11a1 the weight at `2` is `−log 2 ≠ 0` and the identity does fail. Would the author write "can fail (it does for 11a1, whose weight at `2` is `−log 2`)", or refer the sentence to the general statement of 3.2?

## N01 — The Dependencies paragraph of Layer 5 lists less than the `*Needs:*` lines: 5.5 also needs 2.2 and EllipticCurveModularity Layer R29.6, and 5.7 also needs 2.2.

## N02 — The locator of 1.1 gives "Section 1.1, p. 3"; the inverse Euler factors and the power sums at bad primes are on p. 2 of that section, and only `b(p^j)` with `θ_p` is on p. 3. "Section 1.1, pp. 2–3" (as the References already have it) would cover both.

## N03 — In the Summary, "an entire completion of order at most one" is meant as "the completed function has no pole"; since the library's entire completion also exists for `ζ`, where the equivalence fails (Check of 5.3), "a completed function with no pole and of order at most one" would be unambiguous.

## Questions for the author

- 6.3, second bullet, rests on `RiemannHypothesis` as a theorem of GeneralizedRiemannHypothesisFromWindowBounds §5.2 for the zeros of `Λ_0` when `e_m = 1`. The first bullet (the quotient `Q_m`) does not. Would it help a reader to say in the bullet that this is the one place where a supplier's theorem on zeros enters, so that the two bullets are not read as resting on the same inputs?

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 (Check) | EllipticCurveModularity Layer R29.6 | yes, on main, subsection "Quadratic base change factorization" | yes: `E^K`, `χ_K`, the local polynomials `P_𝔭(E_K, T)` and the factorisation | Check use; the layer is on the `*Needs:*` line for coefficient summability, read in the subsection "Elliptic coefficient summability" |
| 1.3 | EllipticCurveModularity Layer R29.4 | yes | yes: "Prove the completion-to-p-adic transport here", the equality of the two `localPolynomial`s with `padicEquiv` and `padicIntEquiv` | |
| 4.3 (Check) | EllipticCurveModularity Layer R29.6 | yes | yes, as for 1.2 | |
| 5.4 | ZerosOfLFunctions Layer 3 | the layer yes; its last unit is §3.5 and §3.1 covers only Dedekind and Hecke records | not yet: the finite-order unit is the addition the plan records under `finite-order-cusp-form-completion` | next free id `3.6`; the README of ZerosOfLFunctions mentions no `3.6` and no Fricke completion |
| 5.4 (Check) | ZerosOfLFunctions §2.4 | yes | yes: `N (‖s + (k − 1)/2‖ + 3)(‖s + (k + 1)/2‖ + 3)` | `11 · 4 · 5 = 220` at `k = 2`, `s = 1/2` |
| 5.4 | LFunctions Layer 0 | yes | yes: `NormalizationTranslation`, weight `w` | |
| 5.3, 6.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes (nested under RiemannHypothesisForDirichletLFunctions) | yes: the hypothesis of a record as positive order of `d.completed`, half-plane form | |
| 2.2, 5.4 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes: `ZeroFreeRightOf` as order `≤ 0` right of `σ` | |
| 6.2 (Check) | ModularityAndLanglandsExtensions §4.17 | yes | yes: its Check "`n = 1: Λ(Sym¹E, s) = N^{s/2}·2(2π)^{−s}Γ(s)·L(E, s)`" and "`γ₂(s) = Γ_ℝ(s)Γ_ℂ(s)`" | |
| 6.3 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes (nested) | yes: "`riemannHypothesis`: `RiemannHypothesis`", stated there as a theorem | see the question above |
| 1.2, 1.3, 2.1, 4.2, 4.3 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes: the Euler product over the primes of `K` and `W.LSeries s ≠ 0` for `Re s > 3/2` | |
| 2.1, 4.3; 5.5 (Check) | EllipticCurvePeriodsAndModularParametrizations §§3.3, 3.4 | yes | headings read (continuation hypothesis; analytic rank) | content as the first round recorded |
| 1.1; 2.2, 4.1 | EllipticCurves Layers 3 and 4; Layer 7 | yes | yes: Hasse bound and zeta function (Layer 3), reduction over local fields (Layer 4), "isogenous curves have the same local Euler factors, hence the same `L`-function" (Layer 7) | |
| Scope | AnalyticNumberTheoryPartI §1.8 | yes | comparison only: a pair `Λ_1, Λ_2` with a functional equation and an Euler product of fixed degree | not a supplier |

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 power sums (sampled) | 11a1 at `2`; Newton | `−XP′/P` for `P = 1 + 2X + 2X²`: `a = (−2, 0, 4, −8)`; `c_1 = −2`, `2c_2 = 4 + 0`, `3c_3 = −4 + 0 + 4 = 0`, `4c_4 = 0 + 0 − 8 − 8 = −16`; counts `3 + 2, 5 − 0, 9 − 4, 17 + 8 = 5, 5, 5, 25` | agree | none |
| 1.2 bound | `n = p^k`, primes of degree `f` | `Σ f log p · 2√n ≤ 2[K:ℚ] log p √n`; `ℚ(√17)`: `4 log 2 = 2.7726 ≤ 4√2 log 2 = 3.9210` | holds | none |
| 1.2 repaired bullet | `ℚ(√17)`, `n = 2`; `ℚ(√5)`, `n = 16` | `−log 2 − log 2 = −2 log 2`; one pair `(log 4)·4^(−1)·(−2) = −log 2 = Λ_W(16)/16` | agree | none |
| plan test of 1.2 | `ℚ(√17)` | `−2.7726 > 1.9605` | false | R01 |
| 1.3 (sampled) | 11a1 at `2`; library angle | `cos θ = −2/(2√2)`, `θ = 3π/4`; the library defines the angle as `arccos((p + 1 − #)/(2√p))`, in `[0, π]` | agree | none |
| 2.1 uniqueness | two completions | `(N′/N)^(1 − s/2) w Λ = w′ (N′/N)^(s/2) Λ`, so `(N′/N)^(s − 1) = w/w′`; `4^(s − 1)`: `1` at `1`, `4` at `2` | forces `N′ = N` | none |
| 2.1 existence | Mellin transform of `t ↦ F(it/√N)` | `Σ a_n Γ(s)(√N/(2πn))^s = N^(s/2)(2π)^(−s)Γ(s)L(s)` | the stated normalisation | none |
| 2.2 (sampled) | zero at `1.1 + it`; `L` at `0` | reflects to `0.9 − it`; `L(−n) = 0` because `1/Γ` vanishes and `Λ(−n) = wΛ(2 + n) ≠ 0` | the statement must read `Λ` | none |
| 3.1 (sampled) | `x = 0`; `n = 2`, `h = 1`; kernel | `h − 0 + 0 = h`; `τ_1(−log 2) = 0.3069 > 0`; zeros of `sinh(hz/2)/z` at `2πik/h`, `k ≠ 0` | agree | none |
| 3.2 one-sided and bilateral (sampled, repaired) | `a = 1_{n=1}`, `z = 0`; majorant | one-sided `h²/2`, bilateral `h² = K_h(0)`; `∫ τ_h(d − log n) e^(−dσ) dd = n^(−σ) K_h(σ)` | bilateral form needs neither condition | none |
| 3.4 (sampled) | `a = ∓Λ(n)/√n`; `a = 0` | `F = 1/ζ(z + 1/2)` zero at `1/2` with `T ≤ 0`; `F = ζ(z + 1/2)` pole with `T ≥ 0`; constant `F` order `0` | two-sided hypothesis needed | none |
| 4.1 squares | general `d` | `2h · (log 4) e^((d+h)/2) · e^(−(d−h)/2) = 2h (log 4) e^h` | agree | none |
| 4.2 (headline, sampled) | hypotheses of 3.4 | `a(1) = 0`; `\|a(n)\| ≤ 2Λ(n)/√n`, `σ_a = 1/2`, `σ₁ = 0`; `F(z) = L(1 + z)` entire, nonzero on `Re z > 1/2` | 3.4 applies | none |
| 4.2 first Check | `y² = x³ − x`, `log 2 < h ≤ log 3` | `Λ_E(2^j) = 0`; tents with weight start at `n = 3` | identity holds | C01 |
| 5.1 (sampled) | a non-summable `d.coeff` | Mathlib's `LSeries` is then `0`, so the clause `LSeries d.coeff s ≠ 0` forces summability on `Re s > 1` | definition determines `c` at `n ≥ 1` | none |
| 5.2 (sampled) | `ζ`; one term; `h = log 2` | pole of order `−1` at `1`: `+K_h(1/2) e^(x/2)`; `K_h(u) e^(ux) = (e^(u(x+h)) − 2e^(ux) + e^(u(x−h)))/u²`, so `≤ 4/\|u\|²` for `Re u ≤ 0`, `x ≥ h`, and `≤ 4e^((x+h) Re u)/\|u\|²` for `Re u ≥ 0`; `16 sinh²((log 2)/4) = 0.48528`, `h² = 0.48045` | sign and bounds agree | none |
| 5.3 (sampled, repaired) | shifts; uniform bound; shift `−1/2` | poles of `Γ_ℝ(s + μ)` at `−μ − 2k`, real part `≤ 1/2` iff `Re μ ≥ −1/2`; the pinned equivalence takes `−1/2 ≤ Re` of every shift; order of `continuedL` = order of `completed` − order of the gamma factor, so `r = r₀ + 1` at a shift `−1/2` | holds with `r` on `continuedL` | none |
| 5.4 record | normalisation; 11a1 | `N^(s/2)·2(2π)^(−s−1/2)Γ(s + 1/2)L = 2N^(−1/4)Λ(s + 1/2)`; `Λ(s + 1/2) = wΛ(3/2 − s)`; `11·4·5 = 220`, `11·3.5·4.5 = 173.25` | agree | none |
| 5.5 (headline, sampled, repaired) | pair `1 ± iu`; trivial zero `n` | `2(2 sin(hu/2)/u)² cos ux = (4/u²)(1 − cos uh) cos ux`, at most `8/u²` (attained at `uh = π`, `ux = 0`); `K_h(−n) = (e^(hn) − 2 + e^(−hn))/n² < e^(hn)/n²`, so the term is `≤ 1/n²` for `x ≥ h` | bound `8Σ m_u/u² + π²/6` | none |
| 5.6 (sampled) | transforms; `A₀` | `(1/(z − u) + 1/u)/z² = 1/(uz(z − u)) = (1/u²)(1/(z − u) − 1/z)`, inverse `(e^(ux) − 1)/u²`; `\|e^(ux) − 1\| ≤ 2` for `Re u ≤ 0`; `A₀ = −conj A₀` from `Λ(s) = ε conj Λ(1 − conj s)`; sign of the linear term agrees with Suz22 (4.2) | agree | none |
| 5.7 (sampled) | 11a1; `κ` | `−κ = −(1/2) log N + log 2π − ψ(1)`; `1.837877 − 1.198948 + 0.577216 = 1.216145`; pair gives `2(1 − cos ux)/u²` | agrees with OAI26RHE (1.1) and the proof on p. 978 | none |
| 6.1 (sampled) | `m = 2`, 11a1 at `2`; `y² = x³ − x` at `3`, `m = 4`; library factor | `1 + 2cos(3π/2) = 1 = 4/2 − 1`; `1 − 1 + 1 − 1 + 1 = 1 = e_4`; `symPowerEulerFactor m α β x = ∏_j (1 − α^j β^(m−j) x)`, roots `e^(i(2j − m)θ)` | agree | none |
| 6.2 repaired Check | 11a1 | `Γ_ℂ(s) = 2(2π)^(−s)Γ(s)`, `Q_1 = 2Λ(E, u + 1/2)`; `11^(1/4) = 1.8212` | agrees with 5.4 | none |
| 6.2 gamma shifts | `m = 2`, `m = 4` | `Γ_ℂ(u + (m − 2k)/2) = Γ_ℂ(s − k)`; `m = 2`: `ϵ = 1`, `Γ_ℝ(u + 1) = Γ_ℝ(s)`; `4 \| m`: `ϵ = 0`, `Γ_ℝ(u)` removed with `Λ_0` | nonnegative | none |
| 6.3 (headline, sampled) | poles; degree | `Q_m(1) ≠ 0` from the first bullet, `Q_m(0) = ε_m Q_m(1)`; poles of `Λ_0` at `u = 0, 1`, that is `s = m/2, m/2 + 1`; degree `m + 1 − e_m ≥ 2` | agrees with OAI26RHE Theorem 11.17 | none |
| the planned unit for ZerosOfLFunctions Layer 3 | a cusp form on an arithmetic subgroup | the Mellin integrand decays like `e^(−ct)` at `∞` and `e^(−c/t)` at `0`; `∫_1^∞ u^R e^(−cu) du/u ≤ c^(−R)Γ(R)` gives `exp(C(1 + ‖s‖) log(2 + ‖s‖))`; the library's `OrderLE f 1` asks `O(exp ‖s‖^A′)` for every `A′ > 1` | true, and implies the predicate | none |

## Mechanical checks

Dependency check: `candidate: TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)` and `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. No UPWARD or CYCLE line.

Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

This lane does not elaborate, and a design has no `Suggested.lean`; no Lean was run.

Overlap check: read RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions, GeneralizedRiemannHypothesisFromWindowBounds, AnalyticNumberTheoryPartI, WeilPositivityAndLiCriterion (positivity criteria on the zeros of `ζ`, citing the explicit formula of ZerosOfLFunctions §8.4) and SelbergClassZeros (an existence statement in the Selberg class; no tent sum, no Euler sum of a record); shared object: the explicit formula for a test function, owned in general by AnalyticNumberTheoryPartI §1.8 and for Dedekind zeta functions by ZerosOfLFunctions §8.4, with the tent form on L-function records owned here and the difference stated in the scope; nothing else shared.

Source independence: 14 passages compared with 5 sources (OAI26RHE, OAI26lib, Mes86, Bob13, Suz22), none shared beyond formulas, standard names and runs of four words; largest share OAI26RHE, 20 of 31 locators; contents compared with OAI26RHE: independent (the roadmap uses its Sections 1.1–1.2 and 11.3–11.5; the source puts its explicit formula before the deduction, the roadmap after it, and Layers 2, 3 and 5 have no section of the source as counterpart).

Research link: Layers 4 and 6 are the deduction of Theorems 1.1 and 1.3 of OpenAI (2026) from its bound (1.2); Layer 5 is the explicit formula of Mestre (1986) and the second primitive of Suzuki (2022, published 2025), used by Bober (2013) to bound analytic ranks. Rests on the README and on the sources read.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for two headlines: the tent criterion and the symmetric-power statement are carried only by OAI26RHE, an unrefereed preprint; its Lean guide, read again, says the symmetric powers are not formalised, and the Lean file read holds no tent sum, so maintainers' decision 1 is not shown to cover them. Layer 5 rests on refereed work: Mestre, Compositio Math. 58 (1986), read on Numdam; Suzuki, Int. J. Number Theory 21 (2025), and Bober, ANTS X (2013), venues from the manifest.

## Verified sound

- The eleven repairs, each read in the README and mirrored in the plan (table above).
- All 15 sampled targets against their locators. OAI26RHE: the completed function and Theorem 1.1 (p. 1); Section 1.1, Definition 1.2 with `Λ_1(u) = 2N^(−1/4)Λ(E, u + 1/2)`, Theorem 1.3 and the paragraph after it (p. 2); the expansion of `−L′/L`, `b(p^j)` and Corollary 1.4 with (1.1) (p. 3); (1.2) (p. 4); the overlap length, the remark that one width suffices and that only `j = 1` needs cancellation, and `2h < log 2` (p. 6); (1.3) and the paragraph after Figure 1 (p. 7); the definition of `b` before Definition 11.12 (p. 972); Lemma 11.13 with (11.9) and its proof (pp. 973–974); Definition 11.16 (p. 975); Theorem 11.17 (p. 976), (11.12) (p. 977), the transform of the triangle and the proof of Corollary 1.4 (p. 978). Printed page numbers equal page positions. OAI26lib: `HW.localFactor`, `HW.Euler`, `HW.IsLFunction`, `HW.IsCompletion`, `HW.EllipticRH`, `CompletionExistence` in `Arithmetic.lean`. Mes86: Section I.2 with its conditions (i)–(iii) on printed pp. 212–215, Section II from p. 215. Bob13 (arXiv v1): Section 2.1, Lemma 2.1, equations (2) and (3). Suz22: condition (S5′) in Section 2.1, Theorem 4.1 with (4.2)–(4.6).
- Library declarations opened at the pins, in the files the README names: Mathlib `WeierstrassCurve.localPolynomial` and `localPowerSeries` (`AlgebraicGeometry/EllipticCurve/LFunction.lean`; the four forms `1 − aT + qT²`, `1 − X`, `1 + X`, `1`), `Chebyshev.theta_le_log4_mul_x`, `logDeriv_tprod_eq_tsum`, `meromorphicOrderAt_comp_add_const_eq_meromorphicOrderAt`, `meromorphicOrderAt_eq_int_iff`, `MeromorphicOn.meromorphicOrderAt_ne_top_of_isPreconnected`, `Complex.digamma_one`, `Complex.differentiable_one_div_Gamma`, `Complex.Gamma_neg_nat_eq_zero`, `ArithmeticFunction.LSeries_vonMangoldt_eq_deriv_riemannZeta_div`, `MeasureTheory.integral_tsum`, the `padicIntEquiv`; Tau Ceti `HasLaplace` (default measure `volume.restrict (Ioi 0)`), `HasLaplace.unique`, `differentiableOn_of_hasLaplace_re_gt`, `HasLaplace.fourierIntegral_probChar_eq`, `ae_eq_of_fourier_eq`, `OrderLE` (`GrowthOrder.lean`), `hadamard_of_orderLE_one` and `OrderLE.logDeriv_eq_add_tsum` (`Hadamard/OrderOne.lean`), `OrderLE.summable_divisor_toNat_mul_norm_inv_sq` (`GrowthOrder/Zero/Summability.lean`), `AnalyticLFunctionData` with `HasDirichletAgreement`, `HasMeromorphicContinuation`, `HasFunctionalEquation` and `gammaFactor` (`Data/Basic.lean`; the gamma factor holds no conductor power, as the formula for `κ` in 5.6 assumes), `continuedL`, `meromorphicOrderAt_continuedL`, `orderLE_poleClearedContinuedL` (needs `1 ≤ A`), `entireCompletion`, `GeneralizedRiemannHypothesis` (positive order of `d.completed`), the `_of_shifts` equivalence, `riemannZetaData_generalizedRiemannHypothesis_iff`, `meromorphicOrderAt_completedRiemannZeta_one`, `symPowerEulerFactor`, `frobeniusAngle`, `cos_frobeniusAngle`, `map_localPolynomial_eq_mul`, `hasse_bound`, `frobeniusTrace`, `CuspForm.frickeCompletedL` (the Mellin transform of the restriction to `t ↦ it/√N`), `differentiable_frickeCompletedL`, `NormalizationTranslation`, `ZeroFreeRightOf`. The first round's list of 64 names stands for the rest.
- The unit planned for ZerosOfLFunctions Layer 3: it belongs beside §3.1 (same split-Mellin estimate), is stated for every arithmetic subgroup, weight and level rather than for `F_E`, and no roadmap, Mathlib or Tau Ceti file states a growth bound for `frickeCompletedL` (searched by object on main, at the open heads and at the pin). At the package stage it takes the id `3.6` and the README's citations by title become that id.
- Duplication by object: no other owner of tent sums, Frobenius power sums, elliptic von Mangoldt coefficients, completions of `L(E, s)`, the elliptic Riemann hypothesis or Euler sums of records on main or at the open heads ("ramp sum" in LocalGainOfThetaChains is a sum of positive parts in another subject; the Riesz sums of RiemannHypothesisStatementsAndConsequences §8.4a carry the weight `y − n`, as the scope says).
- Organisation: layers named by their mathematics and ordered by their dependency lines; no sentence says the roadmap follows a source.
- Downstream use: 4.2 (the README's second headline), 9 clauses: `E` → Mathlib `WeierstrassCurve ℚ` with `IsElliptic`; local polynomial → Mathlib; power sums → 1.1; `Λ_E` → 1.2, 1.3; tent sum → 3.1, 4.1; width `h ∈ (0, log 2]` → 3.2; completion → 2.1 with EllipticCurveModularity Layer R29.6; zero → Mathlib `meromorphicOrderAt`; conclusion → 2.2.
- Downstream use: 5.5 (the converse), 5 further clauses: record `d_E` → 5.4; order at most one → the unit planned for ZerosOfLFunctions Layer 3; explicit formula → 5.2; equivalence → 5.3 with RiemannHypothesisStatementsAndConsequences §9.3; rank `r` → order of `L` at `1`, 2.1.
- Downstream use: 6.3 (symmetric powers), 6 clauses: `Λ(Sym^m E, s)` → ModularityAndLanglandsExtensions §4.17 (no carrier at the pins); `e_m` → 6.1; `(CFE_m)` → 6.2, a hypothesis; record `d_m` → 6.2; tent hypothesis → 6.3; `RiemannHypothesis` → GeneralizedRiemannHypothesisFromWindowBounds §5.2.

## Not verifiable

- Whether the Lean development of OAI26lib holds tent sums in files other than `Arithmetic.lean` and the guide: the rest of that repository was not read.
- The published numbering of Suz22 and Bob13: the arXiv versions the README cites were read.
- Ownership against board packages other than this one: the list of packages under review names none on this subject, and their texts were not read.
- Automatic checks set aside as false positives: the two Lean names reported as found nowhere, `HW.EllipticRH` and `HW.IsLFunction`, are declarations of the cited formal library OAI26lib, attributed to it in the text, and not names of this roadmap or of the pinned libraries.

## Source issues

- none

## For the human reviewers

- Scope: the headline targets of Layers 3, 4 and 6 are carried by OAI26RHE (unrefereed); the guide of its Lean development says the elliptic statement is formalised and the symmetric-power extension is not. Whether decision 1 covers the roadmap is yours.
- Licence: the notions of 2.1 and 2.2 follow `HW.IsCompletion` and `HW.EllipticRH` of openai/math (`lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean`, Apache-2.0 per the manifest); a later `Suggested.lean` should be compared with that file.
- Not tested: nothing; the text and contents of OAI26RHE, the source with the largest share, were read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "01b894796d5d58a2ef4612ea8cc7fe88cc7169d0", "job": "REV-DESIGN-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
