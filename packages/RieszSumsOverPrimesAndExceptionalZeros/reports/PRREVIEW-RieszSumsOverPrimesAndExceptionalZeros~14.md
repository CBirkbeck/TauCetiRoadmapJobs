# Review of RieszSumsOverPrimesAndExceptionalZeros (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/RieszSumsOverPrimesAndExceptionalZeros/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `f0da4ff`: accepted, with no finding. The one change is the import of `Suggested.lean`, which now names the module `TauCeti.Analysis.SpecialFunctions.LogIntegral.Basic`; at the Tau Ceti pin of this head that module declares `TauCeti.Real.logIntegral` with the same body as before, and the file elaborates. One format note is carried over, not blocking. The standing of the formal proof as a source is left to the human reviewers as before.

## N01 — In the module docstring of `Suggested.lean` (lines 20–21), "also this roadmap's own except for that bound, which the family uses" reads as if the family used the bound for `G_1`; what it uses is 1.4i (c′). "…(1.4i (c′)), which the family uses, also this roadmap's own except for that bound" would say it.

## Previous findings

The previous report had no finding and no small correction; its format note is accounted for.

- N01 — not repaired: `Suggested.lean` lines 20–21 are unchanged, "also this roadmap's own except for that bound, which the family uses"; written again above as a format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `gallagher_primeCount_linnik_range` (1.7b (ii)), the only statement that uses the changed import, through `TauCeti.Real.logIntegral` | the definition at the previous pin (`2fd255d`, `LogIntegral.lean`) and at this head's pin (`f98bd9c`, `LogIntegral/Basic.lean`); `x = 2`; `θ = 0`; `θ = 1` | both pins: `logIntegral x = ∫ t in 2..x, (log t)⁻¹`, so `Li 2 = 0`, as README line 19 says; `θ = 0`: `E_π = Li x/φ(q)`; `θ = 1`, `β₁ < 1`: `Li x − Li(x^β₁) = ∫_{x^β₁}^x dt/log t > 0` | the statement denotes the same function as at `f0da4ff`; signature unchanged | none |
| The import line itself | the old module path at this pin; the new one | `TauCeti/Analysis/SpecialFunctions/LogIntegral.lean` no longer exists at `f98bd9c`; `LogIntegral/Basic.lean` does, namespace `TauCeti.Real`, and its object file is built | the change is the one the pin requires | none |

The rows for the untouched statements stand as in the previous review, of `f0da4ff`; the diff changes no statement of the README and no Lean signature.

- Library declarations opened at this head's pin (the Tau Ceti pin moved from `2fd255d` to `f98bd9c` since the previous review): `TauCeti.Real.logIntegral` (`TauCeti/Analysis/SpecialFunctions/LogIntegral/Basic.lean`), `TauCeti.GlobalNumberFields.RayClassGroup` (`TauCeti/NumberTheory/NumberField/Global/RayClass/Basic.lean`), `TauCeti.GlobalNumberFields.card_rayClassGroup_mul_index` (`…/RayClass/ClassNumber.lean`): the three Tau Ceti names the README cites all exist under those names.
- "Library lacks" after the pin moved: a search of the pinned Tau Ceti for Linnik, Deuring, Heilbronn and exceptional or Siegel zeros finds no declaration on these subjects, so no target of this roadmap is proved at the new pin.
- Seeded sample: none of its ten targets falls in the changed passage (an import line); their text is unchanged since the previous review.
- Elaboration: `Suggested.lean` elaborates with seven `sorry` warnings and nothing else. The automatic checks all passed.
- Dependency check: `depcheck: 37 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: no layer, item or heading is removed or renumbered (headings: 0 removed, 0 added against the base).
- Outside the folder: against the base the pull request changes nothing outside `TauCetiRoadmap/`, and there only the folders it owns and the family index. The sibling files that use the same function (RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions) import the same module.
- Pull request's text: no sentence of the description is contradicted by this head; the change of an import line adds, removes or renumbers nothing it would have to state.

Overlap check: as in the previous review (read AnalyticNumberTheoryPartI, QuadraticTwistSelectionOverPrimes, RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions; LiCoefficientsArithmeticFormula names none of these objects). Shared: the character prime number theorem with the exceptional term, the one-modulus repulsion and Linnik's theorem, owner AnalyticNumberTheoryPartI §§1.4e, 1.7a, 1.7b, restated here under `*Corollary of:*` lines; Riesz sums, owner RiemannHypothesisStatementsAndConsequences §8.4a. Nothing else is shared, and the change touches none of these. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; the change is one import line, with no prose to compare with a source (0 passages, 0 sources); largest share Linnik1944a/b and Bombieri1987, 4 each of about 40 locators, as in the previous review; the diff adds, removes and reorders no layer, so the contents were not compared.

Research link: 1.7b is Linnik's theorem with the Deuring–Heilbronn repulsion (Linnik 1944; Bombieri 1987) and Gallagher's theorem (Gallagher 1970; Thorner–Zaman 2019, Th. 1.4); 1.4g (b) is Iwaniec–Kowalski Th. 5.27, used by Bennett–Siksek (2020); 2.9b adapts Thorner–Zaman 2019. Rests on the README and the texts read.

## Not verifiable

- Koukoulopoulos 2019, Iwaniec–Kowalski 2004, Lagarias–Montgomery–Odlyzko 1979, Fogels 1964, Turán 1953, Thorner–Zaman 2019: not read in this round. The text citing them is unchanged.
- Davenport 1980 and Stark 1974: settled as uncertified, cited by locator.
- [Announcement]: not read.

## Source issues

- none

## For the human reviewers

- The decision on GeneralizedRiemannHypothesisFromWindowBounds was applied: this README does not name it as a consumer of 2.41a, and no section of this roadmap moved.
- The decision on published theorems was applied: no section is removed here; 1.4g (b), 1.7b (i) and (iii) keep their statements under `*Corollary of:*` lines, and AnalyticNumberTheoryPartI §§1.4e, 1.7a, 1.7b state them.
- Licence: the README's sentences on [FormalProof] were checked, in the previous reviews, in a copy of its public GitHub repository, which carries no licence; the README cites file and declaration names and states their content in its own words, no code.
- Scope: the README records (2.9b (iv) (c′)) that the formal proof's ray-class family is given by an existential theorem whose statement does not identify its series with the Hecke `L`-functions.
