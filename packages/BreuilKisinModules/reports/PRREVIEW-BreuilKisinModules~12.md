# Review of BreuilKisinModules (pull request #5289 at 1e7b061)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `26362ff` (0 lines), so this round read the pull request's title and description against this head. Every sentence about this roadmap holds, and so do the counts of new units, suppliers, files and declarations kept; the count of closures does not: the title and the citations bullet say 47 and 33, and the head closes 49 and 35, because the two closures made last in PotentialAutomorphyDworkMotivesPartII are not counted or named. Accepted: no findings, one small correction and no format notes; two bookkeeping points are left for the human reviewers.

## C01 — The title and the citations bullet count 47 closures and 33 citations; the head has 49 and 35, the two in PotentialAutomorphyDworkMotivesPartII being left out

A reader who checks the description against the diff finds two closed declarations that it nowhere states. The title reads "Close 47 declared supplier gaps", and the second bullet "33 gap declarations become ordinary citations: 26 of the new units and 7 of statements that `main` already had". Comparing each changed README at the merge base with the head, 49 distinct gap tokens are gone and none is new: 5 + 1 + 1 + 7 + 6 + 2 + 8 + 4 + 2 + 1 + 3 + 3 + 5 + 1 over AdicCoefficientsAndComparisonsPartII, AutomorphicCongruences, BreuilKisinModules, CstConjectureForDaggerVarieties, EnriquesSurfacesAndIntegralNonexistence, KloostermanSheavesAndBesselIsocrystals, LocalGaloisDeformationRingsPartII, ModpRepresentationsOfGL2OverLocalFields, ModularityAndLanglandsExtensionsPartII, PadicDifferentialEquationsAndRigidCohomologyPartII, PotentialAutomorphyDworkMotivesPartII, ProetaleCohomologyOfPAdicCurvesAndTowers, SmallRamificationAndAbelianVarietyBaseCasesPartII and VectorBundlesAndIsocrystalsPartII. The description's own bullets add up to 33 + 2 + 2 + 5 + 4 + 1 = 47. The difference is PotentialAutomorphyDworkMotivesPartII, where three declarations are closed and the description accounts for one (§RD.3.55): its §2.1 now cites ComplexComparisonPartII §C5.8 for Griffiths's residue description of the Hodge filtration (README line 388, contract at line 1685), and its §7.10 cites LefschetzPencilsAndVanishingCycles §1.13 for the specialization of tame local monodromy (lines 1233 and 1707). Both sections are on `main` and are not edited here.

The text that would be right: the title "Close 49 declared supplier gaps …"; in the second bullet "35 gap declarations become ordinary citations: 26 of the new units and 9 of statements that `main` already had", with "PotentialAutomorphyDworkMotivesPartII cites ComplexComparisonPartII §C5.8 for Griffiths's residue description of the Hodge filtration of a hypersurface and LefschetzPencilsAndVanishingCycles §1.13 for the specialization of tame local monodromy at a point" added to the list in parentheses.

## Previous findings

- The previous review, of `26362ff`, had no findings (R-numbered remarks). Its one small correction, the pointer "(last note below)", is repaired: the description now reads "(the note on BreuilKisinModules below)".

<details><summary>What was checked</summary>

