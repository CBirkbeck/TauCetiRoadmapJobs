# Review of SecondMomentsOfPoincareSeries (pull request #3298 at ec29acc)
Folder: `TauCetiRoadmap/ShortGRH/SecondMomentsOfPoincareSeries/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `b61272b`, so this round read the pull request's title and description against this head, and re-resolved the sections of the sibling roadmaps that this roadmap cites and that changed since then (AdelicUnitaryGroupsAndAlgebraicModularForms 7.1 and 8.5, ThetaLiftChainsAndTheSeesawIdentity 4.2). The title and every sentence of the description about this roadmap agree with the head, and the changed supplier sections still state what 6.1, 6.2 and the standard reading of 5.3 take from them. No finding and no small correction; one format note is carried over, not blocking, and the note on scope and sources for the human reviewers stands.

## N01 — The origin of 6.4 cites Petersson (1930) without a section or page

Line 1788. A locator for the unfolding of Poincaré series would let a reader find it. 4.9 and 5.1 cite the same paper in the same way.

## Previous findings

- The previous report, of `b61272b`, had no finding (R) and no small correction. Its format note N01 (Petersson (1930) cited without a locator in the origin of 6.4): not changed, the text of line 1788 is as it was; kept above as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 6.1 (a), (b) against AdelicUnitaryGroupsAndAlgebraicModularForms §7.1 as reworded, §8.4 (a), (b) | `a = [g]`, `g` normalising `J^M`; `g` not normalising | `1_{gJ^M}` left invariant: in `𝔄(J^M)`, acts as the double coset; otherwise not left invariant, not spherical, and translation moves level `K` to `gKg⁻¹` | consistent: 6.1 (c) lets `G_f` act on forms "of every level", as §7.1 now says | none |
| 6.2 hypothesis (H) against §8.5 (c), (d) as reworded | level `J_M`; spherical `a`; integral lift `s` of `Ḡ` | (d): forms `≅ ⊕_Π (Π_f^{K_V})^{m_cusp(Π)}` over `ℋ(G_f, K)`, gap `500n³`; (c) now: bijection commutes with every `a` preserving the forms of level `K`; `s` normalises `J_M`, so `1_{sJ_M}` is bi-invariant | (H) follows for gap `500r³`, for both actions it names | none |
| 5.3 "In standard terms" against ThetaLiftChainsAndTheSeesawIdentity §2.19, §4.2 at this head | §4.2 (c) | `𝒫_{g,t}φ = pr_𝒜(Poin(𝔣_φ))` for every archimedean point `g` and linear form `t`; series over `R_0(F)\Γ_{Y_0}` | as the paragraph says: orthogonal projection of a Poincaré series along the Bessel subgroup | none |
| Description, counts | the 22 folders at this head | last layers "Comparison with the standard theory": 22, with 122 sections; paragraphs opening "In standard terms": 243 (7 here); Layer 6 here has 6.1–6.4 | equal to the description's 22, 122, 243 | none |
| Description, suppliers of this roadmap | README at the merge base `30bd232` against head | new names: SmoothRepresentationsOfLocalGroups; GanGrossPrasadUnitaryGroups and BaseChangeAndGaloisRepresentationsForUnitaryGroups were named but not suppliers; AutomorphicFormsOnReductiveGroups had §7.5 only, head adds §0.6, §3.5 | as the description says | none |
| Description, sections cited that this pull request adds | head README citations against the siblings' merge-base headings | HolomorphicDiscreteSeriesOfUnitaryGroups §9.3; AdelicUnitaryGroupsAndAlgebraicModularForms §8.4, §8.5; ThetaLiftChainsAndTheSeesawIdentity §4.2; no other | the description names exactly these | none |
| Description, 3.1 | README line 459; HolomorphicDiscreteSeriesOfUnitaryGroups §9.3 (d), (e) | "When `l` has a large gap … it is the matrix coefficient"; (e): `h ≥ 120·n·min(p, q)^{3/2}` | sufficient condition, as described | none |

The rows for the untouched statements stand as in the previous review, of `b61272b`.

- Source locators checked against the text: none this round; the folder's text is unchanged and the sampled targets (2.1, 2.1a, 2.4, 3.3, 3.7, 3.10, 3.12, 3.14, 4.2, 4.3, 4.7, 4.10, 5.3, 5.7, 6.1) fall in no changed passage. 2.1, 2.1a, 5.3, 5.7 and 6.1 were read again where they cite the changed supplier sections.
- Library declarations: none newly opened; `HeckeRing` and `HeckeCosetModule.mul` stand as opened in the previous review, the pins being unchanged.
- Cross-roadmap citations resolved again at this head: AdelicUnitaryGroupsAndAlgebraicModularForms §7.1 (line 1391), §8.4 (line 1996), §8.5 (line 2045, (d) with gap `500n³`); HolomorphicDiscreteSeriesOfUnitaryGroups §9.3 (line 2149, not changed since `b61272b`); ThetaLiftChainsAndTheSeesawIdentity §2.5, §2.7, §2.19, §4.2 (lines 707, 762, 1201, 1924). All present under the titles cited.
- The roadmap as a record: as in the previous review; the head keeps the merge base's 5 layers and adds Layer 6.
- Supplier order: the dependency check prints `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Overlap check: read RemainingAndMainTermsOfSecondMoments, PairsOfFramesAtOnePlace, HolomorphicDiscreteSeriesOfUnitaryGroups; nothing shared. The comparison of the universal level algebra with the Hecke algebra of a level stays with AdelicUnitaryGroupsAndAlgebraicModularForms §8.4, which 6.1 cites. BesselPoincareSeriesAndGramBounds, RowTowerAndRallisIdentities and ThetaLiftsForDefiniteUnitaryGroups, open under another pull request, were not read: ownership against them was not checked this round.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: exit 0, no messages. The file declares nothing, so the one-tactic probe and the `#check @name` comparison have nothing to act on.
- Pull request text: the title and the two passages on this roadmap (its entry in the list by roadmap, its entry under "What changes") and the entry on 3.1 among the corrected sentences were each compared with the head; none is contradicted and no change of this folder is left unstated.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared this round. Largest share of the locators: [ShortProof], nearly all of them, as in the previous review; the arrangement was not compared again, no layer being added, removed or reordered since `b61272b`.

Research link: Layer 6 places the route's objects in the standard theory: Hecke algebras of a level, Bessel models (Gan–Gross–Prasad), Flensted-Jensen's discrete series coefficients, cuspidal multiplicities of inner forms (Arthur–Clozel 1989; Labesse 1999) and Poincaré series (Petersson 1930; Godement 1958). The route is that of [ShortProof]. Rests on the README's Summary, Origin lines and References.

## Not verifiable

- Petersson (1930), Math. Ann. 103 (origin of 6.4): no legal copy was read; the text is behind the publisher's paywall.
- [ShortProof]: not opened this round; no changed text gives a locator into it.

## Source issues

- none

## For the human reviewers

- Scope: the route's principal source is [ShortProof], the formal-proof repository `lsernau/grh-lean` (README, References). It is not a refereed publication, and its licence was not checked in this review. The change adds no new published source.
- Not tested: for [ShortProof], the source with the largest share of locators, one file was read in the previous review; its file list was not compared with the roadmap's arrangement beyond the added Layer 6.
