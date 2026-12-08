# Review of FaltingsFinitenessAndIsogenyTheorems (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `30a5c54`, and this round read the pull request's title and description against the folder's change and re-resolved the folder's citations of PadicPeriodRings, whose README changed since. Accepted: no finding, no small correction and no format note. The six citations of PadicPeriodRings point to §2.8, which at this head still states the Tate–Sen theorem and the character criterion with the same hypotheses, and the description's migration table and paragraph on consumer repairs describe exactly this folder's change. Nothing new is left for a human to decide beyond the two points carried over.

## Previous findings

- The previous report (of `30a5c54`) had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Six citations "PadicPeriodRings §2.8" (README lines 659, 712, 767, 792, 2383, 2546), with `tateSen_H0`, `tateSen_H1`, `tateSen_character` | supplier README and `Suggested.lean` at this head | heading "2.8 Tate–Sen cohomology and the character criterion"; three theorems of those names declared, docstrings cite §2.8; supplier's change since `30a5c54` has no hunk inside §2.8 | resolve, 6 of 6 |
| Gloss in R28.2.5 Needs and the contract bullet: `C(ψ) ≅ C` exactly when `ψ` has finite image on inertia, against §2.8 part 3 | `ψ = χ` cyclotomic; `ψ` unramified with `ψ(Frob) = 1 + p`; `ψ` of finite order | `χ(I)` infinite: `H⁰(C(χ)) = 0`, no invariant unit; `ψ(I)` trivial or finite: `H⁰` one-dimensional over `K`, a nonzero invariant gives `C ≃ C(ψ)` | agrees in both directions |
| Description's migration row "§2 General-base Tate–Sen → … character criterion §2.8" against the folder's diff from the merge base | the 6 changed line pairs | each replaces "PadicPeriodRings §2" by "§2.8"; one also replaces the bare name `tateSen` by `tateSen_H0`, `tateSen_H1`; 0 headings, 0 layers, 0 Lean declarations changed | description agrees with the head |
| Description: "Suggested.lean changes … documentation only"; "Based on upstream main e13c39f" | this folder's `Suggested.lean`; the merge base | 0 lines changed in the Lean file; merge base `e13c39f` | not contradicted |

The rows for the untouched statements stand as in the previous review, of `30a5c54`.

- Cross-roadmap citations resolved: 6 (all citations of PadicPeriodRings in the README), against PadicPeriodRings as this pull request has it.
- Library declarations opened: none new; the supplier's three theorems read in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean` of this head.
- Source locators checked: none; the folder is unchanged and the seeded sample (arithmetic closed-orbit adapter, integral idempotents, canonical polarization without a curve point) lies in untouched text that cites no changed passage.
- Dependency check: `depcheck: 45 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 10 warnings, all `sorry` on the 10 theorems; no error.
- Automatic checks: all passed. Every file the pull request changes against its merge base lies in a roadmap folder it owns; the six files changed since `30a5c54` are in BreuilKisinModules, DerivedDeRhamCohomology, PadicHodgeTheory, PadicPeriodRings and SelmerIwasawaCohomology, each with its own review.
- Pull request text: title and description read in full against the folder's change (12 lines, citations only) and the head; no sentence is contradicted by this folder, and the change to it (a consumer's citations moved from §2 to §2.8) is stated by the migration table and the paragraph on consumer repairs.
- Overlaps: the seven open pull requests listed as conflicting conflict in other folders of this pull request, not in this one; no id cited here is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of this roadmap.

Overlap check: read ArakelovGeometryAndAbelianHeights, NeronModelsAndSemistableAbelianVarieties, AbelianSchemesAndArithmeticModuli; the change moves no object; the height package (stable and relative heights, isogeny formula, finiteness over `K̄`) is owned by ArakelovGeometryAndAbelianHeights and cited here; the descent to `K`, the determinant argument and the Tate and Shafarevich theorems are owned here.

Source independence: changed passages only: 0 passages changed since `30a5c54`, so none compared; no layer added, removed or reordered, so the arrangement was not compared again (largest share of locators faltings-1983, as in the earlier review).

Research link: The headline targets are the theorems of Faltings 1983 (with the 1984 erratum) as presented by Deligne 1985 and Milne 2008; the README's consumers use them for modularity of elliptic curves and GL₂-type abelian varieties and for the Lawrence–Venkatesh method. Rests on the README's references and consumer list.

## Not verifiable

- Milne's *Abelian varieties* (the source of the three sampled targets) is not among the texts available this round; the sample lies in untouched text and was not re-checked.
- Ownership against the open pull requests was checked only for the Tate–Sen criterion (one owner, PadicPeriodRings).

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new numbering of PadicPeriodRings was applied: this folder's six citations were checked to point to §2.8, which states the Tate–Sen theorem and character criterion; the numbers of main were not asked for.
- Arrangement (untouched, carried from the earlier review): the layers run in the order of Faltings 1983 §§2–6, not one to one; the earlier review judged the order forced by the proofs.
- Licence (untouched): the README's Provenance section describes the Apache-2.0 formalization AxiomMath/Mordell and says nothing is taken from it; that repository was not opened.
