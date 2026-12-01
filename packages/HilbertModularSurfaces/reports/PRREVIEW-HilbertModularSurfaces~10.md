# Review of HilbertModularSurfaces (pull request #3391 at 8297569)

**Verdict:** accepted

**Summary.** An incremental re-review: this folder is unchanged since `673e3d9` (0 lines), so the round checks the pull request's title and description against the head. Everything they say about this folder holds: three links of the table "Consumed, not redefined" repointed to the archived copies under `Completed/`, no heading, target or `Suggested.lean` declaration added, removed or restated. Accepted: no finding, one small correction (the description's line count of the diff is out of date again), no format note, nothing left for a human to decide.

## C01 — The description's count of the diff is out of date

A reader told to "read the diff (20 files, 96 insertions, 70 deletions)" finds a different diff. At this head `git diff --stat origin/main...HEAD` reports 20 files changed, 99 insertions and 73 deletions. The text that would be right is "(20 files, 99 insertions, 73 deletions)"; since the count has gone stale after each of the last two rounds of repairs, "(20 files)" alone would stay true. The other statements a reader of this folder relies on agree with the head: "Prose fixes to 18 roadmap READMEs" (18 READMEs and 2 `Suggested.lean` files changed), "`HilbertModularSurfaces` (3)" under S7 (three links changed, README lines 1913, 1914, 1920), "all 20" (3+1+1+3+1+1+1+9), and "removes or restates no target of a README".

## Previous findings

- The review of `673e3d9` had no finding (R-numbered) to repair. Its small correction C01 (the count "61 insertions, 38 deletions") — partly repaired: the description now reads "20 files, 96 insertions, 70 deletions"; the head has 99 and 73 (C01 above).

## Verified sound

| Statement | Instances and values computed on each side | Result |
|---|---|---|
| README line 1913 (cited by the changed rows): `1 → {±1}²/sgn(R^×) → Cl⁺ → Cl → 1` | `ℚ(√3)`: `ε = 2+√3`, norm `4−3 = 1`, conjugates `3.732, 0.268`; `sgn(R^×) = {±(1,1)}`, kernel order `4/2 = 2`, `h = 1`, so `h⁺ = 2`; README lines 463, 1721 say `h⁺ = 2`. | Agrees |
| Same sequence against §0.2, line 191: `h⁺ = h ⟺ N(ε) = −1` | `ℚ(√5)`: `ε = (1+√5)/2`, norm −1, signs `(+,−)`, `sgn(R^×)` all of `{±1}²`, kernel order `4/4 = 1`, `h⁺ = h = 1`. | Consistent |
| Rows 1913, 1914, 1920: the three changed links | `TauCetiRoadmap/GlobalNumberFields` and `TauCetiRoadmap/AnalyticToricGeometry` absent; `Completed/GlobalNumberFields/README.md` (Layer 2 line 279, Layer 11 line 571) and `Completed/AnalyticToricGeometry/README.md` (Layers 0, 2, 3 at lines 186, 302, 361) present at the head and on main. | Resolve; subjects match |
| Description against the head | "18 roadmap READMEs": 18. "`HilbertModularSurfaces` (3)": 3 links. "20 files, 96 insertions, 70 deletions": head gives 20, 99, 73. | One count stale (C01) |

The rows of the previous review for untouched statements stand as in the previous review, of `673e3d9`.

- Folder: byte-identical to `673e3d9`; against the merge base `e4921d5` it differs by the 3 link lines only; the same 8 layers, no heading, item or Lean declaration removed, retitled or added.
- Source locators checked against the text: 0; the change since `673e3d9` is empty, no README locator is flagged unverified, and the sampled targets (0.4, 0.5, 1.1, 1.2, 2.3, 2.4, 3.3, 3.8, 4.4, 5.1–5.3, 6.3, 6.4, 7.1) all lie in untouched text.
- Library declarations opened at the pinned Tau Ceti: 4 (`toClassGroup_surjective` NarrowClassGroup/Basic.lean:160, `toClassGroup_ker` :207, `card_eq_card_classGroup_mul_card_ker` NarrowClassGroup/Finite.lean:59, `narrowEquivNarrowClassGroup` RayClass/Narrow/Basic.lean:134); the pins are unchanged since `673e3d9`.
- Cross-roadmap citations resolved: GlobalNumberFields Layers 2 and 11, AnalyticToricGeometry Layers 0, 2, 3; every relative link of the README resolves at this head.
- Automatic checks: all passed. Dependency check output: `depcheck: 18 roadmaps, 219 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HilbertModularSurfaces/Suggested.lean` gives four `declaration uses sorry` warnings (lines 86, 146, 154, 178) and nothing else; a single `import Mathlib`, no `set_option`. The file is unchanged, so signatures and the one-tactic probe were not redone.
- Changes outside the folder: only the 17 other roadmap folders the pull request names as its own; nothing outside `TauCetiRoadmap/`.
- Overlaps: no other open pull request changes this roadmap, and no cited id is dropped or defined only by an open revision.

Overlap check: read HilbertModularForms, QuaternionArithmetic, ShimuraCompactifications on main and SiegelModularForms (open); the objects of the changed rows (narrow class group, ray classes, orders and `Pic`, toric fans) are owned by Tau Ceti, GlobalNumberFields and AnalyticToricGeometry; nothing shared.

Source independence: changed passages only; the folder has no changed passage since `673e3d9`, so 0 passages compared with 0 sources; arrangement not compared (no layer added, removed or reordered) and the largest-share count not recomputed.

Research link: The roadmap states Hirzebruch's cusp resolution and proportionality (hirzebruch, 1973), van der Geer's invariants and level-one classification (vandergeer, 1988), and the invariants tabulated by Assaf, Babei, Breen, Costa, Duque-Rosero, Horawa, Kieffer, Kulkarni, Molnar, Schiavone and Voight (2023) for the LMFDB; this rests on the README's summary and references.

## Not verifiable

- none: nothing changed in the folder; the settled uncertified texts (`vandergeer`, `prestel`, `hartshorne`, `hirzebruch`) are not cited in text the change affects. The description as quoted to this review is cut inside its "Not done" paragraph; what follows the cut was not checked.

## Source issues

- none

## For the human reviewers

- none
