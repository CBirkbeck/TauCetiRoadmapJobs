# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3533 at d7bbadb)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `c5393aa`. The change replaces the name "value-field module" by "quasi-Kisin module" in all 11 places of this README and does nothing else: with the name put back the README is identical to the one on `main`, and `Suggested.lean` is unchanged, so no statement, heading, layer, citation or Lean declaration moves. There is no finding. There are two small corrections and one format note, none blocking: "quasi-Kisin module" is an established term (Moon; Du–Liu–Moon–Shimizu) for modules over `R₀[[u]]` with a Frobenius of finite `E`-height, which is the kind of object the text says these modules are not identified with (C01), and the description counts 29 occurrences where there are 30, the one left standing being in a supplier section that 3.3a cites (C02). The choice of name is left to the human reviewers.

## C01 — "Quasi-Kisin module" already names another object in the literature, attached to the same kind of input, and of the kind the text says these modules are not

A reader who knows the term, or searches for it, finds a finitely generated module over `R₀[[u]]` whose data include a Frobenius of bounded `E`-height (and a connection), attached to a lattice in a crystalline representation. Here `N(L)` and `𝒩(L)` are submodules of `W(ℂ_p^♭) ⊗ L` cut out by conditions on forms, with no Frobenius in their definition, and 3.3a says (line 771) that no section identifies them with Breuil–Kisin modules. So the name points the reader to exactly the identification the text disclaims, and the description's reason for the rename (a name the literature knows) works against it.

How I know: Moon, *Extending p-divisible groups and Barsotti–Tate deformation ring in the relative case* (arXiv:1808.01580v2), Definition 2.2, p. 4: a quasi-Kisin module of height 1 is a finitely generated projective `R₀[[u]]`-module with a φ-semilinear endomorphism whose linearisation has cokernel killed by `E(u)`. Du, Liu, Moon, Shimizu, *Completed prismatic F-crystals and crystalline ℤ_p-local systems* (arXiv:2203.03444v2), §4, Definition 4.1, p. 32: a quasi-Kisin module of `E`-height at most `r` is a finitely generated saturated module, projective away from `(p, E)`, with a Frobenius of `E`-height at most `r` and a connection; §§4.4–4.5 attach one to a lattice in a crystalline representation.

The smallest change is one of two: a name not in use, or one clause where this README first uses the name, in the last sentence of the overview (line 29, which has no gloss at all) and in the paragraph of 3.3a (line 767), for instance "(submodules of `W(ℂ_p^♭) ⊗ L` on which every form takes values in the value field of the chart; not the quasi-Kisin modules of Moon and of Du–Liu–Moon–Shimizu, which carry a Frobenius of finite `E`-height)". The same clause belongs in CrystallineRepresentationsAndKisinModules §5.6, where the name is introduced.

## C02 — The description says the name changes "in the 29 places where it occurs"; it occurs in 30, and the one left is in a section 3.3a cites

Counting across line breaks at the merge base, "value-field module(s)" occurs 30 times in the changed files: 11 in this README, 14 in `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/README.md`, 3 in its `Suggested.lean`, 2 in the family index. At the head 29 are replaced. The one that remains is in the *Origin* line of CrystallineRepresentationsAndKisinModules §5.7 (that README, lines 1363–1364: "here for the value-field module of a Kummer chart inside `A_inf`"), where the phrase is broken over two lines. 3.3a of this README lists §5.7 in its *Needs* (line 900), so a reader who follows the citation meets a name that no section defines any longer. Replacing that phrase makes the description true as written; otherwise the description should say 29 of 30.

## N01 — Untouched text: the *Origin* lines of 4.4 and 6.1 cite Bloch and Kato (1990) without a locator

In `README.md`, 4.4 (line 1174) and 6.1 (line 1521). The section or page each draws on would let a reader find it. For a separate pull request.

## Previous findings

