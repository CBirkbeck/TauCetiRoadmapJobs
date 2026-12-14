# Review of EulerAndNorlundPolynomials (pull request #4359 at 98d2c27)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 10 lines changed since bdd4dad; the previous review had no finding, and its one small correction (two sentences of the description) and its one format note (the `BinomialRing` sentences in Conventions and at the head of Layer 6) are both repaired without a new problem. There are no small corrections and no format notes. For the human reviewers, as before: Roman and Comtet could not be read, and the scope, the author's two prior formalizations and two consumer lines in neighbouring roadmaps are theirs to judge.

## Previous findings

- none: the previous report (at bdd4dad) had no finding. Its other remarks, at this head:
- C01 (two sentences of the description) — repaired: "mpmath at 60 digits for the Fourier series and at 50 digits for the beta values and asymptotics"; "carry `[BinomialRing K]`, except the identity `G (eᵗ + 1) = 2` of 6.1, which uses no formal power".
- N01 (the `BinomialRing` sentences) — repaired: Conventions, "the statements of Layers 5–6 that use a formal power carry `[BinomialRing K]`"; Layer 6, "with a `BinomialRing` structure (Conventions) in the statements that use a formal power".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 6.1 `G (eᵗ + 1) = 2`, stated without `BinomialRing` (the statement the changed sentences are about) | coefficients of `t⁰…t³` | `G = 1 − t/2 + t³/24`; product coefficients `2`, `1 − 1 = 0`, `1/2 − 1/2 = 0`, `1/6 − 1/4 + 1/12 = 0` | holds; no formal power occurs |
| 6.1 order `−1`, `2 G^{−1} = eᵗ + 1` (uses a formal power, carries the instance) | coefficients of `t⁰, t¹, t²` | `G^{−1} = 1 + t/2 + t²/4 + …`; `2 G^{−1} = 2 + t + t²/2`, against `eᵗ + 1 = 2 + t + t²/2` | holds |
| Conventions and Layer 6: "the statements that use a formal power carry `[BinomialRing K]`" | every declaration of Layers 5–6 in `Suggested.lean` | 2 of them have no `BinomialRing K` in their elaborated type (`eulerZeroPowerSeries`, `eulerZeroPowerSeries_mul_exp_add_one`), and neither mentions `PowerSeries.binomialPow`; `norlundPolynomial` is over `ℚ` | sentence true |

The rows of the untouched statements stand as in the previous review, of bdd4dad.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (the bullet on formal powers) | FormalLagrangeInversion §1.1 | yes (main) | yes | "1.1 Formal powers", `powOf f a = exp(a • logOf f)`; named as the same object over a `ℚ`-algebra, not used as a supplier |

- Source locators checked against the text: 0; the changed sentences carry none. The seeded sample falls in a changed passage only at the head of Layer 6 (before 6.1), whose locators (Roman §4.2.3) are unchanged and not readable.
- Library declarations opened at the pin: `PowerSeries.binomialPow` and its `[BinomialRing R]` variable block (`TauCeti/RingTheory/PowerSeries/Binomial.lean`).
- Cross-roadmap citations resolved: 1 (the row above).
- Dependency check output: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder against main.
- Elaboration: `Suggested.lean` elaborates at the pins with 49 `sorry` warnings, the output of its `#check` lines and no error. The file did not change since bdd4dad.
- Automatic checks: all passed at this head; none set aside.
- The description was read against this head: its counts (49 admitted declarations, 6 owned definitions), suppliers and the two repaired sentences agree with the files.

Overlap check: read FiniteOperatorCalculus, StirlingLahAndBellNumbers, BellPolynomialsAndRiordanArrays, SpecialFunctionsOrthogonalPolynomialsGeneral, AsymptoticExpansions as in the previous review; the change adds no object and no layer, and the owners stand as recorded there: `IsSheffer` and the orthogonality vocabulary (SpecialFunctionsOrthogonalPolynomialsGeneral), Appell sequences in general (FiniteOperatorCalculus), formal powers (Tau Ceti `PowerSeries.binomialPow`), Stirling numbers and factorial-power coefficients (StirlingLahAndBellNumbers), zigzag and Euler numbers (ClassicalArithmeticCompletion). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 2 passages compared (the Conventions sentence and the opening sentence of Layer 6), which restate no source, none shared; largest share DLMF, 46 of 74 locators in the layers; the diff adds, removes or reorders no layer, so the contents were not compared again (independent, as in the previous review). Roman and Comtet were not readable.

Research link: The README names no research article. Its targets are the classical identities of Dilcher's DLMF chapter 24 (2010) and the higher-order polynomials of Nörlund (1924, as DLMF §24.16 cites) and Roman (1984); the named use is the "Beyond" item of SpecialFunctionsOrthogonalPolynomialsGeneral. Rests on the README and DLMF §24.16.

## Not verifiable

- Roman, *The Umbral Calculus*, §4.2.2–4.2.3, pp. 93–106 (23 locators) and Comtet, *Advanced Combinatorics* (5 locators): no legal copy, as in the previous review; none is in a changed sentence.
- The printed page 594 of the NIST Handbook for §24.12: the section was read in the online DLMF, which has no pages.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's sources are a handbook chapter (DLMF 24) and two monographs (Roman 1984, Comtet 1974); it names no research article, and its "Downstream consumers" section says no roadmap on main consumes it.
- **Licence.** The README's "Prior formalization" lists lean-COMB and lean-DLMF, both by the pull request's author and stated there as Apache-2.0; several `Suggested.lean` names coincide with names it lists (`bernoulli_eq_sum_stirlingSecond`, `sum_stirlingFirst_mul_bernoulli`, `euler_eq_bernoulli`). The repositories were not opened.
- **Not tested.** Roman's and Comtet's texts could not be read: Layers 5 and 6 carry 23 locators into Roman §4.2.2 and §4.2.3, in that order, and neither their wording nor their arrangement was compared with it.
- **Neighbouring roadmaps.** On main, `TauCetiRoadmap/FormalLagrangeInversion/README.md` (Downstream consumers) says this roadmap carries a verbatim copy of `powOf`, and `TauCetiRoadmap/StirlingLahAndBellNumbers/README.md` says its 7.1 uses §1.3; at this head neither holds (Tau Ceti declarations are used instead).
