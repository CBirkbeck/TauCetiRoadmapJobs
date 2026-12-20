<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40489#issuecomment-7892693601 -->
Red team round 1 pass a (claude) of 302deb1

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails for three headlines: the tent criterion (3.4, 4.2), the equivalence (5.5) and the symmetric-power statement (6.3) are carried only by OAI26RHE, an unrefereed preprint; the one file of its Lean library read here defines the completion and the hypothesis but no tent sum, so maintainers' decision 1 is not shown to cover them. Layer 5's formulas rest on refereed work: Mestre, Compositio Math. 58 (1986), read on Numdam; Suzuki, Int. J. Number Theory 21 (2025), and Bober, ANTS X (2013), venues from the manifest.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 19 passages compared with 5 sources, none shared beyond formulas and standard names; largest share OAI26RHE, 22 of 33 locators; contents compared with OAI26RHE: independent (the roadmap uses its Sections 1.1–1.2 and 11.3–11.5; Layers 2, 3 and 5 have no counterpart among its sections, and the source proves its explicit formula before the deduction, the roadmap after).

**Research link:** Layers 4 and 6 are the deduction of Theorems 1.1 and 1.3 of OpenAI (2026) from its bound (1.2); Layer 5 is the explicit formula of Mestre (1986) and the second primitive of Suzuki (2022, published 2025), which Bober (2013) uses to bound analytic ranks. Rests on the README and on the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the tent criterion, the equivalence and the symmetric-power statement are carried only by an unrefereed preprint; its Lean file read here holds no tent sum. No finding: I read every line of `README.md` and `Suggested.lean`, recomputed every Check and every displayed formula, opened every cited supplier section and every cited library declaration at the pins, and opened every source locator. I found no false statement, no missing hypothesis, no unowned prerequisite and no upward dependency. There are four small corrections and four format notes, none blocking.

## C01 — The existence clause of 2.1 and the first bullet of 2.2 prove again what RankAndOrderOfVanishingForRationalEllipticCurves §§2.2 and 5.2 state, and the README says it does not use them

A reader finds two owners for one object. RankAndOrderOfVanishingForRationalEllipticCurves is earlier in the merge order (it is a design on the board). Its §2.2 states that an entire extension of `E.LSeries` from `Re s > 3/2` exists and is unique, obtained from the completed function of EllipticCurveModularity Layer R29.6 by dividing by `N^(s/2)(2π)^(−s)Γ(s)`; its §5.2 takes an entire `Λ` with `N ≥ 1`, `w = ±1`, the relation with `E.LSeries` and `Λ(s) = wΛ(2 − s)`, and proves `Λ = N^(s/2)(2π)^(−s)Γ(s)L` on `Re s > 0` and "`L` zero-free on `Re s > 1` exactly when every zero of `Λ` has real part `1`". The existence route of 2.1 (lines 236–242) and the route of the first bullet of 2.2 (lines 278–282) are these two arguments. The paragraph "Stated by RankAndOrderOfVanishingForRationalEllipticCurves, and not used above" (lines 1037–1047) records the overlap and leaves both proofs in place.

What this roadmap alone states is the named predicate with level and sign, the uniqueness of level and sign, reality, the trivial zeros, and the hypothesis read as a meromorphic order of `Λ`. The smallest change: in the existence route of 2.1 and in the route of the first bullet of 2.2, cite `RankAndOrderOfVanishingForRationalEllipticCurves §§2.2 and 5.2` for the two steps, add them to the two `*Needs:*` lines and to the Dependencies paragraph of Layer 2, and move that roadmap from "not used above" to the supplier contracts. If the author prefers not to depend on a roadmap that is still a design, the paragraph at lines 1037–1047 would say so in one sentence.

## C02 — Section 2.3 says it belongs with ZerosOfLFunctions Layer 3, and ZerosOfLFunctions is a roadmap on main, so the general statement is in the wrong folder

The statement of 2.3 for an arbitrary cusp form on an arithmetic subgroup is not special to elliptic curves; the section's own sentence (lines 324–325) and the scope paragraph (lines 988–989) say it belongs beside ZerosOfLFunctions §3.1. `TauCetiRoadmap/ZerosOfLFunctions/README.md` is on main, and its Layer 3 ends with `### 3.5 Completed growth on fixed vertical strips`, followed by `### Examples`. A statement that belongs to a roadmap on main is added to it, at the end of its layer, rather than stated in the consumer with a pointer.

