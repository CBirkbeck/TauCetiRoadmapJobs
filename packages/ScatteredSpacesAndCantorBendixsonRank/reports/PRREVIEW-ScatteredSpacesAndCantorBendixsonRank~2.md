# Review of ScatteredSpacesAndCantorBendixsonRank (pull request #3355 at e692782)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 18 lines changed since `794e2ba`, which rename Mathlib's iterated derived set and perfect kernel to their root-namespace names and open the `sᵈ[a]` notation as a scoped notation; both match the pinned Mathlib, no statement changed, and `Suggested.lean` elaborates with `sorry` as the only warning. There are no small corrections and two format notes carried from the previous review, neither blocking. One question on reuse of a public formalisation is left to the human reviewers.

## N01 — The base case of the Mazurkiewicz–Sierpiński induction is on p. 19, not p. 18

In 3.2 (README line 252) "the proof there starts from `(1, 1)`" follows the locator "p. 18" (line 249). Page 18 carries the characteristic system and the statement; the proof, with its base case `(1, 1)`, opens p. 19 (MazurkiewiczSierpinski1920 lines 66–69 for the statement, lines 73–75 for the base case). Writing "the proof (p. 19) starts from `(1, 1)`" would make the locator exact.

## N02 — The scope paragraph could say where the "fewer than continuum many points" theorem is stated

The scope section says that this theorem is not stated here and follows from 4.1 (README line 412). The open roadmap CardinalInvariantsOfTopologicalSpaces states it as its 3.2. It is not on main at this head, so nothing is needed yet; once it is, a clause naming it would save a reader the search.

## Previous findings

The previous review, of `794e2ba`, had no finding and no small correction; its two format notes are accounted for here.

- N01 — not repaired: "Mazurkiewicz–Sierpiński, p. 18 … the proof there starts from `(1, 1)`" (README lines 249–252); carried as N01.
- N02 — not repaired: "The theorem that a compact Hausdorff space with fewer than continuum many points is scattered is not stated here" (README line 412); carried as N02, nothing needed before the neighbour is on main.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `sᵈ[a]` is Mathlib's `iteratedDerivedSet s a` | the name and the notation at the pin; stages 0, successor, limit | root `iteratedDerivedSet` is `gfpApprox relDerivedSet s`; `CantorBendixson.iteratedDerivedSet` is a deprecated alias; notation `scoped[CantorBendixson]`; `_zero`, `_succ` (`relDerivedSet sᵈ[a]`), `_limit` (`⋂ b < a`) as the README says | README and pin agree | none |
| Conventions: `perfectKernel s` is the intersection of all stages | definition at the pin | root `perfectKernel s := ⋂ a, sᵈ[a]`; `CantorBendixson.perfectKernel` a deprecated alias | README and pin agree | none |
| `Suggested.lean` header: `open scoped CantorBendixson` | 1.2, 2.1, 2.2, 3.2 (the four statements using `sᵈ[a]` or `perfectKernel`) | all four elaborate; the diff changes no statement line; `a : Ordinal.{u}` for `X : Type u` in each | statements unchanged | none |
| 2.1 countable stabilisation (cites both renamed objects) | `X = ∅`; `{0} ∪ {1/(k+1)}`; `ℚ` | `∅`: `a = 0`, both sides `∅`. Sequence: stages `X, {0}, ∅`, kernel `∅` first at `a = 2 < ω₁`. `ℚ`: every stage `ℚ`, `a = 0` | true | none |
| Supplier contracts, Mathlib names | 36 names of the "From Mathlib" list checked with `#check` at the pin | all 36 resolve; no deprecation warning | contracts exact | none |

The rows for the statements the diff does not touch stand as in the previous review, of `794e2ba`.

Overlap check: read CantorSetAndCompactMetricSpaces, MetrizationTheorems, CardinalInvariantsOfTopologicalSpaces (open), BorelEquivalenceRelations, CountableStructureSpaces, CountableModelCounting (main); nothing shared. CardinalInvariantsOfTopologicalSpaces owns the theorem on fewer than continuum many points (its 3.2), which this roadmap leaves out; CountableModelCounting's back-and-forth scatteredness is a different notion.

Source independence: changed passages only; 3 changed passages (the two convention sentences, the supplier-contract bullet, the module docstring) are about library names and cite no source, none shared; largest share PelczynskiSemadeni1959 and AlvarezSamaniegoMerino2018, 4 of 10 locators each; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: 4.1 and 4.2 are conditions (3) and (10) of the main theorem of Pełczyński–Semadeni (1959) on `C(Ω)` for dispersed compact `Ω`; 3.2 is Mazurkiewicz–Sierpiński (1920), re-proved for metric spaces by Álvarez-Samaniego–Merino (2018). Rests on the sources read (PelczynskiSemadeni1959 lines 130–149; AlvarezSamaniegoMerino2018 line 409).

- Source locators checked against the text: 0 new (the diff changes no locator); the two of N01 stand as read in the previous review.
- Library declarations opened at the pin: `iteratedDerivedSet`, its deprecated alias, the scoped notation, `perfectKernel` and its deprecated alias in `Mathlib/Topology/CantorBendixson.lean`; `relDerivedSet` in `Mathlib/Topology/DerivedSet.lean`; `Perfect.mk_eq_continuum` in `TauCeti/Topology/MetricSpace/Perfect.lean` (`[PolishSpace X]`, nonempty perfect `C`, `#C = 𝔠`); 36 Mathlib names by `#check`.
- Cross-roadmap citations resolved: 1 (BorelEquivalenceRelations on main); no roadmap is a supplier.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates at the pins, 10 `sorry` warnings and nothing else; no `set_option`, no sorried data.
- Automatic checks: all passed on this head.
- Title and description read against this head: they already name `iteratedDerivedSet` and `perfectKernel` without the old namespace; ten theorems, one definition, no roadmap supplier, as the head has.

## Not verifiable

- The journal version of Álvarez-Samaniego–Merino (AJMAA 16, 2019) was not read; Theorem 2.1 and Definition 1.2 were checked in the arXiv text, version 2 (previous review).
- Mazurkiewicz–Sierpiński and Pełczyński–Semadeni were read as OCR of scans: the sentences are legible, several displayed formulas are not (previous review).
- The LeanPool files named in the scope section were not opened at this head; the diff does not touch that passage.

## Source issues

- **Error** in MazurkiewiczSierpinski1920 at the theorem stated on p. 18: the source says a bounded closed countable set with characteristic system `(α, n)` is homeomorphic to a well-ordered set of type `ω^α·n + 1`, with no restriction on `α`; it should be required that `α ≥ 1`, since for `α = 0` the set has `n` points and the ordinal `n + 1`; affects a stated result.

## For the human reviewers

- Licence: the README says an implementer "may reuse or adapt" LeanPool/lean-pool (Apache-2.0, commit c948577) for the converse of 3.2 (README lines 382–400). No declaration of `Suggested.lean` was compared with that repository's files.
