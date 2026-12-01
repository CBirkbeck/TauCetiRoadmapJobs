# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder has not changed since `ec29acc`, so what was read is the pull request's title and description against this head, and the renamings that the last commit makes in the roadmaps this one cites. The description's account of this roadmap (Layer 4, its new supplier, the sections it newly cites, the counts) agrees with the head, and no cited section changed its number or content. No finding; one small correction to the description (a count in its Follow-ups) and the two format notes of the previous review, none blocking. One scope question is left for the human reviewers.

## C01 — The description says the name "seesaw identity" is used in seven roadmaps of the family; six use it

Under **Follow-ups** the description says: "The "seesaw identity" of ThetaLiftChainsAndTheSeesawIdentity is not the seesaw identity of the literature, and the name is used in seven roadmaps of the family." A reader planning the renaming that this follow-up announces would look for a seventh roadmap. At this head the phrase occurs (any case, across line breaks) in six READMEs of the family: ThetaLiftChainsAndTheSeesawIdentity, WeilRepresentationsOnBanachSpacesOfData, CompositeThetaLiftsAndShortForms, NormsOfThetaLiftsAndExchangeIdentities, OneSidedPrimeSumBoundsAndAdmissibleData and DeterminantsOfThetaLiftChains, where its one occurrence is the identity of the literature (an *Origin* line citing Kudla (1984)). The seventh file that has it is the family's index, which is not a roadmap; the other roadmaps have the word only inside this roadmap's name. Would read "in six roadmaps of the family and in the family's index", or "in five other roadmaps of the family" if DeterminantsOfThetaLiftChains is not meant.

## N01 — The Layer 4 introduction says the layer rests on comparisons that no section of the layer needs

The introduction of Layer 4 says the layer "rests on" AdelicUnitaryGroupsAndAlgebraicModularForms §8.5, WeilRepresentationsOnBanachSpacesOfData §§10.2 and 10.9 and HolomorphicDiscreteSeriesOfUnitaryGroups §8.2 (a), §9.9. The *Needs:* lines of 4.1–4.3 name none of these (of Layer 10 they name only §10.4 and §10.7); the sections are used by the *In standard terms* paragraphs of 2.4, 2.7 and 2.15 and by the Conventions. Would read: "The paragraphs *In standard terms* of Layers 1–3 rest on comparisons that other roadmaps state …".

## N02 — Two entries of the References do not list the new places that cite them

Wang's Theorem 4.5 is listed for 3.13 only and is cited in 4.1 (c) as well (line 1908); Li (1990) is listed for 2.3 and 2.17 and is cited in the Conventions (line 219), 2.4 and 2.15 as well.

## Previous findings

The previous review, of `ec29acc`, had no finding (no R-numbered remark) and no small correction. Its other remarks:

- N01 — not repaired (the folder is unchanged): written again above as N01.
- N02 — not repaired (the folder is unchanged): written again above as N02.

## Verified sound

The folder's diff since `ec29acc` is empty, so no statement changed. The rows are the description's claims about this roadmap, and the statements of this roadmap that cite the roadmaps the last commit renames notions in.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Title and description: "in 22 roadmaps", "122 sections in all", "243 in all" | counted over the family's READMEs at this head | 22 READMEs with a layer of that title; 122 numbered sections inside those layers; 243 paragraphs opening **In standard terms.** | agree | none |
| Description: this roadmap's Layer 4 is 4.1–4.3; "two steps of its proof are instances of it, one up to an explicit determinant character" | 3.20 *In standard terms* (lines 1784–1787); 4.1 (lines 1867–1895) | two steps: the joining of 3.14 (b), with `ω₃ = ϰ(det g)·ω_{ϰ₁,ϰ₂}`, one determinant character left on `U(X)`; the adjointness of 3.18 (a) | agrees | none |
| Description: "the definition says what the name means here and what it means in the literature" ("seesaw identity") | Summary, lines 43–51 | the name is defined as 3.20, then the literature's identity for a seesaw pair with compatible splitting characters and absolute convergence | agrees | none |
| Description, Follow-ups: the name "is used in seven roadmaps of the family" | the phrase, any case, across line breaks, in every README of the family | 6 READMEs (32, 6, 4, 3, 2, 1 occurrences) and the family's index (2) | 6, not 7 | C01 |
| Description: suppliers and sections named for this roadmap; other roadmaps' new citations of it (§2.10 (a), §4.2) | this README; CompositeThetaLiftsAndShortForms lines 1571, 1613; SecondMomentsOfPoincareSeries (the citation of §4.2 with its title) | both citations present and the sections exist under those titles; this folder's suppliers as verified at `ec29acc`, unchanged | agree | none |
| Description: no Lean declaration changes; "seven `Suggested.lean` files change" | diff of the family's Lean files against the merge base | 7 files, 29 insertions, 8 deletions; this roadmap's file identical to the merge base | agrees | none |
| This roadmap's citations of DivisibilityOfThetaDerivatives §§1, 3, 4 after the renaming of the last commit | the diff of that README since `ec29acc`; the old names in this README | the diff replaces "sigma function" by "reduced theta function" in prose only, no section number; this README has 0 occurrences of "sigma function", "even classes" or "profinite" | citations stand | none |
| Record of the roadmap on main | layers at the merge base against this head | Layers 1–3 keep ids and titles; Layer 4 added; 4 headings added, 0 removed | holds | none |

