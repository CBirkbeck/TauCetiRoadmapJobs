# Review of CrystallineRepresentationsAndKisinModules (pull request #3415 at 14d8d67)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `06d5fff`, together with a reading of the pull request's title and description against this head. The change retitles the README and the docstring of `Suggested.lean` as "Crystalline representations and value-field modules over Kummer charts", which repairs the one small correction of the previous review; the new title agrees with the definition of `N(L)` in 5.6 and with the scope section. Accepted, with no finding and no small correction: every sentence of the description that concerns this folder holds at this head. One format note on untouched text is carried over; the folder rename remains for the human reviewers, as the description says.

## N01 — Untouched text: README notation table, line 96

The row for `ι` gives only the inclusion of `B_cris` in `B_max`, while `ι` is also a finite index set (1.6 (b); 4.1 (b)) and the isomorphism `ℂ ≃ ℚ̄_ℓ` of 6.4. "(Layer 7)" in that row would remove the clash.

## Previous findings

The previous review, of `06d5fff`, had no finding (no R01).

- Its C01 (the titles of the README and of `Suggested.lean` named Kisin modules) — repaired: README line 1 and `Suggested.lean` line 4 now read "Crystalline representations and value-field modules over Kummer charts"; the family index (line 362) follows. The repair introduced no new problem: no file at this head, on `main` or at an open head quotes the former title except `main`'s own copies.
- Its N01 (the row for `ι`, line 96) — not repaired: untouched text, carried as N01 above.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| New title: "value-field modules over Kummer charts", against 5.6 | `L = 0`; `s ∈ S`, `x ∈ N(L)` | 5.6 "The modules" (line 1269): `N(L) = M(L)^𝒦`, `λ(x) ∈ 𝒦_0`, for a Kummer chart `k`; `L = 0` gives `N = 0` | 5.1 (c): `𝒦_0` is the value field of the Kummer chart, contains `ι_0(S)`; so `λ(sx) = ι_0(s)λ(x) ∈ 𝒦_0`; 5.8 (i) rank `0` | title names the object 5.6 defines |
| New title against the scope section | lines 2013–2016; overview lines 37–38 | no object called a Kisin module; Breuil–Kisin modules left to FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.2, R07.4.16 | every remaining "Kisin module" in the README (lines 1246–1250, 1192, 1331) is the literature's or a name the formal proof uses | consistent |
| Title in the three places the description names | README line 1; `Suggested.lean` line 4; family index line 362 | same words in all three | former title: 0 occurrences at this head outside the generated target list's section titles | agrees |
| Description: "Fifteen section headings are retitled" | diff of the family against the merge base `3bbfe1e` | 4 here (Layer 5, 5.6, 5.8, 5.9), 3 + 1 + 5 + 2 in four siblings = 15; plus this README's title | description: fifteen, and the title | agrees |
| Description: "The family index follows in four places" | diff of `TauCetiRoadmap/ShortGRH/README.md` | hunks at lines 134–135, 277, 362, 364 | four | agrees |
| Description: five `Suggested.lean` files, docstrings only | diff of the family's Lean files | 5 files; every changed line inside a module docstring; 0 declarations | "No Lean declaration" | agrees |
| Description: folder name and namespace stay | `Suggested.lean` lines 46–48 | `namespace TauCetiRoadmap.ShortGRH.CrystallineRepresentationsAndKisinModules` | unchanged against the merge base | agrees |
| Description: Layer 5 keeps its id and subject | 7 layers at the merge base | 0 missing, Layer 5 retitled; 5.6, 5.8, 5.9 keep ids | table row "its title, Layer 5 (5.6, 5.8, 5.9)" | agrees |

The rows of the previous review for untouched statements stand as in the previous review, of `06d5fff`.

- Source locators checked against the text: none in the changed lines (two title lines); the seeded sample falls in untouched text and was not read again.
- Library declarations opened at the pin: none needed; `Suggested.lean` declares nothing, so there is no `#check @` comparison and no one-tactic probe.
- Cross-roadmap citations resolved: the former title searched on `main`, at this head and at the open heads: only `main`'s README, `Suggested.lean` and family index have it.
- Automatic checks: all passed on this head. Direction check: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message.
- Record: 7 layers at the merge base, none missing at the head; no item and no Lean declaration removed or added.
- Outside the folder: changes only in the family's folders named as the pull request's own and in the family index; nothing elsewhere.
- Pull request text: title and description read against the head; the claims about this folder, the heading count, the index and the Lean files recomputed as in the table.

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts (open), SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicComparisonForFunctorCohomology (`main`) as in the previous review; the change adds no object. `N(L)` is owned here (5.6) and cited by SelmerBoundsForAnticyclotomicTwists; Breuil–Kisin modules are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 and not claimed here.

Source independence: changed passages only; 2 changed passages (the two title lines) compared with 2 sources ([ShortProof] and Caruso2019), none shared; largest share [ShortProof], 36 of the README's locator lines; no layer added, removed or reordered, so contents not compared.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations and `D_pst` (1994), Colmez's `B_max` (1998; Caruso 2019), the Bloch–Kato `H¹_f` (1990) and the Breuil–Kisin embedding (Kisin 2006); 5.8 is set beside Kisin (2006) and Bhatt–Morrow–Scholze (2018). Rests on the README's Origin lines and References.

## Not verifiable

- The description's count for the generated target list (102 areas, 149 roadmaps, 2,705 items): the pull request does not change `umbrellas/GRH-targets.md`, and the list was not regenerated here.
- The description's first sentence on what the earlier pull request did in 22 roadmaps: it concerns another change and was not recomputed.
- Kisin (2006), Bhatt–Morrow–Scholze (2018), Berger (2004) and Wach (1996), named in Origin lines the change does not touch: not opened; they are not in the sources cache.

## Source issues

- none

## For the human reviewers

- The description leaves the folder rename to the reviewers. The title no longer names Kisin modules, the folder name `CrystallineRepresentationsAndKisinModules` still does; renaming it changes the namespace and every citation of the roadmap.
- Licence: [ShortProof] was read from its public repository at the commit the References give; the sources service places that host in no licence class.
