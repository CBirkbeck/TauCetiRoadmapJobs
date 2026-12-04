# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3533 at d7bbadb)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `c5393aa`. The change only swaps one name for another: all 11 occurrences of "value-field module" in this README become "quasi-Kisin module". With the swap reverted, the README is byte-identical to `main`, and no statement, heading, layer, citation or Lean declaration changes. There is no finding. There are two small corrections and one format note, none blocking. "Quasi-Kisin module" is already a term in the literature (Kim; Mocz) for Breuil–Kisin-type modules, the objects the text says these are not identified with (C01). The description says the name changes in all 29 places where it occurs, but one occurrence is left in a supplier section that 3.3a cites (C02). The choice of name and the scope are left to the human reviewers.

## C01 — "Quasi-Kisin module" already names a different object in the literature, and that object is of the kind the text says these modules are not

A reader who knows the term, or searches for it, finds modules over a Kisin ring that carry a Frobenius as part of their data, that is, Breuil–Kisin-type modules. Here `N(L)` and `𝒩(L)` are submodules of `W(ℂ_p^♭) ⊗ L` cut out by conditions on forms, with no Frobenius in the definition. 3.3a (line 771) also says that no section identifies them with Breuil–Kisin modules. So in the literature the name suggests the identification that the text rules out.

How I know: Kim, *The relative Breuil–Kisin classification of p-divisible groups and finite flat group schemes* (arXiv:1201.0121v4), Definition 6.1.1, p. 29, defines a quasi-Kisin 𝔖-module as a finitely generated projective 𝔖-module with a φ-linear endomorphism whose linearisation has cokernel killed by `E`. These are Kisin modules of height at most one, without the connection that Kim's Kisin modules carry. Mocz, *A new Northcott property for Faltings height* (arXiv:1709.06098v1), §6.2, Definition 6.11, p. 33, defines a quasi-Kisin module as a finite module over `W(k)[[u]]` with a q-Frobenius whose linearisation is an isomorphism after inverting `E`.

The smallest change is either a name that is not in use, or one clause where a reader first meets the name. Those places are the last sentence of the overview (line 29, which also has no gloss, as the previous review noted) and the paragraph of 3.3a (line 767). The clause could read: "(modules of periods on which every form takes values in the value field of the chart; not the quasi-Kisin modules of Kim or Mocz, which are Breuil–Kisin-type modules with a Frobenius)". The name is introduced in CrystallineRepresentationsAndKisinModules §5.6, where the same clause belongs.

## C02 — The description says the name changes "in the 29 places where it occurs", but one occurrence remains, in a section that 3.3a cites

At the merge base, counting across line breaks, "value-field module(s)" occurs 30 times in the four files: 11 in this README, 14 in `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/README.md`, 3 in its `Suggested.lean` and 2 in the family index. The pull request replaces 29 of them. The one left is in the *Origin* line of CrystallineRepresentationsAndKisinModules §5.7 (that README, lines 1362–1363: "here for the value-field module of a Kummer chart inside `A_inf`"), where the phrase is split across a line break. This README's 3.3a lists §5.7 in its *Needs* (line 900), so a reader who follows that citation meets a name that is now defined nowhere. Replacing that phrase with "quasi-Kisin module" would make the description true as written. Alternatively, the description could say 29 of the 30 occurrences.

## N01 — Untouched text: the *Origin* lines of 4.4 and 6.1 cite Bloch and Kato (1990) with no locator

In `README.md`, 4.4 (line 1174) and 6.1 (line 1521). Adding the section or page that each line draws on would let a reader find it. This belongs in a separate pull request.

## Previous findings

- The previous review had no finding (no R item).
- Its C01 (the family index applied the chain to "the Poincaré series" of a source form) has been repaired. `TauCetiRoadmap/ShortGRH/README.md` lines 134–136 now read "applied to the image of a ramified source form under the Poincaré map (the orthogonal projection of a Poincaré series to the forms of principal level)".
- Its N01 (the overview names the modules with no gloss) is not repaired. Line 29 now reads "The proof uses quasi-Kisin modules over Kummer charts." and still has no gloss. Because this pull request changes that line, the point is now part of C01.
- Its N02 (no locator for Bloch and Kato in 4.4 and 6.1) is not repaired and lies in untouched text. It is N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.3a: the localised quasi-Kisin module `𝒩(L)` is cut out of `𝒩_A(L)` (products `r` of `φ^a(E)`); it contains `N(L)` of the supplier's §5.6 | `r = 1`, the empty product; [ShortProof] `kisinLocAinf` in `Lib/PadicHodge/Kisin/Modules.lean` | `r = 1` gives exactly the `N_A(L)` conditions of 3.3a's *Needs*; `kisinLocAinf` saturates `kisinAinf` by the monoid generated by the `φ^a E` | true: `N(L) ⊆ 𝒩(L)`; the definition matches the cited declaration |
| 3.3a: "[ShortProof] calls both of them Kisin modules, `𝒩(L)` being `…kisinLoc`" | the docstring of `Modules.lean` and of `kisinModule`; the docstring of `localizedProjTrivial` in `SidePoints.lean` | "the Kisin module N, and N with all φ^a E inverted"; "the localized Kisin module `kisinLoc`" | true |
| This folder: the name changes and nothing else | occurrences of "value-field module(s)" across line breaks; the head with the name reverted, diffed against the base | base 11, head 0; diff empty for `README.md` and `Suggested.lean` | true: no statement, heading or citation changed |
| Description: "in the 29 places where it occurs" | the four changed files at base and head | base 11 + 14 + 3 + 2 = 30; head 0 + 1 + 0 + 0; the one left is in the supplier's §5.7 *Origin* | off by one → C02 |
| Description: undoing the name gives the text on main, apart from the sentence of 5.6 | the name reverted in the five changed files, diffed against the base | differences only in supplier lines 1315 (italics) and 1319–1321 (the reworded sentence) | true |
| The name against the literature (C01) | Kim arXiv:1201.0121v4 Def. 6.1.1 p. 29; Mocz arXiv:1709.06098v1 Def. 6.11 p. 33 | Kim: f.g. projective 𝔖-module, φ-linear map, linearised cokernel killed by `E`; Mocz: finite module, Frobenius an isomorphism after inverting `E` | both are Breuil–Kisin-type modules with Frobenius data; `N(L)` is not defined as one → C01 |
| Citations of the supplier's retitled headings (Layer 5, §§5.6, 5.8, 5.9) | anchor links to these headings in every README at the head and on main | this README cites them by number only (lines 900, 1060, 1834); no README links their anchors | no broken citation |
| Docstring: the twisting theorem (5.4, 2.7) and the defect bound (4.6) are not statable | the pinned Mathlib and Tau Ceti searched for `B_cris`, `B_max`, `A_cris` | 0 declarations | docstring still true; nothing to state |
| Supplier order | dependency check | 22 roadmaps, 101 edges, 0 problems | no UPWARD and no CYCLE line |