- The previous review of this head had no finding.
- Its C01 (the name against the literature) is not repaired: the head is the one it read, and line 29 still reads "The proof uses quasi-Kisin modules over Kummer charts." It is C01 above, here with two definitions read in the text.
- Its C02 (29 against 30 occurrences) is not repaired: the phrase is still at lines 1363–1364 of the supplier's README. It is C02 above.
- Its N01 (no locator for Bloch and Kato in 4.4 and 6.1) is not repaired and lies in untouched text. It is N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| This folder: the name changes and nothing else | occurrences across line breaks; head with the name put back, diffed against the base | base 11 / head 0 "value-field"; head 11 "quasi-Kisin"; diff empty; `Suggested.lean` identical | true |
| 3.3a: `𝒩(L)` is cut out of `𝒩_A(L)` (a product `r` of `φ^a(E)` allowed) by values in `𝒦₀`; [ShortProof] name `kisinLoc` | `r = 1`; [ShortProof] `Lib/PadicHodge/Kisin/Modules.lean`: `kisinAinf`, `kisinLocAinf`, `valueFieldPoints`, `kisinLoc` | `r = 1` gives the `N_A(L)` conditions of the *Needs* of 3.3a; `kisinLocAinf` = saturation of `kisinAinf` by the monoid of the `φ^a E`; `kisinLoc = valueFieldPoints kisinLocAinf` | true: `N(L) ⊆ 𝒩(L)`; matches the declaration |
| 3.3a: "[ShortProof] calls both of them Kisin modules" | docstrings of `kisinModule`, `kisinLoc`, and of the localised projection in `New/Congruences/Lifting/SidePoints.lean` | "The Kisin module of L"; "The Kisin module N with all φ^a E inverted"; "the localized Kisin module `kisinLoc`" | true |
| 3.3a: "like the quasi-Kisin module of CrystallineRepresentationsAndKisinModules §5.6, of elements on which every form takes values in the value field" | §5.6 at this head | §5.6: `N(L)` is "the `S`-module of the elements of `M(L)` on which every form takes values in the value field `𝒦_0`" | agrees |
| Description: "in the 29 places where it occurs" | the five changed files at base and head | base 11 + 0 + 14 + 3 + 2 = 30; head 0 + 0 + 1 + 0 + 0 | off by one → C02 |
| The name against the literature (C01) | Moon arXiv:1808.01580v2 Def. 2.2; Du–Liu–Moon–Shimizu arXiv:2203.03444v2 Def. 4.1 | both: f.g. module over `R₀[[u]]` with Frobenius, cokernel of linearisation killed by a power of `E`; the second adds a connection | modules with Frobenius data; `N(L)` is not defined as one → C01 |
| Citations of the supplier's retitled headings (Layer 5, §§5.6, 5.8, 5.9) | this README's citations; anchor links to those headings in all READMEs at the head | cited by number only (lines 768, 900, 1060, 1834); 0 anchor links to the retitled headings | no broken citation |
| Module docstring: neither headline statable (no crystalline period ring at the pins) | declarations named `Bcris`, `B_cris`, `Bmax`, `B_max`, `Acris`, `A_cris` in the pinned Mathlib and Tau Ceti | 0 declarations | docstring still true |
| Supplier order | dependency check | `depcheck: 22 roadmaps, 101 edges, 0 problem(s)` | no UPWARD, no CYCLE |

- Folder diff against the merge base: 20 lines in `README.md`, 0 in `Suggested.lean`; no layer, heading or Lean declaration removed, retitled or added; the 6 layers of the base README keep their ids and subjects.
- Source locators checked against the text: 4 [ShortProof] declarations in `Lib/PadicHodge/Kisin/Modules.lean` and 1 docstring in `New/Congruences/Lifting/SidePoints.lean`, at commit `72fead1`; 2 literature definitions for C01. Of the seeded sample only 3.3a meets the change; the other targets lie in untouched text the change does not affect.
- Library declarations opened: none needed (`Suggested.lean` declares nothing, so no `#check` comparison and no one-tactic probe); one pin search for crystalline period rings, 0 hits.
- Cross-roadmap citations resolved at this head: CrystallineRepresentationsAndKisinModules Layer 5, §§5.6, 5.7, 5.8, 5.9 (all present).
- Elaboration of `Suggested.lean` with `lake env lean`: no output, exit 0. The automatic checks all passed.
- No change outside the three ShortGRH locations the pull request owns (this folder, CrystallineRepresentationsAndKisinModules, the family index).
- Downstream-use check: not run (a review of the change; no statement changed).
- Overlap check: read CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules, IdelicReciprocityCountsAndCyclotomicClassGroups (main); searched every open head for "quasi-Kisin": only this pull request's files use it. `N(L)` is owned by CrystallineRepresentationsAndKisinModules §5.6 and cited here; `𝒩(L)` is owned here (3.3a); nothing else shared.

Source independence: changed passages only: 11 renamed passages compared with 3 sources ([ShortProof] `Modules.lean`, Moon arXiv:1808.01580, Du–Liu–Moon–Shimizu arXiv:2203.03444), none shared (each change is one name); largest share [ShortProof], 45 lines with a locator; no layer added, removed or reordered, so contents not compared.

Research link: Layers 2–5 bound twisted Selmer groups for the congruence argument of CongruencesOfTwistedThetaLifts; Layer 6 restates them for Bloch–Kato Selmer groups (Bloch–Kato 1990). Rests on the README's overview and references.

## Not verifiable

- The description's claim that "value-field module" occurs nowhere in the literature: not searched; it does not bear on this folder.
- The description's bullet that the other names and the five corrections of the earlier revision are unchanged: checked only through the revert diff of this folder.
- Bloch–Kato (1990), cited without a locator in 4.4 and 6.1: not opened.
- The seeded-sample targets other than 3.3a (1.1, 1.3, 2.2, 2.4, 3.1, 3.2, 3.5, 4.1, 4.3–4.7, 5.3): untouched and unaffected text, not re-checked in this review of the change.

## Source issues

- none

## For the human reviewers

- Naming: "quasi-Kisin module" is used by Moon (arXiv:1808.01580, Definition 2.2) and Du–Liu–Moon–Shimizu (arXiv:2203.03444, Definition 4.1) for Frobenius modules over `R₀[[u]]` attached to crystalline lattices (C01). Whether to keep the name is yours.
- Scope: 45 lines of `README.md` carry locators into [ShortProof], an unrefereed Lean repository at a pinned commit; most *Origin* lines read "particular to this proof".
- Not tested: [ShortProof] has the largest share of the locators; this review read two of its files, and wording and arrangement were not compared with the rest.