The smallest change: move the general statement (the bound for `CuspForm.frickeCompletedL f N`, its route and its two general Checks) to a new unit `### 3.6` at the end of ZerosOfLFunctions Layer 3, recorded in `additions.json` with that supplier; keep in 2.3 only the consequence for completions of `E` (the last sentence of its first paragraph, with the 11a1 Check), citing `ZerosOfLFunctions §3.6`; and replace "2.3" by that citation in 5.4. Nothing in the mathematics changes: I checked the route against the pins (`IsStrongFEPair.orderLE_Λ` asks for stretched-exponential decay of both kernels; `CuspForm.frickeCompletedL_eq_cpow_mul_Λ` has the factor `N^(s/2)`; `TauCeti.orderLE_cpow_mul`, `TauCeti.OrderLE.mul`, `TauCeti.OrderLE.comp_mul_add` exist with the shapes used), and no roadmap or pinned file already states the result.

## C03 — The summary credits RiemannHypothesisStatementsAndConsequences and Tau Ceti with Hadamard factorization and with the growth of completed L-functions of cusp forms; neither attribution is what the body says

In the paragraph on neighbours (lines 39–41) a reader looks for the cusp-form growth statement in a supplier and finds it nowhere: it is this roadmap's 2.3, and the pinned Tau Ceti has only the growth of a strong functional-equation pair (`IsStrongFEPair.orderLE_Λ` in `TauCeti/NumberTheory/LSeries/MellinGrowth.lean`), as the scope paragraph says at lines 1024–1025. Hadamard factorization at order one is ZerosOfLFunctions §5.5, as line 1019 says. Reword the clause to "ZerosOfLFunctions, RiemannHypothesisStatementsAndConsequences and Tau Ceti the L-function records, their Riemann hypothesis, Hadamard factorization, Laplace transforms and the growth of strong functional-equation pairs".

## C04 — The third Check of 5.6 gives `c(1) = 0` as the reason for `R(0) = 0`; the ramp sum vanishes at `0` for every sequence

At line 816 the reason misleads a reader about where `c(1) = 0` enters. `R[a](0) = Σ_n a(n) max(−log n, 0)`, and every term is `0`, the term `n = 1` included (`max(0, 0) = 0`); 3.1 states this as "`R[a]` is `0` on `(−∞, 0]`" with no hypothesis. Write "`R(0) = 0` (3.1)".

## N01 — Four citations in the scope list are written "there"

"§3.3 there" (line 1011), "Layer R29.4 there" and "Layer R29.6 there" (lines 1015–1016), "§13.13 there" (line 1032). This roadmap has a section 3.3 of its own, so the first reads as a self-citation. Write the roadmap's name before each.

## N02 — "in an open pull request" at line 994 is process wording

"No roadmap on main or in an open pull request states these" would read "No other roadmap states these".

## N03 — The Check of 5.5 names EllipticCurvePeriodsAndModularParametrizations §3.4, and neither the `*Needs:*` line of 5.5 nor the Dependencies paragraph of Layer 5 marks it

The Checks of 4.3 and 5.4 that use a supplier are marked "used by the Check only" in their Dependencies paragraphs (lines 569–570 and 858–859); 5.5 would take the same half-sentence.

## N04 — Section 2.3 carries no source locator

OAI26RHE, proof of Lemma 11.13, p. 973, sketches the same bound for the newform of `E` (Mellin integral split at height one, growth `exp(O((1 + |z|) log(2 + |z|)))`); it could be cited for the elliptic consequence.

## Declarations of `Suggested.lean` and README targets

I ran no Lean (this pass is read-only). Each signature was read with its binders as written and set beside the README statement; no declaration relies on a section `variable`, so nothing can be lost.

