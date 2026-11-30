# Review of CongruencesOfTwistedThetaLifts (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review at the same head as the previous one: the folder changed by 0 lines and nothing changed outside it, so this round read the pull request's title and description, as they now stand, against the head. Every sentence about this roadmap agrees with the head, and the entry on the sections of this pull request that the roadmap cites is now complete. Accepted, with no finding and no small correction; two format notes are carried over, none blocking. One scope fact about the family remains listed for the human reviewers.

## N01 — Two source citations of the comparison text carry no locator

In the paragraph "In standard terms" of 6.5 (lines 1532–1533), "(Bellaïche and Chenevier (2009); Urban (2001))" would read better with the results meant: Theorem 1.5.5 of the first and Theorem 3.5 of the second. The *Origin* of 8.1 (line 1806) would likewise take the theorem of Chenevier and Harris (2013) that gives `R^c ≅ R^∨ ⊗ cyc^{1−n}`.

## N02 — 8.5 (b) could name Mathlib for `Ext¹_{O[G]}(O, B^d) = H¹(G, B^d)`

The identification at line 2018 is Mathlib's `groupCohomologyIsoExt` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean`, line 202). Naming it there and in the supplier contracts would tell an implementer where it comes from.

## Previous findings

The previous review, of `9b3fcb6`, had no finding (no R item); its small correction and format notes are accounted for here.

- C01 — repaired: the description now reads "It also cites the sections this pull request adds to CrystallineRepresentationsAndKisinModules (§7.2), GaloisRepresentationsOfUnitaryEigenforms (§§10.1–10.4, 10.7), SelmerBoundsForAnticyclotomicTwists (§6.1) and IdelicReciprocityCountsAndCyclotomicClassGroups (§§11.1, 11.3)."
- N01 — not repaired: the folder is unchanged; kept as N01.
- N02 — not repaired: the folder is unchanged; kept as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.1 method line and 8.6 (a), (c), which the description's correction entry cites | coboundary `b(g) = (cyc(g)^{−e} − 1)m`; `ℓ` odd, `e > 0`; control `ℓ = 2` | `b(g^c) = b(g)`; `b = 0` where `cyc = 1` and on inertia off `ℓ`: `b ∈ Ev`. In `Sha`: `b^c = −b` gives `2b = 0`, so `b = 0` for `ℓ` odd; for `ℓ = 2`, `ν = 1` no constraint | holds; "`ℓ` odd" needed and stated |
| Description: "gains five suppliers, all on main, for Layer 8 and the remarks of Layer 4 that refer to it" | names counted at the merge base `30bd232` and at the head | base 0 each; head: ArithmeticGaloisRepresentations 3, FiniteFlatGroupsAndIntegralPadicHodgeTheory 4, GlobalGaloisDeformations 4, PotentialAutomorphyInfrastructurePartII 5, ProfiniteCohomology 2; first lines 1829, 1853, 1133, 2121, 1057; sections §7.4, §R07.1.26, §8.6, §§3.3, 4.1, §9.6 at 2303–2306 | holds |
| Description: sections of this pull request that the roadmap cites | section numbers ≥ the first added layer of each supplier, extracted from the head | Crystalline…: §7.2 (4), Layer 7 (1); GaloisRepresentations…: §§10.1, 10.2, 10.3, 10.4, 10.7; SelmerBounds…: §6.1 (5), Layer 6 (1); IdelicReciprocity…: §§11.1, 11.3; all headings present at the head, the layers absent at the base | holds; complete |
| Description: "No route section depends on a comparison section" | every `*Needs:*` line before Layer 8 (line 1787) searched for `8.x` and "Layer 8" | 0 hits | holds |
| Description: "no Lean declaration is added, removed or restated; four `Suggested.lean` files change"; title "in 22 roadmaps" | file list of the change against the merge base | 26 files: 22 `README.md`, 4 `Suggested.lean` (the four the description names), none in this folder, none outside the family's folders | holds |

The rows of the previous reviews for statements not listed here stand as in the previous review, of `9b3fcb6`.

- Source locators checked against the text: none new; the folder has no changed passage, so no sampled target falls in one.
- Cross-roadmap citations resolved at this head: the headings CrystallineRepresentationsAndKisinModules §7.2, GaloisRepresentationsOfUnitaryEigenforms §§10.1–10.4, 10.7, SelmerBoundsForAnticyclotomicTwists §6.1, IdelicReciprocityCountsAndCyclotomicClassGroups §§11.1, 11.3 (8 sections in 4 roadmaps).
- Record: the head keeps Layers 1–7 of the merge base under their ids and titles and adds Layer 8 (9 sections); 604 insertions, 9 deletions; 0 headings removed.
- Pull request text: the title, the general paragraphs ("each of the 22 roadmaps gains a last layer", "Summaries are rewritten to match"), the entry on this roadmap's suppliers and the entry on its 4.1 were each read against the head; none is contradicted and no change of this folder a reader must know of is left out. The quoted description is cut inside "How it was checked"; what follows was not read.
- Automatic checks: the worker's run passed. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged) exits 0 with no message. The file has `import Mathlib`, one module docstring and an empty namespace: no declaration, so nothing for `#check` or the one-tactic probe; the docstring names the headlines 2.8, 4.3, 6.5, 6.9, 7.3 as not statable, each with the carrier it lacks.
- Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, SelmerBoundsForAnticyclotomicTwists and the ShortGRH index (closest on main); the earlier reviews' reading of CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies and SelmerLengthBoundsAndLocalLifting (open) stands, the folder being unchanged; nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder has no changed passage); largest share of the locators [ShortProof], a code repository, largest published share BellaicheChenevier2009 (4 citations); no layer added, removed or reordered since the previous review, so the arrangement was not compared again.

Research link: Layer 8 relates the route's objects to the conjugate self-dual Galois representations of unitary groups (Chenevier and Harris 2013), Bloch–Kato Selmer groups and Taylor–Wiles data; 6.5 is stated as an analogue of the Ribet-method bounds of Bellaïche and Chenevier (2009) and Urban (2001). Rests on README 6.5, 8.1, 8.4, 8.8 and Urban2001 line 1065.

## Not verifiable

- Chenevier and Harris (2013), cited in the *Origin* of 8.1: not among the texts held; no change bears on it.
- The part of the description after the cut of the quoted text.
- Ownership against open pull requests was checked only for the roadmaps named in the overlap line.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References), and its Summary opens with the Riemann hypothesis for Dirichlet `L`-functions; the *Origin* lines of the headline theorems 4.3 and 6.9 read "particular to this proof".
- Not tested: the wording of Layers 1–7 against [ShortProof], the source with the largest share of the locators, was outside this review of the change; Layer 8 is stated not to be part of that proof.
