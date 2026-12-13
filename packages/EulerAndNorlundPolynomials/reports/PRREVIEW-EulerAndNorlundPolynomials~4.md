# Review of EulerAndNorlundPolynomials (pull request #4359 at bdd4dad)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 19 lines changed since 6fa3a41; the previous review had no finding, and its one small correction and three format notes are all repaired without a new problem (the two alternating-series lemmas now listed in 4.3 exist in Mathlib under those names, the 4.1 Check was recomputed to `10⁻¹⁰⁸`, and the 6.1 statement no longer carries the unused instance). There are one small correction, about the description, and one format note, neither blocking. For the human reviewers, as before: Roman and Comtet could not be read, and the scope, the author's two prior formalizations and two consumer lines in neighbouring roadmaps are theirs to judge.

## C01 — The description still describes the earlier head in two sentences

"recomputed every number in the Checks with scripts (sympy exact arithmetic; mpmath at 50 digits for the Fourier series, beta values and asymptotics)": the Check of 4.1 now reads "to `10⁻⁶⁰` (polylogarithm evaluation at 60 digits)", so a reader comparing the two finds different precisions for the Fourier series. "mpmath at 60 digits for the Fourier series and at 50 digits for the beta values and asymptotics" would agree with the README.

"the statements of Layers 5–6 carry `[BinomialRing K]`": `eulerZeroPowerSeries_mul_exp_add_one` (6.1) is now stated under `omit [BinomialRing K] in` and elaborates over a commutative ring `K` with `[Algebra ℚ K]` only. Adding "except the identity `G (eᵗ + 1) = 2` of 6.1, which uses no formal power" would make the sentence true.

## N01 — The same sentence stands in Conventions ("the statements of Layers 5–6 carry `[BinomialRing K]`", lines 95–96) and at the head of Layer 6 ("Throughout, `K` is a commutative `ℚ`-algebra with a `BinomialRing` structure", line 722), while the first statement of 6.1 no longer carries it. Nothing false follows (every commutative `ℚ`-algebra has the structure); "the statements that use a formal power" would be exact.

## Previous findings

- none: the previous report (at 6fa3a41) had no finding. Its other remarks, at this head:
- C01 (the factorization of 1.5 attributed to §24.12(ii)) — repaired: "the real and multiple zeros of `Eₙ` (DLMF §24.12(ii) and (iv), p. 594), of which 1.5 uses the factorization of (iv)", agreeing with the locator of 1.5.
- N01 (`B₁ = +1/2` "false at `n = 1`") — repaired: "false where `B₁` enters; the Checks of 3.2 and 7.1 record this".
- N02 (unused `[BinomialRing K]` on the 6.1 identity) — repaired: `omit [BinomialRing K] in` before the theorem; elaborated type `∀ {K} [CommRing K] [Algebra ℚ K], eulerZeroPowerSeries K * (PowerSeries.exp K + 1) = 2`.
- N03 (two *Needs:* lines omitting route inputs) — repaired: 6.2 lists "1.2, 6.1, 5.2"; 4.3 lists `Antitone.alternating_series_le_tendsto`, `Antitone.tendsto_le_alternating_series`, `Asymptotics.isEquivalent_of_tendsto_one`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.1 Fourier series, Check "to `10⁻⁶⁰`" | `n = 1, 2, 3`; `x = 0, 1/7, 1/4, 1/2, 5/6, 1`; both series; control `x = 3/2`, `n = 1` | exact Hurwitz-zeta evaluation at 110 digits: largest difference `1.2 × 10⁻¹⁰⁸`; control `−0.9689461462…` against `−2.9068384387…` | holds |
| 4.3 growth, bounds of the route | `n = 1` | `1 − 3⁻³ = 0.962963 ≤ β(3) = 0.968946 ≤ 1`; both `Antitone` lemmas and `Asymptotics.isEquivalent_of_tendsto_one` exist at the Mathlib pin | holds |
| 6.1 `G (eᵗ + 1) = 2` without `BinomialRing` | coefficients of `t⁰…t³` | `G = 1 − t/2 + t³/24`; product `2, 1 − 1, 1/2 − 1/2, 1/6 − 1/4 + 1/12` = `2, 0, 0, 0` | holds |
| 6.2 order `1` through the expansion at `0` of 1.2 | `n = 1, 3` | `∑ (n choose k) E_k(0) x^{n−k}` gives `x − 1/2` and `x³ − (3/2)x² + 1/4 = E₃` | holds |
| Conventions, `B₁ = +1/2` | 3.2 at `n = 0` | with `B₁ = +1/2`: `E₀(0) = −2(2 − 1)(1/2) = −1`, against `1` | sentence true |

