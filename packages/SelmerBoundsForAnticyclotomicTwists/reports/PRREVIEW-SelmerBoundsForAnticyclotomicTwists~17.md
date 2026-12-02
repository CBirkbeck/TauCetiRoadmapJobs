# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3415 at 14d8d67)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `06d5fff`, so this round read the pull request's title and description against this head. The one small correction of the previous review is repaired: the title of CrystallineRepresentationsAndKisinModules now reads as the description says, in its README, its `Suggested.lean` and the family index. Every sentence of the description that I could test against the head holds. The folder is accepted with no finding and no small correction; two format notes are carried over, and three facts are left for the human reviewers.

## N01 — The opening overview uses "value-field modules" with no gloss

Line 29 of `README.md` ends "The proof uses value-field modules over Kummer charts." The term is the route's and is defined only in 3.3a and in CrystallineRepresentationsAndKisinModules §5.6. A clause would place it for a reader of the overview, for example "(modules of periods on which every form takes values in the value field of the chart; they play the part of Breuil–Kisin modules and are not identified with them)".

## N02 — Untouched text: the *Origin* lines of 4.4 and 6.1 name Bloch and Kato (1990) with no locator

In `README.md`, 4.4 (line 1174), 6.1 (line 1521) and the References entry (line 1852). Giving the section or page each *Origin* line draws on would let a reader find it. For a separate pull request.

## Previous findings

- The previous review, of `06d5fff`, had no finding (no R item).
- C01 of that review (the description announced a title this head did not carry) — repaired: line 1 of the supplier's README, line 4 of its `Suggested.lean` and line 362 of the family index now read "Crystalline representations and value-field modules over Kummer charts"; the index changes in four places (lines 134, 277, 362, 364).
- N01 and N02 of that review — not repaired, the folder being unchanged; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.3a, lines 767–771 and 780–785: `𝒩(L)` is a localisation of the supplier's `N(L)` (§5.6), not the same module | `L = ℤ_p`, trivial action; `x = E^{−1}`, `E = z^e A(z) + p` | `E ≡ z^e A(z) ≠ 0` mod `p`, so `E` is a unit of `𝕎`; `r = E` gives `rx = 1`: `x ∈ 𝒩_A(L)`. `θ(τ) = ζ_p − 1 ≠ 0`, `E` a unit multiple of `ξ`: no `τ^k x ∈ A_inf` | true; `E^{−1} ∈ 𝒩_A(L) ∖ N_A(L)` |
| Description: the supplier's title, in its README, its `Suggested.lean` and the family index | line 1; line 4; index line 362 | all three read "Crystalline representations and value-field modules over Kummer charts" | true |
| Description: "The family index follows in four places" | diff of `TauCetiRoadmap/ShortGRH/README.md` against the merge base | changed places at lines 134, 277, 362, 364 = 4 | true |
| Description: "Fifteen section headings are retitled, and so is the title" | added heading lines of the whole diff | 15 at `##` or deeper (5.x: 4; 10.1, 10.7, 11.3: 3; 7.3: 1; Layer 3, 3.18–3.20, 4.1: 5; 7.4, 8.8: 2), plus the title twice | true |
| Description: "in the five `Suggested.lean` files that change, only module docstrings do" | diff of every `Suggested.lean` in the family | 5 files changed; every changed line is a docstring line; 0 declarations | true |
| Description: formal-proof names stay "with the declaration that the section already cited" (this folder, 3.3a) | README at the merge base and at the head | `…JumpLattice.kisinLoc` at line 944 of the base (the locator line of 3.3a), now also at line 770 | true |
| Description: change to this folder is names only, apart from the rewritten sentences at the definitions | diff of the folder against the merge base | 41 lines, 8 passages: 7 exchange the name; the paragraph of 3.3a (lines 767–773) is rewritten; 0 headings, 0 Lean declarations | true |
| Description: odd classes become odd cocycles in CongruencesOfTwistedThetaLifts | occurrences in that README's diff | 31 "odd class(es)" removed, 31 "odd cocycle(s)" added; none left in the family | true |
| Description: `umbrellas/GRH-targets.md` prints the former titles | that file at the head | 3 lines still read "Kisin modules" (§§5.6, 5.8, 5.9 of the supplier) | true |

The rows of the previous review for the statements of this folder stand as in that review, of `06d5fff`: no statement changed.

- Folder diff since `06d5fff`: 0 lines. Folder diff against the merge base: 41 lines in `README.md`, 0 in `Suggested.lean`; 0 layers or headings removed, retitled or added.
- Source locators checked against the text: 0 new (the seeded sample falls in untouched text only; no locator is flagged as unverified by a changed passage).
- Cross-roadmap citations resolved at this head: CrystallineRepresentationsAndKisinModules §2.1 (the chart and `E`, lines 384–388) and §5.6 (lines 1242–1252).
- Library declarations opened: none; `Suggested.lean` declares nothing, so there is no `#check` comparison and no one-tactic probe.
- Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: no output, exit 0. Automatic checks: all passed on this head.
- No file changes outside the ShortGRH folders named as the pull request's own and the family index.
- Overlap check: read SelmerLengthBoundsAndLocalLifting, CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies, CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules, GaloisRepresentationsOfUnitaryEigenforms, IdelicReciprocityCountsAndCyclotomicClassGroups as in the previous review (no change in this folder since); the value-field module `N(L)` is owned by CrystallineRepresentationsAndKisinModules §5.6 and cited here, the localised module `𝒩(L)` is owned here (3.3a); nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; none changed since `06d5fff`, so 0 new passages compared; the previous comparison stands (8 passages with 2 sources, none shared; largest share [ShortProof], 45 of about 50 locators); no layer added, removed or reordered, so contents not compared.

Research link: Layers 2–5 bound twisted Selmer groups for the Ribet-type argument of CongruencesOfTwistedThetaLifts; Layer 6 restates them for Bloch–Kato Selmer groups (Bloch–Kato 1990). Nearest published results named: Bertolini–Darmon (1994), Mazur–Rubin (2005), Nekovář (2006), Caraiani–Emerton–Gee–Savitt (2022) §3.1. Rests on the README.

## Not verifiable

- The description's first sentence, on what an earlier pull request added in 22 roadmaps, and its count of the GRH target list (102 areas, 149 roadmaps, 2,705 items): not recomputed; neither bears on this folder.
- The description's account of how the change was checked (two readers): a statement about process, not testable against the head.
- Bloch–Kato (1990), named without locator in 4.4 and 6.1: not opened. No changed text rests on it.

## Source issues

- none

## For the human reviewers

- Scope: about 45 of 50 source locators point to [ShortProof], an unrefereed Lean repository at a pinned commit (References, line 1847); most *Origin* lines read "particular to this proof".
- Naming: the description leaves the folder name CrystallineRepresentationsAndKisinModules for reviewers to decide; its title no longer mentions Kisin modules. This README cites the folder name 31 times.
- Not tested: [ShortProof] has the largest share of locators; one of its files was read in the previous review. Wording and arrangement were not compared with the rest.
