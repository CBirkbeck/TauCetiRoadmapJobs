# Review of FusionExtensionsAndBrauerPicard (pull request #6631 at 789e66d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `d11144c`. Accepted: both small corrections of the previous review are repaired (the supplier contracts now list TensorMoritaAndCentres §1.3, and 1.1 needs §§3.1–3.3 of that roadmap instead of its whole Layer 3), and the repaired passages agree with the supplier as it stands at this head. There is no finding; one small correction (an unclear "Their" in the repaired contract paragraph) and no format note. One fact is left for the human reviewers.

## C01 — In the supplier contracts, "Their equivalence for invertible modules" follows the clause on centre transport, not the induction functors it refers to

A reader of the paragraph under "From TensorMoritaAndCentres" (lines 303–310) meets "and §§3.1–3.3 for braided centre transport. Their equivalence for invertible modules is proved in §0.3 here", and the nearest antecedent of "Their" is §§3.1–3.3 or the centre transport, neither of which 0.3 treats. What 0.3 proves (lines 95–96, "For invertible M prove these are equivalences") is about the two induction functors of the §1.3 clause two lines earlier. Naming the subject removes the doubt, for example: "That the two induction functors are equivalences for invertible modules is proved in 0.3 here", or moving the sentence to directly after the §1.3 clause.

## Previous findings

- The previous review had no finding (no R-numbered remark); its two small corrections are accounted for here.
- C01 of the previous review — repaired: "§1.3 for the two induction functors of a braided action on a nonzero exact module and their left/right action comparison" (contract paragraph, lines 305–306). The repair's following sentence is unclear in its reference: C01 above.
- C02 of the previous review — repaired: "*Needs:* Layer 0 and TensorMoritaAndCentres §§3.1–3.3; [ENO] Theorems 1.1 and 5.2" (1.1, lines 118–119).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 needs: TensorMoritaAndCentres §§3.1–3.3 | closure of the needs lines of the supplier at this head | 3.3 needs 2.2, 3.1–3.2; 3.2 needs 2.2, 3.1; 3.1 needs Layer 0, §§1.1–1.2, 2.1–2.2. Closure omits §§1.3, 2.3, 3.4 (3.4 alone needs 2.3) | 1.1 no longer stands behind tensor-functor duality or the index theorem | none |
| 1.1 uses of §§3.1–3.3 | route of 1.1: transport along a bimodule, bimodule from a centre autoequivalence | 3.2: braided `Z(C)≃Z(D)` from a Morita witness, compatible with composition; 3.3: witness recovered from a braided equivalence; 3.1: canonical central algebra both use | each step of the route has its section | none |
| Contract clause for §1.3 against the supplier's §1.3 and 0.3 | invertible M over braided fusion B; B=Vec_{C₃} with β(1,1)=ω; B=Vec | §1.3: both functors for nonzero finite exact M, right action and left/right constraints, criterion left to the consumer. Ratio of comparisons β(x,y)β(y,x)=ω²≠1 on C₃, 1 on Vec | clause states what §1.3 gives; equivalence for invertible M is 0.3's, as the contract says | C01 (wording of "Their") |
| Contract clause "§§3.1–3.3 for braided centre transport" | the three supplier headings | 3.1 finite centres and central algebra; 3.2 centre transport; 3.3 recovering a witness | agrees with the needs of 1.1 | none |

The rows of the previous review for untouched statements stand as in the previous review, of `d11144c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | TensorMoritaAndCentres §§3.1–3.3 | yes (3.1, 3.2, 3.3 at this head) | yes | centre transport along a witness with composition (3.2), the converse construction (3.3), the central algebra (3.1); hypotheses: finite tensor categories, which cover fusion |
| Exact supplier contracts | TensorMoritaAndCentres §1.3 | yes, added by this pull request at the end of Layer 1 | yes | two induction functors for every nonzero exact module and the left/right action comparison |
| Exact supplier contracts | TensorMoritaAndCentres §§3.1–3.3 | yes | yes | as for 1.1 |

- Source locators checked against the text: none new; the diff changes no source locator ([ENO] Theorems 1.1 and 5.2 on the changed needs line of 1.1 are untouched and stand as in the previous reviews).
- Seeded sample: only 1.1 falls in the changed passages (its needs line); checked above. The README flags no locator as unverified.
- Library declarations opened at the pin: none (the Lean file declares nothing and is unchanged).
- Cross-roadmap citations resolved: 3 (table above), against the supplier at this head.
- Record: the README at the merge base and the head have the same 5 layers and headings; no item removed or reduced. The supplier's own change since `d11144c` is in its §2.3, which this roadmap does not cite.
- Dependency check: `depcheck: 37 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head; `lake env lean` on `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/Suggested.lean` prints nothing and exits 0 (no declaration, so no one-tactic probe and no signatures to compare).
- Pull request text: its sentences on this folder ("§0.3 consumes the general induction construction …", "The old broad layer Needs are narrowed to their actual original sections") agree with this head; the only file changed outside the folder is `TauCetiRoadmap/TensorMoritaAndCentres/README.md`, the pull request's own.

Overlap check: read ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, TensorMoritaAndCentres, BraidedFusionWittAndCores, FusionArithmeticAndLifting (scope as in the previous review; the change moves no ownership); the two induction functors are owned by TensorMoritaAndCentres §1.3 and consumed here, their equivalence for invertible modules and the Pic(B)→Aut_br(B) comparison are owned here (0.3); nothing else shared. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 2 passages (the needs line of 1.1 and the contract paragraph) compared with 2 sources (ENO, DN), none shared: both are citations and bookkeeping in the roadmap's own words; largest share ENO, 16 of 17 locator groups in the layers; contents not compared (no layer added, removed or reordered).

Research link: The headline targets are Theorems 1.1 and 1.3 of Etingof–Nikshych–Ostrik (2010); the Picard comparison of 0.3 is Davydov–Nikshych (2012 preprint), Theorem 4.3 and Corollary 4.6, which the roadmap reaches through general α-induction. Rests on the README's sources and the DN text read.

## Not verifiable

- The numbering of the published version of [DN] (Algebra Number Theory 7 (2013)): only arXiv v1 was read, which is the version the README cites.
- The [EGNO], [CSZ] and [OU] locators of the supplier's §§1.3, 3.1–3.3: not read here; they belong to the review of that folder.
- Ownership against open pull requests rests on the closest roadmaps read for the previous review; other open roadmaps were not read in full.

## Source issues

- none

## For the human reviewers

- Authorship: the README's authorship paragraph (lines 26–29) names one AI system for the original draft; the pull request description names two others for this change. The README is not updated; whether it should be is yours to decide.
