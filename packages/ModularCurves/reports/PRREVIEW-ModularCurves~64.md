# Review of ModularCurves (pull request #5442 at cccde23)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `3460ee3`, with the title and description read against this head. Both points of the previous review are repaired: §3.2's closing paragraph now says what its second Check uses, and the `Y₁(N)` theorem takes `[NeZero N]` as an instance argument, an equivalent statement. There is no finding. Accepted with three small corrections, none blocking: the restated theorem is one the pinned Tau Ceti already proves, the description's opening sentence does not count that restatement among its exceptions, and three Tau Ceti names in untouched text are not at the pin. Nothing is left for a human to decide beyond the standing point that Katz–Mazur could not be read.

## C01 — The theorem whose signature this change restates is already proved in the pinned Tau Ceti, so as a target of `Suggested.lean` it asks an implementer for nothing

`TauCetiRoadmap/ModularCurves/Suggested.lean` states `smoothOfRelativeDimension_one_yOne_structureMap` with `sorry` (line 668), and Layer 5.1, item 6 of the README (line 2598) points to it as the open statement, saying that the pin proves only `Smooth`. The pinned Tau Ceti has `TauCeti.AlgebraicGeometry.EllObj.smoothOfRelativeDimension_one_yOne_structureMap` in `TauCeti/AlgebraicGeometry/ModularCurve/YOne/Basic.lean`, with the type `∀ (B : Scheme) (N : ℕ) [NeZero N], (∀ b, (N : B.residueField b) ≠ 0) → 4 ≤ N → SmoothOfRelativeDimension 1 (EllObj.yOne B N).structureMap`: the same statement, binder for binder, as the one at this head. A one-line `exact` with that declaration closes the roadmap's theorem (elaborated on a probe copy of the statement), and it closes the earlier `letI` form too.

Item 6 is the roadmap's own and stays with its statement and route. The smallest repair: item 6 names the declaration on a line `*In Tau Ceti:* EllObj.smoothOfRelativeDimension_one_yOne_structureMap` in place of "in `Suggested.lean`", the sentence "the pinned `smooth_yOne_structureMap` proves Mathlib's `Smooth`" (and its echo in the Tau Ceti contracts, line 5548) says that the pin proves both, and the sorried copy leaves `Suggested.lean`. With that the description's sentence on the `[NeZero N]` restatement is no longer needed.

## C02 — The description's opening paragraph says no statement or hypothesis changes outside four named roadmaps, while `ModularCurves` has a restated theorem

The description says: "Outside `GenusOneCurvesAndJacobians`, one Check of `DefectOfValuedFields`, one page number of `PolyaUrnsAndExchangeableSequences` and one supplier contract of `AdditivePolynomialsAndWoundUnipotentGroups`, no statement, hypothesis, source locator or Check changes". At this head the signature of `smoothOfRelativeDimension_one_yOne_structureMap` in `TauCetiRoadmap/ModularCurves/Suggested.lean` changes: it gains the instance argument `[NeZero N]` and loses the `letI` line. The description does say so, correctly, in its paragraph "Three changes are not about cycles", so the two passages disagree on whether anything in `ModularCurves` changes beyond §3.2's paragraph. The opening sentence would be right with one more exception, for example "… and the instance argument of one theorem of `ModularCurves`' `Suggested.lean` (an equivalent statement)", or, if C01 is taken up, with "one theorem of `ModularCurves`' `Suggested.lean` that the pinned Tau Ceti proves is dropped".

The description's sentences on §3.2 quote the new paragraph exactly as the head has it, and its claim that the two forms of the theorem are equivalent is right (`4 ≤ N` gives `N ≠ 0`, and `NeZero N` is a proposition).

## C03 — Untouched text: three Tau Ceti names in the README are not declarations of the pinned Tau Ceti

A reader who searches the pin for them finds nothing. `TauCeti.GroupScheme.isPullback_kernel_scheme` (§0.4 and the Tau Ceti contracts, lines 419, 465, 5204): `TauCeti/AlgebraicGeometry/GroupScheme/Kernel.lean` has `isPullback_kernel`, `isPullback_kernel_hom` and `isPullback_kernel_left`, the last being the square of underlying schemes. `Scheme.Hom.isRegularLocalRing_stalk_iff_of_etale` (lines 910, 1144, 5675): the pin has `isRegularLocalRing_stalk_iff_of_flat_of_formallyUnramified` in `TauCeti/AlgebraicGeometry/Scheme/Regular/LocalRing.lean`. `Scheme.Hom.topologicalKrullDim_opens_eq_of_flat_of_surjective` (lines 925, 4306, 5681): the pin has it only with the suffix `_of_locallyQuasiFinite`, in `TauCeti/AlgebraicGeometry/Morphisms/Flat/Dimension.lean`. This change touches none of these lines; they are for a separate pull request, or for the pin bump that adapts the roadmap files.

<details><summary>What was checked</summary>

