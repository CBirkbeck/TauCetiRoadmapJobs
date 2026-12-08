# Review of BousfieldLocalization (pull request #4667 at 4aec5e7)
Folder: `TauCetiRoadmap/ModelCategoryTheory/BousfieldLocalization/`
**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is identical to the head the previous review accepted, and this round read the pull request's title and description against the head: every sentence holds, and the missing supplier (Part AccessibleLimits) is now listed. Three small corrections and three format notes are carried over, none blocking. One point is left to a human: Layer 3 of EnrichedLocalization in the open pull request #2269 still plans the same theorems.

## C01 — The description says the series "will eventually supersede #2269" but not what in #2269 this roadmap replaces

A reader of either pull request cannot tell that two open texts plan the same theorems. At the head of #2269, `TauCetiRoadmap/ModelCategoryTheory/EnrichedLocalization/README.md` still has "Layer 3: Bousfield localization and Dugger's theorem", with §3.1 local objects and local equivalences, §3.2 the localized model structure, §3.3 universality of simplicial presheaves and §3.4 Dugger's presentation theorem: the subjects of Layers 1 to 3 here.

One sentence in the description would do: "This roadmap replaces Layer 3 (§3.1–§3.4) of EnrichedLocalization in #2269; #2269 is closed, or drops that layer, before this merges."

## C02 — The third Check after §3.3.4 points at "the last clause of §3.3.1", which is the clause on factorizations

The Check (README line 338: the point with trivial `ℤ/2`-action is not a filtered colimit of cofibrant objects) is about the second clause of §3.3.1, the homotopy colimit over `C ↓ X`; the last clause is the one on functorial factorizations and `λ`-presentable objects. Write "the second clause of §3.3.1".

## C03 — §3.3.2 and the route of §3.2.2 use inputs that their locators and *Needs* lines do not name

An implementer of §3.3.2 has the locators "Props 3.3, 4.7 and §5 … §6.2, Lemmas 6.3, 6.4", but the step from the homotopy colimit of §3.3.1 to the derived counit is Cor. 4.4 with Prop. 4.2 and Prop. 4.6 of Dugger's second paper, on which both proofs of Prop. 3.3 rest (verified in the previous review, DuggerPresentations lines 448–456 and 557–572); the *Needs* line of §3.3.2 names no section on homotopy colimits (Part ModelCategories §3.1.1, §3.1.4, §6.2.2 are the ones §3.3.1 uses). In the route of §3.2.2, the preservation of fibrations is the induction of §1.1.5 (gluing lemma, Part ModelCategories §3.2.5), which the *Needs* line of §3.2.2 does not list. Add the two locators to §3.3.2 and the sections to the two *Needs* lines.

## N01 — `Suggested.lean` imports two other roadmaps' modules

Lines 4 and 5 import the `Suggested.lean` of Part KanQuillen and of Part MonoidalModelCategories (both still pull requests), as `public import` in a `module` file, beside all of Mathlib; the house form is Mathlib modules and individual `TauCeti.*` modules only. The three definitions used (`IsWeakHomotopyEquivalence`, `IsModelCategoryOver`, `IsCombinatorialModel`) are short enough to state here. The description states the imports openly.

## N02 — "At Tau Ceti `main` after the pinned revision `2fd255d`" is a statement about a date

It stands in the Conventions (line 46), under "From Tau Ceti" (line 381) and in the module docstring (lines 45–47), and stops being true at the next change of pin. Citing Part KanQuillen's Conventions with the name `SSet.IsWeakHomotopyEquivalence` says the same without the revision.

## N03 — The first headline theorem calls the set of maps `S`, the rest of the README `T`

One letter throughout would help (README lines 17–19 against §2.1.1); the names of the five theorems of `Suggested.lean` appear nowhere in the README either.

## Previous findings

The previous review, of `c8478b9`, had no finding (it accepted). Its small corrections and format notes at this head:

