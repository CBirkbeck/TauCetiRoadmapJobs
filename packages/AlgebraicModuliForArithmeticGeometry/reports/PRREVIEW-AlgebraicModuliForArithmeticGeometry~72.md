# Review of AlgebraicModuliForArithmeticGeometry (pull request #7685 at 73c59de)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `6377a8c`, with the pull request's title and description read against this head: accepted. The folder is unchanged, the description's sentences about it agree with the head, and the earlier deferred finding on the two generated lists under `goals/` is resolved, since the head no longer changes them and merges with `main` without conflict. One small correction and two format notes remain, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: README, Layer 7 Dependencies (line 9796): a list of SchemeAndStackFoundations sections after a singular `§` loses an id

Unchanged since the previous review. The sentence reads "SchemeAndStackFoundations §0.8 (quasi-sections), §1.14a (fppf descent of algebraic spaces), §§1.3 and 1.6–1.9 (…)"; the tools that read these lines cannot tell that `1.6` is SchemeAndStackFoundations's, this roadmap has a §1.6 (line 692), and the supplier edge to SchemeAndStackFoundations §§1.6–1.9 is dropped. The text is on `main`: for a separate pull request, write "SchemeAndStackFoundations §§0.8 (quasi-sections), 1.14a (fppf descent of algebraic spaces), 1.3 and 1.6–1.9 (…) and 1.17–1.23".

## N01 — Untouched text: README, Exact supplier contracts (lines 10728 and 10756): the pin labels differ from the commits the manifest pins

Unchanged: the headings say "From Mathlib (pinned commit `1b1ccf4b`)" and "From Tau Ceti (pinned commit `2fd255d9`)"; `lake-manifest.json` pins Mathlib at `9a422c5b` and Tau Ceti at `f98bd9c`. The headings are on `main` and are for a separate pull request.

## N02 — The notes of the fingerprint-change record describe a longer sentence than Layer 1's Dependencies has

Each note in `goals/fingerprint-changes/AlgebraicModuliForArithmeticGeometry-08e6c429.toml` says the Dependencies gain "a paragraph saying that the new 1.8-1.10 use SchemeAndStackFoundations 0.33, 2.20, 2.29 and that 1.8 uses named Tau Ceti and Mathlib declarations". At this head it is one sentence (line 1122) naming the three SchemeAndStackFoundations sections only; the Tau Ceti and Mathlib names stand in the supplier contracts (line 10830). The note would read true as "gains a sentence saying that the new 1.8-1.10 use SchemeAndStackFoundations 0.33, 2.20, 2.29". This is wording only; the kinds are not judged here.

## Deferred findings

- D01 — resolved: at this head nothing outside the pull request's folders and its record file differs from the merge base, and a trial merge with `main` has no conflict.

## Previous findings

- The previous report (of `6377a8c`) has no finding of its own; its R02 was the deferred D01, resolved above. Its C01 and N01 are written again as C01 and N01 (text on `main`, unchanged).

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §1.8 (b) generation with a uniform constant, cited by the description ("five theorem signatures … for §1.8") | `ℙ¹`, `L = O(1)`, `M = O(−3)` | `H¹(O(n − 3)) = 0` iff `n ≥ 2`, so `M` is `L`-regular at `b = 2` and not at 1; `O(t − 3)` globally generated iff `t ≥ 3 = b + 1` | Holds with `C = 1`; `C = 0` fails, so the constant is needed; no change |
| Layer 1 Dependencies, "§§1.8–1.10 also use SchemeAndStackFoundations §§0.33 …, 2.20 … and 2.29" (line 1122), which the description restates | the three *Needs:* lines (991, 1050, 1103) | §1.8: §§0.33, 2.6; §1.9: §2.20; §1.10: §§0.33, 2.29. Union of the new ids: 0.33, 2.20, 2.29 | Agrees; the description's "§§1.8 and 1.10 … use §§0.33 and 2.29" agrees too |