The rows of the untouched statements stand as in the previous review, of 6fa3a41.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | ClassicalArithmeticCompletion §2.4 | yes (main) | yes | signed Euler numbers `(−1)^{n/2} E_n`, zero at odd `n`; `eulerNumber` only |
| Scope | AnalyticCombinatoricsSingularityAnalysis §2.1 | yes (main) | yes | coefficients polynomial in `α`; named as not used |
| Scope | AsymptoticExpansions §1.4 | yes (main) | yes | complex powers of series with their rules; named as not used |

- Source locators checked against the text: 1 in the changed passages (DLMF §24.12(ii) and (iv)), as read in the previous review (DLMF §24.12 line 434 for the factorization); the seeded sample falls in changed passages only at 4.1 and 4.3, whose locators (24.8.4, 24.8.5, 24.11.3) are unchanged.
- Library declarations opened at the pin: `Antitone.alternating_series_le_tendsto`, `Antitone.tendsto_le_alternating_series` (`Mathlib/Analysis/SpecificLimits/Normed.lean`), `Asymptotics.isEquivalent_of_tendsto_one` (`Mathlib/Analysis/Asymptotics/AsymptoticEquivalent.lean`).
- Cross-roadmap citations resolved: 3 (the rows above); the two new link targets, `../AnalyticCombinatoricsSingularityAnalysis/README.md` and `../AsymptoticExpansions/README.md`, exist on main.
- Dependency check output: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder against main.
- Elaboration: `Suggested.lean` elaborates at the pins with 49 `sorry` warnings and nothing else; `#check @eulerZeroPowerSeries_mul_exp_add_one` on a scratch copy gave the type quoted above. No other declaration changed.
- Automatic checks: all passed at this head; none set aside.

Overlap check: read FiniteOperatorCalculus, StirlingLahAndBellNumbers, BellPolynomialsAndRiordanArrays, SpecialFunctionsOrthogonalPolynomialsGeneral, AsymptoticExpansions as in the previous review; the change adds no object and no layer, and the owners stand as recorded there: `IsSheffer` and the orthogonality vocabulary (SpecialFunctionsOrthogonalPolynomialsGeneral), Appell sequences in general (FiniteOperatorCalculus), formal powers (Tau Ceti `PowerSeries.binomialPow`), Stirling numbers and factorial-power coefficients (StirlingLahAndBellNumbers), zigzag and Euler numbers (ClassicalArithmeticCompletion). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 1 passage compared with 1 source (the "Beyond" bullet against DLMF §24.12), none shared; largest share DLMF, 46 of 74 locators in the layers; the diff adds, removes or reorders no layer, so the contents were not compared again (independent, as in the previous review). Roman and Comtet were not readable.

Research link: The README names no research article. Its targets are the classical identities of Dilcher's DLMF chapter 24 (2010) and the higher-order polynomials of Nörlund (1924, as DLMF §24.16 cites) and Roman (1984); the named use is the "Beyond" item of SpecialFunctionsOrthogonalPolynomialsGeneral. Rests on the README and DLMF §24.16.

## Not verifiable

- Roman, *The Umbral Calculus*, §4.2.2–4.2.3, pp. 93–106 (23 locators) and Comtet, *Advanced Combinatorics* (5 locators): no legal copy, as in the previous review; none is in a changed passage.
- The printed page 594 of the NIST Handbook for §24.12: the section was read in the online DLMF, which has no pages.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's sources are a handbook chapter (DLMF 24) and two monographs (Roman 1984, Comtet 1974); it names no research article, and its "Downstream consumers" section says no roadmap on main consumes it.
- **Licence.** The README's "Prior formalization" lists lean-COMB and lean-DLMF, both by the pull request's author and stated there as Apache-2.0; several `Suggested.lean` names coincide with names it lists (`bernoulli_eq_sum_stirlingSecond`, `sum_stirlingFirst_mul_bernoulli`, `euler_eq_bernoulli`). The repositories were not opened.
- **Not tested.** Roman's and Comtet's texts could not be read: Layers 5 and 6 carry 23 locators into Roman §4.2.2 and §4.2.3, in that order, and neither their wording nor their arrangement was compared with it.
- **Neighbouring roadmaps.** On main, `TauCetiRoadmap/FormalLagrangeInversion/README.md` (Downstream consumers) says this roadmap carries a verbatim copy of `powOf`, and `TauCetiRoadmap/StirlingLahAndBellNumbers/README.md` says its 7.1 uses §1.3; at this head neither holds (Tau Ceti declarations are used instead).