| declaration (README) | context | instances and values | result |
|---|---|---|---|
| `frobeniusPowerSum` (1.1) | explicit binders, DVR `R`, fraction field `F` | `P = (1 − αX)(1 − βX)`: `−XP′/P = Σ(α^j + β^j)X^j`, coefficient `0` at `j = 0`; 11a1 at `2`: `(−2, 0, 4, −8)`; Mathlib `localPowerSeries = invOfUnit P 1` | sign and index right |
| `ellipticVonMangoldt` (1.2) | `K` number field | nested `finsum`: for fixed `v` finitely many `j`, finitely many `v` with a `j`; `n = 0, 1`: empty, value `0`; `ℚ(√17)`, `n = 2`: `−4 log 2`; `ℚ(√5)`, `n = 16`: `−16 log 2` | finite supports, values match |
| `IsEllipticCompletion` (2.1) | `N : ℕ`, `w : ℂ` | `N = 0`: `(L, 0)` satisfies all fields but `level_pos`; relation on all of `ℂ` would force `Λ(0) = 0 ≠ wN(2π)^(−2)L(E, 2)` | `level_pos` and `0 < re s` both needed, both present |
| `EllipticRiemannHypothesis` (2.2) | — | zero of `Λ` as positive order; `L` has zeros at `0, −1, …` so the statement on `L` would be false | reads `Λ` |
| `tent`, `tentKernel`, `tentSum`, `rampSum` (3.1) | — | `K_h(0) = h² = ∫τ_h`; `K_h(it) = (2 sin(ht/2)/t)²`; index `n = 0` excluded; `τ_h(x) = (x+h)₊ − 2x₊ + (x−h)₊` at `0`: `h` | match |
| `meromorphicOrderAt_eq_zero_of_integrableOn_tentSum` (3.4) | `0 ≤ σ₁ ≤ σa` | `a = ±Λ(n)/√n`: `T ~ ±K_h(1/2)e^(d/2)`, hypothesis fails at `σ₁ < 1/2`, `ζ(z + 1/2)^(±1)` has a pole or zero at `1/2`; `a = 0`: constant `F` | true; two-sided hypothesis needed |
| `ellipticRiemannHypothesis_of_integrableOn_tentSum` (4.2) | `[E.IsElliptic]` | 3.4 with `a(1) = Λ_E(1) = 0`, `σa = 1/2`, `σ₁ = 0`, `F(z) = L(1 + z)` | follows per completion |
| `…_numberField` (4.3) | `[W.IsElliptic]` | `F = W.LSeries` on an open half-plane, so analytic and nonzero there (supplier §3.2) | hypotheses of 3.4 met |
| `IsEulerSum` (5.1) | — | `ne_zero` forces summability of `d.coeff` on `Re s > 1` (a non-summable `LSeries` is `0`); `ζ`: `c = Λ`, `Λ(1) = 0` | not vacuous |
| `hasSum_tentSum_of_isEulerSum` (5.2) | `0 < h ≤ x` | `ζ`: `+K_h(1/2)e^(x/2)` from the pole; second difference of `Ax + B` vanishes for `x ≥ h`; `|K_h(u)e^(ux)| ≤ 4/|u|²` for `Re u ≤ 0`, `x ≥ h` (three exponentials of modulus `≤ 1`) | sign and range right |
| `generalizedRiemannHypothesis_of_integrableOn_tentSum` (5.3) | shifts `≥ −1/2` | hypotheses are those of the pinned `…_iff_zeroFreeRightOf_continuedL_of_shifts` (`hfe`, `Meromorphic d.completed`, `hR`, `hC`) plus those of 3.4 | covered |
| `tfae_generalizedRiemannHypothesis_tentSum` (5.3) | `polarOrder = 0`, `OrderLE … 1` | `ζ`: (i) is RH, (ii) fails (pole); shift `−1/2`: centre order `r₀ + 1`; under (i) every `ord_w ≥ 0` with `Re w ≤ 1/2` | hypotheses needed and present |
| `tfae_ellipticRiemannHypothesis_tentSum` (5.5) | — | order of the four items equals the README's | match |
| `exists_norm_tentSum_add_le_of_ellipticRiemannHypothesis` (5.5) | `∃ C, ∀ h, ∀ x ≥ h` | pair `±iu`: `(4/u²)(1 − cos uh)cos ux`, `≤ 8/u²`; trivial: `K_h(−n)e^(−nx) ≤ e^(−n(x−h))/n²`; total `8Σm_u/u² + π²/6` | constant independent of `h` |
| `exists_norm_neg_rampSum_sub_le_of_ellipticRiemannHypothesis` (5.7) | `x ≥ 0` | `−κ = −½ log N + log 2π − ψ(1) = log(2π/√N) + γ`; 11a1: `1.837877 − 1.198948 + 0.577216 = 1.216145`; consistent with the second difference giving 5.5 | match |

Headline theorems: 3.4, 4.2, 4.3, 5.2, 5.3, 5.5, 5.7 are stated; 6.3 is named in the module docstring as not statable, with the missing carrier. No declaration is padding: each definition is used by a stated theorem, and no theorem follows from another by one step (the implication of 5.3 has strictly weaker hypotheses than the equivalence).

