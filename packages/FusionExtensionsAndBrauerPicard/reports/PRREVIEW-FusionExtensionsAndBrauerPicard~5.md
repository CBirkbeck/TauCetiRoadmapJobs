# Review of FusionExtensionsAndBrauerPicard (pull request #4753 at 0c1ec71)

**Verdict:** accepted

**Summary.** Accepted: the ten changed lines repair both format notes of the previous review and alter no mathematical statement; they rewrap two passages and replace the last "categorical-group" by "categorical 2-group". There is no finding, one small correction (the description still calls the previous commit the current head) and one format note, neither blocking. Two facts are left for the human reviewers, as before.

## C01 — The description names the previous commit as the current head.

A reader of the description meets "current head `283ca4590f4e46d04169fc307fefb3534d478c2e` … passed" two paragraphs before the follow-up paragraph that gives `0c1ec71` as the head and says its CI is pending, so the two paragraphs disagree about which commit was built. The head is `0c1ec71`. Write "the earlier head `283ca45` passed CI" in the first place, or drop that sentence in favour of the follow-up paragraph.

## N01 — A doubled word in the description.

"its Tambara–Yamagami construction 3.1 construction is used": delete the second "construction".

## Previous findings

- N01 — repaired: the last supplier contract reads "New categorical 2-group structures extend this data" (README line 340); the passages of 1.1 and of the TensorMoritaAndCentres contract are rewrapped, no line over 100 characters.
- N02 — repaired: the description reads "categorical 2-group", "categorical 1-group truncation", "ConcreteFusionCategories 1.1–1.3", and explains "On Demand (OD, remote execution)". One doubled word remains (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 BrPic(C) ≅ Aut_br(Z(C)) and the equivalence of categorical 1-group truncations (the rewrapped sentence) | C = Vec; C = Vec_{C₂} | Vec: both groups trivial. Vec_{C₂}: Z(C) pointed on C₂×C₂ with q = 1, 1, 1, −1; isometries: identity and the e↔m swap, order 2; BrPic of order 2 | agrees with [ENO] Theorem 1.1 (ENO lines 89–91) | none |
| Last supplier contract: "categorical 2-group structures" | wording against 0.1–0.3 and [ENO] §4.1 | ENO line 906 names the categorical 2-group of automorphisms; Layer 0 builds that object under the same name | one object, one name | none |
| `Suggested.lean` | elaboration | no declaration; no message, no `sorry`, no `set_option`; exit 0 | passes | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `283ca45`.

- Source locators checked against the text: 2 in ENO (Theorem 1.1 at ENO lines 89–91; the truncations of §4.1 at ENO lines 900–906); none changed in DN.
- Library declarations opened at the pin: none (the file declares nothing and the diff cites no library name).
- Cross-roadmap citations resolved: none added or changed by the diff; the tools report no unresolved citation and no dropped id.
- Dependency check: `depcheck: 50 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass; the targeted build passes; `lake env lean` on the file prints nothing.
- Pull request text: title and description read against this head (C01, N01). No file changed outside the folder.
- Seeded sample: of its targets only 1.1 falls in a changed passage; its locator and statement are checked in the first row.

Overlap check: read ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, BraidedFusionAndModularData, TensorMoritaAndCentres, HopfBraidingAndDoubles, PresentationsOfMonoidalCategories, OcneanuRigidity, PivotalSpherical as in the previous review (the diff touches no ownership statement); the obstruction-theoretic derivation of the Tambara–Yamagami classification is owned here (4.2) and ConcreteFusionCategories 3.2 keeps the direct classification; nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 source (ENO), none shared beyond standard names; largest share ENO, 16 of 17 locator groups in the layers; contents not compared again (no layer added, removed or reordered; independent in the earlier review).

Research link: The headline targets are Theorems 1.1 and 1.3 of Etingof–Nikshych–Ostrik (2010), with the Picard case proved by Davydov–Nikshych (2012 preprint); [ENO] Example 9.4 uses them to rederive the Tambara–Yamagami classification. Rests on the README's sources and the two texts read.

## Not verifiable

- The numbering of the published versions (Quantum Topol. 1 (2010) for [ENO]; Algebra Number Theory 7 (2013) for [DN]): only the arXiv versions were read.
- The original Tambara–Yamagami paper: not read.
- Ownership against open pull requests was checked through the closest open roadmaps only; other open roadmaps were not read in full.

## Source issues

- none

## For the human reviewers

- Scope and sources: all but one locator group in the layers is to one article, [ENO] (Quantum Topol. 2010), whose two main theorems are the headlines; the other is to Davydov–Nikshych, cited as an arXiv preprint.
- Dependencies and authorship: four suppliers (TensorMoritaAndCentres, BraidedFusionAndModularData, TensorGroupActionsAndEquivariantization, ConcreteFusionCategories) are open pull requests by the same author; README lines 26–29 say the draft was developed with an AI system.
