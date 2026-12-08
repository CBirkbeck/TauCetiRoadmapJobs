# Review of FusionExtensionsAndBrauerPicard (pull request #4753 at 283ca45)

**Verdict:** accepted

**Summary.** Accepted: the three small corrections and three format notes of the previous review are repaired (one leftover word aside), and the repairs introduce no false statement. The coefficient action on Inv(Z(C)) is now defined once, by conjugation as constructed in 0.2, and 2.2 no longer depends on 1.1. There are no small corrections and two format notes, neither blocking; two facts are left for the human reviewers.

## N01 — One "categorical-group" remains, and two changed lines run long.

The last supplier contract still says "New categorical-group structures extend this data" (README line 338), where every other place now says "categorical 2-group". Lines 116 and 305, where "categorical 1-group truncation" replaced a shorter phrase, were not rewrapped.

## N02 — The description has lost spaces before numbers and uses an abbreviation it does not explain.

The pull request's description reads "categorical2-group", "categorical1-group", "Concrete1.1–1.3" and "TY3.1"; it also says "OD-validated" and "no new OD run is claimed" without saying what OD is. Write "categorical 2-group", "categorical 1-group", "ConcreteFusionCategories 1.1–1.3", "its Tambara–Yamagami construction 3.1", and either expand the abbreviation or drop the sentence. Nothing in the description contradicts this head.

## Previous findings

- C01 — repaired: Summary, layer guide, Layer 0 heading, 4.1, scope and References say "categorical 2-group"; 0.2, 1.1 and the TensorMoritaAndCentres contract say "categorical 1-group truncation". One hyphenated leftover in the last contract (N01).
- C02 — repaired: Conventions define the action "by conjugation on regular-bimodule autoequivalences as constructed in 0.2. Section 1.1 identifies it with centre transport"; 2.2 says the comparison "is not needed to construct O₃ here".
- C03 — repaired: "Source: [ENO] §4.1 and Proposition 7.1 (proof in §7.2)."
- N01 — repaired: the needs of 1.2 read "ConcreteFusionCategories §§0.1–0.2, 1.1–1.3, 2.1–2.2"; 1.2 (exhaustion) and 1.3 (bimodule coordinates) exist at that roadmap's open head.
- N02 — repaired: the subscripted formulas of the Conventions, 2.1, 2.2 and 3.1 are in code spans.
- N03 — repaired: the authorship paragraph ends at "mathematical sources."; the docstring is titled "target signatures", is wrapped, and no longer mentions a ledger.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: coefficient action by conjugation (0.2), identified with centre transport in 1.1 | C = Vec; C = Vec_{C₂}; trivial c | Vec: Z_inv = 1. Vec_{C₂}: Z_inv = C₂×C₂, BrPic of order 2; conjugation by the nontrivial bimodule swaps e and m, as the nontrivial isometry of q does. Trivial c: trivial action both ways | the two definitions agree | none |
| 2.2 O₃ built from the 0.2 action alone | G = 1; G = C₂ with c trivial, M_g = C, m = id | G = 1: H³ = 0. C₂: both bracketings equal the balanced associator, defect 1, O₃ = 1; the extension Vec_{C₂}⊠C exists | consistent; 1.1 not used, no needs gap | none |
| 0.2 locator | Proposition 7.1 (ii), (iii) | ENO line 1376: π₂ = Inv(Z(C)), π₃ = k×, in §7.2 (ENO line 1374); §4.1 at ENO line 847 | locator correct | none |
| 0.2 and 1.1 "categorical 1-group truncation by identifying isomorphic 1-morphisms" | [ENO] §4.1; Theorem 1.1 | ENO lines 900–903: truncation forgets 2-morphisms and identifies isomorphic 1-morphisms; Theorem 1.1 is stated for the truncated 2-groupoids (ENO lines 71–81) | one object, one name | none |
| 1.2 needs ConcreteFusionCategories 1.1–1.3 | A = B = C₂ | 6 pairs (H,ψ) on C₂×C₂ from its 1.2; composition from its 1.3; 6 Lagrangians in the hyperbolic form of rank 4 over 𝔽₂ | supplier sections exist and are the ones used | none |
| `Suggested.lean` | elaboration | no declaration; no message, no `sorry`, no `set_option` | passes | none |

The rows for the untouched statements stand as in the previous review, of `ed8a5e2`.

- Source locators checked against the text: 4 in ENO (§4.1 at ENO line 847 and its truncation at 900–903, Proposition 7.1 at 1376 inside §7.2 at 1374, Theorem 1.1's groupoids at 66–81); none changed in DN.
- Library declarations opened at the pin: none new (the file declares nothing and the diff cites no new library name).
- Cross-roadmap citations resolved: ConcreteFusionCategories §§1.2, 1.3 at its open head (and that it has no contract from this roadmap; its scope only defers to it); the others unchanged.
- Dependency check: `depcheck: 50 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass; the targeted build passes; `lake env lean` on the file prints nothing.
- Pull request text: title and description read against this head; nothing contradicted (N02 is form). No file changed outside the folder.

Overlap check: read ConcreteFusionCategories (open head, again), and TensorGroupActionsAndEquivariantization, BraidedFusionAndModularData, TensorMoritaAndCentres, HopfBraidingAndDoubles, PresentationsOfMonoidalCategories, OcneanuRigidity as in the previous review; the obstruction-theoretic derivation of the Tambara–Yamagami classification is owned here (4.2) and ConcreteFusionCategories 3.2 keeps the direct classification; nothing else shared.

Source independence: changed passages only; 4 passages compared with 1 source (ENO), none shared beyond standard names; largest share ENO, 16 of 17 locator groups in the layers; contents not compared again (no layer added, removed or reordered; independent in the earlier review).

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