The rows for the statements of §§1.8–1.10 stand as in the previous review, of `6377a8c`: the folder is unchanged.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.8 | SchemeAndStackFoundations §§0.33 and 2.6 | yes, at this head (§0.33 "Fibres, the projection formula, ranks and duality of direct images along affine and finite locally free morphisms") | yes, as in the previous review | unchanged |
| §1.9 | SchemeAndStackFoundations §2.20 | yes, on main | yes | unchanged |
| §1.10 | SchemeAndStackFoundations §§0.33 and 2.29 | yes, at this head (§2.29 "Divisor sequences and Euler characteristics along nilpotent ideals") | yes | unchanged |

- **The change since `6377a8c`.** None in the folder: a merge of `main` and a new fingerprint-change record. The folder's change against the merge base `8c4420f` is as before: §§1.8–1.10, one sentence in Layer 1's Dependencies, one in Downstream consumers, two lines in the supplier contracts; in `Suggested.lean` two definitions, five theorems, five imports.
- **The pull request's text, read against this head (step 8).** Title: names the roadmap the pull request adds. For this folder, each sentence checked: "§§1.8–1.10" (three headings added, lines 880 on); "two definitions, five theorem signatures and five imports for §1.8" (counted in the diff: 2, 5, 5); "A sentence at the end of … Layer 1 Dependencies" (line 1122); "changes the fingerprints of Layer 1 and of its sections §§1.1–1.7a" (the record's keys are Layer1 and 1.1, 1.1a, 1.2, 1.3, 1.4, 1.5, 1.5a, 1.6, 1.7, 1.7a); "#7915 adds a differently titled §1.10 (powers and composites of relatively very ample line bundles)" (its head `4fb3f95`: "1.10 Powers and composites of relatively very ample line bundles"); the places said to cite §§1.8–1.10 here (Layer 1 Dependencies, Downstream consumers line 10630, supplier contracts line 10830, the §1.8 docstrings) exist. For the supplier folders: SchemeAndStackFoundations at this head has §§0.33–0.35 and 2.27–2.30 after main's §0.32 and §2.26; the seven other pull requests' additions (#4629, #7710, #8015, #8224, #8268, #8864, #9165) and #8224's §2.30 in HeightsRationalPointsAndObstructions have the ids and titles the description gives, read at their heads. No sentence is contradicted and no change of this folder is left unstated.
- **Cross-roadmap citations resolved (3):** SchemeAndStackFoundations §§0.33, 2.20 and 2.29 at this head.
- **Elaboration.** `lake env lean` on `Suggested.lean`: ten `sorry` warnings and nothing else.
- **Automatic checks.** All passed. `depcheck: 163 roadmaps, 1070 edges, 0 problem(s)`. `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`. Nothing changes outside the pull request's folders and its record file.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations (this head, §§0.33, 2.20, 2.29), FunctorOfPoints, StableReductionPartII and ResolutionOfSingularitiesCharacteristicZero as in the previous review; nothing shared. The ids two pull requests add (AlgebraicModuliForArithmeticGeometry §1.10 with #7915; SchemeAndStackFoundations §§0.33–0.34 and 2.27–2.28 with #4629, #7710, #8268 and #8864) are named in the description, with the rule that the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared with 0 sources (no passage of the folder changed since `6377a8c`). Largest share unchanged: Nitsure, 1 of 1 locator of the pull request's sections. Arrangement not compared: no layer is added, removed or reordered.

Research link: §1.8 extends Layer 1's Castelnuovo–Mumford regularity, which Nitsure (2005, §2) uses to construct Quot schemes, to an ample line bundle on a proper scheme. §§1.8–1.10 are the regularity and vanishing inputs of RankGapsOnThickCrosses toward OpenAI's unrefereed 2026 programme on the Tate conjecture for divisors. This rests on both READMEs and on Nitsure, which I read.

Scope: mainstream mathematics — the change adds no headline: three Layer 1 units of coherent cohomology on proper schemes. §1.8 extends §1.5's Castelnuovo–Mumford regularity (Nitsure, arXiv math/0504590, Lemma 2.1, read; arXiv gives no journal reference); §§1.9–1.10 follow by Serre duality (SchemeAndStackFoundations §2.20). No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds in the pull request's fingerprint-change record: the worker's fingerprint report could not be made (its check failed or ran out of time), and the kinds were not guessed.
- Nitsure's published venue: the arXiv record has no journal reference, and I did not open the published volume.
- The description is quoted with a cut after its merge-order block; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- none
