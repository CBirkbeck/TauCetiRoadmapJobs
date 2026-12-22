# Review of ArithmeticTensorProductFormulaPartIII (pull request #7833 at c84b58a)
**Verdict:** accepted

**Summary.** Accepted with no finding. The two rewritten one-element Checks (1.3 and 12.1, now at the split prime 5 of ℚ(i)) are correct and do separate the weighted sum from the unweighted one, and 3.2 no longer lists LargeDeviations §6.1 as a supplier of a count it proves in its own route. The description's sentences on prerequisites and on the diff outside the folder are now right. No small correction and one format note remain, not blocking; four facts are left for the human reviewers.

## N01 — The module docstring's list of restated Part I definitions leaves out `mapData` and `powData`

Both restate the push-forward and the power of data of ArithmeticTensorProductFormula §3.1. The docstring of `Suggested.lean` (lines 20–24) presents `mapData` as this file's own and does not mention `powData`; README line 41 does the same. Adding both to the list, with §3.1, would make it complete.

## Previous findings

The previous report had no finding (no R item); its small corrections and its format note, at this head:

- C01 — repaired: the Needs line of 3.2 reads "§3.1; ArithmeticTensorProductFormula §§2.3 and 3.2; Tau Ceti `TauCeti.softMaximum`"; the Dependencies sentence, the Summary and the contracts no longer name LargeDeviations; route step 2 keeps the comparison.
- C02 — repaired: the description now says "Prerequisites not on main: ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic, each added by an open pull request", and lists consumers and comparisons apart.
- C03 — repaired: the Validation paragraph now ends "outside the folder the diff has only the supplier additions named above: three new sections and the Lean declarations of two of them".
- N01 — not repaired: `Suggested.lean` is unchanged. Raised again as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.3 Check "One element" (clause 6) | ℚ(i), x = 2 + i; places ∞, (2+i), (2−i) | ∞: n = 1, ln√5 = 0.804719; (2+i): n = 1/2, ln(1/5) = −1.609438, term −0.804719; (2−i): 0. Sum 0; unweighted −0.804719 | holds | none |
| 12.1 Check "One element" | ℚ(i), x = (2 + i)/3; places ∞, (2+i), (2−i), 3 | ∞: ln(√5/3) = −0.293893; (2+i): (1/2)·ln(1/5) = −0.804719; (2−i): 0; 3 inert, n = 1: ln 3 = 1.098612. Sum 0; unweighted −0.804719 | holds | none |
| 3.2(i), Needs line | count of types, n = 2, \|I\| = 2; n = 0 | types (2,0), (1,1), (0,2): 3 ≤ (2+1)² = 9; one type ≤ 1. Injection into {0,…,n}^I proved in route step 2; no supplier used | holds | none |

The rows for the untouched statements stand as in the previous review, of `0bce930`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | ArithmeticTensorProductFormula §1.3 | yes, head d367250 of the pull request that adds it | yes: laws of the Gaussian width, translation invariance | |
| 1.3 | ArithmeticTensorProductFormula §2.3 | yes | yes: laws (1)–(6); law (3) P(L, aT) = charge\|a\| + P(L, T) gives the Check's values | |
| 3.2 | ArithmeticTensorProductFormula §2.3 | yes | yes: the laws without the direct-sum law | |
| 3.2 | ArithmeticTensorProductFormula §3.2 | yes | yes: expansions | |
| 12.1 | ArithmeticTensorProductFormula §2.3 | yes | yes: law (3) | |
| 12.1 | ArithmeticTensorPrices §2.1 | yes, main | yes: Σ_v n_v·log₂\|x\|_v = 0; its own Check has weight 1 at the ramified place of ℚ(i), the same convention | |

