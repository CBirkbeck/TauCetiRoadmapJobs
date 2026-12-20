<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40337#issuecomment-7889614458 -->
Review (claude) of e8c159b

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails for two headlines: the tent criterion and the symmetric-power statement are carried only by OAI26RHE, an unrefereed preprint; its Lean guide says the symmetric powers are not formalised, and the Lean files read contain no tent sum, so maintainers' decision 1 is not shown to cover them. Layer 5 rests on refereed work: Mestre, Compositio Math. 58 (1986); Suzuki, Int. J. Number Theory 21 (2025); Bober, ANTS X (2013); venues read from the texts and the manifest.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 3 sources (OAI26RHE, OAI26lib, Suz22), none shared beyond formulas and standard names; largest share OAI26RHE, 19 of 30 locators; contents compared with OAI26RHE: independent (the roadmap uses its Sections 1.1–1.2 and 11.3–11.5 only, and Layers 3 and 5 have no counterpart in its order). Mes86 and Bob13 were opened at their locators but their wording was not compared.

**Research link:** Layers 4 and 6 are the deduction of OpenAI (2026) Theorems 1.1 and 1.3 from its bound (1.2); Layer 5 is the explicit formula of Mestre (1986) and the second primitive of Suzuki (2025), used by Bober (2013) for analytic ranks. Rests on the README and on the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The weight `Λ_W(n)/n` at `n = N𝔭^j` is a sum over the pairs of that norm, not the single term the third bullet of 1.2 states

   An implementer who proves the third bullet of 1.2 as written (lines 137–138) proves a false identity over every field in which two primes share a norm, and 4.3 reads its tent sum `T_(W,h)` through that weight. The bullet says that the weight `Λ_W(n)/n` at `n = N𝔭^j` is `(log N𝔭) N𝔭^(−j/2) b(𝔭^j)`. The roadmap's own Check of 1.2 refutes it: for 11a1 over `ℚ(√17)`, `2` splits into two primes of norm `2`, each with `a_1 = −2`, so `Λ_W(2) = −4 log 2` and `Λ_W(2)/2 = −2 log 2`, while `(log 2) · 2^(−1/2) · b(𝔭) = (log 2) · 2^(−1/2) · (−√2) = −log 2`. Over `ℚ` the norm determines `p` and `j` and the sentence is true, which is how the Conventions and 4.1 use it.

   The smallest change: "each pair `(𝔭, j)` with `N𝔭^j = n` contributes `(log N𝔭) N𝔭^(−j/2) b(𝔭^j)` to `Λ_W(n)/n`; over `ℚ` there is one pair". On `ℚ(√17)` at `n = 2` this gives two contributions `−log 2`, sum `−2 log 2`, as computed.

2. **F02** (P2) The Check of 6.2 at `m = 1` gives `Q_1(u) = 2 N^(−1/4) Λ(E, u + 1/2)`, but by the definition of `Q_m` it is `2 Λ(E, u + 1/2)`

   The Check is meant to pin the normalisation of `Q_m` against Layer 2, and as written it pins the wrong one, contradicting the first Check of the same section. By 6.2, `Q_m(u) = Λ(Sym^m E, u + m/2) / Λ_0(u)^(e_m)` with the completed function of ModularityAndLanglandsExtensions §4.17, and the first Check of §4.17 there reads `Λ(Sym¹E, s) = N^(s/2) · 2(2π)^(−s) Γ(s) · L(E, s)`, which is `2 Λ(E, s)` in the normalisation of the Summary. So `Q_1(u) = 2 Λ(E, u + 1/2)`; for 11a1 the stated value is too small by `11^(−1/4) ≈ 0.549`. The factor `N^(−1/4)` belongs to the completed function of the record: `N_1^(−1/4) Q_1 = 2 N^(−1/4) Λ(E, u + 1/2)`, which is the completed function of `d_E` in 5.4 and the manuscript's `Λ_1` (OAI26RHE Definition 1.2, p. 2; OAI26RHE line 90), exactly as the first Check of 6.2 says in general.

   The smallest change, in the second Check of 6.2 (line 808): "with `Q_1(u) = 2 Λ(E, u + 1/2)`; the completed function `N^(−1/4) Q_1` of `d_1` is that of `d_E` (5.4)".

