# Review of CrystallineRepresentationsAndKisinModules (pull request #3415 at 59c91a9)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of 0 changed lines in the folder since `3f99e9e`; the round read the pull request's title and description against this head and against the change from `main`, and found no sentence that the head contradicts and no change of this folder that the text leaves unstated. The one change since `3f99e9e` is outside the folder, in 5.1 (2) of IdelicReciprocityCountsAndCyclotomicClassGroups, which now applies §7.2 (g) of this roadmap only when the image of `Γ` in `G_{ℚ_p}` is open; that agrees with the Conventions here, and the description states it. No finding and no small correction; one format note on untouched text is carried over, and the folder rename is left to the human reviewers.

## N01 — Untouched text: README notation table, the row for `ι` (line 100)

The row gives `ι` only as the inclusion of `B_cris` in `B_max`, while `ι` is also a finite index set (1.6 (b), line 375) and the isomorphism `ℂ ≃ ℚ̄_ℓ` of 6.4 (line 1580). "(Layer 7)" in that row would remove the clash.

## Previous findings

The previous review, of `3f99e9e`, was an acceptance with no finding and no small correction.

- Its N01 (the row for `ι` in the notation table) — not repaired: untouched text, line 100 unchanged, carried as N01 above.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| §7.2 (g), cited by the changed sentence of IdelicReciprocityCountsAndCyclotomicClassGroups 5.1 (2): comparison map an isomorphism iff `MaxAdmissible`, for rational representations of a group over `G_p` | `Γ = 1` mapping to `G_{ℚ_p}`; `Γ = G_L`, `L/ℚ_p` finite | Conventions (line 61): a group over `G_p` has open image, `K_Γ` finite over `ℚ_p`. `Γ = 1`: image `{1}`, not open, `K_Γ = ℚ̄_p` infinite, so §3.1 and §7.2 (g) do not apply | Sibling 5.1 lets `Γ` be any group with a homomorphism; the sentence at this head claims potential crystallinity only "when the image of `Γ` in `G_{ℚ_p}` is open" | agrees; for `Γ = 1` no claim is made |
| §3.1 (lines 608–610): potentially crystalline = crystalline over one common finite extension, with the predicate of PadicPeriodRings §4.3 | the citation in the description ("§3.1, with the predicate of PadicPeriodRings §4.3") | line 18–19 and 608–610 say so | PadicPeriodRings §4.3 on `main` (heading line 529) defines `IsCrystalline` at line 540 and the potential form at line 545 | citation resolves |
| Description: title of this roadmap in its README, its `Suggested.lean` and the family index | diff against `origin/main` | README line 1, `Suggested.lean` line 4, index line 362 carry "Crystalline representations and value-field modules over Kummer charts" | former title absent from the three | agrees |
| Description: "Kisin module" → value-field module in Layer 5 (5.6, 5.8, 5.9); "calls none of its objects a Kisin module" | grep of the folder for "Kisin module" | 8 hits, each "Breuil–Kisin(–Fargues) module", the definition cited from FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2, or "[ShortProof] calls it the Kisin module" (line 1316) | headings 5, 5.6, 5.8, 5.9 retitled, ids kept | agrees |
| Description: fifteen headings and the title retitled; index in four places; five `Suggested.lean` files, docstrings only; last five bullets are corrections | family diff against `origin/main` | 15 `##`/`###` headings removed and re-added (4 + 3 + 1 + 5 + 2), plus two title lines; index hunks at lines 134–135, 277, 362, 365; 5 Lean files, 0 changed lines with a declaration keyword | bullets 7–11 of "What changes" are the five corrected passages; bullet 5 is the convention | agrees |
| Description: Idelic 10.1 (1) gains the sentence on *odd*; docstring requires oddness for `e > 0` | the sibling at this head | README line 1690 "The word *odd* refers to…"; `Suggested.lean` line 45 "for `e > 0`, odd under complex conjugation" | — | agrees |
| Description: generated target list prints the former titles | `umbrellas/GRH-targets.md` | lines 2342–2345 print "Kisin modules" for 5.6, 5.8, 5.9 | file not changed by the pull request | agrees |

The rows for the untouched statements stand as in the previous review, of `3f99e9e`.

- Changed passages: none in the folder; one outside it (6 insertions, 5 deletions in 5.1 (2) of IdelicReciprocityCountsAndCyclotomicClassGroups), read in full with the three sections of this roadmap it rests on (Conventions, §3.1, §7.2 (g)).
- Source locators: the seeded sample lies wholly in untouched text and was not read again; Caruso2019 is cited in no changed passage.
- Library declarations opened at the pin: none needed; `Suggested.lean` declares nothing, so there is no `#check @` comparison and no one-tactic probe.
- Cross-roadmap citations resolved: 2 (PadicPeriodRings §4.3 on `main`; §3.1 and §7.2 (g) of this roadmap from the sibling's changed sentence).
- Automatic checks: all passed on this head. Direction check: `depcheck: 35 roadmaps, 266 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message.
- Record: 7 layers at the merge base, none missing, Layer 5 retitled with id and subject kept; no Lean declaration removed, added or restated.
- Outside the folder: changes only in the nine sibling folders named as the pull request's own and in the family index.

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology (open), SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicComparisonForFunctorCohomology (`main`); nothing changed since `3f99e9e`. `N(L)` is owned here (5.6) and cited by SelmerBoundsForAnticyclotomicTwists; the crystalline predicate is owned by PadicPeriodRings §4.3 and cited; Breuil–Kisin modules are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 and not claimed here.

Source independence: changed passages only; the folder has none, and the 1 changed passage outside it (the sentence of 5.1 (2) of the sibling) was compared with 1 source ([ShortProof] is not quoted there; Caruso2019 not cited), none shared; largest share [ShortProof]; no layer added, removed or reordered, so contents not compared.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations, Colmez's `B_max` (Caruso 2019), the Bloch–Kato `H¹_f` and the Breuil–Kisin embedding (Kisin 2006); 5.8 is set beside Kisin (2006) and Bhatt–Morrow–Scholze (2018). Rests on the README's Origin lines and References.

## Not verifiable

- The description's count for the generated target list (102 areas, 149 roadmaps, 2,705 items): the pull request does not change `umbrellas/GRH-targets.md`, and the list was not regenerated here.
- The description's first sentence, on what the earlier pull request did in 22 roadmaps: it concerns another change and was not recomputed.
- The description's bullets on DeterminantsOfThetaLiftChains 5.9, CompositeThetaLiftsAndShortForms and NormsOfThetaLiftsAndExchangeIdentities: they concern sibling folders with reviews of their own and were not read against those folders here.

## Source issues

- none

## For the human reviewers

- The description leaves the folder rename to the reviewers. The title no longer names Kisin modules; the folder name `CrystallineRepresentationsAndKisinModules` still does, and renaming it changes the namespace and every citation of the roadmap.
- Licence: [ShortProof] was read by the previous review from a clone of its public repository at the commit the References give (Apache 2.0 by its own statement); the sources service places that host in no licence class.
