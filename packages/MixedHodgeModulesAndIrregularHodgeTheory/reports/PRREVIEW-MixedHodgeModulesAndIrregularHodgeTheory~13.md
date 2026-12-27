# Review of MixedHodgeModulesAndIrregularHodgeTheory (pull request #6898 at 3b35981)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding. The folder is unchanged since the previous review of this same head, so this round read the pull request's title and description against the head; for this folder they describe the change correctly (sections 1.6 and 1.7 at the end of Layer 1, and the four lists that gain entries), except for one sentence of the validation paragraph. Two small corrections (one inherited from main, one on the description) and one inherited format note, none blocking; D01 stays deferred and nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## C01 — Untouched text: five supplier gaps remain in README.md §§1.5, 3.1, 4.2, 5.1, 10.5 and 10.7

The contracts inherited from main still ask other roadmaps for regular-holonomic stability, the rational and complex local-system comparison, holonomic specializability, the Cohen–Macaulay property of normal semigroup algebras, and rounded toric vanishing, so five statements this roadmap rests on have no owner that states them. In a separate change, state them as new sections at the end of SpringerResolutionAndCharacteristicCycles Layer H (two), ComplexComparisonPartII Layer C6, the layer of GroebnerGeometry that holds §G2, and AnalyticToricGeometryPartII Layer 0, and cite those sections; a statement special to this roadmap is stated here instead. This pull request did not write them and is not asked to repair them.

## C02 — The description's validation paragraph says no path changes outside the four roadmap folders, but the head also adds a fingerprint-change record

The sentence "no path changes outside this roadmap's folder and the three supplier folders above" is contradicted by the head, which adds `goals/fingerprint-changes/EtaleHomotopyTypes-0ea5f05d.toml` (87 lines). That file classifies six units of this folder (Layer 1 and §§1.1–1.5) as `editorial`, because the Layer 1 dependency paragraph gains the needs of 1.6 and 1.7; a reader of the description does not learn that the record exists or that it covers this roadmap. Text that would be right: "no path changes outside this roadmap's folder, the three supplier folders above and the fingerprint-change record `goals/fingerprint-changes/EtaleHomotopyTypes-0ea5f05d.toml`, which classifies as editorial the changes to the Layer 1 units of MixedHodgeModulesAndIrregularHodgeTheory and to the units of EtaleHomotopyTypes whose dependency lists gained entries".

## N01 — Untouched text: README.md gives extraction-line locators on 23 lines

Examples are "Sai90 lines 3249–3251" in Conventions (line 58) and "AS lines 569–573" in §10.6 (line 1055); a reader holding the published text cannot resolve them. None is in a line this pull request added. In a separate change, remove them and keep the theorem, section or printed-page locators beside them.

## Previous findings

The previous report had no P1 or P2 finding. Its corrections and note:

- C01 — not repaired: the five inherited "must provide" contracts stand in the supplier contracts (README lines 1179–1245); carried as C01, text of main.
- C02 — not repaired: deferred (D01)
- N01 — not repaired: the same 23 README lines keep extraction-line locators; carried as N01, text of main.

## Verified sound

| Statement | Instances tried | Values on one side | Values on the other side | Result / change |
|---|---|---|---|---|
| §1.7 normalization (finite flat, `d = 0`), cited by the description | `f : A¹ → A¹`, `z ↦ z²`, degree 2 | `f^*[A¹] = [f⁻¹A¹] = [A¹]`; `f_*[A¹] = deg(f)·[A¹] = 2[A¹]` | `n·[A¹]` with `n = 2` | Equal; fibre over 0 has one point, so point-counting would give 1 there: the trace is needed. No change |
| §1.7 role of the bound `d` | `j : G_m → A¹`, `d = 0` and `d = 1` | `d = 0`: `R⁰j_! j^*F → F`, restriction, `[A¹] ↦ [G_m]` | `d = 1`: `R²j_! j^*F = 0`, pullback 0 | Check distinguishes the two; no change |
| §1.6 Check on `Rj_*` for the punctured disc, cited by the description | `j : Δ∖{0} → Δ`, stalk at 0 | `H^*(small punctured disc) = H^*(S¹)`: `Λ` in degrees 0, 1 | `Λ ⊕ Λ[−1]` | Equal; no change |
| §1.6 negative control | punctures at `0` and `1/n`, `n ≥ 2` | `H¹` at 0 of a disc with infinitely many punctures: infinite-dimensional | finite-dimensional stalks required | Not constructible, as stated; no change |