Further README values recomputed: point counts of 11a1 over `𝔽_2, 𝔽_4, 𝔽_8, 𝔽_16` are `5, 5, 5, 25`; Newton's identity `2c_2 = a_1c_1 + a_2c_0 = 4`; `θ_2 = 3π/4`; `a_5(y² = x³ − x) = −2` by counting `8` points; `K_(log 2)(1/2) = 16 sinh²((log 2)/4) = 0.4853`; squares bound `2h(log 4)e^h`; `220 = 11·4·5` and `173.25 = 11·3.5·4.5`; `11^(1/4) = 1.821`; `b_2(2) = 1` for 11a1; `b_4(3) = 1` for `y² = x³ − x`; the uniqueness identity `w′(N′/N)^(s/2) = w(N′/N)^(1 − s/2)`; the functional equation of `d_E` from reality and `w = ±1`; `A₀ = −conj A₀`; the inverse transform `1/(uz(z − u)) ↔ (e^(ux) − 1)/u²`.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EllipticCurves Layer 3 | yes | yes | Hasse bound and the zeta function of `E/𝔽_q` |
| 1.1 | EllipticCurves Layer 4 | yes | yes | reduction types |
| 1.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | Euler product and nonvanishing on `Re s > 3/2`, every number field |
| 1.2 | EllipticCurveModularity Layer R29.6 | yes | yes | coefficient summability; quadratic base change factorization (Check) |
| 1.3 | EllipticCurveModularity Layer R29.4 | yes | yes | local polynomial over the completion equals the one over `ℤ_p` |
| 2.1 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | nonvanishing |
| 2.1 | EllipticCurveModularity Layer R29.3 | yes | yes | the attached newform, integer coefficients |
| 2.1 | EllipticCurveModularity Layer R29.4 | yes | yes | level equals conductor, all coefficients |
| 2.1 | EllipticCurveModularity Layer R29.6 | yes | yes | entire `N^(s/2)(2π)^(−s)Γ(s)L(E, s)`, sign `±1`; 11a1 sign `+1` |
| 2.2 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | `ZeroFreeRightOf`, conjugation and translation clauses |
| 2.3 | ZerosOfLFunctions §3.1 (placement sentence) | yes | yes | heading and subject as described; see C02 |
| 4.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | |
| 4.2 | EllipticCurveModularity Layer R29.6 | yes | yes | |
| 4.3 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | |
| 4.3 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes | yes | `IsContinuation` on convex open domains |
| 5.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes | uncompleted form under shifts `≥ −1/2`, with the same hypotheses |
| 5.4 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | translation clause |
| 5.4 | LFunctions Layer 0 | yes | yes | the translation carries `N^(−w/4)`, matching `2N^(−1/4)Λ(s + 1/2)` |
| 5.4 (Check) | ZerosOfLFunctions §2.4 | yes | yes | `N(‖s + 1/2‖ + 3)(‖s + 3/2‖ + 3)` at `k = 2` |
| 5.5 | EllipticCurveModularity Layer R29.6 | yes | yes | |
| 5.5 (Check) | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes | orders `0` and `1` for 11a1 and 37a1 |
| 6.1 | ModularityAndLanglandsExtensions §4.17 | yes | yes | Weil–Deligne factors at all primes |
| 6.2 | ModularityAndLanglandsExtensions §4.17 | yes | yes | `n = 1` and `n = 2` Checks as quoted |
| 6.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes | |
| 6.3 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes | states `RiemannHypothesis` as a theorem; see the human reviewers' section |

The citations in the scope section also resolve: PositivityOfDirichletSeriesWithKernels Layer 6; GeneralizedRiemannHypothesisFromWindowBounds Layers 1–3; RiemannHypothesisStatementsAndConsequences §§8.4a and 9.5; ZerosOfLFunctions §§0.1, 5.5, 8.4 and Layer 0; AnalyticNumberTheoryPartI §1.8; ArithmeticDirichletSeriesPartII §0.1; EllipticCurves §7.2; ModularityAndLanglandsExtensions §4.13; ModularityAndLanglandsExtensionsPartII §§13.13 and 14.6; SatoTateGroups §§10.6–10.7; RankAndOrderOfVanishingForRationalEllipticCurves §§2.1, 2.2, 5.2 (in its design on the board).

Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Verified sound

