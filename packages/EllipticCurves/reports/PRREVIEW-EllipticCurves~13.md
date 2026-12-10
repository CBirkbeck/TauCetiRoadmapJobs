# Review of EllipticCurves (pull request #4811 at 340fcd3)

**Verdict:** accepted

**Summary.** An incremental re-review of 33 changed lines since `a1addea`. One line of `README.md` changed: Scope and ownership now names Tau Ceti's Néron–Ogg–Shafarevich criterion for good reduction by the name the pinned library declares, which repairs the previous small correction and introduces no new problem; the other 31 lines are the generated `PROGRESS.md` and `STATUS.md`, brought in by the merge of `main` and identical to `main`'s. No finding: accepted, with no small correction and two carried format notes on untouched text, neither blocking. The humans have the three questions carried from earlier rounds.

## N01 — Untouched text: `README.md`, Layer 1, line 441

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, against Layer 3's rule that the trace is `a_q` and `a₃` is a Weierstrass coefficient. `a_3` would remove the ambiguity. Carried from the previous review; for a separate pull request.

## N02 — Untouched text: `README.md`, "Exact supplier contracts" has no subsection for ProfiniteCohomology

Layer 7 consumes ProfiniteCohomology Layers 2, 3, 4 and 10, but the contracts have subsections only for Mathlib, Tau Ceti and AlgebraicCurves. Carried from the previous review; for a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

The previous review read `a1addea` and had no finding of its own.

- R01 (of an earlier review) — not repaired: deferred (D01)
- C01 — repaired: "the Néron–Ogg–Shafarevich criteria `WeierstrassCurve.hasGoodReduction_iff_forall_mem_inertiaSubgroup_tateModuleGaloisRepresentation_eq_one` (`TateModule/GoodReduction.lean`)" (line 2343); the pinned file declares exactly this name.
- N01 — not repaired: "`a₃ = 0`, so over `𝔽₉` the Frobenius is `π₉ = π₃² = [−3]`" (line 441); untouched text, carried as N01.
- N02 — not repaired: the supplier contracts still have subsections for Mathlib, Tau Ceti and AlgebraicCurves only; untouched text, carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| "Already in Tau Ceti", Layer 4: the good-reduction criterion under its new name (the changed line) | name searched at the pin; Tate curve `E_q` over `ℚ_p`, ℓ ≠ p; `y² = x³ − x` over `ℚ_5`, ℓ = 2; ℓ = p | declared in `TateModule/GoodReduction.lean` with `(ℓ : 𝓀[K]) ≠ 0`. `E_q`: inertia acts by `[[1, ord(q)·t_ℓ], [0, 1]] ≠ 1`, reduction multiplicative: both sides false. `x³ − x`: `Δ = 64`, a 5-adic unit, `E[2]` = {O, 0, ±1} rational: both true. ℓ = p excluded by the hypothesis | name and statement agree with the README | none |
| The rest of the changed bullet (Tate's algorithm, potential good reduction, Tate uniformisation) | the five other names searched at the pin | `TauCeti.ReductionSymbol` in `TateAlgorithm/Reduction/Type.lean`; `hasPotentialGoodReduction_iff_finite_image_…` in `TateModule/PotentialGoodReduction.lean`; `tateUniformization_injective` in `TateCurve/Injectivity.lean`; `map_algEquiv_tateUniformizationBaseChange` in `TateCurve/Galois.lean` | all present | none |

The rows of the previous review, of `a1addea`, stand for the untouched statements: the diff changes no statement of the README and no line of `Suggested.lean`.

- Source locators checked against the text: none new; the change touches no locator. Of the seeded sample (No schemes, Out of scope, Complex uniformisation, Already in Tau Ceti, Pinned sources), only "Already in Tau Ceti" falls in the change; its changed bullet was resolved at the pins (table).
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`, unchanged since the previous review): `hasGoodReduction_iff_forall_mem_inertiaSubgroup_tateModuleGaloisRepresentation_eq_one` read in `TateModule/GoodReduction.lean` with its docstring and hypotheses; the old name occurs nowhere at the pin; five further names of the bullet found.
- Cross-roadmap citations: the changed passage cites no other roadmap, so there is no table of supplier citations; none of the README's citations is found nowhere; no id this README cites is dropped by an open pull request, and this pull request drops none.
- The record: against `main` the folder differs in `README.md` only (225 insertions, 5 deletions), no heading removed or added, 12 layers on both sides; `PROGRESS.md`, `STATUS.md` and `Suggested.lean` equal `main`'s. The generated files are `main`'s own and were not reviewed as this pull request's text.
- Elaboration of `TauCetiRoadmap/EllipticCurves/Suggested.lean`: four `sorry` warnings (lines 43, 65, 84, 97), no error.
- Dependency check: `depcheck: 33 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. Every file the pull request changes against `main` lies under `TauCetiRoadmap/`, in the folders that are its own.
- The pull request's text against this head: its description states the one change of this round ("EllipticCurves' Scope and ownership names Tau Ceti's Néron–Ogg–Shafarevich criterion for good reduction by the name the pinned library declares"), and its other sentences on EllipticCurves (five units in Layers 2 to 5, the Layer 1 formal-group addition, the Dependencies paragraphs) agree with the head.

Overlap check: read EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves and EllipticLegendreCharacterInterfaces; nothing shared with the changed passage. ModularCurvesPartII §12.1 shares the mass identity (D01).

Source independence: changed passages only: 1 passage (a declaration name) compared with 0 sources, nothing to share; largest share AEC, 49 of about 60 locators, text not read; no layer added, removed or reordered, so the contents were not compared.

Research link: the Layer 3 and 5 units are the supersingular counts of Burungale–Kobayashi–Ota (2021, Lemmas 5.1–5.2), read; the Layer 2, 4 and 5 units are the local dictionary of a rational p-isogeny that RankZeroOneBSDPartII takes for rank 0 and 1 at Eisenstein primes (Castella–Grossi–Lee–Skinner 2022, per that roadmap's README).

## Not verifiable

- AEC and ATAEC (Silverman): not in the sources cache; nothing in this round's change rests on them.
- "Pinned sources": the revisions of the external repositories it names were not opened; the passage is untouched.
- The merge conflicts with other open pull requests in this README (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629, as the overlap listing reports) were not re-run.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds most of the README's locators (49 of about 60) and could not be read; the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7, and two section comments of `Suggested.lean`, carry AEC chapter numbers (untouched by this change).
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision or stated licence (untouched by this change).
