# Review of CrystallineRepresentationsAndKisinModules (pull request #3415 at 3f99e9e)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 53 changed lines since `bcac449`. The change renames the module `N(L)` of Layer 5 from "Kisin module" to "value-field module" in the title, four headings, the overview, the notation table, 5.1, 5.6, 5.7, the consumers and scope lists and the docstring of `Suggested.lean`, and rewrites one sentence of 5.6; every changed passage was read against the definitions of 5.1 (c) and 5.6, against the formal proof at the cited declarations, and against the pull request's description. Accepted, with no finding and no small correction: no statement, hypothesis, section id or Lean declaration changes, and the rewritten sentence of 5.6 says what the definition below it says. One format note on untouched text is carried over; the folder rename is left to the human reviewers, as the description says.

## N01 — Untouched text: README notation table, the row for `ι` (line 100)

The row gives `ι` only as the inclusion of `B_cris` in `B_max`, while `ι` is also a finite index set (1.6 (b), line 375) and the isomorphism `ℂ ≃ ℚ̄_ℓ` of 6.4 (line 1580). "(Layer 7)" in that row would remove the clash.

## Previous findings

The previous review, of `14d8d67`, was an acceptance with no finding and no small correction.

- Its N01 (the row for `ι` in the notation table) — not repaired: untouched text the change does not affect, carried as N01 above.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| 5.6, rewritten sentence: `N(L)` is the `S`-module of the `x ∈ M(L)` with every form valued in `𝒦_0` | `L = 0`; `s ∈ S`, `x ∈ N(L)`; the reading "module over `𝒦_0`" | bullet "The modules" (line 1337): `N(L) = M(L)^𝒦`, `λ(x) ∈ 𝒦_0`; `L = 0` gives `N = 0`; `λ(sx) = ι_0(s)λ(x) ∈ 𝒦_0` since `𝒦_0 ⊇ ι_0(S)` (5.1 (c)) | [ShortProof] `Lib/PadicHodge/Kisin/Modules.lean` lines 253–266: `kisinModule := valueFieldPoints kisinAinf`, a `Submodule k.S`, closed under `S` by the same product | agrees; an `S`-module, not a `𝒦_0`-space (5.8 (i): free over `S` of rank `rk L`) |
| 5.6: "[ShortProof] calls it the Kisin module (`…JumpLattice.kisinModule`)" | the declaration and its docstring | name cited at line 1317 and again in the section's closing pointer | declared at `Modules.lean` line 266, docstring "The Kisin module of L" | agrees |
| 5.6, sample: pointers of 5.6–5.9 | 40 declaration names in 4 pointer blocks | 40 names in `Lib/PadicHodge/Kisin/Modules.lean` and `FrameTheorem.lean` | 40 found, 0 missing at commit `72fead1` | agrees |
| 5.8 (i), heading retitled: `N(L)` free over `S` of rank `rk_{ℤ_p} L` | `L = 0`; rank 1 | rank 0, `N = 0 = M`; statement text identical to the merge base | `free_kisinModule`, `exists_span_eq_kisinModule_linearIndependent` present in `FrameTheorem.lean` | unchanged; name only |
| 5.9, heading retitled: membership in `N(L)` by crystalline forms | diff of the section | heading line only | `mem_kisinModule_iff_crysForms` present | unchanged; name only |
| Overview (line 40): `N(L)` "not identified with Breuil–Kisin modules" | 5.6, 7.6, scope | 5.6 lines 1317–1320 and 7.6 lines 1991–1992 say the same; scope leaves Breuil–Kisin modules to FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 on `main` (heading at line 5178) defines Kisin modules of finite `E`-height | consistent |
| Record: layers and ids | 7 layers at the merge base | 0 missing; Layer 5, 5.6, 5.8, 5.9 keep id and subject, title words change | no roadmap on `main`, at this head or at an open head links to an anchor of the four headings | no id dropped |
| Description: fifteen headings, the title, index in four places, five Lean files with docstrings only | family diff against `origin/main` | 15 `##`/`###` headings removed and re-added (4 here, 3 + 1 + 5 + 2 in siblings), plus the README title and the Lean title line; index changes at lines 134–135, 277, 362, 365 | 5 `Suggested.lean` files change, 0 lines containing a declaration keyword | agrees |

- Source locators checked against the text: the three sampled sections that the change touches (5.6, 5.8, 5.9), through their [ShortProof] pointers (40 names, all found) and the definitions at `Modules.lean` lines 237–279; the other twelve sampled sections lie in untouched, unaffected text and were not read again. Caruso2019 is cited in none of the changed passages.
- Library declarations opened at the pin: none needed; `Suggested.lean` declares nothing, so there is no `#check @` comparison and no one-tactic probe.
- Cross-roadmap citations resolved: SelmerBoundsForAnticyclotomicTwists (lines 767–771, 900, 1834 at this head) cites §5.6–5.9 by the new name; the family index line 362 has the new title; the former title and headings occur only in the generated target list `umbrellas/GRH-targets.md`, as the description says.
- Automatic checks: all passed on this head. Direction check: `depcheck: 35 roadmaps, 266 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message.
- Record: 7 layers at the merge base, none missing; no item removed; no Lean declaration removed, added or restated.
- Outside the folder: changes only in the nine sibling folders named as the pull request's own and in the family index.
- Headlines: none statable at the pins (module docstring lists each with the missing carrier); unchanged by this pull request.

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology (open), SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicComparisonForFunctorCohomology (`main`); the change adds no object. `N(L)` is owned here (5.6) and cited by SelmerBoundsForAnticyclotomicTwists, whose localised module `𝒩(L)` is its own; Breuil–Kisin modules are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 and not claimed here.

Source independence: changed passages only; 7 changed passages (the 5.6 sentence, the overview sentence, the Origin lines of 5.1 and 5.7, the notation row, the two docstring passages) compared with 1 source ([ShortProof], `Modules.lean` docstrings), none shared (longest common run 4 words, in the definition of `N(L)`); largest share [ShortProof]; no layer added, removed or reordered, so contents not compared.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations, Colmez's `B_max` (Caruso 2019), the Bloch–Kato `H¹_f` and the Breuil–Kisin embedding (Kisin 2006); 5.8 is set beside Kisin (2006) and Bhatt–Morrow–Scholze (2018). Rests on the README's Origin lines and References.

## Not verifiable

- The description's count for the generated target list (102 areas, 149 roadmaps, 2,705 items): the pull request does not change `umbrellas/GRH-targets.md`, and the list was not regenerated here.
- The description's first sentence, on what the earlier pull request did in 22 roadmaps: it concerns another change and was not recomputed.
- Kisin (2006), Bhatt–Morrow–Scholze (2018), Berger (2004) and Wach (1996), named in Origin lines whose attributions the change does not alter: not opened; they are not in the sources cache.

## Source issues

- none

## For the human reviewers

- The description leaves the folder rename to the reviewers. The title no longer names Kisin modules; the folder name `CrystallineRepresentationsAndKisinModules` still does, and renaming it changes the namespace and every citation of the roadmap.
- Licence: [ShortProof] was read from a clone of its public repository at the commit the References give (Apache 2.0 by its own statement); the sources service places that host in no licence class.
