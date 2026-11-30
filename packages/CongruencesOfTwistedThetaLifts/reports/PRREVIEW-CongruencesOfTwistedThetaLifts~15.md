# Review of CongruencesOfTwistedThetaLifts (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `11d52a8` (0 lines), and the one file changed elsewhere in the pull request, the scope list of CrystallineRepresentationsAndKisinModules, leaves the section this roadmap cites from it (§7.2) as it was. The title and description were read against this head: no sentence about this roadmap is contradicted. Accepted, with no finding; one small correction (the description leaves out the added sections of three sibling roadmaps that Layer 8 needs) and two format notes carried over, none blocking. One scope fact about the family remains listed for the human reviewers.

## C01 — The description names one section added by this pull request that this roadmap cites; Layer 8 needs sections added to three more

The description's entry reads "It also cites the section this pull request adds to CrystallineRepresentationsAndKisinModules (§7.2)". A reader takes §7.2 to be the only text of this pull request that the roadmap rests on. At this head the README also cites, and its *Needs:* lines and supplier contracts use, sections that only this pull request adds to three roadmaps that were suppliers already: GaloisRepresentationsOfUnitaryEigenforms §§10.1, 10.2, 10.3, 10.4, 10.7 (supplier contracts, lines 2299–2300; none of these is cited in the README at the merge base, and that roadmap has no Layer 10 there), SelmerBoundsForAnticyclotomicTwists §6.1 (a), (b) (the *Needs:* line of 8.4, line 1975; lines 2276–2278) and IdelicReciprocityCountsAndCyclotomicClassGroups §§11.1, 11.3 (line 2300; in 4.1, line 991). The entries for the other roadmaps of the family list such citations.

The entry would be right as: "It also cites the sections this pull request adds to CrystallineRepresentationsAndKisinModules (§7.2), GaloisRepresentationsOfUnitaryEigenforms (§§10.1–10.4, 10.7), SelmerBoundsForAnticyclotomicTwists (§6.1) and IdelicReciprocityCountsAndCyclotomicClassGroups (§§11.1, 11.3)."

## N01 — Two source citations of the comparison text carry no locator

In the paragraph "In standard terms" of 6.5 (lines 1532–1533), "(Bellaïche and Chenevier (2009); Urban (2001))" would read better with the results meant: Theorem 1.5.5 of the first and Theorem 3.5 of the second. The *Origin* of 8.1 (line 1806) would likewise take the theorem of Chenevier and Harris (2013) that gives `R^c ≅ R^∨ ⊗ cyc^{1−n}`.

## N02 — 8.5 (b) could name Mathlib for `Ext¹_{O[G]}(O, B^d) = H¹(G, B^d)`

The identification at line 2018 is Mathlib's `groupCohomologyIsoExt` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean`, line 202). Naming it there and in the supplier contracts would tell an implementer where it comes from.

## Previous findings

The previous review, of `11d52a8`, had no finding (no R item) and no small correction; its format notes are accounted for here.

- N01 — not repaired: the folder is unchanged; kept as N01.
- N02 — not repaired: the folder is unchanged; kept as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 8.4 (a), proof route: its use of CrystallineRepresentationsAndKisinModules §7.2 (c), (f), (d) (the supplier whose README changed) | lattice `T = Oⁿ` in `V`, `W = V ⊗_E ℚ̄_ℓ`; control: `T = O/ℓ^μ` | (c): `T` pot. crystalline ⇔ `V` crystalline over some finite `L`; (f): `W` pot. crystalline ⇔ same condition on `V`; so `T` ⇔ `W`. Control: `B_max ⊗ T = 0`, always crystalline; 8.4 says "lattice" | holds |
| Supplier's changed scope bullet against this roadmap's citations | the 5 lines of this README that name that roadmap (1799, 1938, 1978, 2266, 2302) | all 5 cite §7.2 or Layer 7; 0 cite Layer 1 or the period rings whose ownership the bullet restates; §7.2 heading and items (a)–(f) present at this head | no effect |
| Description, entry on this roadmap's suppliers | roadmap names at the merge base `30bd232` against the head | base 0 / head: ArithmeticGaloisRepresentations 3, FiniteFlatGroupsAndIntegralPadicHodgeTheory 4, GlobalGaloisDeformations 4, PotentialAutomorphyInfrastructurePartII 5, ProfiniteCohomology 2; sections §7.4, §R07.1.26, §8.6, §§3.3, 4.1, §9.6 at lines 2303–2306 | holds; incomplete on in-pull-request sections (C01) |
| Description, entry on the method line of 4.1 | base text against head lines 980–983 | base: conditions "that single out representatives"; head: odd classes one cocycle per class for `ℓ` odd, `e > 0`; even classes contain every coboundary (8.6 (a), line 2057) | holds |