The automatic checks all passed at this head; their one note (the bare `import Mathlib`) is form and is not raised. The dependency check reports no problem, and `Suggested.lean` elaborates with no output. The folder is byte for byte as at `26362ff`, so no passage of it was re-reviewed; the sections it cites in the supplier this pull request edits (FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.15, R07.4.41) and PadicHodgeTheory §0.6 were resolved again, and that supplier's folder is unchanged since `26362ff`. The title and the quoted part of the description were read against the head and the counts recomputed from the diff against the merge base: the gap tokens removed and kept in each changed README, the 35 new units of the table, the 29 files changed (24 README files and 5 `Suggested.lean` files, as the "Files changed" paragraph lists them), the 19 declarations of the table of those not closed, the 12, 2 and 7 further declarations kept in CstConjectureForDaggerVarieties, AdicCoefficientsAndComparisonsPartII and KloostermanSheavesAndBesselIsocrystals, and the pins. The seeded sample and the downstream-use check were not repeated, since no sampled section changed. The description is longer than the part read; its notes for review after the first were not read in this round.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 1.2 via FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.41: `φ(e^{⊗n}) = c_E^n E^{−n} e^{⊗n}`, `c_E ∈ 𝔖^×` | `n = 1, 0, −1`; change of basis `e ↦ be` | `c_E E^{−1}`; `1`; `c_E^{−1}E`, height `≤ 1` and not `≤ 0` as `E` is no unit; `c_E ↦ φ(b)b^{−1}c_E`, a unit. §R07.4.15 reads `c_E E^{−1}φ(x)` | holds; cited text unchanged since `26362ff` |
| Title: 47 gaps closed | distinct gap tokens per README, merge base against head | removed 5+1+1+7+6+2+8+4+2+1+3+3+5+1 = 49 in 14 READMEs; introduced 0. Description: 33+2+2+5+4+1 = 47 | off by 2 (C01) |
| Description: 33 citations, 26 + 7, in 13 consumers | tokens closed by citation, per consumer, without ModpRepresentationsOfGL2OverLocalFields | 3+1+1+2+4+2+8+1+1+3+3+5+1 = 35 in 13 consumers; 26 of new units, 9 of sections on `main` | 13 true; 33 and 7 off by 2 (C01) |
| Description: 35 new units in 12 suppliers | the table's rows | 11+6+3+3+2+1+2+1+1+3+1+1 = 35 in 12 rows | true |
| Description: files changed | name list of the diff | 29 files = 24 README + 5 `Suggested.lean` (ModpRepresentationsOfGL2OverLocalFields, BreuilKisinModules, CstConjectureForDaggerVarieties, EnriquesSurfacesAndIntegralNonexistence, ProetaleCohomologyOfPAdicCurvesAndTowers) | true |
| Description: 19 not closed; 12 + 1 further in CstConjectureForDaggerVarieties; 7 in Kloosterman; 2 in AdicCoefficients | tokens at head | Cst 16 = 3 + 12 + 1; Kloosterman 9 = 2 + 7; PadicDifferentialEquations PartII 8 = 7 + the contract kept; AdicCoefficients 2; table rows sum to 19 | true |
| Description: this roadmap (row §R07.4.41; pins `9a422c5`, `f98bd9c`; docstring only) | README lines 210, 294, 1253, 1266, 1286; manifest | manifest revisions begin `9a422c5` (Mathlib), `f98bd9c` (Tau Ceti); no gap token in the folder; `Suggested.lean` declares nothing | true |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `26362ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.41 | yes | yes | no section of the folder changed; resolved again because the supplier is edited by this pull request |
| 3.1 | PadicHodgeTheory §0.6 | yes | yes | on main |

- Source locators checked against the text: 0 in this round (no passage changed); those of the earlier reviews stand.
- Library declarations opened at the pin: none new in this round; those of the previous review stand (the pins are unchanged).
- Cross-roadmap citations resolved at this head: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.15, R07.4.41; PadicHodgeTheory §0.6; for C01, ComplexComparisonPartII §C5.8 and LefschetzPencilsAndVanishingCycles §1.13 on main.
- Record: 7 layers at the merge base and at the head, none removed, retitled or added; `Suggested.lean` declares nothing at either. Folder change against the merge base: 51 lines (28 insertions, 23 deletions).
- Changes outside the folder: all in the 23 other folders the pull request names as its own; nothing outside `TauCetiRoadmap/`.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BreuilKisinModules/Suggested.lean` exits 0 with no output. The file declares nothing, so there is no signature to `#check` and nothing for the one-tactic probe.

Overlap check: read PrismaticCohomologyPartIII, CohomologyComparisons, CrystallineRepresentationsAndKisinModules; nothing shared. `Â_st` and its filtration are owned by PadicHodgeTheory §0.6, the twist `𝔖{1}` by FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.15, R07.4.41; this roadmap cites both. One other open pull request changes this roadmap (the marking of core roadmaps); the two heads merge cleanly. No open pull request drops an id this roadmap cites. AlgebraicModuliForArithmeticGeometry §7.10.3 is added by this and two other open pull requests: the second to merge renumbers its addition and its citations; this roadmap does not cite it.

Source independence: changed passages only: 0 passages compared with 0 sources (the folder did not change); largest share of the locators DuLiu2026; contents not compared (no layer added, removed or reordered).

Research link: Layer 1 is Kisin's finite `E`-height theorem (Kisin 2006) in all weights through the Breuil–Kisin twist; Layers 5 and 7 are Liu's `(φ, Ĝ)`-classification (Liu 2010) in Du–Liu's prismatic form (2026), the semistable analogue of Bhatt–Scholze (2023); Layer 6 is Liu 2018. Rests on the README Summary and References.

## Not verifiable

- Seeded targets 1.1–7.2: no sampled section changed since the previous reviews; not re-verified in this round.
- Breuil 1997 (cited in 3.1): recorded as uncertified; 3.1 was checked against PadicHodgeTheory §0.6 instead, in an earlier review.
- The part of the description after its first note for review: not read in this round, so whether it mentions the two closures of C01 is not known; the title and the second bullet do not.

## Source issues

- none

## For the human reviewers

- The README no longer declares `gap:bk-twist-frobenius-pole`: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.41, added in this pull request, states it. The board's design plan still lists that gap and `gap:breuil-ast-general-K`; its entries would need closing.
- The supplier's change also corrects existing text of §R07.4.15 (the formula `c_E Eφ(x)` to `c_E E^{−1}φ(x)`, and a step of its torsion proof), beyond appending sections; the description says so, and whether that edit form is admitted is for that folder's review.
