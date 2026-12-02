# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3459 at b554e61)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `ca89708`: the one changed sentence, in 4.1, now says that the structure `TauCeti.AlgebraicGeometry.AbelianScheme` is on Tau Ceti's main branch and later than the revision pinned here, which is what the pin and Tau Ceti's main branch show, and the description says the same. Both small corrections of the previous review are repaired and the repair introduced nothing new; there are no findings, no small corrections and no format notes. Nothing is left for a human to decide beyond the standing note on the main source.

## Previous findings

- C01 — repaired: 4.1 (README lines 727–728) reads "On Tau Ceti's main branch, later than the revision pinned here: the structure `TauCeti.AlgebraicGeometry.AbelianScheme` of §A0.1; this roadmap uses it throughout."
- C02 — repaired: the description reads "the structure `TauCeti.AlgebraicGeometry.AbelianScheme` that realises it on Tau Ceti's main branch (later than the revision pinned here)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1, changed sentence: the structure `TauCeti.AlgebraicGeometry.AbelianScheme` is on Tau Ceti's main branch, not at the pin, and realises §A0.1 | pinned Tau Ceti (`2fd255d`); Tau Ceti main, `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`; supplier §A0.1 on main | Pin: the string `AbelianScheme` occurs in no file. Main: structure at line 72, namespace `TauCeti.AlgebraicGeometry`, fields `isProper`, `smooth`, `geometricallyConnected`; §A0.1 asks the same three | true as written | none |
| 4.1, sentence the change re-joins: "Its group law is commutative by §A1.2 (2)" | supplier §A1.2 item (2) on main (README line 317); the main-branch structure | (2): group law of `A` commutative. The structure has no commutativity field, so the citation is needed and "Its" (the abelian scheme of §A0.1) reads correctly after the inserted sentence | supported | none |
| `Suggested.lean` module docstring (lines 23–27, depends on the changed claim): at the pin Tau Ceti has no abelian schemes over a base | pinned Tau Ceti | `AbelianVariety` directory present, no `AbelianScheme`; README 4.1 now says the same | README and Lean file agree | none |
| Frobenius' dimension formula (the one declaration, untouched) | elaborated at this head | one warning, `declaration uses sorry`, line 46; signature as in the previous review | unchanged | none |

The rows of the previous review for untouched statements (the equivalent criterion of 4.1 in both directions, the role of its hypotheses, 4.3, 4.1 (a)) stand as in the previous review, of `ca89708`.

- Source locators checked against the text: 0 new; the changed sentence cites no source. Of the seeded sample only 4.1 falls in the changed text, and its changed sentence is a library claim, checked above.
- Library declarations opened: Tau Ceti main `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean` lines 61–82; pinned Tau Ceti searched for `AbelianScheme` (no occurrence).
- Cross-roadmap citations resolved: 2 in the changed passage (AbelianSchemesAndArithmeticModuli §A0.1 with its anchor `a01-abelian-schemes`, main line 144; §A1.2 (2), main lines 312–317).
- Wording: the new sentence follows the form the README already uses at lines 240, 1005, 1065 and 2748.
- Record: no heading, layer or Lean declaration removed, added or retitled; nothing changed outside the folder.
- Dependency check: `depcheck: 35 roadmaps, 268 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning.
- Pull request's text: title and description agree with the head (one README changed, no Lean declaration changed, supplier citations §A0.1, §A1.2 (2), §A3.2 (1) present).

Overlap check: read, for the changed object only (abelian schemes over a base), AbelianSchemesAndArithmeticModuli on main; owner AbelianSchemesAndArithmeticModuli §A0.1, cited here; the other close roadmaps (GaloisRepresentationsOfUnitaryEigenforms, PadicComparisonForFunctorCohomology, CohomologyOfFunctorsOnTestRings) stand as read in the previous review, the change touching nothing they share.

Source independence: changed passages only: 1 passage compared with the README's own formula at four other places and with the supplier's §A0.1; no source text involved, none shared; arrangement not compared (the change adds, removes and reorders no layer).

Research link: the roadmap supplies the Kuga–Sato towers over unitary Shimura-type bases from which Galois representations of eigenforms on definite unitary groups are cut out, compared in Layer 10 with the standard theory (Harris–Taylor 2001; Faltings–Chai 1990; Mumford 1966); README summary and references.

## Not verifiable

- Mumford1966: cited by locator only (no text held); the change does not touch a passage that cites it.

## Source issues

- none

## For the human reviewers

- **Scope / licence (standing, not changed here).** The roadmap's main source, [ShortProof], is a public Lean repository (GitHub reports Apache-2.0), not a refereed text; README References, line 2808. Locator shares were not counted in this review of a change.
