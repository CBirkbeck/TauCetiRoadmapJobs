# Review of BousfieldLocalization (pull request #4667 at af08472)
Folder: `TauCetiRoadmap/ModelCategoryTheory/BousfieldLocalization/`
**Verdict:** accepted

**Summary.** Accepted: no finding. The eight changed lines repoint the gluing lemma used in §1.1.5 from Part ModelCategories §3.2.5 (both legs cofibrations) to §3.3.5 (legs toward one side cofibrations), which is the form the induction needs, and the supplier contract agrees. Five small corrections and two format notes, none blocking: the new one is that the branch now pins a Tau Ceti that has `SSet.IsWeakHomotopyEquivalence`, so the README, the module docstring and the description still say it is absent at the pin. One point is left to a human: Layer 3 of EnrichedLocalization in the open pull request #2269 still plans the same theorems.

## C01 — The description says the series "will eventually supersede #2269" but not what in #2269 this roadmap replaces

A reader of either pull request cannot tell that two open texts plan the same theorems. At the head of #2269, `TauCetiRoadmap/ModelCategoryTheory/EnrichedLocalization/README.md` still has "Layer 3: Bousfield localization and Dugger's theorem" (local objects and local equivalences, the localized model structure, universality of simplicial presheaves, Dugger's presentation theorem): the subjects of Layers 1 to 3 here.

One sentence in the description would do: "This roadmap replaces Layer 3 (§3.1–§3.4) of EnrichedLocalization in #2269; #2269 is closed, or drops that layer, before this merges."

## C02 — The third Check after §3.3.4 points at "the last clause of §3.3.1", which is the clause on factorizations

The Check (README line 338: the point with trivial `ℤ/2`-action is not a filtered colimit of cofibrant objects) is about the second clause of §3.3.1, the homotopy colimit over `C ↓ X`; the last clause is the one on functorial factorizations and `λ`-presentable objects. Write "the second clause of §3.3.1".

## C03 — §3.3.2 and the route of §3.2.2 use inputs that their locators and *Needs* lines do not name

An implementer of §3.3.2 has the locators "Props 3.3, 4.7 and §5 … §6.2, Lemmas 6.3, 6.4", but the step from the homotopy colimit of §3.3.1 to the derived counit is Cor. 4.4 with Prop. 4.2 and Prop. 4.6 of Dugger's second paper, on which both proofs of Prop. 3.3 rest (verified in an earlier round, DuggerPresentations lines 448–456 and 557–572); the *Needs* line of §3.3.2 (line 314) names no section on homotopy colimits (Part ModelCategories §3.1.1, §3.1.4, §6.2.2 are the ones §3.3.1 uses). In the route of §3.2.2, the preservation of fibrations is the induction of §1.1.5, whose gluing-lemma inputs (Part ModelCategories §3.2.6, §3.3.5, as §1.1.5 now cites them) the *Needs* line of §3.2.2 (line 275) does not list. Add the two locators to §3.3.2 and the sections to the two *Needs* lines.

## C04 — The README and the module docstring say `SSet.IsWeakHomotopyEquivalence` is absent at the pinned revision `2fd255d`; the branch now pins `f98bd9c`, which has it

A reader checking the supplier contract finds a revision that is no longer the pin and a claim of absence that no longer holds. The manifest of this head pins Tau Ceti at `f98bd9c3c208`; there `TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean` declares `class SSet.IsWeakHomotopyEquivalence`. The three places are the Conventions ("at Tau Ceti `main` after the pinned revision", line 46), "From Tau Ceti" ("At Tau Ceti `main` after the pinned revision `2fd255d`", line 381) and the docstring of `Suggested.lean` ("in Tau Ceti `main` after the pinned revision `2fd255d` … and not at the pin", lines 45–47).

Smallest change: in each place say that the declaration is Tau Ceti's, with its file, and drop the revision and the words "after the pinned revision" and "not at the pin". The docstring may keep the sentence that the file uses Part KanQuillen's restatement with the same body, as long as that Part keeps it; no statement changes.

## C05 — The description says the declaration is "not yet at the pinned revision `2fd255d`"

The sentence "`SSet.IsWeakHomotopyEquivalence` (…) is on Tau Ceti `main` but not yet at the pinned revision `2fd255d`" is contradicted by this head for the reason of C04. Text that would be right: "`SSet.IsWeakHomotopyEquivalence` (`TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean`) is at the pinned Tau Ceti; `Suggested.lean` still uses Part KanQuillen's restatement of it, with the same body, and imports the `Suggested` modules of Parts KanQuillen (#4663) and MonoidalModelCategories (#4665)."

## N01 — `Suggested.lean` imports two other roadmaps' modules

Lines 4 and 5 import the `Suggested.lean` of Part KanQuillen and of Part MonoidalModelCategories (both still pull requests), as `public import` in a `module` file, beside all of Mathlib; the house form is Mathlib modules and individual `TauCeti.*` modules only. With the pin of this head, weak homotopy equivalences can come from `TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence`; `IsModelCategoryOver` and `IsCombinatorialModel` are short enough to state here.

## N02 — The first headline theorem calls the set of maps `S`, the rest of the README `T`

One letter throughout would help (README lines 17–19 against §2.1.1); the names of the five theorems of `Suggested.lean` appear nowhere in the README either.

## Previous findings

The previous review, of `4aec5e7`, had no finding (it accepted). Its small corrections and format notes at this head:

- C01 — not repaired: the description still reads "a series that will eventually supersede #2269". Written again as C01.
- C02 — not repaired: README line 338 still reads "The last clause of §3.3.1 is about homotopy colimits". Written again as C02.
- C03 — not repaired: the locators of §3.3.2 and the *Needs* lines of §3.2.2 and §3.3.2 are unchanged. Written again as C03, with the gluing-lemma sections as §1.1.5 now cites them.
- N01 — not repaired: lines 4 and 5 of `Suggested.lean` unchanged. Written again as N01.
- N02 — not repaired, and now out of date: the revision `2fd255d` it names is no longer the pin. Written as C04.
- N03 — not repaired: written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1.5, induction step: the *Needs* line now cites Part ModelCategories §3.3.5 for §3.2.5 | `K = Δ[1]/∂Δ[1]`, built from `Δ[0]` by attaching one 1-simplex along `∂Δ[1] ⟶ Δ[0]` | span `Δ[1] ⊙ Y ⟵ ∂Δ[1] ⊙ Y ⟶ Δ[0] ⊙ Y`: left leg a cofibration, right leg `Y ⊔ Y ⟶ Y` not one; §3.2.5 (all legs) fails to apply, §3.3.5 (one side) applies | the new citation is the right one | none |
| §1.1.5 against the hypotheses of §3.3.5 (spans of cofibrant objects, three components weak equivalences) | the span above after `F`, map induced by `t : Y ⟶ Y'` | `F(L ⊙ Y)` cofibrant for `L = ∂Δ[n], Δ[n], K` (`Y` cofibrant, `F` left Quillen); components weak equivalences by induction and the case `Δ[n]` | hypotheses met | none |
| §1.1.5 against §3.2.6 (transfinite form, kept) | skeletal filtration, `T = ℕ`, nonempty well-ordered; `B` with small colimits | diagram `n ↦ F(sk_n K ⊙ Y)`: maps from the colimit over `s < t` are cofibrations; `B` has small colimits by the hypothesis of §1.1.5 | hypotheses met | none |
| Supplier contract "From … Part ModelCategories": "§3.2.6 (transfinite form of the gluing lemma) … §3.3.5 (gluing lemma)" | each against Part ModelCategories at the head of #4660 and every *Needs* line of this README | §3.2.6 is the statement on well-ordered diagrams, §3.3.5 "Prove the gluing lemma … legs toward one side"; §3.2.5 cited by no line here any more; §3.3.1 still cited (lines 92, 153) | contract equals the *Needs* lines | none |
| "From Tau Ceti": `SSet.IsWeakHomotopyEquivalence` "after the pinned revision `2fd255d`" | manifest of this head; the pinned Tau Ceti | pin `f98bd9c3c208`; the class is declared in `SimplicialSet/WeakHomotopyEquivalence.lean` at the pin | out of date | C04, C05 |

The rows for the untouched statements stand as in the previous review, of `4aec5e7`.

- Folder against `4aec5e7`: 8 lines (4 in, 4 out), README only; outside the folder the pull request's diff against its base is the family index alone (one file, the three places the description names); the long list of other files between the two heads is the base branch moving, pins included.
- Source locators checked against the text this round: none (the changed lines cite supplier sections, not sources); the 27 of the earlier review stand.
- Library declarations opened at the pin: `SSet.IsWeakHomotopyEquivalence` (`TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean`), pin read from the manifest.
- Cross-roadmap citations resolved: Part ModelCategories §3.2.5, §3.2.6, §3.3.5, read in the stacked branch and at the head of #4660 (same text); none found nowhere.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (5 theorems, lines 87, 145, 207, 220, 238); the automatic checks report the header's imports only (N01).
- Overlap check: read EnrichedLocalization (#2269), MonoidalModelCategories (#4665), EnrichedHomotopyTheory (#4666), the ModelCategoryTheory index (main and this head), AccessibleLimits and WeakFactorizationSystems (main), PresentableInfinityCategories (#2270, by an earlier review); shared: local objects, the localized model structure, universality of simplicial presheaves and Dugger's theorem with EnrichedLocalization Layer 3, declared superseded by this series (C01, human reviewers); nothing shared with the others.
- Source independence: changed passages only: 2 passages compared (the *Needs* line of §1.1.5, the contract line) with 0 sources, since they contain section numbers and four words of gloss; as in the earlier reviews, largest share HTT, 13 of 27 locators; contents compared with HTT §A.3.7: independent.

Research link: Layer 3 is Dugger's presentation theorem (Dugger 2001, both papers); Lurie (HTT, proof of Prop. A.3.7.6) uses it with §A.3.7, here Layers 1–2, to identify presentable ∞-categories with combinatorial simplicial model categories. Rests on the sources read; the README names no consumer.

## Not verifiable

- Cisinski, Cor. 2.3.29, the locator Part ModelCategories gives for its §3.3.5: that roadmap's locator, not read here; this README cites the section only.
- The published versions of Dugger's two papers and the books of Hovey and Hirschhorn: as in the earlier reviews.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Two open pull requests by different authors plan the same subject: this folder and Layer 3 of `TauCetiRoadmap/ModelCategoryTheory/EnrichedLocalization/README.md` in #2269. The description here says the series will supersede #2269; nothing in #2269 says so.
- HTT is cited in the author's PDF of 9 April 2017, from the author's page, not the published book; the README says so under References.
- `Suggested.lean` imports the `Suggested.lean` modules of two sibling roadmaps that are still pull requests (line 4, line 5); whether the family may do so is a rule of the repository.