- Folder diff against the merge base: 20 lines in `README.md`, 0 in `Suggested.lean`. No layer, heading or Lean declaration removed, retitled or added; the 6 layers of the base README are kept with their ids and subjects.
- Source locators checked against the text: 3.3a's [ShortProof] locators in `New/Congruences/Lifting/SidePoints.lean` (9 declarations, all found) and `Lib/PadicHodge/Kisin/Modules.lean` (`forms`, `kisinModule`, `kisinLoc`), at the pinned commit. The other targets of the seeded sample lie in untouched text that the change does not affect. Two literature definitions were read for C01.
- Library declarations opened: none needed, since `Suggested.lean` declares nothing (no `#check` comparison and no one-tactic probe). The pin search for crystalline period rings found none.
- Cross-roadmap citations resolved at this head: CrystallineRepresentationsAndKisinModules Layer 5, §§5.6, 5.7, 5.8, 5.9.
- Dependency check: `depcheck: 22 roadmaps, 101 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` with `lake env lean`: no output, exit 0. Automatic checks: all text checks pass. The check for changes outside the folder flags the three ShortGRH files that this pull request changes as its own; those flags are set aside below.
- No changes outside the ShortGRH folders this pull request owns.
- Overlap check: read CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules and IdelicReciprocityCountsAndCyclotomicClassGroups (main); searched SelmerLengthBoundsAndLocalLifting, CongruenceModulesOfThetaLifts and LengthBoundsInPadicFamilies (open) and every open head for either name. Only this pull request's files and main's copies of them use either name. `N(L)` is owned by CrystallineRepresentationsAndKisinModules §5.6 and cited here; `𝒩(L)` is owned here (3.3a); nothing else is shared.

Source independence: changed passages only: 11 renamed passages compared with 3 sources ([ShortProof] `Modules.lean` and `SidePoints.lean`, Kim arXiv:1201.0121, Mocz arXiv:1709.06098), none shared, since each change swaps one name; largest share [ShortProof], about 45 of 50 locators (count of the earlier reviews); no layer added, removed or reordered, so contents not compared.

Research link: Layers 2–5 bound twisted Selmer groups for the Ribet-type argument of CongruencesOfTwistedThetaLifts, and Layer 6 restates them for Bloch–Kato Selmer groups (Bloch–Kato 1990). The nearest published results named are Bertolini–Darmon (1994), Mazur–Rubin (2005), Nekovář (2006) and Caraiani–Emerton–Gee–Savitt (2022) §3.1. This rests on the README.

## Not verifiable

- The description's claim that "value-field module" occurs nowhere in the literature: not searched. The name comes from [ShortProof]'s own `valueFieldPoints` and `valueField`, and the claim does not bear on this folder.
- The description's bullet that the other names and the five corrections of the earlier revision stay unchanged: not re-checked beyond this folder, whose diff does not touch them.
- Bloch–Kato (1990), cited without a locator in 4.4 and 6.1: not opened.
- Targets of the seeded sample outside the changed text (1.5, 2.1, 2.3, 2.5, 2.6, 2.7, 3.3, 3.4, 4.1, 4.3, 4.4, 4.5, 5.2, 5.3): not re-checked in this review of the change.

Automatic checks set aside as false positives: the check for changes outside the folder flags `CrystallineRepresentationsAndKisinModules/README.md`, its `Suggested.lean` and the family index `ShortGRH/README.md`. This pull request changes all three as its own.

## Source issues

- none

## For the human reviewers

- Scope: about 45 of 50 source locators point to [ShortProof], an unrefereed Lean repository at a pinned commit (`README.md`, References, line 1847). Most *Origin* lines read "particular to this proof".
- Naming: "quasi-Kisin module" is already used by Kim (arXiv:1201.0121, Definition 6.1.1) and Mocz (arXiv:1709.06098, Definition 6.11) for Breuil–Kisin-type modules (C01). The description leaves redefining `N(L)` as a Breuil–Kisin module to a separate change.
- Not tested: [ShortProof] has the largest share of the locators. This review read two of its files; wording and arrangement were not compared with the rest.
