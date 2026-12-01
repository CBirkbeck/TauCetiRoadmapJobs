# Review of CongruencesOfTwistedThetaLifts (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines changed since `c985849`: the module `Ev_e(O, S, ν)` of 4.1 (1) is now called the even cocycles, in the headings of Layer 4, 4.1, 4.2 and 8.6, the table of notation, the statements that use it and the docstring of `Suggested.lean`. The renaming is complete and consistent, changes no statement, section number or dependency, and the description states it. Accepted, with no finding and no small correction; three format notes, none blocking. One scope fact about the family remains for the human reviewers.

## N01 — Two source citations of the comparison text carry no locator

In the paragraph "In standard terms" of 6.5 (lines 1534–1535), "(Bellaïche and Chenevier (2009); Urban (2001))" would read better with the results meant: Theorem 1.5.5 of the first and Theorem 3.5 of the second. The *Origin* of 8.1 (line 1809) would likewise take the theorem of Chenevier and Harris (2013) that gives `R^c ≅ R^∨ ⊗ cyc^{1−n}`.

## N02 — 8.5 (b) could name Mathlib for `Ext¹_{O[G]}(O, B^d) = H¹(G, B^d)`

The identification in 8.5 (b) is Mathlib's `groupCohomologyIsoExt` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean`, line 202). Naming it there and in the supplier contracts would tell an implementer where it comes from.

## N03 — The retitled headings of Layer 4, 4.1 and 4.2 keep no anchor for their former titles

The three headings that main has ("Layer 4: Even classes and triangles of Taylor–Wiles places", "4.1 Even classes, triangles and auxiliary twists", "4.2 Kummer maps and their reciprocity law with even classes") change their words while their ids and subjects stay. No README on main or in this pull request links to the old anchors, so nothing breaks; a line `<a id="…"></a>` with the old anchor before each would keep outside links valid. The list of targets in `umbrellas/GRH-targets.md` (lines 3465–3466) still prints the former titles of 4.1 and 4.2 until it is next regenerated.

## Previous findings

The previous review, of `c985849`, had no finding (no R item); its format notes are accounted for here.

- N01 — not repaired: the two citations stand as before (lines 1534–1535 and 1809); kept as N01.
- N02 — not repaired: 8.5 (b) names no Mathlib declaration; kept as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.1 (1), renamed: `Ev_e(O, S, ν)` is a module of cocycles, not of classes | coboundary `b(g) = (χ(g)^e − 1)y₀`; `O = ℤ₅`, `e = 2`, `ν = 1, 2`; `ℓ = 2`, `e = 1` (`μ_5040 ⊂ E`, so `cyc(G_E) ⊂ 1 + 5ℤ₅`, resp. `1 + 16ℤ₂`) | `b(g^c) = b(g)`, `b = 0` where `cyc = 1`, so `b ∈ Ev_e`; `6² − 1 = 35`, `v₅ = 1`: `b = 0` at `ν = 1`, length 1 at `ν = 2`; `ℓ = 2`: `v₂(17 − 1) = 4`, nonzero from `ν = 5` | holds: nonzero elements of class 0, so "cocycles" is the accurate name |
| 8.6 (c), changed sentence: for `S = ∅`, even cocycles modulo coboundaries and odd classes are the two parts of one group | `ℓ` odd, `e > 0`; action of `c` on a cocycle | `c·z = (−1)^e z^c`; `Ev/B¹ ≅ H¹_{(ℓ)}^+` by 8.6 (a), (b) (`(z + z^c)/2`, `2` invertible); `Sha_e ≅ H¹_{(ℓ)}^−` by §11.3 (b); `H¹ = H¹^+ ⊕ H¹^−` | holds |
| 4.4, changed method line: `c + c∘(g ↦ g^c)` is an even cocycle | apply `g ↦ g^c` to the sum | `(c + c^c)^c = c^c + c`, as `g ↦ g^c` is an involution; `g ↦ g^c` preserves the places above `ℓ`, `S ∪ S̄` and `ker cyc` | holds |
| Description: "The renaming changes the content of no statement, no section number and no citation in a dependency statement" | the diff since `c985849`, line by line | 34 insertions, 31 deletions; each changed line replaces "even class(es)" by "even cocycle(s)" or rewraps; one sentence added (the proof's name `New.Selmer.evenClasses`); no `*Needs:*` line changed | holds |
| Description: "seven `Suggested.lean` files change, in their module docstrings only" | file list of the change against the merge base `30bd232` | 30 files; 7 named `Suggested.lean`; this folder's: 1 line of the docstring | holds |

The rows of the previous reviews for statements not listed here stand as in the previous review, of `c985849`.

- Source locators checked against the text: none new; no sampled target's statement or locator is changed by the diff (the changed lines of 6.5, 8.5 and 8.6 are the renaming only).
- Residual uses of the former name at this head: 0 in the README and `Suggested.lean` apart from the sentence of 4.1 (1) that gives the proof's name and the [ShortProof] locators (`New/Congruences/FirstOrder/EvenClasses`, `New.Selmer.evenClasses`), which are a source's names; 0 in the sibling roadmaps and the family index.
- Record: Layers 1–7 of the merge base keep their ids; Layer 4 keeps its subject (the same module `Ev_e`, the same sections 4.1–4.4) under a new title; Layer 8 is added. No layer or item removed.
- Changes outside the folder since `c985849` (6 files, all in this pull request's own folders): the renamings "reduced theta function" and "`ℤ`-adically profinite" in siblings and the family index; none changes a section number this roadmap cites.
- Pull request text: the title, the opening paragraph, the entry on this roadmap (Layer 8, 8.6 "On the even cocycles …"), the paragraph on the three renamings, the supplier entry, the entry on 4.1 and the closing counts were read from the full description; none is contradicted by this head, and the Follow-ups state that "odd classes" remains.
- Automatic checks: the worker's run passed. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message. The file has `import Mathlib`, one module docstring and an empty namespace: no declaration, so nothing for `#check` or the one-tactic probe; the docstring names the headlines not statable, each with the carrier it lacks.
- Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, SelmerBoundsForAnticyclotomicTwists and the ShortGRH index (closest on main); the earlier reviews' reading of CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies and SelmerLengthBoundsAndLocalLifting (open) stands, the change being a renaming; nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources (the change replaces one term of the roadmap's own and adds one sentence naming a declaration of [ShortProof]); largest share of the locators [ShortProof], a code repository, largest published share BellaicheChenevier2009 (4 citations); no layer added, removed or reordered since the previous review, so the arrangement was not compared again.

Research link: Layer 8 relates the route's objects to the conjugate self-dual Galois representations of unitary groups (Chenevier and Harris 2013), Bloch–Kato Selmer groups and Taylor–Wiles data; 6.5 is stated as an analogue of the Ribet-method bounds of Bellaïche and Chenevier (2009) and Urban (2001). Rests on README 6.5, 8.1, 8.4, 8.8 and Urban2001 line 1065.

## Not verifiable

- Chenevier and Harris (2013), cited in the *Origin* of 8.1: not among the texts held; no change bears on it.
- Ownership against open pull requests was checked only for the roadmaps named in the overlap line.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References), and its Summary opens with the Riemann hypothesis for Dirichlet `L`-functions; the *Origin* lines of the headline theorems 4.3 and 6.9 read "particular to this proof".
- Not tested: the wording of Layers 1–7 against [ShortProof], the source with the largest share of the locators, was outside this review of the change; Layer 8 is stated not to be part of that proof.
