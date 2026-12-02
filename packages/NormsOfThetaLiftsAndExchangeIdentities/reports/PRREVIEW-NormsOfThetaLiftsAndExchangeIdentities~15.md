# Review of NormsOfThetaLiftsAndExchangeIdentities (pull request #3415 at 14d8d67)
Folder: `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `06d5fff`, and a reading of the pull request's title and description against this head. The one small correction of the previous review is repaired: the module docstring now locates the orthogonality of the glued forms to the false lifts at 7.3 (b), where the README states it. The title and the description agree with the change to this folder. Accepted with no finding, no small correction and no format note; the standing facts about the unpublished formal proof are left for the human reviewers.

## Previous findings

- C01 (small correction; the previous review had no finding) — repaired: `Suggested.lean` lines 29–31 now read "the gluing identity and the orthogonality of the glued forms to the false lifts (7.3 (a), (b))"; README 7.3 (b), line 1739, is that orthogonality. No new problem.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Docstring bullet, `Suggested.lean` lines 29–31: "(7.3 (a), (b))" | README 7.3 items (a)–(d), lines 1737–1745 | (a) gluing identity `c′_ϑ·glue_ϑ^*∘Θ_{j,ϑ} = Θ°`; (b) orthogonality to false lifts; (c) injectivity of `Θ°`; (d) `c′_ϑ ≠ 0` | locator now correct |
| 7.3 (b), cited by the changed line: `⟨glue_ϑ(Θ° y), Ξ⟩ = 0` for false lifts `Ξ` | `y = 0`; `𝒢(W_j) = 0`; method via 7.1 (c) and 5.4 (a), (d) | `y = 0`: `glue_ϑ(0) = 0`, pairing `0`; zero space: only `y = 0`; pairing is a sum of periods, each `0` by 5.4 | holds; statement unchanged since the merge base |
| Same bullet, 5.4 and "not statable" claim | file's declarations | `Suggested.lean` declares 0 theorems and 0 definitions; forms, Hecke polynomial operators and descents absent at the pins as the docstring says | consistent |
| Description, row "(seesaw identity) of 7.3 (a) → the gluing identity, NormsOfThetaLiftsAndExchangeIdentities" | diff of the folder against the merge base | 12 lines: Layer 7 introduction, heading 7.3, label of (a), docstring bullet renamed; one sentence added on what [ShortProof] calls (a) | as stated |
| Description, bullet on this folder's docstring: "at 7.3 (b) … It said 7.3 (c), which is the injectivity of `Θ°`" | merge-base and head docstring; README line 1743 | base "(7.3 (a), (c))", head "(7.3 (a), (b))"; (c) is "`Θ°` is injective" | as stated |
| Description: "Fifteen section headings are retitled, and so is the title of CrystallineRepresentationsAndKisinModules"; "The family index follows in four places" | headings removed and added in the whole diff; index diff | layer and section headings retitled: 4 + 3 + 1 + 5 + 2 = 15; title changed in README and `Suggested.lean`; index: 4 changed passages | as stated |
| Description: "in the five `Suggested.lean` files that change, only module docstrings do" | `.lean` hunks of the whole diff | 5 files; every changed line is a docstring bullet or the docstring title; declarations added or removed: 0 | as stated |
| Description: formal proof's names remain only in sentences saying what the proof calls an object, "with the declaration that the section already cited" | README lines 1747, 1756 | `New.Rows.twistFactor_smul_adjoint_glue_comp` is in the new sentence and already in the pointer line of 7.3; remaining "seesaw" in the folder: line 1721 (the literature's) and line 1747 | as stated |
| Title "ShortGRH: descriptive names for further notions of the route" | the folder's change | a rename in four places, one added sentence, one corrected locator (the description names it among the four corrected passages) | describes the change |

The rows of the previous review for the untouched statements stand as in that review, of `06d5fff`.

- Changed passages read: 1 (the docstring bullet). Affected passages read: README 7.3 (a)–(d) and its method paragraph. No target of the seeded sample lies in them (7.3 is not in the sample).
- Source locators checked: 0 new; the changed line cites this roadmap's own 7.3 and 5.4 only.
- Library declarations opened: 0 (the change names none).
- Cross-roadmap citations in the changed line: 0. Other `Suggested.lean` files and the family index cite no item of 7.3 by letter.
- Record: against the merge base no layer, section id or item is removed; heading 7.3 keeps its id and subject; no Lean declaration added or removed.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/Suggested.lean` exits 0 with no output; single `import Mathlib`, no `set_option`, no declaration, so the `#check` comparison and the one-tactic probe have no subject. The worker's automatic checks all passed. The pull request changes nothing outside the family's folders.

Overlap check: read ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, SeesawForThetaChains, ThetaKernelsForUnitaryDualPairs (open), DeterminantsOfThetaLiftChains, ShortGRH, SiegelWeilAndRallisFormulasOnUnitaryGroups (main) as far as the changed text is concerned; nothing shared: the change adds no object.

Source independence: changed passages only; 1 passage compared (a locator letter in a docstring), with no source, since it cites the roadmap's own section; none shared. Largest share [ShortProof], 39 pointer lines, every other work being cited by author and year only. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 7.3 adapts the published pairing of a theta lift with integral forms through seesaw identities (Böcherer, Dummigan and Schulze-Pillot 2012; Prasanna 2006); 7.4 adapts Hida's congruence method (1981); Layer 2 is a rank-one case of the Rallis inner product formula (Rallis 1984; Li 1992). Rests on the README.

## Not verifiable

- The description's counts for the generated target list ("102 areas, 149 roadmaps, 2,705 items") and its account of how the change was checked concern files and work outside this folder and were not recomputed.
- The description's sentences about the other roadmaps of the family (the corrected passages of CompositeThetaLiftsAndShortForms, DeterminantsOfThetaLiftChains and IdelicReciprocityCountsAndCyclotomicClassGroups) were read only for the counts in the table above; each has a review of its own.

## Source issues

- none

## For the human reviewers

- Scope: [ShortProof], an unpublished formal development of a proof of the Riemann hypothesis for Dirichlet L-functions (README, References), carries every pointer line of the README (39); the published works are cited as origins by author and year.
- Licence: one file of [ShortProof] (`GluingMaps.lean`) was read by the previous review in the worker's sources cache; the licence of its repository was not checked.
