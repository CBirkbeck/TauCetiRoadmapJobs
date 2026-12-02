# Review of StiffStabilityDAEsAndGeometricIntegration (pull request #3321 at ee43bad)

**Verdict:** accepted

**Summary.** Accepted: the only change since the previous review turns four mentions of MatrixFunctionsAndMatrixEquations into links and calls it "the roadmap" instead of "the sibling roadmap", which is right now that it is on main; the rest of the 36 lines is re-wrapping. The link target exists on main, its §4.1 states what is cited, and the Padé convention shared by the two roadmaps was recomputed and agrees. There is no finding and no small correction; one format note is carried over. As before, no source could be read legally, so the locators, the largest-share source and the author's prior formalization are left to the human reviewers.

## N01 — The header of `Suggested.lean` still uses the module system

Lines 1–6 (`module`, `public import Mathlib`, `public import TauCeti.…`) and the `@[expose] public section` line differ from the plain `import Mathlib` followed by the `TauCeti.*` modules that the other roadmaps use (for instance `TauCetiRoadmap/NonlinearStabilityOfTimeSteppingSchemes/Suggested.lean`, line 1). The file elaborates either way.

## Previous findings

The previous review, of `3957dba`, had no finding (no R-numbered remark); its format note at this head:

- N01 (module-system header) — not repaired: `Suggested.lean` is unchanged; written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `padeNum`, `padeDen`, `expPadeErrorConst` against MatrixFunctionsAndMatrixEquations §4.1 (the citation the change links) | `(k, j) = (0, 1)`, `(1, 1)`; coefficient formula on both sides | `(0,1)`: `P = 1`, `Q = 1 − z`, `P − e^z Q = z²/2 + O(z³)`, `C = −1/2`; supplier Check: `q e^z − p` coefficient `−1/2`. `(1,1)`: `P = 1 + z/2`, supplier `[1/1] = (2+z)/(2−z)`. Coefficients `k!(j+k−m)!/((j+k)! m!(k−m)!)` identical | same convention; sign `(−1)^j` agrees with the supplier's `(−1)^m`; `(−1)^k` gives `+1/2`, fails | none |
| 1.1 `eq_smul_expPade_of_isBigO` against the supplier's uniqueness under `Q(0) = 1` | `(2P, 2Q)` | satisfies degree and order hypotheses, `Q(0) = 2`; excluded by the supplier's normalization, covered here by the factor `Q(0)` | the "adds/drops" description of the boundary is accurate | none |

The rows for the untouched statements stand as in the previous review, of `3957dba`.

- Source locators checked against the text: 0 (no source readable; the changed passages carry no locator, and no target of the seeded sample falls in them).
- Library declarations opened: none new; the change touches no Lean statement, and `Suggested.lean` is unchanged since `a2dc27e`.
- Cross-roadmap citations resolved for the changed passages: 4 mentions of MatrixFunctionsAndMatrixEquations §4.1, resolved on main (`TauCetiRoadmap/MatrixFunctionsAndMatrixEquations/README.md`, §4.1 at line 410: `padeNum`, `padeDen`, the order condition, uniqueness under `q(0) = 1`); the relative link target exists on main; the `#references` anchor exists.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates with 45 `sorry` warnings and no other warning or error.
- Description against the head: it lists MatrixFunctionsAndMatrixEquations §4.1 under "Suppliers, on main", which agrees with main and with the changed text; its "Depends on" block (RungeKuttaOrderTheoryAndBSeries) and its counts agree with the head; nothing changed outside the folder.
- Overlap check: read NonlinearStabilityOfTimeSteppingSchemes, OneStepMethodsForODEs, LinearMultistepMethods, ExponentialIntegrators, RungeKuttaOrderTheoryAndBSeries, MatrixFunctionsAndMatrixEquations, ParabolicAndSpectralGalerkinMethods, FiniteDifferenceStabilityAndMethodOfLines (the last two as in the previous review; the change does not bear on them); algebraic and AN-stability: owner NonlinearStabilityOfTimeSteppingSchemes, cited; Padé polynomials of `e^z` and their normalized uniqueness: owner MatrixFunctionsAndMatrixEquations, cited; nothing else shared. No layer was added, removed or reordered; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (none of the four could be read legally; the changed passages are the roadmap's own supplier sentences and carry no source wording); largest share HW, 52 of 82 locators; contents not compared again (no layer added, removed or reordered), and HW's table of contents was not read.

Research link: Layers 1–3 state the order-star theorem of Wanner, Hairer and Nørsett (1978) and the algebraic stability theory of Burrage–Butcher; Layer 6 is Hochbruck–Ostermann (2010), Theorem 2.14; Layer 8 is the backward error analysis of Benettin–Giorgilli as given in Hairer–Lubich–Wanner (2006). Rests on the README's attributions.

## Not verifiable

- Every locator into Kunkel–Mehrmann (2024): the DOI resolves to the publisher's landing page, which is not an open copy; no other copy was sought.
- Every locator into Hairer–Wanner (1996) and Hairer–Lubich–Wanner (2006): the DOIs belong to a paywalled publisher.
- Every locator into Hochbruck–Ostermann (2010): the DOI resolves to a publisher landing page that is not an open copy.
- The four corrections to the sources that the description announces (HLW Theorems IV.3.3 and IX.7.6, HW Theorems IV.12.11 and VI.2.1): what the sources print could not be read.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Not tested.** Hairer–Wanner II has the largest share of the locators (52 of 82); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with the other three sources.
- **Licence.** `README.md`, section "Prior formalization", names lean-NASC (Apache-2.0) by the pull request's author, covering 3.1, 4.1 and 9.2; whether declarations of `Suggested.lean` are adapted from it was not compared.
