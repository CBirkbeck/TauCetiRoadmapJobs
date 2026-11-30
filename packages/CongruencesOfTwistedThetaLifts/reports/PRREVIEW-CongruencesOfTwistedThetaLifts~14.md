# Review of CongruencesOfTwistedThetaLifts (pull request #3298 at 11d52a8)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `6ebb936`, and a reading of the pull request's title and description against this head. Both small corrections of the previous review are repaired: the two sentences on what Taylor–Wiles places record (4.3, 8.8 (b)) now include the prime-norm condition and agree with the definition, and the description now lists the suppliers this roadmap gains. Accepted, with no finding and no small correction; two format notes carried over from the previous review, neither blocking. One scope fact about the family remains listed for the human reviewers.

## N01 — Two source citations of the comparison text carry no locator

In the paragraph "In standard terms" of 6.5 (lines 1532–1533), "(Bellaïche and Chenevier (2009); Urban (2001))" would read better with the results meant: Theorem 1.5.5 of the first and Theorem 3.5 of the second. The *Origin* of 8.1 (line 1806) would likewise take the theorem of Chenevier and Harris (2013) that gives `R^c ≅ R^∨ ⊗ cyc^{1−n}`.

## N02 — 8.5 (b) could name Mathlib for `Ext¹_{O[G]}(O, B^d) = H¹(G, B^d)`

The identification at line 2018 is Mathlib's `groupCohomologyIsoExt` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean`, line 202). Naming it there and in the supplier contracts would tell an implementer where it comes from.

## Previous findings

The previous review, of `6ebb936`, had no finding (no R item); its small corrections and format notes are accounted for here.

- C01 — repaired: 4.3 (line 1125) and 8.8 (b) (line 2135) now read "record only that the places have prime norm, `ℓ^ν | q_{w_j} − 1` and that no two of the places are equal or conjugate".
- C02 — repaired: the description now says "CongruencesOfTwistedThetaLifts gains five suppliers, all on main, for Layer 8 and the remarks of Layer 4 that refer to it", and names CrystallineRepresentationsAndKisinModules §7.2 separately.
- N01 — not repaired: kept as N01.
- N02 — not repaired: kept as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 8.8 (b), first sentence (changed) | the definition: Conventions line 106; 4.3 lines 1119–1121; GaloisRepresentationsOfUnitaryEigenforms §9.1 lines 1574–1575 | Frobenius datum = place of prime norm + place of `Ω` above + geometric Frobenius; Taylor–Wiles places add distinct, non-conjugate, `ℓ^ν ∣ q_w − 1`: three conditions on places, the sentence lists three | holds |
| 4.3 In standard terms, first sentence (changed) | same definition; the restatements at lines 1142 and 1302 | both restatements say "of prime norm … `ℓ^ν ∣ q_{w_j} − 1`, no two equal or conjugate": same three conditions | holds |
| 8.8 (a) against the changed (b) | `ℓ = 3`, `ν = 1`: split `v` with `Nv = 7`; control `Nv = 25` | `7` prime, `7 ≡ 1` mod 3: Taylor–Wiles place; `25 ≡ 1` mod 3 but not prime: a place of a datum (PotentialAutomorphyInfrastructurePartII §4.1 asks only split, `Nv ≡ 1`), no Frobenius datum, so the hypothesis of (a) is needed and (b) now names it | holds |
| Description, sentence on this roadmap's suppliers | roadmap names at the merge base `30bd232` against the head | head adds ArithmeticGaloisRepresentations (3 lines), FiniteFlatGroupsAndIntegralPadicHodgeTheory (4), GlobalGaloisDeformations (4), PotentialAutomorphyInfrastructurePartII (5), ProfiniteCohomology (2), CrystallineRepresentationsAndKisinModules (5); base has 0 of each: five outside the pull request plus §7.2 | holds |

The rows of the previous review for statements the diff does not touch stand as in the previous review, of `6ebb936`.

- Source locators checked against the text: none new; the changed sentences cite no source. The sampled targets 4.3 and 8.8 are the two changed passages and are in the table; the other sampled targets lie in text the diff does not touch.
- Cross-roadmap citations resolved for the changed passages: GaloisRepresentationsOfUnitaryEigenforms §9.1 (at this head, lines 1561–1577), PotentialAutomorphyInfrastructurePartII §4.1 (on main, definition of a Taylor–Wiles datum), GlobalGaloisDeformations §8.6 (named at lines 1133, 2140; unchanged).
- Record: the head keeps Layers 1–7 of the merge base under their ids and adds Layer 8; the diff since `6ebb936` adds, removes and renumbers nothing.
- Changes outside the folder: 25 files, all `README.md` or `Suggested.lean` of the 21 other folders of the family that this pull request revises; none outside `TauCetiRoadmap/ShortGRH/`, none among the family's index files, no `metadata.toml`.
- Pull request text: title ("in 22 roadmaps": 22 READMEs change); "four `Suggested.lean` files change" (four do, none in this folder); the entry on the method sentence of 4.1 and the supplier sentence hold at this head. The quoted description is cut after the section "Roadmaps"; what follows the cut was not read.
- Automatic checks: the worker's run passed. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged) exits 0 with no message. The file declares no theorem or definition, so there is nothing for `#check` or the one-tactic probe; its docstring names the five headlines (2.8, 4.3, 6.5, 6.9, 7.3) as not statable.
- Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, SelmerBoundsForAnticyclotomicTwists and the ShortGRH index (closest on main), and the previous review's reading of CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies and SelmerLengthBoundsAndLocalLifting (open) stands; the changed sentences describe a notion defined in GaloisRepresentationsOfUnitaryEigenforms §9.1 and cited from there; nothing shared.

Source independence: changed passages only; 2 passages compared with 0 sources (the changed sentences restate the roadmap's own definition and cite no source), none shared; largest share of the locators [ShortProof], a code repository, largest published share BellaicheChenevier2009 (4 citations); the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 8 relates the route's objects to the conjugate self-dual Galois representations of unitary groups (Chenevier and Harris 2013), Bloch–Kato Selmer groups and Taylor–Wiles data; 6.5 is stated as an analogue of the Ribet-method bounds of Bellaïche and Chenevier (2009) and Urban (2001). Rests on README 6.5, 8.1, 8.4, 8.8 and Urban2001 line 1065.

## Not verifiable

- Chenevier and Harris (2013), cited in the *Origin* of 8.1: not among the texts held; the change does not bear on it.
- The part of the description after the cut of the quoted text.
- Ownership against open pull requests was checked only for the roadmaps named in the overlap line.

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder lists the 25 files of the family's other 21 folders, which are this pull request's own roadmaps and each have a review of their own.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References), and its Summary opens with the Riemann hypothesis for Dirichlet `L`-functions; the *Origin* lines of the headline theorems 4.3 and 6.9 read "particular to this proof".
- Not tested: the wording of Layers 1–7 against [ShortProof], the source with the largest share of the locators, was outside this review of the change; Layer 8 is stated not to be part of that proof.