- 18 declarations read, each against its README statement; 23 numbered sections read in full, with every Check (60 bullets) recomputed or, where a Check states a reason rather than a value, reasoned through.
- 55 of the library names of the supplier contracts found at the pins (Mathlib and Tau Ceti) by search, under the names and in the files the contracts give; the remaining ones are basic Mathlib notions (`LSeries`, `logDeriv`, `MeromorphicOn`, `Polynomial.derivative` and the like) that I did not search one by one. Definitions read in full: `HasDirichletAgreement`, `HasMeromorphicContinuation`, `HasFunctionalEquation`, `continuedL`, `entireCompletion`, `GeneralizedRiemannHypothesis`, `NormalizationTranslation`, `frickeCompletedL`, `OrderLE`, `HasLaplace`, `WeierstrassCurve.localPolynomial`, `LFunction`.
- 25 supplier citations on `*Needs:*` lines and in Checks, each opened and compared with its use (table above); 18 further ones in the scope section resolved to a section of that number and subject, of which I read the text of RankAndOrderOfVanishingForRationalEllipticCurves §§2.1, 2.2, 5.2, ModularityAndLanglandsExtensionsPartII §§13.13 and 14.6, AnalyticNumberTheoryPartI §1.8 and ZerosOfLFunctions §§0.1, 3.1, 5.5, and the headings only of the rest.
- 31 source locators opened: OAI26RHE (22), OAI26lib (the three in `Arithmetic.lean`), Mes86 (2), Bob13 (3), Suz22 (2). The rectangle form quoted in 5.3 was recomputed: with `I = (0, h)`, `J = (x, x + h)`, `x ≥ 0`, `h ≤ log 2`, `K_E[I, J] = −T_(E,h)(x)`, and (11.9) gives `−rh²` with the sign of 5.5. Mestre's conditions (i)–(iii) hold for a shifted tent (compact support, continuous, piecewise linear).
- Ownership by object: no roadmap on main, no board package and no open head I could read (SelbergClassZeros included) states tent sums, Euler sums of a record, the elliptic logarithmic derivative, or the finite order of `frickeCompletedL`. The only overlap is C01.
- Supplier addition record: `additions.json` holds one record, this roadmap's own section 2.3, whose id and title match the heading.

## Not verifiable

- OAI26lib `RankCircuits/Analytic/HW/Radial.lean` (`IsLFunction.unique`, `IsCompletion.zero_iff`), cited in 2.1 and 2.2: only `Arithmetic.lean` is among the texts held; the two names were not opened.
- The venues of Bob13 and Suz22: read from the manifest and, for Bob13, from the citation of its published pages in OAI26RHE p. 3; not from the publishers' pages. The numbering of the published Suz22 was not compared with arXiv v2 (the README cites the arXiv version).
- Whether the declarations elaborate: no Lean was run in this pass.

## Source issues

- none

Source independence: 19 passages compared with 5 sources, none shared beyond formulas and standard names; largest share OAI26RHE, 22 of 33 locators; contents compared with OAI26RHE: independent (the roadmap uses its Sections 1.1–1.2 and 11.3–11.5; Layers 2, 3 and 5 have no counterpart among its sections, and the source proves its explicit formula before the deduction, the roadmap after).

Research link: Layers 4 and 6 are the deduction of Theorems 1.1 and 1.3 of OpenAI (2026) from its bound (1.2); Layer 5 is the explicit formula of Mestre (1986) and the second primitive of Suzuki (2022, published 2025), which Bober (2013) uses to bound analytic ranks. Rests on the README and on the sources read.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for three headlines: the tent criterion (3.4, 4.2), the equivalence (5.5) and the symmetric-power statement (6.3) are carried only by OAI26RHE, an unrefereed preprint; the one file of its Lean library read here defines the completion and the hypothesis but no tent sum, so maintainers' decision 1 is not shown to cover them. Layer 5's formulas rest on refereed work: Mestre, Compositio Math. 58 (1986), read on Numdam; Suzuki, Int. J. Number Theory 21 (2025), and Bober, ANTS X (2013), venues from the manifest.

## For the human reviewers

- **Scope.** Field: number theory. Headlines 3.4, 4.2, 5.5 and 6.3 have OAI26RHE (OpenAI, 2026, not refereed) as their only source; `Arithmetic.lean` of its library holds no tent sum. Does decision 1 cover them?
- **Scope.** No cited author or repository owner matches the pull request's author; the equivalence of 5.5 is this roadmap's own derivation from Mes86, Suz22 and OAI26RHE Lemma 11.13.
- **Scope.** The second bullet of 6.3 uses `RiemannHypothesis` as a theorem, citing GeneralizedRiemannHypothesisFromWindowBounds §5.2 on main; the first bullet does not use it.
- **Licence.** `IsEllipticCompletion.completed_eq` and `EllipticRiemannHypothesis` in `Suggested.lean` agree in expression and binder names (`L Λ`, `N`, `w`) with `HW.IsCompletion` and `HW.EllipticRH` of openai/math, `lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean`; the manifest records Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "302deb13cfd1bf40e1568cf058270469a51d4ded", "job": "RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