The rows of the previous review for statements not listed here stand as in the previous review, of `11d52a8`.

- Source locators checked against the text: none new; no passage of the folder changed, so no sampled target falls in a changed passage.
- Cross-roadmap citations resolved at this head: CrystallineRepresentationsAndKisinModules §7.2 (c), (d), (f) (lines 1645–1720 of its README); the headings GaloisRepresentationsOfUnitaryEigenforms §§10.1–10.4, 10.7, SelmerBoundsForAnticyclotomicTwists §6.1, IdelicReciprocityCountsAndCyclotomicClassGroups §§11.1, 11.3 exist at this head and not at the merge base.
- Record: the head keeps Layers 1–7 of the merge base under their ids and titles and adds Layer 8 (9 sections); 604 insertions, 9 deletions, each deletion a line rewritten with an addition (Summary, Conventions, 4.1, 4.2, 5.4, supplier contracts).
- Changes outside the folder since `11d52a8`: one file, the README of CrystallineRepresentationsAndKisinModules (its list "Owned here", 5 insertions, 2 deletions). Over the whole pull request: 22 `README.md` and 4 `Suggested.lean`, all in folders of the family; none among the family's index files, none outside `TauCetiRoadmap/ShortGRH/`.
- Pull request text: title "in 22 roadmaps" (22 READMEs change); "each of the 22 roadmaps gains a last layer" (Layer 8 here); "no Lean declaration is added, removed or restated; four `Suggested.lean` files change" (four do, none in this folder); "Summaries are rewritten to match" (the Summary gains the sentence on Layer 8 and a paragraph on the standard theory). The quoted description is cut after the heading "Roadmaps"; what follows was not read.
- Automatic checks: the worker's run passed. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` (39 lines, unchanged) exits 0 with no message. The file has `import Mathlib`, one module docstring and an empty namespace: no declaration, so nothing for `#check` or the one-tactic probe; the docstring names the headlines 2.8, 4.3, 6.5, 6.9, 7.3 as not statable.
- Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, SelmerBoundsForAnticyclotomicTwists and the ShortGRH index (closest on main); the previous reviews' reading of CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies and SelmerLengthBoundsAndLocalLifting (open) stands, the folder being unchanged; nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder has no changed passage); largest share of the locators [ShortProof], a code repository, largest published share BellaicheChenevier2009 (4 citations); no layer added, removed or reordered since `11d52a8`, so the arrangement was not compared again.

Research link: Layer 8 relates the route's objects to the conjugate self-dual Galois representations of unitary groups (Chenevier and Harris 2013), Bloch–Kato Selmer groups and Taylor–Wiles data; 6.5 is stated as an analogue of the Ribet-method bounds of Bellaïche and Chenevier (2009) and Urban (2001). Rests on README 6.5, 8.1, 8.4, 8.8 and Urban2001 line 1065.

## Not verifiable

- Chenevier and Harris (2013), cited in the *Origin* of 8.1: not among the texts held; no change bears on it.
- The part of the description after the cut of the quoted text.
- Ownership against open pull requests was checked only for the roadmaps named in the overlap line.

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder lists the 25 files of the family's other 21 folders, which are this pull request's own roadmaps and each have a review of their own.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References), and its Summary opens with the Riemann hypothesis for Dirichlet `L`-functions; the *Origin* lines of the headline theorems 4.3 and 6.9 read "particular to this proof".
- Not tested: the wording of Layers 1–7 against [ShortProof], the source with the largest share of the locators, was outside this review of the change; Layer 8 is stated not to be part of that proof.
