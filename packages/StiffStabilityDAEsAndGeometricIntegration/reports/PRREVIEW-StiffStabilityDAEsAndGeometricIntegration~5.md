# Review of StiffStabilityDAEsAndGeometricIntegration (pull request #3321 at 3957dba)

**Verdict:** accepted

**Summary.** Accepted: the only change since the previous review is one sentence in the References saying that the Kunkel–Mehrmann locators follow the 2024 edition's three-part numbering, which answers the question that review asked; it touches no statement, and the 4.1–4.2 statements those locators stand beside were recomputed and hold. There is no finding and no small correction; one format note is carried over. As before, no source could be read legally, so the locators, the largest-share source and the author's prior formalization are left to the human reviewers.

## N01 — The header of `Suggested.lean` still uses the module system

Lines 1–6 and 53 (`module`, `public import Mathlib`, `@[expose] public section`) differ from the plain `import Mathlib` followed by the `TauCeti.*` modules that the other roadmaps use (for instance `TauCetiRoadmap/NonlinearStabilityOfTimeSteppingSchemes/Suggested.lean`, line 1). The file elaborates either way.

## Previous findings

The previous review, of `a2dc27e`, had no finding (no R-numbered remark); its format note and its question at this head:

- N01 (module-system header) — not repaired: written again as N01 above.
- Question on the Kunkel–Mehrmann numbering — answered: the References now say "numbers and pages are those of this edition, which numbers by chapter, section and item" (README lines 983–984); the eight locators in 4.1–4.3 are all three-part, consistent with it. The edition itself could not be read (below).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.1 `nonempty_weierstrassForm` (cites Kunkel–Mehrmann, Theorem 2.1.7) | `B = 1`; `B = 0`, `A` invertible, `n ≥ 1`; `B = A = diag(1, 0)` | `P = 1, Q = 1`, `q = 0`, class `0` (empty matrix ring is trivial); `P = A⁻¹`, `r = 0`, `N = 0`, class `1`; `det(λB + A) = det diag(λ+1, 0) = 0` for all `λ` | Checks true; hypothesis excludes the singular pencil | none |
| 4.2 `forall_mulVec_deriv_add_eq_iff` (cites Kunkel–Mehrmann, Lemma 2.1.8, opposite sign) | `N = (0,1;0,0)`, `ν = 2` | `w = δ − Nδ′`: `w₁ = δ₁ − δ₂′`, `w₂ = δ₂`; `N w′ + w = (δ₂′ + δ₁ − δ₂′, δ₂) = δ`; with `+N`: `(δ₁ + 2δ₂′, δ₂) ≠ δ` | holds; sign as stated | none |

The rows for the untouched statements stand as in the previous review, of `a2dc27e`.

- Source locators checked against the text: 0 (no source readable; the sampled targets 4.1 and 4.3 fall beside the changed passage and 4.1–4.2 were recomputed instead).
- Library declarations opened: none new; the change touches no Lean statement, and `Suggested.lean` is unchanged since `a2dc27e`.
- Cross-roadmap citations resolved for the changed passage: none (it cites no roadmap).
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates with 45 `sorry` warnings and no other warning or error (the trailing `#check` lines print their types).
- Description against the head: the change adds nothing the description must state; its supplier paragraphs, its "Depends on" block and its counts (78 definitions, 46 theorems, 45 `sorry`) agree with the head; nothing changed outside the folder.
- Overlap check: read NonlinearStabilityOfTimeSteppingSchemes, OneStepMethodsForODEs, LinearMultistepMethods, ExponentialIntegrators, RungeKuttaOrderTheoryAndBSeries, MatrixFunctionsAndMatrixEquations, ParabolicAndSpectralGalerkinMethods, FiniteDifferenceStabilityAndMethodOfLines; algebraic and AN-stability: owner NonlinearStabilityOfTimeSteppingSchemes, cited; Padé polynomials of `e^z` and their normalized uniqueness: owner MatrixFunctionsAndMatrixEquations, cited; nothing else shared. No layer was added, removed or reordered; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (none of the four could be read legally; the changed sentence is a bibliographic note of the roadmap's own); largest share HW, 52 of 82 locators; contents not compared again (no layer added, removed or reordered), and HW's table of contents was not read.

Research link: Layers 1–3 state the order-star theorem of Wanner, Hairer and Nørsett (1978) and the algebraic stability theory of Burrage–Butcher; Layer 6 is Hochbruck–Ostermann (2010), Theorem 2.14; Layer 8 is the backward error analysis of Benettin–Giorgilli as given in Hairer–Lubich–Wanner (2006). Rests on the README's attributions.

## Not verifiable

- The new sentence on the numbering of Kunkel–Mehrmann (2024), and every locator into that edition: the DOI resolves to the publisher's landing page, which is not an open copy; no other copy was sought.
- Every locator into Hairer–Wanner (1996) and Hairer–Lubich–Wanner (2006): the DOIs belong to a paywalled publisher.
- Every locator into Hochbruck–Ostermann (2010): the DOI resolves to a publisher landing page that is not an open copy.
- The four corrections to the sources that the description announces (HLW Theorems IV.3.3 and IX.7.6, HW Theorems IV.12.11 and VI.2.1): what the sources print could not be read.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Not tested.** Hairer–Wanner II has the largest share of the locators (52 of 82); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with the other three sources.
- **Licence.** `README.md`, section "Prior formalization", names lean-NASC (Apache-2.0) by the pull request's author, covering 3.1, 4.1 and 9.2; whether declarations of `Suggested.lean` are adapted from it was not compared.
