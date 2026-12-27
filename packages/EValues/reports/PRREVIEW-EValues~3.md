# Review of EValues (pull request #9237 at c5db24f)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review, the false intermediate statement in the route for products (§5.1), is repaired, and the new route is correct for finite `P` and `Q`, including the case where the second numeraire is infinite almost everywhere. The completed route of §3.2 and the added locators were checked against the sources and hold. There is one small correction and two format notes, none blocking. The reuse policy for Statlib is still for a human to read.

## C01 — The exchange of integrals in the route of §5.1 uses that the numeraires are positive almost everywhere, which the route does not say

The route (README line 453) writes `∫⁻ Z/(X* Y*) d(P.prod Q) = ∫⁻ W/X* dP` with `W(x) = ∫⁻ Z(x, y)/Y*(y) dQ(y)`. With the conventions of the README the integrands differ at a point where `X* = 0` and `Y* = ∞`: there `Z/(X* Y*) = Z/0 = ∞` for `Z > 0`, while `(Z/Y*)/X* = 0/0 = 0` (and symmetrically for `X* = ∞`, `Y* = 0`). The equality of the integrals holds because `X* > 0` `P`-almost everywhere and `Y* > 0` `Q`-almost everywhere (§3.1 target 3); off these null sets `(X* Y*)⁻¹ = X*⁻¹ Y*⁻¹`. A clause "since both numeraires are positive almost everywhere" would spare an implementer the search.

## N01 — `Suggested.lean` imports the `Suggested.lean` of another roadmap

Unchanged since the previous review: the file takes `erealIntegral` and the actions on `EReal` from the module of FDivergencesAndStatisticalInformation. Once the pinned Tau Ceti has the integral, import it from there.

## N02 — The README still gives instructions to contributors

"Take code from it", "Almost all of this roadmap is already formalized" (lines 29–31) and "Name the source files in the pull request description as well" (line 569) are not timeless. The provenance table can stay as a statement of where each section is formalized and under which licence.

## Previous findings

- R01 — repaired: "`W(x) = ∫⁻ Z(x, y)/Y*(y) dQ(y)` satisfies `∫⁻ W dμ ≤ c` … If `c > 0`, `W/c` is an e-variable for `S`; if `c = 0`, `Y*` is infinite `Q`-almost everywhere and `W = 0`."
- C01 — repaired: the Conventions say "the `erealIntegral` of FDivergencesAndStatisticalInformation §5.1"; "From Tau Ceti" says the file "is not in the version of Tau Ceti that `Suggested.lean` is compiled against".
- C02 — repaired: the route now bounds the quotients below by `U(δ) − b` for `Y ≥ δ`, obtains the integrability of `U'(X) X` from `Y = 1`, and passes to a general `Y` by Fatou's lemma.
- C03 — repaired: locators at §1.2, §1.4, §3.1 (targets 2 and 4), §3.2, §4.1, §4.2; the paragraph on Definition 2.1 states the two conventions and why they agree.
- C04 — repaired: `IsNumeraireFor.maxEVarUtility_eq`, `IsNumeraireFor.ae_unique`, `isNumeraire_iff`, `IsEVarClass.exists_isNumeraireFor_log`, `isNumeraire_numeraire` are the Lean names; the undeclared names are gone from the layers.
- C05 — repaired: "This only compares the two definitions: the mean is measurable by Mathlib's `Measurable.lintegral_kernel`", and the docstring says the same.
- C06 — repaired: "owns tests for parametric experiments; §1.2 connects e-variables to tests, and defines the p-variables."
- C07 — repaired: "`S = {Q}` for probability measures `P ≪ Q`".
- C08 — repaired: "two numeraires that are `P`-almost everywhere measurable, as they are if `𝓔` is a class as in §1.3".
- C09 — repaired: the description says "Only the folder `TauCetiRoadmap/EValues/`, the only one this PR changes", and that the supplier is on `main`.
- N01 — not repaired: `import TauCetiRoadmap.FDivergencesAndStatisticalInformation.Suggested` (N01 above).
- N02 — not repaired: "**Take code from it.**" (N02 above).
- N03 — repaired: "divergence, without correction for the masses (§4.1)".

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.1 route of target 2 | one-point spaces, `Q = 2δ`, `P = δ`, `Z = 1`; `c = 0`; `X* = 0`, `Y* = ∞` | `c = 2`, `W = 2`, `W/c = 1`, `∫ Z/(X*Y*) = 2 ≤ 2 · 1`; `Z/Y* = 0`, `0 ≤ 0`; `∞` against `0` on a null set | route true; `{0 < X*Y* < ∞}` is the product of the two sets | C01 |
| 3.2 route, part 1 | `Y = 1`; `U = −1/x`; `X = ∞`; general `Y` | quotient at `t = 1` is `U(Y) − U(X) ≥ U(δ) − b`; `U'(X)X ≤ 2U'(X)(1 − X)` on `X ≤ ½`, `≤ U'(½)` on `(½, 1]`, `≤ U'(X)(X − 1) + U'(1)` above; integrand `≥ −U'(X)X` | true | none |
| 3.1 Definition 2.1 paragraph | `Y' = Y` on `{X < ∞}`, `∞` on `{X = ∞}`; `S = {δ_0}`, `P = Ber(½)` | source ratio `=` README ratio `+ 1_{X = Y = ∞}`; `∫_{X<∞} Y/X ≤ 1 − P(X = ∞)`; `½ + ½ ≤ 1` | the two definitions agree | none |
| 3.1 target 2, `IsNumeraireFor.ae_unique` | Lean hypotheses read | `AEMeasurable X P`, `AEMeasurable Y P`, `StrictAntiOn U.deriv (Iio ∞)` | README equals Lean | none |
| 3.1 Check 1 | `P = 2Q`; probability `P ≪ Q` | ratio `2`, integral `2 > 1`, excluded; `∫_{dP/dQ > 0} Y dQ ≤ 1 = P(0 < X < ∞)` | true as restated | none |
| 1.2 target 3 locator | Vovk–Wang, Proposition 2.1 | decreasing `f` on `[0, 1]` is a calibrator iff `∫ f ≤ 1`; README has both directions | supported | none |
| 4.2 targets 3 and 4 locators | (3.3), Theorem 3.13, Example 2.2, Corollary 3.15 | (3.3): supremum `=` infimum over the effective null `=` value at the projection; 3.15: arbitrary point null | supported | none |
| 1.1 `isRandEVar_iff_isEVar` | docstring only changed | statement identical to the previous head | marked as a check | none |