The rows for the untouched statements stand as in the previous review, of `ec29acc`.

- Source locators checked against the text: none this round; no passage of the folder changed, so the seeded sample falls in no changed passage.
- Cross-roadmap citations resolved again at this head: those into the roadmaps the last commit changes (DivisibilityOfThetaDerivatives §§1, 3, 4; CongruencesOfTwistedThetaLifts, named as a consumer only); ThetaFunctionsAndUnitsOfCMLattices and GaloisRepresentationsOfUnitaryEigenforms are not cited by this roadmap.
- Library declarations opened: none; `Suggested.lean` declares nothing.
- The pull request changes no file outside the family's folder; the change to the family's index since `ec29acc` is the renaming in the entry of ThetaFunctionsAndUnitsOfCMLattices.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: exit 0, no message; no theorem to probe with one tactic; the docstring names 3.20 as not statable.
- Overlap check: read SeesawForThetaChains, WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains, CompositeThetaLiftsAndShortForms, ThetaKernelsForUnitaryDualPairs; shared objects and owners as in the previous review: the global seesaw identity, MetaplecticAutomorphicForms §6.15 (cited by 4.1); the Weil representation and lifts in standard form, WeilRepresentationsOnBanachSpacesOfData Layer 10 (cited); the Poincaré map as a series with no projection, SecondMomentsOfPoincareSeries §5.3 (b) (deferred under *Not owned here*). No open pull request changes this roadmap or drops an id it cites.
- Source independence: changed passages only; the folder has no changed passage, so 0 passages compared this round; largest share [ShortProof], 46 of about 66 locators; no layer added, removed or reordered since `ec29acc`, so the arrangement stands as compared before: independent.
- Research link: 3.20 is a step of the upper bound in the formal proof of GRH for Dirichlet L-functions credited to Alpöge ([ShortProof], 2026, unpublished). Layer 4 sets it beside the seesaw identity of the literature (MetaplecticAutomorphicForms §6.15), Li (1990), Godement (1958) and Wang (2025), Theorem 4.5. Rests on the README's summary and References and on [ShortProof] lines 9–14.

## Not verifiable

- The Lean files of [ShortProof] named on the pointer lines: the sources service holds only the repository's README; the pointer lines are untouched text.
- Gross (1999), Li (1990) and Petersson (1930), cited on *Origin* lines and in the Conventions: not read; the README claims no statement of them.
- The description's table of the generated target list (areas, roadmaps, items) and its merge-order paragraph: they concern the family's umbrella and another pull request, not this folder, and were not recomputed.

## Source issues

- none

## For the human reviewers

- Scope: the main source [ShortProof] is an unpublished Lean repository marked "Research artifact", crediting the proof to Levent Alpöge "with Claude" and saying its Lean text was written by an AI ([ShortProof] lines 7–14). No refereed source states 3.20.
- Not tested: the Lean files of [ShortProof], the source with the largest share of locators, were not read; the wording was compared with its README only, in an earlier review.
