# Review of PadicPeriodRings (pull request #5289 at b9c2d6d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `770c4ff`: the five edits repair the three small corrections of the previous review (the pins named in the supplier table and in §5.2, "finite-`K`" in the *Source* line of §6.2, the page range of Fontaine's article), each checked against the pinned libraries, the supplier and the Numdam copy, and none introduces a new problem. The title and description were read against this head and agree with it, counts included. No finding; the one earlier finding stays deferred to PadicHodgeTheory. No small correction and one carried format note, not blocking; one point is left for the human reviewers: the source cited most was not read.

## N01 — Three names in code font in the unit labels of §§5.7 and 7.5 are declared nowhere

`plusPeriodRingsOverC`, `crisPlusEigenspaces` and `crisPlusTateKernel` (lines 683, 865, 877; text this round's change does not touch) are in neither `Suggested.lean` nor the pinned libraries, so a reader who searches for them finds nothing. Writing them as proposed names in prose would settle it.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report, of `770c4ff`, has no finding (its R01 of an earlier round is D01 above). Its three small corrections are repaired:
- C01 — repaired: supplier table rows now read "Mathlib, pinned at `9a422c5…`" and "Tau Ceti, pinned at `f98bd9c…`" (both rows); §5.2 ends "they are presentation APIs to be compared with the canonical objects."
- C02 — repaired: §6.2 *Source* line ends "the consumer's realization comparisons are separate targets."
- C03 — repaired: References give "Astérisque 223 (1994), 59–101."
- N01 — not repaired: untouched; written again above as a format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §5.2, `A[I/p]=A[ξ/p]` for every generator `ξ` of `I` (the statement the changed sentence closes) | `x=aξ∈I`; a second generator `ξ'=uξ`, `u` a unit; `ξ'=pξ` (not a generator) | `x/p=a·(ξ/p)`; `ξ'/p=u·ξ/p`, `ξ/p=u⁻¹·ξ'/p`; `A[pξ/p]=A≠A[ξ/p]` | true; needs "generator", as stated | none |
| Supplier table, Mathlib and first Tau Ceti row: pins | `lake-manifest.json`; the checked-out packages | manifest and package heads: Mathlib `9a422c5b…`, Tau Ceti `f98bd9c3…`; rows say the same | agrees | none |
| Same rows: the ramification module | `TauCeti/RingTheory/LocalRing/RamificationGroup/Basic.lean` | `ramificationGroup` and `ramificationGroupReal` declared there, namespace `TauCeti.IsLocalRing`; the path without `.Basic` is a directory | agrees | none |
| §6.2 *Source* line, "general-base" | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.0 at this head | `K` a p-adic field with perfect residue field `k`, `K₀=W(k)[1/p]`; not `K/ℚ_p` finite | agrees with Scope and ownership | none |
| References, Fontaine 59–101 | Numdam copy `AST_1994__223__59_0` | cover: "p. 59-101"; last printed page 101 (`Fontaine94` line 1385); Colmez's appendix `AST_1994__223__103_0` separate | agrees | none |
| Title, "52" | bullets of the description | `35+2+4+6+4+1=52` | agrees | none |
| Description, "35 new units in 12 supplier roadmaps" | rows of its table | `11+6+3+3+2+1+2+1+1+3+1+1=35`, 12 rows | agrees | none |
| Description, "These 19 stay declared" | rows of its table | `2+1+1+1+1+1+1+1+1+1+2+1+1+1+1+1+1=19` | agrees | none |
| Description, "Files changed: 24 README files" and five `Suggested.lean` | diff against the merge base | 29 files: 24 READMEs; BreuilKisinModules, CstConjectureForDaggerVarieties, EnriquesSurfacesAndIntegralNonexistence, ModpRepresentationsOfGL2OverLocalFields, ProetaleCohomologyOfPAdicCurvesAndTowers | agrees | none |
| Description on this folder | diff of the folder against the merge base | 57 insertions, 6 deletions: §§5.7, 7.5, a Scope paragraph, a Tau Ceti row; "catalogue"→"list"; the five lines of this round | agrees | none |

The rows for the untouched statements stand as in the previous review, of `770c4ff`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.2 (changed paragraph) | ShortGRH/CrystallineRepresentationsAndKisinModules §1.3 | yes, "The supplied period rings and their presentation" | consumer, not a supplier; it takes the generator-independent `A_max`, `B_max⁺`, `B_max` | unchanged clause of the changed line |
| §6.2 (*Source* line) | no roadmap named ("the consumer") | — | Scope and ownership names FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.0, found, general base | — |

- Library declarations opened at the pins: 31. Tau Ceti: `explicitInfRes_exact`, `explicitInfl1_injective`, `zHat`, `zHat.gen`, `zHat.denseRange_ofInt`, `zHat.lift`, `zHat.continuous_lift`, `exists_continuous_lift`, `IsLocalRing.ramificationGroup`, `ramificationGroupReal`, `herbrand`, `inverseHerbrand`, `upperRamificationGroup`, `map_restrictNormalHom_upperRamificationGroup`, `localArtinMap`, `artinMap`, `artinMap_restrict`, `denseRange_artinMap`, `continuous_artinMap`, `AMaxPre`, `AMax`, `BMaxPlus`; Mathlib: `PadicAlgCl`, `PadicComplex`, `PadicComplexInt`, `spectralNorm_eq_of_equiv`, `cyclotomicCharacter`, `continuousCohomology`, `PreTilt`, `fontaineTheta`, `BDeRhamPlus`/`BDeRham` (in `Mathlib/RingTheory/Perfectoid/BDeRham.lean`). All present, in the modules the rows name.
- Pull request text: the title and every sentence of the quoted description that names this folder (first bullet, the row of New units, the row for `relative-crystalline-constants`) read against the head; none contradicted. The sentences on the pins, §5.2, §6.2 and the References describe exactly this round's five edits.
- Source locators checked: 1 (the page range of `Fontaine94`, on its cover and last page).
- Cross-roadmap citations resolved: 2 (table above).
- Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`: exit 0, 14 `sorry` warnings, nothing else; the file did not change. The automatic checks all passed.
- README at the merge base against the head: 8 layers, none removed, retitled or added; 2 headings added (§§5.7, 7.5). Nothing outside the pull request's own roadmap folders is changed.
- No old pin string (`2fd255d`, `1b1ccf4`), "later than the dependency pin", "finite-`K` realization" or "59–111" remains in the folder.

Overlap check: read PadicHodgeTheory, CrystallineRepresentationsAndKisinModules and FiniteFlatGroupsAndIntegralPadicHodgeTheory. The Teichmüller logarithm series on `1+m_{C^♭}` is shared with PadicHodgeTheory §0.5; its owner is PadicPeriodRings §5.7, the earlier roadmap (D01). Nothing else is shared. The two-adders line of AlgebraicModuliForArithmeticGeometry §7.10.3 concerns another folder of this pull request.

Source independence: changed passages only; 2 changed prose passages (the closing sentence of §5.2, the closing clause of the §6.2 *Source* line) are the roadmap's own bookkeeping with no counterpart in a source, and the References entry was compared with 1 source's cover (a page range), none shared. Largest share Brinon–Conrad, 31 citing lines, text not available. No layer added, removed or reordered, so contents not compared.

Research link: §§5.7 and 7.5 are the `B_cris^+` forms of Colmez's eigenspace statements for `B_max^+` (Colmez 2002, Prop. 9.2 and 9.12) and of Fontaine's sequence for `Fil^r B_cris^+` (Fontaine 1994, Thm 5.3.7); ProetaleCohomologyOfPAdicCurvesAndTowers uses them for period spaces over `C`. Rests on the README and the two texts read.

## Not verifiable

- §6.2 *Source* line (the one sampled target in a changed line): Brinon–Conrad's CMI notes and Fontaine's *Représentations p-adiques semi-stables* are not in the sources cache; the change leaves their locators as they were and alters only the closing clause.
- The other targets of the seeded sample (§§0.2, 0.5, 1.1, 1.3, 1.5, 2.2, 2.3, 2.5, 2.8, 5.1, 5.3, 5.4, 5.6, 7.4) lie in text no change touches and were not reopened.
- The description past the cut of the quoted copy was not read this round.

## Source issues

- none

## For the human reviewers

- Not tested: the source cited most, Brinon–Conrad's CMI notes (31 citing lines in `TauCetiRoadmap/PadicPeriodRings/README.md`), was not read. The pull request's changes to this folder cite no new source and add no layer.