The rows of the previous review, of `da7b5c8`, stand for the statements this change does not touch.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | FDivergencesAndStatisticalInformation §5.1 | yes, on main | yes | targets 2 and 3, sums and order of the extended integral |
| 4.2 | FDivergencesAndStatisticalInformation §5.1 | yes, on main | yes | target 5, likelihood ratios |

- Source locators checked against the text: 14 (LRR25 line 138 for the convention, 144, 153, 159, 177, 186, 229, 273, 284–290 and 319–340, 341, 397, 411, 423, 487, 634, 735; VW21 line 120). Both texts are version 4 on arXiv, as the References now say.
- Library declarations opened at the pin: none new; `TauCeti/MeasureTheory/Integral/` at the pin has no `EReal` directory, as the README now says.
- Cross-roadmap citations resolved: FDivergencesAndStatisticalInformation §5.1 on main (targets 1–6 read).
- Automatic checks: `depcheck: 180 roadmaps, 1073 edges, 0 problem(s)`; `sections: 0 finding(s)`; no supplier gap; no fingerprint change; nothing changed outside the folder against `main`. `metadata.toml`: `math.ST`, no `core` key, right for a statistics roadmap.
- Elaboration of `Suggested.lean`: 22 `sorry` warnings and nothing else.
- Pull request text: read against this head; no sentence contradicted, no change left unstated.
- Filed text: none found.
- Overlap check: read HypothesisTestingExponents, RefinedMinimaxLowerBounds, FDivergencesAndStatisticalInformation, RenyiDivergenceAndPrivacy, PACBayesBounds; nothing shared.

Source independence: changed passages only; 4 passages compared with 2 sources, none shared (the completed route of §3.2 has the steps of the proof of Lemma 2.9 in other words, with the step for `Y = 1` added); largest share LRR25, 14 of 16 locators; no layer added, removed or reordered, contents not compared again.

Research link: Layers 3 and 4 are the numeraire and the reverse information projection of Larsson–Ramdas–Ruf (2025), which extend the growth-rate optimal e-variables of Grünwald–de Heide–Koolen (2024); §1.2 is the calibration of Vovk–Wang (2021). It rests on the README's references and on the two texts read.

Scope: in scope by a maintainers' decision — the decision that this pull request is in scope; it meets the personal-mathematics test for §1.3, §2.3 target 3 and Layer 5, which only Statlib, the author's library, carries. Field: mathematical statistics. Headlines 1 and 2: Larsson–Ramdas–Ruf, Ann. Statist. 53(3) (2025), 1015–1043 (Crossref record); calibration: Vovk–Wang, Ann. Statist. 49(3) (2021) (arXiv journal reference).

## Filed text

Filed text: none found.

## Not verifiable

- Statlib at the commit the README names: not opened, so the claims that it proves the targets, the authors of each file and the copyright lines of the provenance table were not checked.
- Delbaen–Schachermayer, Lemma A1.1: not read; the locator of §1.4 was checked through Lemma 2.8 of Larsson–Ramdas–Ruf, which refers to that lemma for the proof.
- The numbering of the published versions of the two Annals of Statistics articles: not read; the README cites the arXiv versions it names.

Automatic checks set aside as false positives: the scan for `sorry` inside definitions flagged `EVarUtility.log` and `EVarUtility.boundedLog`, whose function has a real body and whose `sorry`s are proof fields, each checked to be true in the previous review and unchanged; the scan for backticked names that the Lean file does not declare flagged `IsEVarClass.exists_isLogNumeraireFor`, which stands in the sample attribution of the provenance section as the name of Statlib's declaration, not as one of this roadmap.

## Source issues

- none

## For the human reviewers

- Licence: the README (lines 29–35 and 542–590) tells contributors to copy Statlib files, Apache 2.0, with a set attribution, and says two authors agree. I could not open Statlib; the Lean names follow it by the README's own account.
- Licence: `Statlib/ForMathlib/MeasureTheory/Komlos.lean` is marked "redo from the mathematics" because of other co-authors (README line 575); whether that instruction suffices is yours to read.
