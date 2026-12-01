# Review of StiffStabilityDAEsAndGeometricIntegration (pull request #3321 at a2dc27e)

**Verdict:** accepted

**Summary.** Accepted: this head applies the five small corrections and two of the three format notes of the previous review, and the changed statements are true as written: the Lie–Trotter bound for Lipschitz fields without smoothness and the Strang bound for `C²` fields were recomputed, analytically and numerically, and the 8.3–8.5 prose now carries the `d_1 = f` hypothesis of the Lean statements. There is no finding and no small correction; one format note remains. As before, no source could be read legally, so the locators, the largest-share source and the author's prior formalization are left to the human reviewers.

## N01 — The header of `Suggested.lean` still uses the module system

Lines 1–6 and 53 (`module`, `public import Mathlib`, `@[expose] public section`) differ from the plain `import Mathlib` followed by the `TauCeti.*` modules that the other roadmaps use (for instance `TauCetiRoadmap/NonlinearStabilityOfTimeSteppingSchemes/Suggested.lean`, line 1). The file elaborates either way.

## Questions for the author

- Do the Kunkel–Mehrmann locators (Theorem 2.1.7, Lemma 2.1.8, Definition 2.1.9, Lemma 2.1.10, (3.2.1), Definitions 3.3.7 and 3.3.9, Theorem 3.3.10) follow the numbering of the 2024 edition named in the References? Neither edition could be read, and the first edition is usually cited with two-part numbers.

## Previous findings

The previous review, of `fc49202`, had no finding (no R-numbered remark); its small corrections and format notes at this head:

- C01 (description lists a merged supplier as open) — repaired: the description has "NonlinearStabilityOfTimeSteppingSchemes (#3304, merged)" under "Suppliers, on main"; the folder is on main with §§1.1–1.3.
- C02 (8.3–8.5 do not state `d_1 = f`) — repaired: 8.3 "under the bounds of 8.2, with `d_1 = f` on `B_R(y₀)`" (README line 667); 8.4 and 8.5 refer to it (lines 682–683, 704); the three docstrings agree.
- C03 (trapezoidal value) — repaired: "gives `−1.5`, of modulus `1.5`".
- C04 (smoothness in 9.1 stronger than needed) — repaired: Lie–Trotter "for globally Lipschitz fields … no smoothness is needed", Strang "for globally Lipschitz `C²` fields", each with its route; the Lean hypotheses changed to match.
- C05 (route of 2.3) — repaired: "with `stabDen` of value `1` at `0`, hence the Padé pair by the uniqueness under `Q(0) = 1` of MatrixFunctionsAndMatrixEquations §4.1"; the *Needs* line and the supplier contract name §4.1.
- N01 (pull-request numbers in the README) — repaired: none remains in the README or the Lean file.
- N02 (module-system header) — not repaired: written again as N01 above.
- N03 (`Ht`, `Hm`) — repaired: `Htilde` and `H`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 9.1 Lie–Trotter, Lipschitz only (`lieTrotter_sub_flow_isBigO`) | route's bound; `q′ = p`, `p′ = 1 − |q|` from `(0,1)` and `(−0.02,1)`, `t = 0.2 … 0.025` | `‖φ_s y − y‖ ≤ ‖f(y)‖ s e^{Ks}`, integrated: `K‖f(y)‖t²e^{K|t|}/2`; errors `2.64e−2, 6.84e−3, 1.74e−3, 4.38e−4` (ratio 4) | holds without smoothness | none |
| 9.1 Strang, `C²` (`strangStep_sub_flow_isBigO`) | `g(q) = sin q − q²|q|/(1+|q|³)` (`C²`, not `C³` at 0) from `(0,1)`, `(−0.02,1)`; `t²` coefficients | errors `6.82e−4, 8.38e−5, 1.04e−5, 1.30e−6` (ratio 8); `1/8+1/8+1/4 = 1/2` on `f₁′f₁`, `1/2` on the other three; `φ‴ = f″(f,f) + f′f′f` continuous | holds for `C²` | none |
| 2.3 route (six families) | `stabDen` at `0`; supplier's §4.1 at its open head | `det(1 − 0·A) = 1`; §4.1 owns "their order condition and their normalized uniqueness" | route's inputs owned | none |
| 3.2 first Check | trapezoid, `z₁ = −5`, `z₂ = 0` | `(1 − 2.5)/1 = −1.5`, modulus `1.5 > 1`; `det(1 − AZ) = 1` | true | none |
| 8.3, 8.4, 8.5 hypotheses | README against the three Lean signatures | `hd₁ : d 1 y = f y` on `ball y₀ R` in all three; `1 ≤ μ` in 8.4 and 8.5, `0 ≤ μ` in 8.3; prose now says the same | README and Lean agree | none |
| 8.5 renamed binders | `Htilde`, `H` through the statement | `hclose : ‖Htilde y − H y‖ ≤ c h^p`; conclusions: drift of `Htilde`, then of `H` with `2 c h^p` | renaming only | none |