- C01 — not repaired: the description still reads "a series that will eventually supersede #2269"; Layer 3 of EnrichedLocalization is still at the head of #2269. Written again as C01.
- C02 — not repaired: README line 338 still reads "The last clause of §3.3.1 is about homotopy colimits". Written again as C02.
- C03 — not repaired: the locators of §3.3.2 and the *Needs* lines of §3.2.2 and §3.3.2 are unchanged. Written again as C03.
- C04 — repaired: the description now lists "Part AccessibleLimits (#4658)" among the suppliers cited.
- N01, N02, N03 — not repaired (the folder did not change): written again under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: "Its supplier contracts cite, from this series: …" (8 names) | each name against the `### From TauCetiRoadmap…` subsections of the README | 8 named, 8 subsections (EnrichedCategories and Parts AccessibleLimits, WeakFactorizationSystems, ModelCategories, ReedyCategories, KanQuillen, MonoidalModelCategories, EnrichedHomotopyTheory); CylinderModelStructures in neither | agree | none |
| Description: "Besides its own directory it touches only" the family index, three places | diff of the pull request against its base outside the folder | one file, three hunks: introduction, entry 9, bullet "Enriched category theory is not here"; nothing else | agree | none |
| Description: `SSet.IsWeakHomotopyEquivalence` "not yet at the pinned revision `2fd255d`"; the two `Suggested` imports | manifest pin; search of the pinned Tau Ceti; header of `Suggested.lean` | pin `2fd255d…`; only `ContinuousMap.IsWeakHomotopyEquivalence` at the pin, no `SSet` one; lines 4, 5 import the two modules | agree | N01, N02 |
| Description summary / §2.1.1, `exists_leftBousfieldLocalization` (the statement the summary cites) | `T = ∅` | `IsFibrantLocal MA ⊥ Z ⇔ Z` fibrant; between cofibrant objects, `Map(f, Z)` weak equivalence for all fibrant `Z` ⇔ `f` weak equivalence; `N = MA` satisfies every clause | sound | none |
| Family index, entry 9 and the consumers of EnrichedCategories | entry against README Layers 1–3; the bullet against the supplier contracts | three clauses = Layers 1, 2, 3; this README cites EnrichedCategories §4.2.1, §4.2.2, §6.2.2 | agree | none |

The rows for the untouched statements stand as in the previous review, of `c8478b9`.

- Folder against `c8478b9`: 0 lines changed; the pull request's diff against its base outside the folder is the family index only.
- Source locators checked against the text this round: none (no passage changed); the 27 of the previous review stand.
- Library declarations opened at the pin: the Tau Ceti pin in the manifest (`2fd255d`), the pinned Tau Ceti searched for `IsWeakHomotopyEquivalence` (two files under `TauCeti/Topology/`, none for simplicial sets).
- Cross-roadmap citations: none found nowhere; the eight suppliers of the description resolved against the README's contracts.
- Dependency check: `depcheck: 49 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: the targeted build succeeds, `sorry` the only warning in this file (5 theorems, lines 87, 145, 207, 220, 238).
- Overlap check: read EnrichedLocalization (#2269), MonoidalModelCategories (#4665), EnrichedHomotopyTheory (#4666), the ModelCategoryTheory index (main, #2269 and this head), AccessibleLimits (main), PresentableInfinityCategories (#2270, by the previous review); shared: local objects, the localized model structure, universality of simplicial presheaves and Dugger's theorem with EnrichedLocalization Layer 3, declared superseded by this series (C01, human reviewers); nothing shared with the others.
- Source independence: changed passages only: 0 passages compared (the folder did not change); as in the previous review, largest share HTT, 13 of 27 locators; contents compared with HTT §A.3.7: independent.

Research link: Layer 3 is Dugger's presentation theorem (Dugger 2001, both papers); Lurie (HTT, proof of Prop. A.3.7.6) uses it with §A.3.7, here Layers 1–2, to identify presentable ∞-categories with combinatorial simplicial model categories. Rests on the sources read; the README names no consumer.

## Not verifiable

- That `SSet.IsWeakHomotopyEquivalence` is on Tau Ceti `main`: not read again this round; the previous review read the file on `main`. Its absence at the pin was checked.
- The published versions of Dugger's two papers and the books of Hovey and Hirschhorn: as in the previous review.

Automatic checks set aside as false positives: the report that the pull request changes a file outside the roadmap folder; the file is the index of the ModelCategoryTheory family, which belongs to this nested roadmap's pull request, and its three changes are the ones the description names.

## Source issues

- none

## For the human reviewers

- Two open pull requests by different authors plan the same subject: this folder and Layer 3 of `TauCetiRoadmap/ModelCategoryTheory/EnrichedLocalization/README.md` in #2269. The description here says the series will supersede #2269; nothing in #2269 says so.
- HTT is cited in the author's PDF of 9 April 2017, from the author's page, not the published book; the README says so under References.
- `Suggested.lean` imports the `Suggested.lean` modules of two sibling roadmaps that are still pull requests (line 4, line 5); whether the family may do so is a rule of the repository.
