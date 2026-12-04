# Review of HilbertModularSurfaces (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** An incremental re-review: this folder is unchanged since `8297569` (0 lines), so the round checks the pull request's title and description against the head. Everything they say about this folder holds: three links of the table "Consumed, not redefined" repointed to the archived copies under `Completed/`, and no heading, target or `Suggested.lean` declaration of this roadmap added, removed or restated; the stale line count of the previous round is gone. Accepted: no finding, no small correction, no format note, nothing left for a human to decide.

## Previous findings

- The review of `8297569` had no finding (R-numbered) to repair. Its small correction C01 (the count "20 files, 96 insertions, 70 deletions") — repaired: the description now reads "a human should read the diff (21 files) before approving", and the head's diff has 21 files.

## Verified sound

| Statement | Instances and values computed on each side | Result |
|---|---|---|
| README line 1913 (the changed row): `1 → {±1}²/sgn(R^×) → Cl⁺ → Cl → 1` | `ℚ(√6)`: `ε = 5+2√6`, norm `25−24 = 1`, conjugates `9.899, 0.101`, both positive; `sgn(R^×) = {±(1,1)}`, kernel order `4/2 = 2`, `h = 1`, so `h⁺ = 2`. | Agrees |
| Same sequence against §0.2: `h⁺ = h ⟺ N(ε) = −1` | `ℚ(√2)`: `ε = 1+√2`, norm `1−2 = −1`, signs `(+,−)`; `sgn(R^×)` all of `{±1}²`, kernel order `4/4 = 1`, `h⁺ = h = 1`. | Consistent |
| Rows 1913, 1914, 1920: the three changed links | `TauCetiRoadmap/GlobalNumberFields`, `TauCetiRoadmap/AnalyticToricGeometry` absent; `Completed/GlobalNumberFields/README.md` has Layer 2 (line 279), Layer 11 (571); `Completed/AnalyticToricGeometry/README.md` Layers 0, 2, 3 (186, 302, 361). | Resolve; subjects match |
| Description against the head | "18 roadmap READMEs": 18. "three `Suggested.lean` files": 3. "21 files": 21. "all 20" links: 3+1+1+3+1+1+1+9 = 20. "`HilbertModularSurfaces` (3)": 3. | All agree |

The rows of the previous review for untouched statements stand as in the previous review, of `8297569`.

- Folder: byte-identical to `8297569`; against the merge base `e4921d5` it differs by the 3 link lines only (3 insertions, 3 deletions); the same 8 layers, no heading, item or Lean declaration removed, retitled or added.
- Title and description: every sentence that bears on this folder was read against the head (the S7 row, the opening counts, "removes no target of a README", the list of changed `Suggested.lean` files, which rightly omits this roadmap's); none is contradicted and no change of this folder is left unstated. The quoted description is cut inside its S4 bullet; what follows was not checked.
- Source locators checked against the text: 0; the change since `8297569` is empty, no README locator is flagged unverified, and the sampled targets (0.1–0.3, 2.6, 3.2, 3.3, 3.5, 3.10, 3.11, 4.2, 4.5, 4.8, 5.3, 6.4, 7.2) all lie in untouched text.
- Library declarations opened at the pinned Tau Ceti: 4 (`toClassGroup_surjective` and `toClassGroup_ker` in `NumberTheory/NumberField/NarrowClassGroup/Basic.lean`, `card_eq_card_classGroup_mul_card_ker` in `NarrowClassGroup/Finite.lean`, `narrowEquivNarrowClassGroup` in `NumberTheory/NumberField/Global/RayClass/Narrow/Basic.lean`); the pins are unchanged since `8297569`.
- Cross-roadmap citations resolved: GlobalNumberFields Layers 2 and 11, AnalyticToricGeometry Layers 0, 2, 3; every relative link of the README resolves at this head.
- Automatic checks: all passed. Dependency check output: `depcheck: 22 roadmaps, 103 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HilbertModularSurfaces/Suggested.lean` gives four `declaration uses sorry` warnings (lines 86, 146, 154, 178) and nothing else; a single `import Mathlib`, no `set_option`. The file is unchanged, so signatures and the one-tactic probe were not redone.
- Changes outside the folder: only the 17 other roadmap folders the pull request names as its own; nothing outside `TauCetiRoadmap/`. Overlaps: no other open pull request changes this roadmap, and no cited id is dropped or defined only by an open revision.

Overlap check: read HilbertModularForms, SiegelModularForms, QuaternionArithmetic (the three closest on main; no open roadmap is listed as close); the objects of the changed rows (narrow class group, ray classes, orders and `Pic`, toric fans) are owned by Tau Ceti, GlobalNumberFields and AnalyticToricGeometry; nothing shared.

Source independence: changed passages only; the folder has no changed passage since `8297569`, so 0 passages compared with 0 sources; arrangement not compared (no layer added, removed or reordered) and the largest-share count not recomputed.

Research link: The roadmap states Hirzebruch's cusp resolution and proportionality (hirzebruch, 1973), van der Geer's invariants and level-one classification (vandergeer, 1988), and the invariants tabulated by Assaf, Babei, Breen, Costa, Duque-Rosero, Horawa, Kieffer, Kulkarni, Molnar, Schiavone and Voight (2023) for the LMFDB; this rests on the README's summary and references.

## Not verifiable

- The part of the description after the cut of the quoted text (inside its "Left for a human decision" list): not supplied to this review.

## Source issues

- none

## For the human reviewers

- none
