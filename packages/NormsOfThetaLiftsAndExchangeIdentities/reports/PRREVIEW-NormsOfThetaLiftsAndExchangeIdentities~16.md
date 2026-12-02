# Review of NormsOfThetaLiftsAndExchangeIdentities (pull request #3415 at 59c91a9)
Folder: `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `14d8d67` (0 lines), and the previous review left no finding, small correction or format note to repair. The title and the description, which gained a bullet on 5.1 (2) of IdelicReciprocityCountsAndCyclotomicClassGroups since that review, were read against this head and agree with the change to this folder and with the counts they give for the whole pull request. Accepted with no finding, no small correction and no format note; one question for the author about the family index, and the standing facts about the unpublished formal proof are left for the human reviewers.

## Questions for the author

- The description says the Summary of CompositeThetaLiftsAndShortForms was corrected because it said the chain of lifts is applied to "the Poincaré series" of the source form, where ThetaLiftChainsAndTheSeesawIdentity 3.20 has its image under the Poincaré map. The family index (`TauCetiRoadmap/ShortGRH/README.md`, lines 134–135), which this pull request rewords, still reads "the chain `Θ_ϑ` applied to the Poincaré series of a ramified source form". Is the index meant to keep the looser wording? It is outside this folder, so I did not check it against 2.19 and 4.2 (c).

## Previous findings

- none to account for: the previous report, of `14d8d67`, has no finding, no small correction and no format note; its repaired C01 (docstring locator "(7.3 (a), (b))", `Suggested.lean` lines 29–30) stands unchanged at this head.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 7.3 (a), (c), (d), cited by the description's table row and docstring bullet | `ϑ = 1`; two twists; `c′_ϑ = 0`; `𝒢(W_j) = 0` | `ϑ = 1`: ratio `|c′_1|²/|c′_1|² = 1 = Γ_j(1)/Γ_j(1)`; two twists: `c′_ϑ·glue_ϑ^*Θ_{j,ϑ} = c′_1·glue_1^*Θ_{j,1}`; `c′_ϑ = 0` ⇒ `Θ° = 0` ⇒ `𝒢(W_j) = 0`, excluded by `d_T > 0` | consistent; only (d) uses `d_T > 0`, and the *Needs* line cites it |
| Description, table row "(seesaw identity) of 7.3 (a) → the gluing identity" | folder diff against the merge base `bcac449` | 12 lines (7 added, 5 removed): Layer 7 introduction, heading 7.3, label of (a), one added sentence on what [ShortProof] calls (a), docstring bullet | as stated |
| Description, bullet on this folder's docstring ("7.3 (b) … It said 7.3 (c)") | base and head docstring; README lines 1739, 1743 | base "(7.3 (a), (c))", head "(7.3 (a), (b))"; (b) is the orthogonality, (c) is "`Θ°` is injective" | as stated |
| Description: "five passages that it corrects (the last five bullets below)" | bullets of "What changes" | last five: Composite Summary; Determinants 5.9; this folder's docstring; Idelic docstring; Idelic 5.1 (2) — 5 | as stated |
| Description: "Fifteen section headings are retitled, and so is the title of CrystallineRepresentationsAndKisinModules" | `##`/`###` headings removed and added in the whole diff | 4 + 3 + 1 + 5 + 2 = 15 (Crystalline, Idelic, this folder, ThetaLiftChains, Weil); title changed in README and `Suggested.lean` | as stated |
| Description: "in the five `Suggested.lean` files that change, only module docstrings do" | `.lean` hunks of the whole diff | 5 files; every changed line is a docstring title or bullet; declarations added or removed: 0 | as stated |
| Description: "The family index follows in four places" | diff of the family index | 3 hunks, 4 changed passages (chain identity twice, the roadmap's title, "value-field modules") | as stated |
| Description: "No statement of a section, no formula or section number …" (for this folder) | folder diff | no formula, hypothesis, section number or *Needs* line changed; heading 7.3 keeps its id and subject | as stated |
| Title "ShortGRH: descriptive names for further notions of the route" | the folder's change | a rename in four places, one added sentence, one corrected locator, which the description lists | describes the change |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `14d8d67`.

- Changed passages in the folder since `14d8d67`: 0. No target of the seeded sample lies in a changed passage.
- Source locators checked: 0 new (no changed passage cites a source).
- Library declarations opened: 0 (`Suggested.lean` declares nothing and the change names none).
- Cross-roadmap citations: the head merged main since `14d8d67`; the roadmaps that merge changed in the family (CrystallineRepresentationsAndKisinModules, GaloisRepresentationsOfUnitaryEigenforms, IdelicReciprocityCountsAndCyclotomicClassGroups, PadicComparisonForFunctorCohomology, AbelianSchemesWithThetaStructuresAndTheirCohomology) and PadicPeriodRings, PadicHodgeTheory are cited nowhere in this README (0 occurrences), so no citation of it moved.
- Record: against the merge base no layer, section id or item is removed; 8 layers at base and head; no other roadmap cites 7.3 of this roadmap by its heading anchor.
- Dependency check: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/Suggested.lean` exits 0 with no output; single `import Mathlib`, no `set_option`, no declaration, so the `#check` comparison and the one-tactic probe have no subject. The worker's automatic checks all passed. The pull request changes nothing outside the family's folders (the diff against main outside them is empty).

Overlap check: read ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, SeesawForThetaChains, ThetaKernelsForUnitaryDualPairs (open), DeterminantsOfThetaLiftChains, ShortGRH, SiegelWeilAndRallisFormulasOnUnitaryGroups (main) as far as the changed text is concerned; nothing shared: the folder did not change and adds no object.

Source independence: changed passages only; 0 passages compared, with no source, since the folder has no changed passage; none shared. Largest share [ShortProof], 39 pointer lines, every other work being cited by author and year only. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 7.3 adapts the published pairing of a theta lift with integral forms through seesaw identities (Böcherer, Dummigan and Schulze-Pillot 2012; Prasanna 2006); 7.4 adapts Hida's congruence method (1981); Layer 2 is a rank-one case of the Rallis inner product formula (Rallis 1984; Li 1992). Rests on the README.

## Not verifiable

- The description's counts for the generated target list ("102 areas, 149 roadmaps, 2,705 items"), its statement about the 22 roadmaps of the earlier pull request and its account of how the change was checked concern files and work outside this folder and were not recomputed.
- The description's sentences about the mathematics of the other roadmaps of the family (the corrected passages of CompositeThetaLiftsAndShortForms, DeterminantsOfThetaLiftChains and IdelicReciprocityCountsAndCyclotomicClassGroups, including the new bullet on 5.1 (2)) were read only for the counts in the table above; each has a review of its own.

## Source issues

- none

## For the human reviewers

- Scope: [ShortProof], an unpublished formal development of a proof of the Riemann hypothesis for Dirichlet L-functions (README, References), carries every pointer line of the README (39); the published works are cited as origins by author and year.
- Licence: one file of [ShortProof] (`GluingMaps.lean`) was read by an earlier review in the worker's sources cache; the licence of its repository was not checked.
