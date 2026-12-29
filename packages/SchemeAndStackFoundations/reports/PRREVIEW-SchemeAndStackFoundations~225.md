# Review of SchemeAndStackFoundations (pull request #9835 at 0cb9f20)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review finds no blocking issue and no mismatch between the PR description and this folder's change. The folder has changed by zero lines since the accepted review of `0cb9f20`. One small correction and two format notes carry forward, none blocking; the correction and first note concern untouched text of main and belong in a separate pull request. Nothing remains for a human to decide beyond final approval.

## C01 — Untouched text: README §0.17 names a declaration absent from the pin

In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 1631, `SatisfiesSerreS.localization_self` still leads a reader to no declaration. Searching the pinned Tau Ceti finds no such name; `Module.SatisfiesSerreS.localization` in `TauCeti/RingTheory/SerreCondition/Localization.lean`, line 53, states preservation under localization. In a separate pull request, replace the stale name and file with that declaration, specialized to the ring as its own module.

## N01 — Untouched text: README §§0.3 and 0.29 retain stale library line pointers

For example, `relativeProjTwistingSheaf` and `restrictRelativeProjTwistingSheafIso` at README lines 310–312 point to 120 and 146 in `TauCeti/AlgebraicGeometry/RelativeProj/TwistingSheaf.lean`, but start at 154 and 198; `qPowerFrobenius_over` at README line 2511 points to 208 instead of 214 in `TauCeti/AlgebraicGeometry/Frobenius/Iterate.lean`. In a separate pull request, the declaration names and files alone would avoid this drift.

## N02 — The second addition of §3.9 to merge must take a fresh number

The previous note on #8224, #8268, #8864 and #9800 stands. The description explicitly places all four before this pull request and says its §3.9 and the citations in both consumers and its own lists will be renumbered on rebase; no further correction is requested now.

## Previous findings

The previous review of `0cb9f20` had no findings (no R01).

- C01 — not repaired: §0.17 still names `SatisfiesSerreS.localization_self`; carried as C01, concerning untouched text of main.
- N01 — not repaired: the library line pointers in §§0.3 and 0.29 remain unchanged; carried as N01, concerning untouched text of main.
- N02 — addressed by the stated merge order: the description retains the four preceding additions and the renumbering of this §3.9 and its citations.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.9, cited by the current description | `S = ℙ¹_k`, `X = S × 𝔾_a`, `L = π*O(1)`; zero section `s` | `L` on `X_η = Spec k(t)[u]` has class `0`; `s*L = O(1)` has degree `1` | `L` is nontrivial and lies both in the generic-restriction kernel and in the pullback image | none |

The rows for untouched statements stand as in the previous review, of `0cb9f20`.

- Change and scope: zero changed lines since the previous head; against the merge base, 53 README insertions comprising §3.9 and its consumer/reference entries, with no removed or retitled layer and no Lean change. `core = true` is present.
- PR text: the title names the principal roadmap; the supplier-additions paragraph correctly describes this folder's revision, and its collision paragraph lists the eight consumer lines and the further citations to renumber. No omitted change or contradicted sentence concerning this folder was found.
- Sources and signatures: zero new or changed locators or declarations; none of the 15 seeded targets intersects an incremental change. The previous source and signature checks stand; no new one-tactic or binder probe was warranted.
- Pinned declarations reopened: `Module.SatisfiesSerreS.localization` (`TauCeti/RingTheory/SerreCondition/Localization.lean:53`), the two twisting-sheaf definitions (`TauCeti/AlgebraicGeometry/RelativeProj/TwistingSheaf.lean:154,198`) and `qPowerFrobenius_over` (`TauCeti/AlgebraicGeometry/Frobenius/Iterate.lean:214`).
- Automatic checks: all passed at this head, including the supplier-gap check. Rerun outputs: `depcheck: 169 roadmaps, 1199 edges, 0 problem(s)`; `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`.
- Targeted build: both `TauCetiRoadmap.SchemeAndStackFoundations.Suggested` and `TauCetiRoadmap.AdicEtaleGeometry.Suggested` succeeded, exit 0, 14120 jobs; replayed warnings include `sorry` and module-system import notices. Direct `lake env lean` elaboration succeeded, exit 0, with 66 warnings, all `declaration uses sorry`.
- Scope of changes: no diff outside the six authorized roadmap folders and the fingerprint record; no fingerprint transition of this folder needs classification. No changed section introduces a cross-roadmap supplier citation.
- Filed text: none found.

Overlap check: the previous review read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII; its ownership conclusion stands at this unchanged head: §3.9 is owned here, with no shared target identified. The current overlap data reports no dropped cited id or citation requiring an open revision; the description covers the §3.9 collisions (N02).

Source independence: changed passages only; zero mathematical passages changed, so zero new source comparisons. The previous comparison stands: largest share of the pull request's locators EGA IV₄, 8 of 8; arrangement not compared again because no layer was added, removed or reordered.

Research link: §3.9 is Raynaud's criterion for descending divisors and line bundles along faithfully flat families (Grothendieck, EGA IV₄, 1967, Proposition 21.4.9 and Corollaire 21.4.13); NeronModelsAndHeightsPartII §3.4 and HeightsRationalPointsAndObstructions §1.20 use its regular case for the unique extension of the Poincaré class on Néron models, towards heights and Birch–Swinnerton-Dyer over function fields. Rests on EGA IV₄ and the consumers' READMEs.

Scope: mainstream mathematics — §3.9 is EGA IV₄, Corollaire 21.4.13 with Proposition 21.4.9 (A. Grothendieck, Publ. Math. IHÉS 32, 1967, pp. 358–361, credited there to Raynaud); venue verified from the cover page of the Numdam scan; no statement rests on a manuscript of the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
