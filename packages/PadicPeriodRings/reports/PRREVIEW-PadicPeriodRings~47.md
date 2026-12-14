# Review of PadicPeriodRings (pull request #5289 at 97d1f97)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4afc439`, so this round read the pull request's title and description against the head. The title's count of 55 and every sentence of the quoted description that concerns this folder agree with the head and with the folder's change against `main`. No finding, no small correction and no format note; the one earlier finding stays deferred to PadicHodgeTheory. One point is left for the human reviewers: the source cited most was not read.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report, of `4afc439`, has no finding (the R01 of an earlier round is D01 above) and no small correction.
- N01 — not repaired: the three names in the unit labels of §§5.7 and 7.5 are untouched. Not written again: the Conventions (line 25) say that names in code font denote the proposed API and need not be declarations.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Title, "55" | the counted bullets of the description | `35+2+4+6+4+1+2+1=55`; the last `1` is the AutomorphicCongruences bullet, new since the previous round's 54 | agrees | none |
| Description, "35 new units in 12 supplier roadmaps" | rows of the table *New units* | `11+6+3+3+2+1+2+1+1+3+1+1=35`, 12 rows | agrees | none |
| Description, "24 README files" and the `Suggested.lean` files it names | diff against the merge base `66d1f26` | 30 files: 24 READMEs, 6 `Suggested.lean` (the five of the paragraph and AutomorphicCongruences, named in the sentence after it) | agrees | none |
| Description, PadicPeriodRings row of *New units*: §5.7, §7.5 for ProetaleCohomologyOfPAdicCurvesAndTowers | headings added against the merge base; the consumer's supplier contracts | 2 headings added, §§5.7 and 7.5; consumer cites PadicPeriodRings §5.7 at its README line 1011 | agrees | none |
| Description, "one word … 'catalogue' becomes 'list' in the DerivedModuleAlgebra row" | word diff of the folder | the row differs in that one word | agrees | none |
| Description, pins "Mathlib `9a422c5` and Tau Ceti `f98bd9c`" in the Mathlib row and first Tau Ceti row | `lake-manifest.json`; README supplier table | manifest: Tau Ceti `f98bd9c3…`, Mathlib `9a422c5b…`; both rows and the second Tau Ceti row carry these | agrees | none |
| Description, ramification filtration's module `TauCeti.RingTheory.LocalRing.RamificationGroup.Basic` | pinned Tau Ceti | file `TauCeti/RingTheory/LocalRing/RamificationGroup/Basic.lean` exists and declares `ramificationGroupReal` | agrees | none |
| Description, "§5.2 no longer calls `f98bd9c` later than the dependency pin" | word diff inside §5.2 (line 533) | removed: "which is later than the dependency pin" and "not assertions that those declarations exist at the pin" | agrees | none |
| Description, §6.2 *Source* line and Fontaine's pages | word diff; References lines 926 and 935 | "finite-`K`" removed; Fontaine 59–101; Colmez's appendix pp. 103–111 listed separately | agrees | none |
| Description, LocalGaloisDeformationRings §0.2 needs "PadicPeriodRings §§6.1–6.3 and 7.3" | headings of this README | §§6.1, 6.2, 6.3 (lines 704–728) and 7.3 (line 794) exist | agrees | none |
| §7.5 Check, "`θ(log[x])=log(1+p)` has valuation one for odd `p`" (cited by the description's §§5.7, 7.5 row) | `p=3`, `p=2` | `p=3`: terms `3, −9/2, 9`, valuations `1, 2, 2`, sum has valuation 1. `p=2`: `v(log 3)=v(log 9)−1=3−1=2`, so "odd" is needed | Check true as stated | none |

The rows for the untouched statements stand as in the previous review, of `4afc439`.

- Folder against the previous head: 0 changed lines. Folder against the merge base: 57 insertions, 6 deletions in `TauCetiRoadmap/PadicPeriodRings/README.md`; 8 layers, none removed, retitled or added; no Lean declaration removed, added or restated.
- Library declarations opened at the pin: 4 (`TauCeti.Perfectoid.bMaxPlusFrobeniusEqLocusEquiv`, `TauCeti.WittVector.map_residue_cyclotomicXi_eq_natCast`, `TauCeti.WittVector.range_padicConstants`, `TauCeti.IsLocalRing.ramificationGroupReal`), all present.
- Cross-roadmap citations resolved: 2 (LocalGaloisDeformationRings §0.2 and ProetaleCohomologyOfPAdicCurvesAndTowers into this folder); no changed section of this folder cites another roadmap, so there is no table of supplier citations this round.
- Pull request text: the title, the first bullet, the table *New units*, the files paragraph and the quoted part of the table of declarations that are not closed were read against the head; none is contradicted.
- Dependency check: `depcheck: 28 roadmaps, 120 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`: exit 0, 14 `sorry` warnings, nothing else. The automatic checks all passed.
- Source locators checked: 0; nothing in the folder changed and no target of the seeded sample lies in a changed passage.

Overlap check: read PadicHodgeTheory, CrystallineRepresentationsAndKisinModules and FiniteFlatGroupsAndIntegralPadicHodgeTheory. The Teichmüller logarithm series on `1+m_{C^♭}` is shared with PadicHodgeTheory §0.5; its owner is PadicPeriodRings §5.7, the earlier roadmap (D01). Nothing else is shared. The other open pull request that changes this roadmap merges cleanly with this one. The two-adders line of AlgebraicModuliForArithmeticGeometry §7.10.3 concerns another folder of this pull request.

Source independence: changed passages only; 0 changed passages, compared with 0 sources, none shared. Largest share Brinon–Conrad, 31 citing lines, text not available. No layer added, removed or reordered, so contents not compared.

Research link: §§5.7 and 7.5 are the `B_cris^+` forms of Colmez's eigenspace statements for `B_max^+` (Colmez 2002, Prop. 9.2 and 9.12) and of Fontaine's sequence for `Fil^r B_cris^+` (Fontaine 1994, Thm 5.3.7); ProetaleCohomologyOfPAdicCurvesAndTowers uses them for period spaces over `C`. Rests on the README and the two texts read.

## Not verifiable

- The targets of the seeded sample (§§1.2, 1.5, 1.7, 1.9, 2.7, 3.3, 4.1, 4.2, 5.4–5.7, 6.1, 6.3, 7.1) lie in text no change touches and were not reopened.
- The description past the cut of the quoted copy was not read: the count "17" of the declarations that stay declared, whose table is cut, and the notes after it.

## Source issues

- none

## For the human reviewers

- Not tested: the source cited most, Brinon–Conrad's CMI notes (31 citing lines in `TauCetiRoadmap/PadicPeriodRings/README.md`), was not read. The pull request's changes to this folder cite no new source and add no layer.