**Summary.** Possibly out of scope: the tent criterion and the symmetric-power statement rest on an unrefereed preprint whose Lean development omits the symmetric powers. The design needs changes: two sentences assert false mathematics, the weight of `Λ_W(n)/n` over a number field in 1.2 (refuted by the roadmap's own Check over `ℚ(√17)`) and the value of `Q_1` in a Check of 6.2 (off by the factor `N^(−1/4)`). Everything else I computed is sound: the supplier citations resolve, the library names exist at the pins, the sampled locators are right and both mechanical checks pass; there are six small corrections and three format notes, none blocking.

## C01 — The asymptotic `T_h = −r h² + O_(d,h)(1)` of 5.3, 5.5 and the Summary says no more than that `T_h` is bounded

Since `−r h²` is a constant for fixed `h`, a bound whose constant may depend on `h` is equivalent to clause (ii), so as a target it asks an implementer for nothing and the "centre contributes `−r h²`" reading is lost. The route proves more: `|K_h(it)| = (2 sin(ht/2)/t)² ≤ 4/t²` and `|K_h(u) e^(ux)| ≤ 4/|u|²` for `Re u ≤ 0`, `x ≥ h`, independently of `h`, so `|T_h[d](x) + r₀ h²| ≤ 4 Σ_(w ≠ 1/2) ord_w/|w − 1/2|²` for every `h > 0` and `x ≥ h`, with `r₀` the order of `d.continuedL` at `1/2` (for `d_E`: `8 Σ m_u/u² + π²/6`). That is the form of OAI26RHE (11.9), whose error is uniform in the widths. Would the author state the error as `O_d(1)` uniformly in `h`, with `r₀` as in 5.6 (it equals the order of `d.completed` at `1/2` when no gamma shift equals `−1/2`)?

## C02 — The route of 5.2 uses 3.2 for the left side at every `h > 0`, but 3.2 is the one-sided transform with `h ≤ log 2`

For `h > log 2` the input is not available: with `h = 1` and `a` the indicator of `n = 2`, the tent `τ_1(d − log 2)` is positive at `d = 0` (`1 − log 2 ≈ 0.307`), so its one-sided transform is not `K_h(z) 2^(−z)` (the Check of 4.2 says the same). What 5.2 needs is the bilateral transform, which holds for every `h > 0` by the same Fubini argument with no condition on `a(1)`. Add that sentence to 3.2 (or to 3.1) and cite it in the route of 5.2; clause (ii) of 5.3 and of 5.5 at widths above `log 2` rests on it.

## C03 — The first bullet of 1.3 restates the transport that EllipticCurveModularity Layer R29.4 already has as a target

Under "Prove:", 1.3 asks for the equality of the local polynomial over the completion at `v` with `(E.baseChange ℚ_[p]).localPolynomial ℤ_[p]`. Layer R29.4 of EllipticCurveModularity states exactly this identity as its own target ("prove the completion-to-p-adic transport here"), and 1.3 already lists it under `*Needs:*`. Say "By EllipticCurveModularity Layer R29.4 …, so `a_j` may be computed over `ℚ_p`", and keep only the consequence as this roadmap's.

## C04 — The scope paragraph's list of nearest statements omits AnalyticNumberTheoryPartI §1.8

"No roadmap on main or in an open pull request states these: the nearest are …" (lines 875–880) does not name AnalyticNumberTheoryPartI §1.8, Weil's explicit formula in Mestre's formalism for a pair `Λ_1, Λ_2` with gamma factors, an Euler product and admissible test functions (§1.3 there). A shifted tent `y ↦ τ_h(x − y)` is admissible, so for records with a functional equation the formula of 5.2 is an instance of §1.8 with the gamma terms as integrals. 5.2 is a different statement (no functional equation, an Euler sum instead of an Euler product of fixed degree, trivial zeros written out, all on `AnalyticLFunctionData`), so it stays; name §1.8 in the list and say in one clause how 5.2 differs, so that a reader does not take the two for unrelated.

## C05 — Two locator notes of 5.3 claim slightly more than the sources give

Suz22 Theorem 4.1 is the formula for the second primitive (the screw function) of a function in the semi-extended Selberg class, valid without any hypothesis on zeros (Suz22 lines 215–251); it supports 5.6, and 5.3 only through the second difference of 3.1. "Suz22 Theorem 4.1 for the extended Selberg class" after the five-way equivalence reads as if that theorem stated the equivalence: say what it gives. And `K_E[I, J]` with `I = (0, h)`, `J = (x, x + h)` is `−T_(E,h)(x)` only for `h ≤ log 2` (the source takes `2h < log 2`, OAI26RHE line 310): for a larger width the atoms at `−j log p` also meet the rectangle.

## C06 — The Check of 4.3 cites "the identity `Λ_W = Λ_E + Λ_(E⊗χ)` of 1.2", which 1.2 does not state

1.2 verifies the identity at `n = 2` and `n = 16` in a Check and attributes it to the factorisation of `L(W, s)`; no bullet of 1.2 states it. The factorisation for a quadratic base change is in EllipticCurveModularity Layer R29.6 (its completed form `Λ(E_K, s) = Λ(E, s) Λ(E^K, s)`). Cite that layer in the Check of 4.3, or add the identity to 1.2 as a bullet with that citation.

## N01 — "A recent manuscript" (line 32) dates the text, and the addition to ZerosOfLFunctions is described as an action ("that this roadmap adds there", "is added there by this roadmap", lines 646, 749, 919, 1026). Once the unit exists, cite it by its id; the next free id in Layer 3 of ZerosOfLFunctions is `3.6` (its README mentions no `§3.6`).

## N02 — 6.2 has no locator line of its own; its Check cites OAI26RHE Definition 1.2. A line "(OAI26RHE Definition 1.2, p. 2; Theorem 11.17, p. 976)" after the statement would match the other sections.

## N03 — Several `*Needs:*` lines carry remarks in parentheses (1.1, 1.2, 1.3, 2.2, 4.1, 5.4, 6.3), 5.4 lists ZerosOfLFunctions §2.4 without saying it is used by a Check only, and the Dependencies paragraph of Layer 2 ends with a forward pointer to 5.4. The section check passes; the remarks would read better as prose outside those lines.

## Questions for the author

- The record `d_E` of 5.4 is the weight-two case of the analytic record of a newform, whose shape ZerosOfLFunctions §2.4 describes but which no roadmap or pinned file constructs (I found only the Maass-form record of MaassForms). Is the general newform record meant to be owned elsewhere, with `d_E` its instance? I could not settle where it belongs.
- 5.7 assumes the elliptic Riemann hypothesis, but the identity follows from 5.6 without it (only the boundedness of `B` needs it). Is the narrower statement intended?

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EllipticCurves Layer 3 | yes, on main | yes: Hasse bound; zeta function with the counts over `𝔽_(q^n)` | |
| 1.1 | EllipticCurves Layer 4 | yes | yes: reduction over a DVR | heading and its uses read, not every unit |
| 1.2, 1.3, 2.1, 4.2, 4.3 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes: Euler product over `𝓞_K`, nonvanishing on `Re s > 3/2` | |
| 2.1, 4.3 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes | yes: `IsContinuation`, uniqueness, the entire one over `ℚ` | |
| 5.5 (Check) | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes: orders `0` for 11a1 and `1` for 37a1 in its Checks | |
| 1.2 | EllipticCurveModularity Layer R29.6 | yes | yes: coefficient summability over every number field | unnumbered subsection of the layer |
| 1.3, 2.1 | EllipticCurveModularity Layer R29.4 | yes | yes: completion-to-`ℚ_p` transport; level equals conductor | see C03 |
| 2.1 | EllipticCurveModularity Layer R29.3 | yes | yes: one newform with exact coefficients | |
| 2.1, 4.2, 5.5 | EllipticCurveModularity Layer R29.6 | yes | yes: entire `N^(s/2)(2π)^(−s)Γ(s)L(E,s)`, sign `±1`; 11a1 sign `+1` | |
| 2.2, 4.1 | EllipticCurves Layer 7 | yes | yes: isogenous curves have the same local factors and L-function | |
| 2.2, 5.4 | RiemannHypothesisStatementsAndConsequences §9.2 | yes (nested under RiemannHypothesisForDirichletLFunctions) | yes: `ZeroFreeRightOf`, translation clause | |
| 5.3, 6.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes: uncompleted form under the shift hypothesis; record of `ζ` | the route of 6.3 does not use the `ζ` record |
| 5.4 | ZerosOfLFunctions Layer 3 | layer yes; the statement is the planned addition | not yet | next free id `3.6`; no roadmap or pinned file states it |
| 5.4 (Check) | ZerosOfLFunctions §2.4 | yes | yes: `N(‖s+(k−1)/2‖+3)(‖s+(k+1)/2‖+3)`; `220` recomputed | |
| 5.4 | LFunctions Layer 0 | yes | yes: `NormalizationTranslation`, `Λ_an(s) = N^(−w/4) Λ_ar(s + w/2)` | |
| 6.1, 6.2 | ModularityAndLanglandsExtensions §4.17 | yes | yes: `Λ(Sym^n E, s)` with all-prime factors | its `n = 1` Check is the witness of R02 |
| 6.3 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes (nested) | yes: `riemannHypothesis : RiemannHypothesis` | |

Scope-section citations also resolved by heading: PositivityOfDirichletSeriesWithKernels Layer 6; GeneralizedRiemannHypothesisFromWindowBounds Layers 1–3; RiemannHypothesisStatementsAndConsequences §§8.4a, 9.5; ZerosOfLFunctions §§0.1, 5.5, 8.4; ArithmeticDirichletSeriesPartII §0.1; ModularityAndLanglandsExtensions §4.13; ModularityAndLanglandsExtensionsPartII §§13.13, 14.6; SatoTateGroups §§10.6–10.7.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 power sums | 11a1, `p = 2`; `p = 11`; `ℚ(√5)` at `2` | `−XP′/P` with `P = 1+2X+2X²`: roots `−1±i`, `a = (−2, 0, 4, −8)`, `b = (−√2, 0, √2, −2)`; `c = (1,−2,2,0,−4)`, Newton `2c_2 = 4 = a_1c_1 + a_2`; counts `5, 5, 5, 25`; over `𝔽_4`: `P = 1+4X²`, `a_2 = −8`, `b_2 = −2` | all agree | none |
| 1.2 bound and series | `ℚ(√17)`, `ℚ(√5)` | `Λ_W(2) = −4 log 2 ≤ 4√2 log 2`; `Λ_W(16) = −16 log 2 = −8 log 2 − 8 log 2` | agree | none |
| 1.2 third bullet | `ℚ(√17)`, `n = 2` | left `−2 log 2`, right `−log 2` | false | R01 |
| 1.3 angles | 11a1 at `2` | `θ = 3π/4`, `2cos(3jπ/4) = −√2, 0, √2, −2` | agree with 1.1 | none |
| 2.1 uniqueness | `N = 11`, `N′ = 44` | `w′(N′/N)^(s/2) = w(N′/N)^(1−s/2)` gives `4^(s−1)`: `1` at `s = 1`, `4` at `s = 2` | not constant, so `N′ = N` | none |
| 2.1 relation on `Re s > 0` only | `s = 0` | `Γ(0) = 0` at the pin (`Complex.Gamma_zero`); `Λ(0) = wΛ(2) = wN(2π)^(−2)L(E,2) ≠ 0` | the restriction is needed | none |
| 2.1 trivial zeros | `s = −n` | `1/Γ` simple zero, `Λ(−n) = wΛ(2+n) ≠ 0` | simple zeros of `L` | none |
| 2.2 equivalences | a zero at `1.1 + it` | reflects to `0.9 − it`; `ZeroFreeRightOf` is order `≤ 0` at the pin | both directions hold with the functional equation | none |
| 3.1 tent identities | `x = 0`, `x ≥ h`; `h = 1`, `n = 2` | `(h) − 0 + 0 = h`; `x+h − 2x + x−h = 0`; `τ_1(−log 2) = 0.307 > 0` | agree; `h ≤ log 2` needed | none |
| 3.1 kernel | zeros of `sinh(hz/2)` | `z = 2πik/h`, `k ≠ 0`; `K_h(0) = h²` | on `Re z = 0` | none |
| 3.2 one-sided transform | `a = 1_{n=1}`, `z = 0`; `a = 1_{n=2}` | `h²/2 ≠ h²`; `K_h(z)2^(−z)` | `a(1) = 0` needed | C02 for `h > log 2` |
| 3.3, 3.4 | `a = ±Λ(n)/√n`; `a = 0` | `T ~ ±K_h(1/2)e^(d/2)`, `σ₁ = 1/2` sharp; `F = 1/ζ(z+1/2)` has a zero at `1/2` with `T ≤ 0`; constant `F` has order `0` | two-sided hypothesis needed | none |
| 4.1 squares | general | `2h · (log 4) e^((d+h)/2) · e^(−(d−h)/2) = 2h (log 4) e^h` | agree | none |
| 4.1 Check | 11a1, `p = 2`, `h = log 2` | weight `(log 2)2^(−1/2)(−√2) = −log 2`; `−(log 2)²` at `d = log 2`, `0` at `d = 0` | agree | none |
| 4.2 (headline) | hypotheses of 3.4 | `a(1) = 0`; `\|a(n)\| ≤ 2Λ(n)/√n`, so `σ_a = 1/2`; `F(z) = L(1+z)` entire, nonzero on `Re z > 1/2` | 3.4 applies | none |
| 4.3 | `K = ℚ(√17)` | `\|a(n)\| ≤ 2[K:ℚ]Λ(n)/√n`, `σ_a = 1/2` | 3.4 applies | none |
| 5.2 explicit formula | `ζ`; term bounds | pole `w = 1`, order `−1`: `+K_h(1/2)e^(x/2)`; `K_h(1/2) = 16 sinh²((log 2)/4) = 0.4853`, `h² = 0.4805`; `\|K_h(u)e^(ux)\| ≤ 4e^((x+h)Re u)/\|u\|²` resp. `4/\|u\|²`; `K_h(z)/(z−u)` is the transform of `τ_h * e^(ut)1_{t>0}`, equal to `K_h(u)e^(ux)` for `x ≥ h` | sign and convergence agree | C02 |
| 5.3 equivalence | `ζ` record; shifts | poles of `Γ_ℝ(s+μ)` at `Re s = −Re μ − 2k ≤ 1/2` iff `Re μ ≥ −1/2`; pinned lemma takes `−1/2 ≤ Re` of every shift | hypotheses match the pin | C01 |
| 5.4 record | normalisation; 11a1 | `N^(s/2)·2(2π)^(−s−1/2)Γ(s+1/2)L = 2N^(−1/4)Λ(s+1/2)`; pinned translation at `w = 1` gives the same; `11·4·5 = 220`, `11·3.5·4.5 = 173.25` | agree | none |
| 5.5 (headline) | a pair `1 ± iu`; gamma series | `2(2 sin(hu/2)/u)² cos ux = (4/u²)(1 − cos uh) cos ux`; `K_h(−n)e^(−nx) ≤ 1/n²` for `x ≥ h` | agree | C01 |
| 5.6 ramp sum | transforms; `A₀` | `(1/u²)(1/(z−u) − 1/z) = 1/(uz(z−u))`; `A₀ = −conj A₀` from the pinned functional equation | agree | none |
| 5.7 | 11a1 | `−κ = −(1/2)log N + log 2π − ψ(1)`; `1.837877 − 1.198948 + 0.577216 = 1.216145`; pair gives `2(1 − cos ux)/u²` | agree with OAI26RHE (1.1) | none |
| 6.1 | `m = 2`, 11a1 at `2`; `y² = x³ − x` at `3`, `m = 4` | `1 + 2cos(3π/2) = 1 = 4/2 − 1`; `1−1+1−1+1 = 1 = e_4` | agree | none |
| 6.2 Check at `m = 1` | `N = 11` | `Q_1 = 2Λ(E, u+1/2)`; stated value smaller by `11^(−1/4) = 0.549` | false | R02 |
| 6.2 gamma shifts | `m = 2`, `m = 4` | `Γ_ℂ(u+1)Γ_ℝ(u+1) = Γ_ℂ(s)Γ_ℝ(s)`; at `4 \| m`, `ϵ = 0` and `Γ_ℝ(u)` is removed | nonnegative | none |
| 6.3 (headline) | poles | `Q_m(1) ≠ 0`, `Q_m(0) = ε_m Q_m(1) ≠ 0`; `Λ_0` poles at `u = 0, 1`, i.e. `s = m/2, m/2 + 1` | agree with OAI26RHE Theorem 11.17 | none |

## Mechanical checks

Dependency check: `candidate: TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)` and `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. No UPWARD or CYCLE line.

Section check: `sections: 0 finding(s) against 02b0655ecc92 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

This lane does not elaborate, and a design has no `Suggested.lean`; no Lean was run.

Overlap check: read RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions, GeneralizedRiemannHypothesisFromWindowBounds, SelbergClassZeros, AnalyticNumberTheoryPartI, WeilPositivityAndLiCriterion; shared object: the explicit formula for a test function, owned in general by AnalyticNumberTheoryPartI §1.8 and for Dedekind zeta by ZerosOfLFunctions §8.4, with the tent form on records owned here (C04); nothing else shared.

Source independence: 14 passages compared with 3 sources (OAI26RHE, OAI26lib, Suz22), none shared beyond formulas and standard names; largest share OAI26RHE, 19 of 30 locators; contents compared with OAI26RHE: independent (the roadmap uses its Sections 1.1–1.2 and 11.3–11.5 only, and Layers 3 and 5 have no counterpart in its order). Mes86 and Bob13 were opened at their locators but their wording was not compared.

Research link: Layers 4 and 6 are the deduction of OpenAI (2026) Theorems 1.1 and 1.3 from its bound (1.2); Layer 5 is the explicit formula of Mestre (1986) and the second primitive of Suzuki (2025), used by Bober (2013) for analytic ranks. Rests on the README and on the sources read.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for two headlines: the tent criterion and the symmetric-power statement are carried only by OAI26RHE, an unrefereed preprint; its Lean guide says the symmetric powers are not formalised, and the Lean files read contain no tent sum, so maintainers' decision 1 is not shown to cover them. Layer 5 rests on refereed work: Mestre, Compositio Math. 58 (1986); Suzuki, Int. J. Number Theory 21 (2025); Bober, ANTS X (2013); venues read from the texts and the manifest.

## Verified sound

- All 15 sampled targets against their locators. OAI26RHE: Theorem 1.1 and the normalisation (p. 1); Definition 1.2, Theorem 1.3 (p. 2); Section 1.1 and Corollary 1.4 with (1.1) (pp. 2–3); (1.2) (p. 4); the remarks on one width, the prime terms and the triangle as an overlap length (p. 6); (1.3) and the paragraph after Figure 1 (p. 7); Definition 11.12 (p. 972); Lemma 11.13 with (11.9) (pp. 973–974); Lemma 11.15 (p. 974); Definition 11.16 (p. 975); Theorem 11.17, (11.12) and the proof (pp. 976–978); proof of Corollary 1.4 (p. 978). Printed page numbers equal page positions. OAI26lib: `HW.localFactor`, `HW.Euler`, `HW.IsLFunction`, `HW.IsCompletion`, `HW.EllipticRH`, `CompletionExistence` in `Arithmetic.lean`; `IsLFunction.unique` and `IsCompletion.zero_iff` in `Radial.lean` (fetched through the sources service, manifest unchanged). Suz22: condition (S5′) in Section 2.1, Theorem 4.1 with (4.2)–(4.6). Mes86: Section I.2 begins on printed p. 212, Section II on p. 215. Bob13 (arXiv v1): Section 2.1, Lemma 2.1, equations (2) and (3).
- 64 library names opened at the pins, all present in the files the README names. Mathlib: `WeierstrassCurve.localPolynomial`, `localPowerSeries`, `LFunction`, `LSeries` (`AlgebraicGeometry/EllipticCurve/LFunction.lean`), `logDeriv_tprod_eq_tsum`, `LSeries_analyticOnNhd`, `LSeriesSummable`, the two `Rat.HeightOneSpectrum` equivalences, `Complex.Gamma_zero`, `Complex.Gamma_neg_nat_eq_zero`, `Complex.Gamma_ne_zero_of_re_pos`, `Complex.differentiable_one_div_Gamma`, `Complex.digamma`, `Complex.digamma_one`, the four `meromorphicOrderAt` lemmas, `Chebyshev.theta_le_log4_mul_x`, `MeasureTheory.integral_tsum`, `completedRiemannZeta`, `completedRiemannZeta_one_sub`, `RiemannHypothesis`, `ArithmeticFunction.LSeries_vonMangoldt_eq_deriv_riemannZeta_div`. Tau Ceti: `TauCeti.HasLaplace` (default measure `volume.restrict (Ioi 0)`), `HasLaplace.unique`, `differentiableOn_of_hasLaplace_re_gt`, `HasLaplace.fourierIntegral_probChar_eq`, `ae_eq_of_fourier_eq`, `ZeroFreeRightOf` (order `≤ 0`), `OrderLE`, `hadamard_of_orderLE_one`, `OrderLE.logDeriv_eq_add_tsum`, `OrderLE.summable_divisor_toNat_mul_norm_inv_sq`, `AnalyticLFunctionData` with its three predicates, `dual`, `gammaFactor`, `NormalizationTranslation`, `continuedL`, `meromorphicOrderAt_continuedL`, `orderLE_poleClearedContinuedL` (needs `1 ≤ A`), `entireCompletion`, `GeneralizedRiemannHypothesis`, the `_of_shifts` equivalence (hypotheses `−1/2 ≤ Re` of every shift, as 5.3 has), `riemannZetaData` and its equivalence, `meromorphicOrderAt_completedRiemannZeta_one`, `symPowerEulerFactor`, `CuspForm.frickeCompletedL`, `differentiable_frickeCompletedL`, `frobeniusAngle`, `cos_frobeniusAngle`, `map_localPolynomial_eq_mul`, `hasse_bound`, `frobeniusTrace`.
- The planned addition (finite order of `CuspForm.frickeCompletedL`): it belongs to ZerosOfLFunctions Layer 3 beside §3.1, is stated for every arithmetic subgroup, weight and level, and is stated by no roadmap, Mathlib or Tau Ceti file I searched; Tau Ceti has `frickeCompletedL_eq_cpow_mul_Λ` and entireness but no growth bound.
- Duplication by object: no other owner of Frobenius power sums, elliptic von Mangoldt coefficients, completions, the elliptic Riemann hypothesis, tent sums or Euler sums on main, at the open heads or among the board's packages (the index lists this package only among those on the subject).
- Organisation: layers named by their mathematics and ordered by their dependency lines; no sentence says the roadmap follows a source.
- Downstream use: 4.2, 9 clauses: `E` → Mathlib `WeierstrassCurve ℚ` with `IsElliptic`; local polynomial → Mathlib; power sums → 1.1; `Λ_E` → 1.2 and 1.3; tent sum → 3.1 and 4.1; width `h ∈ (0, log 2]` → 3.2; completion → 2.1 with EllipticCurveModularity Layer R29.6; zero → Mathlib `meromorphicOrderAt`; conclusion → 2.2.
- Downstream use: 5.5, 5 further clauses: record `d_E` → 5.4; order at most one → the planned addition to ZerosOfLFunctions Layer 3; explicit formula → 5.2; equivalence → 5.3 with RiemannHypothesisStatementsAndConsequences §9.3; rank `r` → order of `L` at `1`, 2.1.
- Downstream use: 6.3, 6 clauses: `Λ(Sym^m E, s)` → ModularityAndLanglandsExtensions §4.17 (no carrier at the pins, so not statable in Lean now); `e_m` → 6.1; `(CFE_m)` → 6.2, a hypothesis; record `d_m` → 6.2; tent hypothesis → 6.3; `RiemannHypothesis` → GeneralizedRiemannHypothesisFromWindowBounds §5.2.

## Not verifiable

- The wording of Mes86 and Bob13 beyond their section and equation numbers: opened at the locators, not compared sentence by sentence.
- Whether the Lean development of OAI26lib contains tent sums beyond the three files read (`Arithmetic.lean`, `Radial.lean`, the guide): the rest of the repository was not read.
- EllipticCurves Layer 4 was resolved by its heading and by the uses other roadmaps make of it, not unit by unit.
- Automatic checks set aside as false positives: the two Lean names reported as found nowhere, `HW.EllipticRH` and `HW.IsLFunction`, are declarations of the cited formal library OAI26lib, attributed to it in the text, and not names of this roadmap or of the pinned libraries.

## Source issues

- none

## For the human reviewers

- Scope: the headline targets of Layers 3, 4 and 6 are carried by OAI26RHE (unrefereed); the guide of its Lean development states that the symmetric-power extension is not formalised. Whether decision 1 covers the roadmap is yours.
- Licence: the notions of 2.1 and 2.2 follow `HW.IsCompletion` and `HW.EllipticRH` of openai/math (`lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean`, Apache-2.0 per the manifest); a later `Suggested.lean` should be compared with that file.
- Not tested: nothing; the text and contents of OAI26RHE, the source with the largest share, were read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e8c159bf395da0cc54ac1e56a06e740d2b029c7d", "job": "REV-DESIGN-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
