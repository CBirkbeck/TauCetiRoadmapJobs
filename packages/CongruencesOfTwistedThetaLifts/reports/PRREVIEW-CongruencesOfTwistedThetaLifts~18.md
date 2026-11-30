# Review of CongruencesOfTwistedThetaLifts (pull request #3298 at c985849)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `9b3fcb6` (0 lines), and the eight files changed elsewhere in the pull request touch no section this roadmap cites. The title and the description as they now stand were read against this head; every sentence about this roadmap agrees with it, including the list of sections of this pull request that the roadmap cites and the count of `Suggested.lean` files changed. Accepted, with no finding and no small correction; two format notes are carried over, none blocking. One scope fact about the family remains listed for the human reviewers.

## N01 — Two source citations of the comparison text carry no locator

In the paragraph "In standard terms" of 6.5 (lines 1532–1533), "(Bellaïche and Chenevier (2009); Urban (2001))" would read better with the results meant: Theorem 1.5.5 of the first and Theorem 3.5 of the second. The *Origin* of 8.1 (line 1806) would likewise take the theorem of Chenevier and Harris (2013) that gives `R^c ≅ R^∨ ⊗ cyc^{1−n}`.

## N02 — 8.5 (b) could name Mathlib for `Ext¹_{O[G]}(O, B^d) = H¹(G, B^d)`

The identification at line 2018 is Mathlib's `groupCohomologyIsoExt` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean`, line 202). Naming it there and in the supplier contracts would tell an implementer where it comes from.

## Previous findings

The previous review, of `9b3fcb6`, had no finding (no R item); its format notes are accounted for here.

- N01 — not repaired: the folder is unchanged; kept as N01.
- N02 — not repaired: the folder is unchanged; kept as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 8.6 (a), which the description's entries on Layer 8 and on 4.1 cite | coboundary `b(g) = (χ(g)^e − 1)y₀`; `O = ℤ₃`, `e = 1`, `cyc(G_E) = 1 + 3ℤ₃`, `ν = 1, 2, 3` | `b(g^c) = b(g)` as `cyc(cgc) = cyc(g)`; `b = 0` where `cyc = 1`; invariants `3^{ν−1}ℤ/3^ν`, length 1; coboundaries of length `ν − 1`: 0, 1, 2 | holds; kernel nonzero from `ν = 2`, as the Check says |
| 8.8 (a), (b), behind "Taylor–Wiles data … give the route's Taylor–Wiles places, not conversely" | `ℓ = 3`, `ν = 2`, split `v` of norm 19; a split `v` of norm 7 | `19 − 1 = 18`, divisible by 9; `Q̃` takes one of the two places above `v`, so none equal or conjugate; `7 − 1 = 6` not divisible by 9: excluded on both sides. Converse: the route's places carry no residual eigenvalue | holds |
| Description: "gains five suppliers, all on main, for Layer 8 and the remarks of Layer 4 that refer to it" | names counted at the merge base `30bd232` and at the head | base 0 each; head: ArithmeticGaloisRepresentations 3, FiniteFlatGroupsAndIntegralPadicHodgeTheory 4, GlobalGaloisDeformations 4, PotentialAutomorphyInfrastructurePartII 5, ProfiniteCohomology 2; first lines 1829, 1853, 1133, 2121, 1057; all five folders on main; sections at lines 2303–2307 | holds |
| Description: sections of this pull request that the roadmap cites | citations of the four siblings extracted from the head and set against their headings | Crystalline…: §7.2, Layer 7; GaloisRepresentations…: §§10.1, 10.2, 10.3, 10.4, 10.7, Layer 10; SelmerBounds…: §6.1, Layer 6; IdelicReciprocity…: §§11.1, 11.3, Layer 11; nine headings present at the head | holds; complete |
| Description: "no Lean declaration is added, removed or restated; five `Suggested.lean` files change"; title "in 22 roadmaps" | file list of the change against the merge base | 27 files in 22 folders: 22 `README.md`, 5 `Suggested.lean` (the five the description names), none in this folder, none outside the family's folders | holds |
| Description: "No route section depends on a comparison section" | every `*Needs:*` line before Layer 8 (line 1787) searched for `8.x` and "Layer 8" | 1 hit, line 626, which is GaloisRepresentationsOfUnitaryEigenforms §8.1, a supplier's section; 0 of this roadmap's own | holds |

The rows of the previous reviews for statements not listed here stand as in the previous review, of `9b3fcb6`.

- Source locators checked against the text: none new; the folder has no changed passage, so no sampled target falls in one.
- Changes outside the folder since `9b3fcb6` (8 files, all in sibling folders of this pull request): of the roadmaps this one cites, CrystallineRepresentationsAndKisinModules changed in its 7.5 only (cited here: §7.2) and AdelicUnitaryGroupsAndAlgebraicModularForms in its 7.1 and 8.5 only (cited here: §§3.1, 6.3); the other five changed READMEs are not cited by this roadmap.
- Cross-roadmap citations resolved at this head: the nine headings named in the fourth row, and the supplier-contract lines 2300–2307.
- Record: the head keeps Layers 1–7 of the merge base under their ids and titles and adds Layer 8 (9 sections); 604 insertions, 9 deletions; 0 headings removed.
- Pull request text: the title, the opening paragraph, the entry on this roadmap under "Summary of the changes" (8.1, 8.6, 8.7, 8.8, 8.9, 8.2–8.5, each a heading of Layer 8), its supplier entry, the entry on its 4.1 (lines 983 and 1017 of the README cite 8.6 for the kernel) and the closing counts were read from the full description; none is contradicted and no change of this folder a reader must know of is left out.
- Automatic checks: the worker's run passed. Dependency check: `depcheck: 41 roadmaps, 339 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged) exits 0 with no message. The file has `import Mathlib`, one module docstring and an empty namespace: no declaration, so nothing for `#check` or the one-tactic probe; the docstring names the headlines not statable, each with the carrier it lacks.
- Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, SelmerBoundsForAnticyclotomicTwists and the ShortGRH index (closest on main); the earlier reviews' reading of CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies and SelmerLengthBoundsAndLocalLifting (open) stands, the folder being unchanged; nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder has no changed passage); largest share of the locators [ShortProof], a code repository, largest published share BellaicheChenevier2009 (4 citations); no layer added, removed or reordered since the previous review, so the arrangement was not compared again.

Research link: Layer 8 relates the route's objects to the conjugate self-dual Galois representations of unitary groups (Chenevier and Harris 2013), Bloch–Kato Selmer groups and Taylor–Wiles data; 6.5 is stated as an analogue of the Ribet-method bounds of Bellaïche and Chenevier (2009) and Urban (2001). Rests on README 6.5, 8.1, 8.4, 8.8 and Urban2001 line 1065.

## Not verifiable

- Chenevier and Harris (2013), cited in the *Origin* of 8.1: not among the texts held; no change bears on it.
- Ownership against open pull requests was checked only for the roadmaps named in the overlap line.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References), and its Summary opens with the Riemann hypothesis for Dirichlet `L`-functions; the *Origin* lines of the headline theorems 4.3 and 6.9 read "particular to this proof".
- Not tested: the wording of Layers 1–7 against [ShortProof], the source with the largest share of the locators, was outside this review of the change; Layer 8 is stated not to be part of that proof.