The rows for untouched statements stand as in the previous review, of `3b35981`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | EnhancedDerivedSheaves §§0.1–0.4, E1.4 | yes, main | yes | Headings 0.1–0.4 and E1.4 present on main; derived module-sheaf categories, tensor, internal Hom, derived functors |
| 1.6 | ComplexComparisonPartII §C-1.1 | yes, main | yes | Analytic local models and scheme analytification |
| 1.6 | ComplexComparisonPartII §C6.1 | yes, main | yes | Compact-support theory; `Rf_!` between paracompact locally contractible spaces, as 1.6 restricts it |
| 1.7 | ComplexComparisonPartII §§C-1.1, C-1.2 | yes, main | yes | Completed-stalk comparison used for flatness of `f^an` |

- Pull request text against the head: 9 statements about this folder checked (title; 1.6 and its subject; 1.7; position at the end of Layer 1; Layer 1 dependencies; supplier contracts for `TauCeti.ComplexAnalyticSpace` and §C-1.2; two references; downstream-consumer entry; "nothing else changes"); 8 hold, 1 is C02. The folder's change is 41 insertions and 2 deletions in README.md only; no heading, layer or Lean declaration removed.
- Consumer entry: DonaldsonThomasTheoryDictionary cites this roadmap's §§1.2–1.4, 1.6 and 1.7 at the head (20 mentions), as the added consumer line says.
- Library: `TauCeti.ComplexAnalyticSpace` is declared in `TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean` at the pin; 13 elaborated signatures unchanged, none lost a section binder.
- Fingerprints: 6 units of this folder recorded `editorial` and read so; §§1.1–1.5 are textually unchanged and only the shared dependency paragraph gains the separately scoped needs of 1.6 and 1.7, so no hypothesis or conclusion changes.
- Changes outside the folder: none beyond the three other roadmap folders of the pull request and its fingerprint record; `metadata.toml` has `core = true`, right for a `math.AG` roadmap.
- Automatic checks, run again: `depcheck: 180 roadmaps, 1085 edges, 0 problem(s)`; `sections: 0 finding(s) against 1852cceb1965 (CYCLE, UNRESOLVED and HELD block)`; the targeted build passed; the five supplier gaps are inherited from main, none new.
- Elaboration: `lake env lean` on `TauCetiRoadmap/MixedHodgeModulesAndIrregularHodgeTheory/Suggested.lean` succeeded with one `declaration uses sorry` warning and no error.
- Filed text: none found.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, LefschetzPencilsAndVanishingCycles, EtaleDualityAndPerverseSheaves; nothing shared (the first consumes this roadmap's Hodge theory; the other two own trait and étale vanishing cycles and étale perverse operations, distinct from the analytic categories of 1.6). The other open change to this folder merges cleanly with this one.

Source independence: changed passages only: nothing in the folder changed since the previous review, so no passage and no source was compared again; FSY remains the source with the largest share of locators as that review found; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Saito's theorems on Hodge modules (1988, 1990), Esnault–Sabbah–Yu's `E₁`-degeneration (2017) and Fresán–Sabbah–Yu's Kloosterman results; the added 1.6 is the setting in which Brav–Bussi–Dupont–Joyce–Szendrői (2015, §2.6) build perverse sheaves of vanishing cycles. Rests on the README's summary and BBDJS15 §2.6 as read.

Scope: mainstream mathematics — the added sections state results of Brav–Bussi–Dupont–Joyce–Szendrői, J. Singul. 11 (2015) (venue from its DOI, 10.5427/jsing.2015.11e; text read from arXiv:1211.3259v4) and Verdier, Astérisque 36–37 (1976), pp. 101–151 (title page read on Numdam); no author is the pull request's; the sections serve DonaldsonThomasTheoryDictionary.

## Not verifiable

- BBDJS15 journal pagination: only arXiv:1211.3259v4 was read, whose pagination the README says it uses.
- The description's statements about DonaldsonThomasTheoryDictionary, EtaleHomotopyTypes and SchemeAndStackFoundations, and its generated blocks, were not checked here: each of those folders has its own review.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folder flags the SchemeAndStackFoundations README (its new §1.33 stands before §1.34 instead of at the end of the layer); that folder is one of this pull request's own and has a review of its own, and the placement is no change to, or defect of, this folder.

## Source issues

- none

## For the human reviewers

- none