The rows for the untouched statements stand as in the previous review, of `fc49202`.

- Source locators checked against the text: 0 (no source readable; the sampled targets falling in the changed passages, 2.3, 8.4, 8.5 and 9.1, were recomputed instead).
- Library declarations: `TauCeti.flowOfLipschitz` as used in the two changed 9.1 statements elaborates at the pin; both elaborated types carry `CompleteSpace E` and the Lipschitz hypotheses, and Strang the two `ContDiff ℝ 2` hypotheses.
- Cross-roadmap citations resolved for the changed passages: NonlinearStabilityOfTimeSteppingSchemes §§1.1–1.3 (main, README lines 63, 107, 152); MatrixFunctionsAndMatrixEquations §4.1 (open head, README line 411 and scope lines 828–830).
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates with 45 `sorry` warnings and no other warning or error.
- Description against the head: the supplier paragraphs, the "Depends on" block (the two suppliers are still open), and the counts (78 definitions, 46 theorems, 45 `sorry`) agree with the head; nothing changed outside the folder.
- Overlap check: read NonlinearStabilityOfTimeSteppingSchemes, OneStepMethodsForODEs, LinearMultistepMethods, ExponentialIntegrators, RungeKuttaOrderTheoryAndBSeries, MatrixFunctionsAndMatrixEquations, ParabolicAndSpectralGalerkinMethods, FiniteDifferenceStabilityAndMethodOfLines; algebraic and AN-stability: owner NonlinearStabilityOfTimeSteppingSchemes, cited; Padé polynomials of `e^z` and their normalized uniqueness: owner MatrixFunctionsAndMatrixEquations, cited; nothing else shared. No layer was added, removed or reordered.

Source independence: changed passages only; 0 passages compared with 0 sources (none of the four could be read legally; the changed routes of 2.3 and 9.1 are the roadmap's own arguments, not the sources'); largest share HW, 52 of 82 locators; contents not compared again (no layer added, removed or reordered), and HW's table of contents was not read.

Research link: Layers 1–3 state the order-star theorem of Wanner, Hairer and Nørsett (1978) and the algebraic stability theory of Burrage–Butcher; Layer 6 is Hochbruck–Ostermann (2010), Theorem 2.14; Layer 8 is the backward error analysis of Benettin–Giorgilli as given in Hairer–Lubich–Wanner (2006). Rests on the README's attributions.

## Not verifiable

- Every locator into Hairer–Wanner (1996) and Hairer–Lubich–Wanner (2006), including (II.5.2)–(II.5.3), p. 47, cited in the changed 9.1: the DOIs belong to a paywalled publisher.
- Every locator into Kunkel–Mehrmann (2024) and Hochbruck–Ostermann (2010): the DOIs resolve to publisher landing pages that are not open copies; no other copy was sought.
- The four corrections to the sources that the description announces (HLW Theorems IV.3.3 and IX.7.6, HW Theorems IV.12.11 and VI.2.1): the added hypotheses are needed or harmless for the statements as written here (computed), but what the sources print could not be read.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Not tested.** Hairer–Wanner II has the largest share of the locators (52 of 82); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with the other three sources.
- **Licence.** `README.md`, section "Prior formalization", names lean-NASC (Apache-2.0) by the pull request's author, covering 3.1, 4.1 and 9.2; whether declarations of `Suggested.lean` are adapted from it was not compared.
