# Review of PadicPeriodRings (pull request #5289 at 4afc439)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `b9c2d6d`: one row of the supplier table, for LocalFieldsRamification, now cites Hasse–Arf as that roadmap's Layer 2 and the rest (maximal unramified extension, ramification groups, Herbrand functions, norm, different) as the Tau Ceti declarations listed in its supplier contracts. The row was checked item by item against the completed LocalFieldsRamification README and the pinned Tau Ceti and is correct; it is the wording `main` already has, so the folder's change against `main` is as before. No finding; the one earlier finding stays deferred to PadicHodgeTheory. No small correction and one carried format note, not blocking; one point is left for the human reviewers: the source cited most was not read.

## N01 — Three names in code font in the unit labels of §§5.7 and 7.5 are declared nowhere

`plusPeriodRingsOverC`, `crisPlusEigenspaces` and `crisPlusTateKernel` (lines 683, 865, 877; text this round's change does not touch) are in neither `Suggested.lean` nor the pinned libraries, so a reader who searches for them finds nothing. Writing them as proposed names in prose would settle it.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report, of `b9c2d6d`, has no finding (the R01 of an earlier round is D01 above) and no small correction.
- N01 — not repaired: untouched; written again above as a format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Supplier table, LocalFieldsRamification row: "Layer 2's Hasse–Arf for finite abelian extensions" | `Completed/LocalFieldsRamification/README.md` headings and §2.3 | Layers 0, 1, 2 only; Layer 2 is "the Hasse–Arf theorem"; §2.3: every upper break of a finite abelian extension of nonarchimedean local fields is an integer (`hasseArf`) | agrees | none |
| Same row: the six objects "listed under its *Exact supplier contracts*" | *From Tau Ceti* items of that README; each name at the pin | `maximalUnramifiedExtension` (*Unramified extensions*); `lowerRamificationGroup`, `upperRamificationGroup`, `herbrand`, `inverseHerbrand`; `map_restrictNormalHom_upperRamificationGroup`; `map_normUnits_unitFiltration_psiNat_le` (*Norms*); `differentExponent`: all listed, all declared at the pin | agrees | none |
| Same row against the old wording ("Layer 2's maximal unramified extension; Layer 3's …") | the supplier's *Former layer numbers* table | former Layer 2 → *Unramified extensions*, former Layer 3 → *Lower numbering*, *Herbrand…*, *Norms*, *Different*; Hasse–Arf → Layer 2: the new row is the table's "Now" column | agrees | none |
| Same row: "finite residue field", "§§1.2–1.3 consume these for finite extensions of `ℚ_p`" | supplier's standing hypothesis; §1.3's unit-filtration paragraph (line 150) | supplier: nonarchimedean local fields; line 150 uses `TauCeti.LocalFieldsRamification.upperRamificationGroup`, in the *Herbrand functions and upper numbering* item | agrees | none |
| Row against `main` | the folder's diff against the merge base and `main`'s README | the row is identical on `main` (its line 864); folder diff still 57 insertions, 6 deletions | no change of the pull request to state | none |
| Title, "54" | bullets of the description | `35+2+4+6+4+1+2=54` | agrees | none |
| Description, "These 17 stay declared" | rows of its table | `2+1+1+1+1+1+1+1+1+2+1+1+1+1+1=17` | agrees | none |
| Description, "Files changed: 24 README files" and five `Suggested.lean` | diff against the merge base | 29 files: 24 READMEs, 5 `Suggested.lean` | agrees | none |

The rows for the untouched statements stand as in the previous review, of `b9c2d6d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Supplier table (changed row; consumed in §§1.2–1.3) | LocalFieldsRamification Layer 2 | yes, "Layer 2: the Hasse–Arf theorem", §2.3 | yes: integrality of upper breaks, finite abelian extensions of nonarchimedean local fields | completed roadmap on `main` |
| Supplier table (changed row) | LocalFieldsRamification *Exact supplier contracts* | yes, *From Tau Ceti* | yes: each of the six objects named is an item there, with its declaration at the pin | — |

- Library declarations opened at the pin: 8 (`maximalUnramifiedExtension`, `lowerRamificationGroup`, `herbrand`, `map_restrictNormalHom_upperRamificationGroup`, `hasseArf`, `map_normUnits_unitFiltration_psiNat_le`, `differentExponent`, and the pins of the manifest: Mathlib `9a422c5b…`, Tau Ceti `f98bd9c3…`, as the table's rows say).
- Cross-roadmap citations resolved: 2 (table above).
- Pull request text: the title and the sentences of the quoted description that name this folder (first bullet, the row of New units, the row for `relative-crystalline-constants`) read against the head; none contradicted, counts recomputed above.
- Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`: exit 0, 14 `sorry` warnings, nothing else; the file did not change. The automatic checks all passed.
- README at the merge base against the head: 8 layers, none removed, retitled or added; 2 headings added (§§5.7, 7.5). Files outside the folder that differ from the previous head come from the merge of `main`; against `main` the pull request changes only its own roadmap folders.
- Source locators checked: 0; the changed row cites no source, and no target of the seeded sample lies in it.

Overlap check: read PadicHodgeTheory, CrystallineRepresentationsAndKisinModules and FiniteFlatGroupsAndIntegralPadicHodgeTheory. The Teichmüller logarithm series on `1+m_{C^♭}` is shared with PadicHodgeTheory §0.5; its owner is PadicPeriodRings §5.7, the earlier roadmap (D01). Nothing else is shared. The other open pull request that changes this roadmap merges cleanly with this one. The two-adders line of AlgebraicModuliForArithmeticGeometry §7.10.3 concerns another folder of this pull request.

Source independence: changed passages only; 1 changed passage (a row of the supplier table) is the roadmap's own bookkeeping with no counterpart in a source, compared with 0 sources, none shared. Largest share Brinon–Conrad, 31 citing lines, text not available. No layer added, removed or reordered, so contents not compared.

Research link: §§5.7 and 7.5 are the `B_cris^+` forms of Colmez's eigenspace statements for `B_max^+` (Colmez 2002, Prop. 9.2 and 9.12) and of Fontaine's sequence for `Fil^r B_cris^+` (Fontaine 1994, Thm 5.3.7); ProetaleCohomologyOfPAdicCurvesAndTowers uses them for period spaces over `C`. Rests on the README and the two texts read.

## Not verifiable

- The targets of the seeded sample (§§0.3–0.6, 1.1, 1.9, 2.3, 2.5, 2.7, 3.3, 4.1–4.3, 5.1, 7.1) lie in text no change touches and were not reopened.
- The description past the cut of the quoted copy was not read this round.

## Source issues

- none

## For the human reviewers

- Not tested: the source cited most, Brinon–Conrad's CMI notes (31 citing lines in `TauCetiRoadmap/PadicPeriodRings/README.md`), was not read. The pull request's changes to this folder cite no new source and add no layer.
