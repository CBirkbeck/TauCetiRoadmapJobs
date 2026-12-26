# Review of ValuationsOfOrderedFields (pull request #8690 at fc2506a)
**Verdict:** accepted

**Summary.** Accepted, with no finding. This is an incremental re-review of the three lines changed since 9d03372: the supplier-contract bullet on the balls of the natural valuation now names the right Mathlib file for each pair of declarations, and the description and the two supplier folders' lists were brought into line with the change. The pull request's title and description agree with this head. There are no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

The previous report had no finding (R); its two small corrections and its format note are accounted for here.

- C01 — repaired: "`ArchimedeanClass.closedBallAddSubgroup`, `ArchimedeanClass.ballAddSubgroup` (junk value ⊥ at ⊤) with their membership lemmas (Algebra/Order/Archimedean/Class.lean), and `FiniteArchimedeanClass.closedBall`, `FiniteArchimedeanClass.ball` (Algebra/Order/Module/Archimedean.lean)". Both attributions hold at the pin.
- C02 — repaired: the description now says each supplier section comes "with its Lean statement in that roadmap's `Suggested.lean` and, in the first, the Tau Ceti import it needs", and that outside the folder the diff changes only the README and `Suggested.lean` of the two supplier folders; the diff has exactly those four paths.
- N01 — repaired: both supplier READMEs now list the book of Aschenbrenner, van den Dries and van der Hoeven in their References and name ValuationsOfOrderedFields in their Downstream consumers, with the sections used (§§5.1 and 5.7 for its 2.2; 6.1 and 6.6 for its §3.3).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.3(b), the balls O(R), o(R) as Mathlib's `closedBallAddSubgroup`, `ballAddSubgroup` (cited by the changed bullet) | R = 0 (class ⊤); R = 1 in ℝ(t); R = t | at ⊤: closed ball {x : mk x ≥ ⊤} = {0} = ⊥, open ball {x : mk x > ⊤} = ∅, replaced by ⊥ = {0} = o(0); R = 1: O_fin, m_fin; t ∈ O(t), t ∉ o(t), 1 ∈ o(t) | holds; "junk value ⊥ at ⊤" correct | none |

The rows for the untouched statements stand as in the previous review, of `9d03372`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From Mathlib (the changed bullet) | no other roadmap | — | — | the changed passage cites Mathlib only; the nine citations of the unchanged sections stand as tabled in the review of `9d03372` |

- Library declarations opened at the pin for the changed bullet: Mathlib Algebra/Order/Archimedean/Class.lean (`MulArchimedeanClass.ballSubgroup`, `closedBallSubgroup` with `to_additive` forms `ArchimedeanClass.ballAddSubgroup`, `closedBallAddSubgroup`; `mem_ballSubgroup_iff` under `c ≠ ⊤`, `mem_closedBallSubgroup_iff`; `ballSubgroup_top`, `closedBallSubgroup_top` giving ⊥) and Algebra/Order/Module/Archimedean.lean (`ball`, `closedBall` as submodules, `toAddSubgroup_ball`, `toAddSubgroup_closedBall` by `rfl`).
- Changes outside the folder since `9d03372` (19 added lines in the two supplier READMEs), read: the two consumer entries name the sections this roadmap's 2.2 and 3.3 cite; the two reference entries give the locators the supplier sections cite (Lemmas 3.1.4 and 3.1.5, p. 98, and §3.4, p. 134; Proposition 3.3.8 and Lemma 3.3.9, pp. 117–118), verified against the text in the previous review; the reworded chain bullet of LocalFieldsRamificationPartII §5.7 names Mathlib `ValuationSubring.linearOrderOverring` (RingTheory/Valuation/ValuationSubring.lean) and Tau Ceti `TauCeti.ConvexSubgroup.le_total` (Algebra/Order/Group/ConvexSubgroup.lean), both present at the pins. The diff outside the three folders is empty.
- The pull request's text against this head: title (adds a roadmap) correct; summary block opens with the three end goals and the chain through HyperfiniteLengthCategoriesPartII and GlobalAndLocalRegistersPartII as the README's Summary gives them; the prose statements (four-way equivalence over a real closed field, henselian implies convex in any ordered field, maximal subfields as ordered fields of representatives, real closed ultrapowers along every ultrafilter, density under countable saturation) match 3.2, 3.3, 3.4 and 4.2; the supplier-addition and validation sentences match the diff (seven paths, four outside the folder).
- Automatic checks, rerun at this head: all pass. Dependency check: `depcheck: 154 roadmaps, 800 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 15e52f010100`, with MetricUltraproductsOfNormedRings read at the head bab5dad of its open pull request. No supplier gap. Metadata `math.AC`, `core = true`.
- Elaboration: `Suggested.lean` gives seven `sorry` warnings and nothing else; the file is unchanged since `9d03372`.
- Overlap report: LocalFieldsRamificationPartII §5.7 is also added by the pull requests of ResolutionInPositiveCharacteristicPartIII and PartII; the description's merge order places this pull request first in that folder, so the second to merge renumbers its addition and its citations. No remark for this roadmap.
- Filed text: changed passage only (a supplier-contract bullet, no filed section touched); departures: none.

Overlap check: the diff adds no section, target or owner; as in the review of `9d03372`, read NonstandardExtensionsAndTransfer, MetricUltraproductsOfNormedRings, AxKochenErshov, GaloisCharacterizationOfPadicallyClosedFields and PadicallyClosedFields; convex subrings with ordered residue fields and property (S) of ultrapowers owned here, diagonal choice by MetricUltraproductsOfNormedRings, lifting of residue fields by AxKochenErshov and QuadraticFormInvariantsPartII; nothing else shared.

Source independence: changed passages only: 1 passage (a list of library names and file names) compared with 2 sources (ADH, OAI26lib), none shared; largest share ADH, 11 of 19 citation clauses, as before; no layer added, removed or reordered, so the contents were not compared again: independent as in the review of `9d03372`.

Research link: Layers 2–3 are the theory of convex valuations of ordered and real closed fields in Aschenbrenner–van den Dries–van der Hoeven (2017), §3.5 with Proposition 3.3.8, the basis of real closed valued fields. Layer 4 puts in general form the density of scales of the OpenAI collection (2026). Rests on ADH and the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for the density of growth classes under property (S), which the OpenAI collection carries for its hyperreal field (NSA/Between.lean, read). The other headlines are in ADH, Annals of Mathematics Studies 195, Princeton University Press, 2017 (as its arXiv record gives; arXiv copy read). Field: algebra. No cited work is the pull request author's.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
