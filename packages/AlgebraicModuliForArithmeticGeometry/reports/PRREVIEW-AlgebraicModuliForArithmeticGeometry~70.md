# Review of AlgebraicModuliForArithmeticGeometry (pull request #7685 at 5e30586)
**Verdict:** needs changes

**Summary.** An incremental re-review of the 98 lines changed since `0eaa575`: changes are needed, for two findings. The sentence added to Layer 1's Dependencies cites SchemeAndStackFoundations §2.28 for the divisor sequences, which after the renumbering is the section on Godement cochains (the sequences are §2.29); and the merge of `main` rewrote two generated lists under `goals/`, so the head now conflicts with `main` in exactly those files. Every other renumbered citation (§0.32 → §0.33, §2.28 → §2.29) is right. There are one small correction and four format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — Layer 1's Dependencies cites SchemeAndStackFoundations §2.28 for the divisor sequences, which is now the section on Godement cochains

A reader who schedules Layer 1 from its Dependencies paragraph is sent to a section of étale cochains that §§1.8–1.10 never use, and the edge to the section they do use is missing. The new sentence (line 1120) ends "SchemeAndStackFoundations §§0.33 (…), 2.20 (Serre duality) and 2.28 (divisor sequences along nilpotent ideals)". At this head SchemeAndStackFoundations §2.28 is "Godement cochains on the small étale site" and §2.29 is "Divisor sequences and Euler characteristics along nilpotent ideals". The renumbering reached the other four places: the proof of §1.10 (line 1088), its *Needs:* line (line 1101) and the supplier contracts (line 10828) all say §2.29, and the description says the Dependencies of Layer 1 "use §§0.33 and 2.29".

Write `2.29` for `2.28` in that sentence. The edit changes the fingerprint of Layer 1 and of §§1.1–1.7a again, so the record file follows it.

## R02 (P2) — The merge of `main` rewrites `goals/GRH-items.md` and `goals/LMFDB-items.md`, which lie outside the pull request's folders, and the head now conflicts with `main` in both

The pull request cannot merge as it stands. The merge commit `5e30586` leaves the two files different from both of its parents (56 lines added and 42 removed in the first, 41 and 30 in the second, against `703fe0c`): they were regenerated on the branch, and take in the new needs of this pull request (AlgebraicModuliForArithmeticGeometry §§1.8–1.10, SchemeAndStackFoundations §§2.27–2.30) together with state of other roadmaps that the lists on `main` had not yet recorded (StableReduction §2.9, SchemeAndStackFoundations §4.26). `main` has since regenerated them itself, and a trial merge of this head into `main` reports a content conflict in `goals/GRH-items.md` and in `goals/LMFDB-items.md` and in nothing else. `goals/README.md` says that the author of a roadmap change does not regenerate these lists; they are rewritten on `main`. The description's sentence that the pull request changes no path outside its roadmap folders is no longer true either.

