# Review of TensorMoritaAndCentres (pull request #4743 at 171b6e4)

**Verdict:** accepted

**Summary.** Accepted: no finding, new or carried over. This is an incremental re-review of the one passage changed since `ad76ca0`, the *Needs:* line of 0.1, which now takes coequalizers from the abelian structure (Mathlib `CategoryTheory.Abelian.hasCoequalizers`) and keeps the supplier's §§0.2 and 1.2 for exact tensoring and algebra modules, as the previous format note suggested; no mathematical statement changed. There are no small corrections and no format notes; three points are left for the human reviewers.

## Previous findings

- N01 — repaired: "*Needs:* FiniteTensorAndExactModuleCategories §§0.2, 1.2 for exact tensoring and algebra modules; coequalizers from the abelian structure (Mathlib `CategoryTheory.Abelian.hasCoequalizers`); [EGNO] §§7.8 and 7.11." No new problem introduced.

(The previous report had no finding and no small correction.)

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 0.1 *Needs:* line (changed): supplier §§0.2, 1.2 "for exact tensoring and algebra modules"; coequalizers from Mathlib | supplier at its open head; pinned Mathlib | §0.2: exactness of left/right tensoring from rigid adjunctions; §1.2: finite right `A`-modules, free/forgetful adjunction; Mathlib: `instance hasCoequalizers : HasCoequalizers C` for abelian `C` | each of the three items is stated where it is cited | none |
| 0.1: hypotheses of `Bimod.monoidalCategory` "derived from the finite abelian rigid setting" (cited by the changed line) | `C = Vec`, `R = k`; Tau Ceti file at the pin | variable block needs `[HasCoequalizers C]` plus tensor preserving coequalizers; `Vec`: abelian gives the first, exact `V ⊗ -` (supplier §0.2) the second; `Bimod k k ≃ Vec` | the line's three suppliers cover exactly the instance's hypotheses | none |
| 2.1 *Needs:* line, supplier §0.1 (untouched; the only remaining citation of §0.1) | supplier at its open head | §0.1 is the finite-algebra model, which 2.1's balanced product over finite categories uses; contract paragraph "Sections 0.1–0.5 supply finite algebra models …" still has a consumer | consistent after the change | none |

Rows for the untouched statements stand as in the previous review, of `ad76ca0`.

- Source locators checked against the text: none new; [EGNO] §§7.8 and 7.11 on the changed line are unchanged and stand as checked in the previous review.
- Seeded sample: 0.1 falls in the changed passage and was checked there; 0.2–3.3 are untouched and stand as in the previous reviews.
- Library declarations opened at the pins: `CategoryTheory.Abelian.hasCoequalizers` (`Mathlib/CategoryTheory/Abelian/Basic.lean`, an instance for every abelian category), `Bimod.monoidalCategory` and its variable block (`TauCeti/CategoryTheory/Monoidal/Bimod.lean`).
- Cross-roadmap citations resolved: FiniteTensorAndExactModuleCategories §§0.2 and 1.2 at its open head (a new folder; it names this roadmap only as a consumer of its §0.4).
- Dependency check output: `depcheck: 51 roadmaps, 205 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with no message (no declaration, so no one-tactic probe and no `#check` comparison). Nothing changed outside the folder.
- Pull request text read against this head: the last follow-up paragraph states the one change (coequalizers from the abelian structure, §§0.2 and 1.2 kept, README only); the earlier follow-up is tied to its own head and marked historical; supplier, sources and files agree with the head; nothing to correct.
- Overlap check: read FiniteTensorAndExactModuleCategories, TensorGroupActionsAndEquivariantization, ConcreteFusionCategories; nothing shared: the finite Deligne product and Frobenius–Perron theory are owned by FiniteTensorAndExactModuleCategories and cited here; the other two consume this roadmap, as in the previous review (the change touches no ownership).
- Source independence: changed passages only; 1 passage compared with 1 source (EGNO), none shared; largest share EGNO as before; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layer 3 is the centre criterion of [EGNO] Theorem 8.12.3, whose converse is proved as in Ostrik–Utiralova (2026, Corollary 5.14) from the simple-algebra theorem of Coulembier–Stroiński–Zorman (2025); Layer 2.1 is the balanced product of Douglas–Schommer-Pries–Snyder (2014). Rests on the sources read.

## Not verifiable

- The description's account of earlier elaboration runs elsewhere ("OD jobs targets-01/targets-02") cannot be checked from the repository; the file was elaborated again here at the pins.

## Source issues

- none

## For the human reviewers

- [DSPS], [CSZ] and [OU] are cited in their arXiv versions only; [OU] (arXiv:2602.10519v2, 2026) is a preprint, and the converse of the headline criterion rests on it and on [CSZ].
- The README's opening (lines 17–20) and the description credit a named person and an AI drafting tool; whether such a paragraph belongs in a roadmap is yours to decide.
- `Suggested.lean` states no theorem: every headline needs the dual tensor category or the general Frobenius–Perron dimension, neither at the pins; the acceptance test is therefore empty until the supplier's and this roadmap's carriers exist.
