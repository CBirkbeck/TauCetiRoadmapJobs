# Review of SecondMomentsOfPoincareSeries (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/SecondMomentsOfPoincareSeries/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ec29acc`, so this round read the pull request's title and description against this head, and checked that the renaming made since then in four sibling roadmaps and the family index (even cocycles, reduced theta function, `ℤ`-adically profinite rings) leaves every citation of this roadmap intact. The title and every sentence of the description that bears on this roadmap agree with the head, including the new paragraph on the three replaced names. No finding and no small correction; one format note is carried over, not blocking, and the note on scope and sources for the human reviewers stands.

## N01 — The origin of 6.4 cites Petersson (1930) without a section or page

Line 1788. A locator for the unfolding of Poincaré series would let a reader find it. 4.9 and 5.1 cite the same paper in the same way.

## Previous findings

- The previous report, of `ec29acc`, had no finding (R) and no small correction. Its format note N01 (Petersson (1930) cited without a locator in the origin of 6.4): not changed, the text of line 1788 is as it was; kept above as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Description, counts | the 22 folders at this head | last layers "Comparison with the standard theory": 22, with 122 sections; paragraphs opening "In standard terms": 243 (7 here); Layer 6 here has 6.1–6.4 | equal to the description's 22, 122, 243 | none |
| Description, "three names … are replaced"; "no section number and no citation in a dependency statement" changes | this README's citations of the four renamed siblings | DivisibilityOfThetaDerivatives §1.1 (b), §1.4 (c), §1.5 cited; the renaming there touches lines 52, 107, 369, 375, 1592, 1718 only; §1.1, §1.4, §1.5 keep their titles (lines 130, 219, 268) | citations resolve unchanged; this README uses none of the three old names | none |
| Description, suppliers of this roadmap | README at the merge base `30bd232` against head | SmoothRepresentationsOfLocalGroups §SR.1.2, §SR.1.3; GanGrossPrasadUnitaryGroups §1.2, §2.1; BaseChangeAndGaloisRepresentationsForUnitaryGroups §13.8a; AutomorphicFormsOnReductiveGroups §0.6, §3.5 beside §7.5 (supplier list, lines 1917–1927) | as the description says | none |
| Description, entry for this roadmap (Layer 6) | headings added by the change | 6.1 Hecke algebra away from `M` and double-coset ring; 6.2 equal traces and multiplicities; 6.3 Bessel average; 6.4 Poincaré series over unipotent quotients | the entry names exactly these four | none |
| 6.1 (a), (b) against SmoothRepresentationsOfLocalGroups §SR.1.2 (cited by the unchanged text) | `G = G^M`, `K = J^M` | README lines 1603–1622: bi-invariant compactly supported functions, finitely many double cosets; `G^M` locally profinite, `J^M` compact open | the case named by the description ("the case … for the group away from the chosen places") | none |

The rows for the untouched statements stand as in the previous review, of `ec29acc`.

- Source locators checked against the text: none this round; the folder's text is unchanged, and no target of the seeded sample (2.1a, 2.2, 3.3, 3.4, 3.5, 3.8, 3.13, 4.3, 4.4, 4.6, 4.7, 4.10, 4.14, 5.4, 6.1) falls in a changed passage.
- Library declarations: none newly opened; the pins are unchanged.
- Cross-roadmap citations resolved again at this head: DivisibilityOfThetaDerivatives §1.1 (b), §1.4, §1.5 (the only sibling changed since `ec29acc` that this roadmap cites by section). CongruencesOfTwistedThetaLifts is named only as a consumer of 2.3 (line 1835); GaloisRepresentationsOfUnitaryEigenforms and ThetaFunctionsAndUnitsOfCMLattices are not cited.
- The roadmap as a record: the head keeps the merge base's 5 layers and adds Layer 6; no heading is removed.
- Supplier order: the dependency check prints `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Overlap check: read RemainingAndMainTermsOfSecondMoments, PairsOfFramesAtOnePlace, HolomorphicDiscreteSeriesOfUnitaryGroups; nothing shared, as in the previous review (none of the three changed since `ec29acc`). BesselPoincareSeriesAndGramBounds, RowTowerAndRallisIdentities and ThetaLiftsForDefiniteUnitaryGroups, open under another pull request, were not read: ownership against them was not checked this round.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: exit 0, no messages. The file declares nothing, so the one-tactic probe and the `#check @name` comparison have nothing to act on.
- Pull request text: the title, the opening paragraph, the entry of this roadmap in the list by roadmap, its entry under "What changes", and the paragraph on the three replaced names were each compared with the head; none is contradicted and no change of this folder is left unstated. The description is longer than the quoted part; what follows the cut was not read.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared this round. Largest share of the locators: [ShortProof], nearly all of them, as in the previous review; the arrangement was not compared again, no layer being added, removed or reordered since `ec29acc`.

Research link: Layer 6 places the route's objects in the standard theory: Hecke algebras of a level, Bessel models (Gan–Gross–Prasad), Flensted-Jensen's discrete series coefficients, cuspidal multiplicities of inner forms (Arthur–Clozel 1989; Labesse 1999) and Poincaré series (Petersson 1930; Godement 1958). The route is that of [ShortProof]. Rests on the README's Summary, Origin lines and References.

## Not verifiable

- Petersson (1930), Math. Ann. 103 (origin of 6.4): no legal copy was read; the text is behind the publisher's paywall.
- [ShortProof]: not opened this round; no changed text gives a locator into it.

## Source issues

- none

## For the human reviewers

- Scope: the route's principal source is [ShortProof], the formal-proof repository `lsernau/grh-lean` (README, References). It is not a refereed publication, and its licence was not checked in this review. The change adds no new published source.
- Not tested: for [ShortProof], the source with the largest share of locators, one file was read in an earlier review; its file list was not compared with the roadmap's arrangement beyond the added Layer 6.
