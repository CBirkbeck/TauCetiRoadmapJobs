# Review of HeightsRationalPointsAndObstructions (pull request #8224 at 0e20112)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `8fbc132`, the head the previous review accepted, so this round read the pull request's title and description against the head. Accepted: the description now states the clash of §2.30 with the other open addition of that id and where the renumbering falls, and every sentence it writes about this folder holds at the head. Two small corrections remain, both on text the pull request does not change, and no format note; none blocks, and nothing is left for a human to decide.

## C01 — Untouched text: the Lieblich entry of `## References` (`README.md`, line 3101) has the wrong title

The entry reads "Moduli of twisted sheaves" but links arXiv math/0511244, which is *Twisted sheaves and the period-index problem*, Compositio Math. 144 (2008), 1–31; the locators of §2.6a are that paper's. A reader who searches for the title finds another paper. Correct the title and add the journal, in a separate pull request.

## C02 — Untouched text: three *Needs:* lines (`README.md`: §0.19, line 398; §1.7, line 685; §2.6a, line 1020) cite suppliers in forms the tools cannot read

In §2.6a, "AM Layer 4's gerbes" is a shorthand that is not resolved to AlgebraicModuliForArithmeticGeometry, and "quasi-coherent descent and Azumaya splitting gerbes" names suppliers only in words; it would read "AlgebraicModuliForArithmeticGeometry Layer 4; SchemeAndStackFoundations §§1.1, 2.11 and 2.22". Line 398 writes "AbelianSchemesAndArithmeticModuli A1.4–A1.5" with no sign, and line 685 writes "ArakelovGeometryAndAbelianHeights §1.13, 1.6", a list after a singular sign, so the second id is read as this roadmap's own §1.6 and the supplier edge is lost. They would read "§§A1.4–A1.5" and "§§1.13 and 1.6". For a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding (no R item). Its small corrections at this head:

- C01 — repaired: the description now says "this pull request's §2.30 becomes §2.31", with the two list sentences and the citations in TwistedBundlesAndHermitianPencilsPartIV and PurityForFlatCohomology §7.16 that follow it.
- C02 — not repaired: deferred (D01)
- C03 — not repaired: untouched text, written again as C01.
- C04 — not repaired: untouched text, written again as C02.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.30 class clause, as PurityForFlatCohomology §7.16 (c) now quotes it ("the class of the algebra … is α_i") | gerbe of ℍ over Spec ℝ, twisted sheaf of rank 2; trivial gerbe B𝔾_m, E of rank r | band-preserving morphism to the gerbe of local splittings of End(E) ⇒ equivalence ⇒ equal classes: 1/2 = 1/2 with End(E) = ℍ of degree 2; 0 = 0 with End(E) split of degree r | §2.30 states equality of classes with sign +, which is what §7.16 (c) uses | none |
| 2.30 weight of the tautological module, as §7.16's route uses it | Spec k, A = Mat_r(k), object (k^r, id), scalar λ | with the stated direction (ψ from the pullback of V′ to V) λ acts by λ, weight 1; reversed, λ⁻¹, weight −1 | weight one, as the route of §7.16 says | none |

The rows of the previous review for the other statements of §2.30 stand as in the previous review, of `8fbc132`: no statement of the folder changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.30 | AlgebraicModuliForArithmeticGeometry §4.1 | yes | yes | "Gerbes and relative locality"; heading resolved again at this head |
| §2.30 | AlgebraicModuliForArithmeticGeometry §4.2 | yes | yes | "Bandings and band-preserving equivalences" |
| §2.30 | AlgebraicModuliForArithmeticGeometry §4.3 | yes | yes | "Neutralizations and derived classification" |
| §2.30 | AlgebraicModuliForArithmeticGeometry §4.20 | yes | yes | "Derived classification on arbitrary sites" |
| §2.30 | SchemeAndStackFoundations §1.1 | yes | yes | "Descent of quasi-coherent modules and of sheaves"; not touched by this pull request's changes to that folder since `8fbc132` (they lie in §§2.26 and 3.9) |
| §2.30 | SchemeAndStackFoundations §2.22 | yes | yes | "Sheaves of algebras, Azumaya algebras and the Brauer group of a scheme"; likewise untouched |

- Filed text: none found.
- Change since `8fbc132`: 0 lines in the folder. Against the merge base `aac8359`: 13 lines added, 2 old list lines grown at their end only; 0 layers or items removed or retitled; one heading added (§2.30).
- Pull request text, 9 sentences about this folder checked against the head: the two list sentences (lines 108 and 1458) are as described; the citations of §2.30 are where the description says, in TwistedBundlesAndHermitianPencilsPartIV (§0.5, §7.5, the Dependencies of Layers 0 and 3, the downstream consumers, the scope and ownership, the two supplier-contract subsections: 12 occurrences) and in PurityForFlatCohomology §7.16 (statement twice, *Needs* line once); "nothing else in those folders changes" holds for this folder; outside the five roadmap folders the pull request changes nothing. No sentence is contradicted and no change of this folder is unstated.
- Automatic checks: all passed at this head. Rerun: `depcheck: 138 roadmaps, 695 edges, 0 problem(s)`; `sections: 0 finding(s) against aac8359da2ed (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` (unchanged by the pull request) elaborates with 7 `sorry` warnings and nothing else.
- Seeded sample: none of the 15 sampled targets lies in a changed or affected passage (there is none); no source locator was added.
- Duplication: the other §2.30 at the head of the open RankGapsOnThickCrosses pull request ("Direct images of twisted modules") is a different statement; the description now gives the order and the renumbering.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeightsPartII and ArakelovGeometryAndAbelianHeights; nothing shared with §2.30. The open RankGapsOnThickCrosses pull request adds another §2.30 here; it merges first and this section takes the next number, as the description says.

Source independence: changed passages only; no passage changed since `8fbc132`, so none was compared again (the previous review compared 7 passages of §2.30 with 1 source, Lieblich 2008 §§3.1.1–3.1.2, none shared); the change adds no locator; arrangement not compared (no layer added, removed or reordered).

Research link: §§2.6a–2.6d and 2.30 are the twisted-sheaf method behind Gabber's theorem Br = Br′ (Lieblich 2008, §3.1; de Jong, A result of Gabber), which the roadmap uses for Brauer–Manin evaluation; its headlines are Mordell–Weil, Faltings and the Brauer–Manin and descent comparisons. Rests on the README and on Lieblich §3.1, read.

Scope: mainstream mathematics — §2.30's twisted modules on 𝔾_m-gerbes, tensor and Hom weights and Azumaya endomorphism algebras are in Lieblich, Twisted sheaves and the period-index problem, Compositio Math. 144 (2008) 1–31, §3.1 (venue read from its arXiv journal reference), which the README cites; no source is the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made at this head; the kinds of the record the pull request still lacks (D01) are not judged here.
- de Jong, *A result of Gabber* (cited by §2.6a, not by the change): not opened, as no changed passage rests on it.

## Source issues

- none

## For the human reviewers

- none
