# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3533 at 2580282)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `619b15a` (0 lines), and this round read the pull request's title and description against the head. The description now states the two changes to this roadmap that the previous review found missing (the hypothesis of 9.1 that `A` is a valuation ring of `Ω`, and the retitling of 10.4), and every sentence it makes about this folder agrees with the head; the supplier sections this roadmap cites in the sibling folders that changed since `619b15a` are untouched. Accepted, with no findings, no small corrections and no format notes; one fact is left for the human reviewers.

## Previous findings

- C01 (small correction; the previous report had no findings) — repaired: the description now says "9.1 states that `A` is a valuation ring of `Ω` (its fraction field is `Ω`), as its origin already said" and "10.4 is retitled under its number … for its new statement (c)".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Description, on 9.1 (b): the example without the hypothesis | `p` odd, `R = ℤ[1/2]`, `A = ℤ_(p) ⊂ ℚ`, `Y = Spec ℤ[1/2, i]` | `1/2 ∈ A`; every automorphism of `Ω` stabilises `A` and is the identity on `𝔽_p`; conjugation swaps the two points of `Y_Ω`, so acts on `V⁰ = ℚ_ℓ²` by the swap | the example is correct: (b) fails for this `A` |
| 9.1 (b) with the hypothesis as the head has it | `A` a valuation ring of `Ω`, residue field `k ∋ ī`, `p` odd | `ī ≠ −ī` in `k` since `2ī ≠ 0`; conjugation, if it stabilises `A`, is not the identity on `k` | not in inertia; no contradiction |
| Description, on 9.1: "as its origin already said" | README at the merge base and at the head | merge base Origin: "the base is a valuation ring of `Ω`"; head line 1860: "`A ⊂ Ω` a valuation ring of `Ω` (its fraction field is `Ω`)" | sentence true |
| Description, on 10.4: the two titles | headings at the merge base and at the head | "…, the analytification and the exponential" → "…, the analytification, the exponential and theta coordinates"; 10.4 (c) present | sentence true |
| Description: "AbelianSchemes 10.4 (c), 10.10 (c)" stand in a comparison layer | head | both in Layer 10, "Comparison with the standard theory"; no section of Layers 1–9 names 10.4 (c) or 10.10 (c) on a *Needs* line | sentence true |
| Description: no section or lettered proof-layer statement removed; Lean changed in docstrings only | diff against the merge base | headings: one retitled, none removed; `Suggested.lean`: 4 lines of the module docstring, 0 declarations changed | sentence true |
| 10.4 (c) / 1.2 headline, sign of `E_B` (cited by the description's 10.4 sentence) | `ℤ + iℤ`, `B(u, v) = π v ū` | `B(1, i) − B(i, 1) = πi − (−πi) = 2πi`, so `E_B(1, i) = +1`; `E_B(u, iu) = |u|² > 0` | positivity hypothesis of the Lean statement satisfied |

The rows of the previous review for the untouched statements stand as in the review of `619b15a`.

- Suppliers added or dropped against the merge base: none. The head cites further sections of roadmaps it already cited (ComplexComparisonPartII §§C0.3, C0.4; EtaleCohomologyFoundations §§F.1, F.2.1, F.2.2; CohomologyOfFunctorsOnTestRings §§8.5, 8.6), all in 10.4 and 10.10, which the description names.
- Cross-roadmap citations resolved again at this head, in the six sibling folders this roadmap cites that changed since `619b15a`: 14 section ids (AdelicUnitaryGroupsAndAlgebraicModularForms §§2.1, 3.1, 7.9; GaloisRepresentationsOfUnitaryEigenforms §§1.1, 1.3, 10.3; HolomorphicDiscreteSeriesOfUnitaryGroups §7.1; IntegralRepresentationsOfGeneralLinearGroups §§1.1, 1.3, 6.1, 6.3, 6.4; WeilRepresentationsOnBanachSpacesOfData §9.1; and the `T_{w,j}` of §3.1). Each heading exists; none of the changed hunks lies in a cited section.
- Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning only; the one declaration's elaborated type is unchanged and matches 1.2 (a), (c).
- Dependency check: `depcheck: 51 roadmaps, 255 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the worker's run on this head passed every check.
- Source locators read this round: 0 (no passage of the folder changed).
- Changes outside `TauCetiRoadmap/ShortGRH/`: none.

Overlap check: read the overlap listing (ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, GaloisRepresentationsOfUnitaryEigenforms, PadicComparisonForFunctorCohomology, the ShortGRH index); nothing shared; no open pull request changes this roadmap or drops an id it cites.

Source independence: 0 passages compared, changed passages only (the folder did not change since `619b15a`); largest share of named sources: Mumford's works, 17 mentions, not read; arrangement not compared, as no layer was added, removed or reordered.

Research link: Layers 8–10 construct Galois representations in the cohomology of Kuga–Sato-type families over unitary moduli through an Eichler–Shimura congruence relation (Deligne 1969), and Layer 1 is the classical theory of theta functions (Frobenius; Mumford 1966); this rests on the README's Origins, not on texts read this round.

## Not verifiable

- The seeded sample (1.5, 3.5, 4.4, 4.5, 5.2, 6.3, 9.1, 9.3, 9.6, 10.1, 10.2, 10.4, 10.8, 10.9, 10.11) lies in text unchanged since the previous review; its source locators were not reopened this round.
- Mumford 1966 and *Abelian Varieties*: no text held; cited by locator.
- The description beyond the point where its quotation was cut (inside "How it was checked") was not read.
- Ownership against open pull requests was checked from the overlap listing only.

## Source issues

- none

## For the human reviewers

- Not tested: Mumford's works have the largest share of the README's source mentions (17) and were not read; the arrangement needed no comparison this round.