Restore both files to their text on `main` (take `main`'s side in the next merge) and leave them out of the pull request.

## C01 — Untouched text: README, Layer 7 Dependencies (line 9794): a list of SchemeAndStackFoundations sections after a singular `§` loses an id

Unchanged since the previous review. The sentence reads "SchemeAndStackFoundations §0.8 (quasi-sections), §1.14a (fppf descent of algebraic spaces), §§1.3 and 1.6–1.9 (…)"; the tools that read these lines are not sure that `1.6` is SchemeAndStackFoundations's, this roadmap has a §1.6, and the supplier edge to SchemeAndStackFoundations §§1.6–1.9 is dropped. The text is on `main`: for a separate pull request, write "SchemeAndStackFoundations §§0.8 (quasi-sections), 1.14a (fppf descent of algebraic spaces), 1.3 and 1.6–1.9 (…) and 1.17–1.23".

## N01 — The five new theorems are titled "Uniform regularity", a phrase the module docstring uses for statements it calls not statable

Unchanged: the docstrings at lines 166, 181, 200, 223 and 245 of `Suggested.lean` open with "**Uniform regularity: …**", while the module docstring lists "uniform regularity and boundedness" among Layer 1 headlines that need carriers beyond the pins. Titling them after §1.8's heading would avoid the clash.

## N02 — §1.8's route uses Serre's global generation theorem, which its *Needs:* line does not list

Unchanged: `TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_exists_generatingSections_tensor_tensorPow_of_isAmple` (in `TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Ample.lean`) could join the Tau Ceti list on the *Needs:* line and the sentence of the supplier contracts.

## N03 — The second paragraph of §1.9 has no verb

Unchanged: "Here Cohen–Macaulay of pure dimension `e` for Serre duality; ample `L`; `i < e` only, the top degree being excluded" (line 1040) reads as notes.

## N04 — Untouched text: README, Exact supplier contracts (lines 10726 and 10754): the pin labels differ from the commits the manifest pins

Unchanged: the headings say "From Mathlib (pinned commit `1b1ccf4b`)" and "From Tau Ceti (pinned commit `2fd255d9`)"; `lake-manifest.json` pins Mathlib at `9a422c5b` and Tau Ceti at `f98bd9c`, which the sentence at line 10828 names correctly. The headings are on `main` and are for a separate pull request.

## Previous findings

- The previous report (of `0eaa575`) had no finding. Its C01 is repaired with a slip: the Dependencies sentence now exists, "§§1.8–1.10 also use SchemeAndStackFoundations §§0.33 (…), 2.20 (…) and 2.28 (…)", and its last id is wrong (R01). Its C02 is repaired: the description now names #8268 and #8864 among six pull requests that add sections at the ends of the same layers, and says which merges second renumbers. Its C03 and N01–N04 are written again as C01 and N01–N04.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| SchemeAndStackFoundations §0.33 *finiteFlatDualizing*, cited at lines 976–977, 991, 1096–1101, 1120, 10828 | `z ↦ z²` on `ℙ¹`, `M = O` | `f_*O = O ⊕ O(−1)`, dual `O ⊕ O(1)`. `ω_f = O(−2) ⊗ f^*O(2) = O(2)`; `f_*O(2) = O(1) ⊗ (O ⊕ O(−1)) = O(1) ⊕ O`. Equal | Holds; the citation is right |
| SchemeAndStackFoundations §2.29 *thickDivisor_filtration*, cited at lines 1088, 1101, 10828 | `ℙ²`, `D` a line, `n = 2` | `χ(O) − χ(O(−2)) = 1 − 0 = 1`; `χ(O_D) + χ(O_D(−1)) = 1 + 0 = 1` | Holds; the citation is right |
| SchemeAndStackFoundations §2.28, cited at line 1120 for "divisor sequences along nilpotent ideals" | the section's heading and statement at this head | §2.28 is Godement cochains on the small étale site; no divisor, no sequence `0 → M(−nD) → M → M|_{nD} → 0`. That sequence is §2.29 | Wrong id; R01 |

The rows for the statements of §§1.8–1.10 stand as in the previous review, of `0eaa575`: the diff changes no statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.8 | SchemeAndStackFoundations §0.33 | yes, at this head | yes: affine direct image cohomology, projection formula, `f_*` keeps finite local freeness, `(f_*M)^∨ ≅ f_*(M^∨ ⊗ ω_f)` | none |
| §1.8 | SchemeAndStackFoundations §2.6 | yes, on main | yes: finiteness of cohomology for `X` proper over a noetherian base | none |
| §1.10 | SchemeAndStackFoundations §0.33 | yes, at this head | yes: *pushforward_fibre*, affine base change, *affineProjectionFormula* | none |
| §1.10 | SchemeAndStackFoundations §2.29 | yes, at this head | yes: `0 → M(−nD) → M → M|_{nD} → 0` for a vector bundle `M` and effective Cartier `D` | none |
| Layer 1 Dependencies | SchemeAndStackFoundations §§0.33, 2.20 and 2.28 | yes, at this head | §§0.33 and 2.20 yes; §2.28 no (Godement cochains) | R01 |

- **The change since `0eaa575`.** README: nine lines, all renumbered citations of SchemeAndStackFoundations (§0.32 → §0.33 in six places, §2.28 → §2.29 in three) and one sentence added to Layer 1's Dependencies. `Suggested.lean` is unchanged. `PROGRESS.md` and `STATUS.md` changed by the merge of `main` only. No section, target or source is added.
- **Cross-roadmap citations resolved (5):** SchemeAndStackFoundations §§0.33, 2.6, 2.20, 2.28 and 2.29 at this head; §§0.32 and 2.26 on `main` are the sections the description says merged first.
- **Elaboration.** `lake env lean` on `Suggested.lean`: ten `sorry` warnings and nothing else.
- **Automatic checks.** `depcheck: 161 roadmaps, 1039 edges, 0 problem(s)`. `sections: 0 finding(s) against 703fe0c9c547 (CYCLE, UNRESOLVED and HELD block)`. The sign check reports one line, in untouched text (C01). The check that nothing changes outside the pull request's folders reports the two files of R02, and I confirmed it: `git merge-tree` of `origin/main` and this head conflicts in those two files alone.
- **The pull request's text.** The title, "SchemeAndStackFoundations §§0.33–0.35 and 2.27–2.30", the two sections said to have merged first, and the six pull requests named for the ends of Layers 0 and 2 match this head. Two sentences do not: "which use §§0.33 and 2.29" for the Dependencies of Layer 1 (R01) and the sentence that the pull request changes no path outside its roadmap folders (R02); both become true with the repairs.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations (this head, §§0.33, 2.20, 2.28, 2.29), FunctorOfPoints, StableReductionPartII and ResolutionOfSingularitiesCharacteristicZero as in the previous review; nothing shared. RankGapsOnThickCrosses cites §§1.8–1.10 and does not restate them. The ids two pull requests add (AlgebraicModuliForArithmeticGeometry §1.10 with #7915; SchemeAndStackFoundations §0.33 with #4629 and #7710) are named in the description, with the rule that the second to merge renumbers.

Source independence: changed passages only; 0 passages compared with 0 sources, since the changed lines cite no source and are citations in the roadmap's own words. Largest share unchanged: Nitsure, 1 of 1 locator of the pull request's sections. Arrangement not compared: no layer is added, removed or reordered.

Research link: §1.8 extends Layer 1's Castelnuovo–Mumford regularity, which Nitsure (2005, §2) uses to construct Quot schemes, to an ample line bundle on a proper scheme. §§1.8–1.10 are the regularity and vanishing inputs of RankGapsOnThickCrosses toward OpenAI's unrefereed 2026 programme on the Tate conjecture for divisors. This rests on both READMEs and on Nitsure, which I read.

Scope: mainstream mathematics — the change adds no headline: three Layer 1 units of coherent cohomology on proper schemes. §1.8 extends §1.5's Castelnuovo–Mumford regularity (Nitsure, arXiv math/0504590, Lemma 2.1, read; arXiv gives no journal reference); §§1.9–1.10 follow by Serre duality (SchemeAndStackFoundations §2.20). No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds in the pull request's fingerprint-change record: no fingerprint report could be made, because the head conflicts with the branch it merges into (R02), so there is no merge to check. The kinds were not guessed.
- Nitsure's published venue: the arXiv record has no journal reference, and I did not open the published volume.
- The heads of #4629, #7710, #7915, #8268 and #8864 were not reopened this round; their additions are as the overlap listing and the description give them.

## Source issues

- none

## For the human reviewers

- none