- Automatic checks: all pass at this head; the elaboration of `Suggested.lean` exits 0 with `declaration uses sorry` as its only warning, and the dependency check reports no problem.
- Earlier points: the previous review had no finding; its small correction (§3.2's "no dependency" sentence) and its format note (`letI` in a statement) are both repaired as that review proposed.
- The description's sentences about ModularCurves, the title, and the merge-order lines for this folder against the two other open pull requests that change it (both merge cleanly).
- Not verifiable: KM 2.3.1, cited in §3.2's opening, because Katz–Mazur could not be read.

Automatic checks set aside as false positives: none.

</details>

## Previous findings

- (none: the previous report had no finding)
- C01 of the previous report — repaired: "The statements of this section do not depend on §0.8 or Layer 4; the second Check names the Drinfeld problem of §4.2 only for contrast." (README line 2045)
- N01 of the previous report — repaired: `theorem smoothOfRelativeDimension_one_yOne_structureMap (B : Scheme.{u}) (N : ℕ) [NeZero N] (hN : …) (h4 : 4 ≤ N)`, no `letI`. The repair exposes C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `smoothOfRelativeDimension_one_yOne_structureMap` (restated) | `N = 4`; `N = 0`; old `letI` form against new binder form | `4 ≤ N` gives `N ≠ 0`; `N = 0` excluded by `h4`. Pinned `EllObj.smoothOfRelativeDimension_one_yOne_structureMap` has the identical type; `exact` closes both forms | equivalent to the old form; already proved at the pin | C01 |
| Same, against README 5.1 item 6 and Convention 4 | hypotheses side by side | README: `N ≥ 4` invertible on `B`; Lean: `[NeZero N]`, `hN` at every residue field, `4 ≤ N`; Convention 4 says Lean carries `[NeZero N]` | same generality | none |
| §3.2 closing paragraph, line 2045 (changed) | the *Needs:* of §3.2 and of §4.2; second Check | §3.2 needs {0.3, 0.4, 0.7, 2.1}; §4.2 needs no Layer 3 section; Check: `#E[p](𝔽̄_p) ≤ p < p²`, so naive `Γ(p)` empty, Drinfeld `φ = 0` on supersingular `E` exists | true; no cycle | none |
| §3.2 opening (line 1984) against the new paragraph | definitions of the naive problems | they use fibrewise injectivity and `E[N]` only; no divisor condition of §0.8, no §4.x | consistent | none |
| C03: three Tau Ceti names | word search of the pinned Tau Ceti and Mathlib | 0 hits each; nearest: `isPullback_kernel_left`, `…_of_flat_of_formallyUnramified`, `…_of_locallyQuasiFinite` | absent at the pin | C03 |

The rows of the previous review for untouched statements stand as in that review, of `3460ee3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 | no other roadmap | n/a | n/a | the changed paragraph names §4.2 of this roadmap only |

- Source locators checked against the text: 0 new (no changed passage carries a locator; no target of the seeded sample falls in the changed text).
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `EllObj.smooth_yOne_structureMap` and `EllObj.smoothOfRelativeDimension_one_yOne_structureMap` in `ModularCurve/YOne/Basic.lean` (both with `[NeZero N]`), `isPullback_kernel`, `isPullback_kernel_hom`, `isPullback_kernel_left` in `GroupScheme/Kernel.lean`, and the two regularity and dimension files named in C03.
- Signatures: `#check` of the pinned declaration and the head's statement compared; the roadmap's theorem keeps `B`, `N`, `[NeZero N]`, `hN`, `h4`.
- One-tactic probe on the restated theorem: closes by `exact` with the pinned declaration (C01).
- Record: 11 layers at the merge base and at the head, none removed or retitled; 0 headings changed; 1 Lean declaration restated, none removed or added.
- Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 32 warnings, all `declaration uses sorry`, 0 errors; no `set_option`, no `lemma`.
- Changes outside the pull request's nine folders: none. Of the four names reported as found nowhere, `KatzMazurQuotientData.exists_of_hasProperty_affine` is the roadmap's own declaration in `Suggested.lean`; the other three are C03.

Overlap check: read SchemeAndStackFoundations, JacobianChallenge and ModularCurvesPartII (on main); nothing new shared: the change moves no ownership, and naive level structures and `Y₁(N)`'s relative dimension stay with ModularCurves §3.2 and §5.1.

Source independence: changed passages only; 1 changed README sentence (a statement of dependency) and 1 Lean signature compared with Loeffler §3.8 and the pinned Tau Ceti file, no wording shared with a source; largest share KM (Katz–Mazur 1985), whose text could not be read; contents not compared, since no layer was added, removed or reordered.

Research link: Layers 0–9 build the moduli theory of Katz–Mazur (1985), and Layer 10's compactified curves, cusps and Shimura covering are the geometric inputs of Mazur, *Modular curves and the Eisenstein ideal* (1977), II §§1–2. This rests on the README's summary and the Mazur interface.

## Not verifiable

- Katz–Mazur, *Arithmetic Moduli of Elliptic Curves* (1985), KM 2.3.1 cited in §3.2's opening: the book is not among the texts held and has no open copy.

## Source issues

- none

## For the human reviewers

- Not tested: Katz–Mazur, the source with the largest share of the locators, could not be read legally. No changed passage cites it, but the roadmap's wording and arrangement have not been compared with it.