- Conventions recomputed for the changed Checks: README Conventions (n_v = [K_v : ℚ_p]/[K : ℚ], \|p\|_v = 1/p) give n = 1/2 and \|2 + i\| = 1/5 at the place 2 + i; `weight` and `placeAbv` in `Suggested.lean` have the same normalisation.
- Route step 2 of 3.2 compares its count with the route of LargeDeviations §6.1 ("at most (n+2)^{|α|} types" for samples of size n + 1): found there on main, inside the route, as the sentence says.
- Description: ClassicalErgodicTheory, AmenableGroups, ArithmeticTensorPrices, PadicFunctionalAnalysis, ConvexAnalysisAndDuality, LargeDeviations, ProbabilisticAndMetricNumberTheoryPartII, AsymptoticSpectra and ConesOfRankKAndMonotoneFlows are on main, as it says; no sentence contradicts the head.
- Automatic checks: all passed. Dependency check: `depcheck: 78 roadmaps, 288 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8ad636a60614`. Targeted build and supplier-gap check: passed. No file changed outside the folder since `0bce930`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only four `declaration uses sorry` warnings (lines 264, 286, 494, 509); the file is unchanged since the previous review, so its signatures and the one-tactic probe stand.
- Seeded sample: none of the fifteen sampled targets lies in a changed passage; they stand as verified at `0bce930`. Fingerprints: no unit changes.
- Filed text: 3 sections compared (the changed passages of 1.3, 3.2 and 12.1); departures: none. The filed Needs of the recognition section names LargeDeviations §6.1 for the count of types; that section does not state the count, so the head proves it in the route and keeps the roadmap named there as a comparison (corrected: C01 of the previous review).

Overlap check: read ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorPrices as in the previous review; the change adds no object, so ownership is as stated there (6.1 and 3.2 owned here, cited by Part II); nothing else shared.

Source independence: changed passages only: 2 passages compared (the Checks of 1.3 and 12.1) with 1 source (OAI26lib, HeckeWeil/T/Defs.lean and Cloud/Arithmetic.lean); the numerical examples are the roadmap's own, none shared. Largest share OAI26lib, 102 of 121 locators; contents not compared again, no layer added, removed or reordered.

Research link: Layers 4–15 restate the OpenAI collection's (2026) formal route from a flat over ℚ to arithmetic tensor prices, which its manuscripts ACT (2026, Theorem A.1) and OAI26RHE (2026, Theorem 3.27) state on the way to the Riemann hypothesis for elliptic curves over ℚ. No refereed source states the headlines. Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and fit tests: the headlines 3.2(i), 8.1, 14.1, 15.3(d) and the notions anchor, thermal family, flat are carried by openai/math's Lean library. Field: number theory. No cited author or repository owner matches CBirkbeck.

## Not verifiable

- Whether the library's Rules.split, extract, anchor_exists and Anchor.thermal are closed terms: the library was read as text at 25d68c0, not built.
- The Summary's sentence that the collection's formal proofs of the three end goals take its modular prices as a hypothesis, and that the arithmetic statements enter order ≤ rank: those files of openai/math were not opened.
- The consumers' clause citations: Parts IV, V, VIII, IX and X were not read.
- The T2 routes of 5.3, 6.3, 10.1 and 13.2(i) were checked against the statements of the files they name, not their proofs.

## Source issues

- none

## For the human reviewers

- `CoeffField`, `IsCompatible`, `IsThermalFamily`, `IsAnchor`, `IsDominated` and `exists_isDominated_monoidHom` follow, field by field under new names, the Apache-2.0 library openai/math: lean/OAI/NumberTheory/HeckeWeil/T/Defs.lean, T/Exact/Anchor.lean and ExtendedRiemannHypothesis/Price/Envelope/Extract.lean.
- 15.3(d) and its Lean headline rest on ArithmeticTensorPricesPartII §8.4(d). The filed text (§2 Remark, board issue 40701) says nothing in this part uses that statement; the planar corollary was added after filing.
- The description names three prerequisites that are not on main (pull requests #7719, #6991, #7654), while its generated merge-order block says no open pull request must merge first.
- The filed text lists LargeDeviations §6.1 among the needs of the recognition section (3.2 here); the head proves the count of types in its route and names that section only as a comparison (README line 236).
