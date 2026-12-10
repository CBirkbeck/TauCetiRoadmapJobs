# Review of ArithmeticFuchsianGroups (pull request #5144 at 0e8b065)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4f8d072` (0 lines), so this round reads the pull request's title and description against this head, after two further commits to HilbertModularVarietiesAndShimuraCurves. Every sentence of the description that can be checked from the six folders agrees with the head, including the two new paragraphs on the amended lines of HilbertModularVarietiesAndShimuraCurves; there is no finding and no small correction. Accepted, with two format notes, neither blocking (one carried from the previous review). One fact about the origin of the section list is left to the human reviewers.

## N01 — Six proposed names in code font in §§1.8–1.9 are declared nowhere, beside Tau Ceti names written in the same short form

`posUnits S` (line 787), `toPSL S` (795), `orderPosUnits S O` (894), `free_of_isNeat` (926), `isNeat_normOneCongruence` (936) and `isMulTorsionFree_toPSL_normOneCongruence` (940) are not in `Suggested.lean`, while the same two sections write seven Tau Ceti theorems by their short names (`det_splitting`, `splitting_injective`, …). A reader cannot tell by form which bare name is a library declaration and which is a proposal. Would say of the six that they are proposed names, or write them in prose.

## N02 — "FuchsianOrbifolds L2.1" is not a label FuchsianOrbifolds uses

Nine lines (106, 263, 381, 1086, 1269, 1280, 1315, 1703, 1709; all already on main) cite "FuchsianOrbifolds L2.1". That README has no label "L2.1": the section meant is its "2.1 The hyperbolic metric, area and covolume" in Layer 2, whose item (a) is the Riemannian isometry statement used. Writing "FuchsianOrbifolds §2.1" would make the citation resolve.

## Previous findings

- none: the review of `4f8d072` had no finding (R) and no small correction. Its one other remark at this head:
- N01 (six undeclared names in code font) — not repaired: the folder is unchanged; N01 above.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §1.8 (cited by the description as built on `TauCeti.RealSplitting`), norm to `ℚ`: `N_(k/ℚ)(Nrd x) = det S(x) · ∏_(σ ≠ place) σ(Nrd x)` | `k = ℚ(√2)`, `(a,b) = (−1, √2)`, `place: √2 ↦ √2`, `x = j` | `Nrd j = −√2`; left `N(−√2) = −2`; right `det S(j) = −√2` times `σ(−√2) = +√2`, product `−2` | holds; signs agree (both negative) | none |
| §1.8, signs at the ramified place and index two of `B^×₊` | same algebra, `σ: √2 ↦ −√2`; `x = i`, `x = j` | `σ(a) = −1 < 0`, `σ(b) = −√2 < 0` (ramified); `σ(Nrd j) = √2 > 0`; `place(Nrd i) = 1 > 0`, `place(Nrd j) < 0`: `j` outside | holds | none |
| Description: "1.8 and 1.9 build on `TauCeti.RealSplitting`" | the structure and three theorems at the pin | `structure RealSplitting (k) [Field k] (a b : k)`; `splitting_injective`, `det_splitting` (`det = place(normForm a 0 b x)`), `place_a_pos_or_place_b_pos` in the namespace | holds | none |
| Description: skipped ids "ArithmeticFuchsianGroups 1.6 and 1.7" | the README's other uses of 1.6, 1.7 | lines 683 and 1500 cite §1.6 and §1.7 of SmallRamificationAndAbelianVarietyBaseCases; Layer 1 runs 1.1–1.5, 1.3b, then 1.8, 1.9 | holds | none |
| Description: old text altered other than at a line's end "in two roadmaps" | every removed line of the six READMEs against `origin/main` | AFG 2 removed lines, both return with text appended; AGR-II 2, HTCS 4, QA 1 (full stop becomes semicolon, then 0.8): all grown at the end; QMF 5 altered lines; HMVSC 3 altered lines (§1.7 → §1.3) | holds: the 5 and 3 altered lines are exactly those the description lists | none |
| Description: "README files only (6); no Lean file changes"; twelve sections | diff against the merge base | 6 files, all `README.md`, 1673 insertions, 25 deletions; table 1 + 3 + 2 + 3 + 2 + 1 = 12; AFG adds headings 1.8 and 1.9, removes none | holds | none |
| Description: eight open pull requests conflict in AutomorphicGaloisRepresentationsPartII, seven of them also in QuaternionArithmetic; #3925 merges cleanly | the computed overlap of the open heads | #4172 conflicts in AGR-II only; #4186, #4189, #4349, #4355, #4396, #4628, #4629 in both; #3925 clean | holds | none |

The rows for the untouched statements stand as in the previous review, of `4f8d072`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| no section changed in this round; untouched §§1.1, 1.2, 2.1, 3.1 | FuchsianOrbifolds "L2.1" | as §2.1 of Layer 2, on main | yes: item (a), `GL(2, ℝ)` acts by Riemannian isometries, and the metric and volume comparisons | label form only: N02 |
| §1.9, first Check (untouched) | FuchsianOrbifolds §0.2 | yes, on main | as in the previous review | not re-read beyond the heading |

- Source locators checked against the text: 0 this round (no passage changed; the seeded sample falls in no change). Those of §§1.8–1.9 were checked at `4f8d072`.
- Library declarations opened at the pin: 4 Tau Ceti (`TauCeti.RealSplitting`, `splitting_injective`, `det_splitting`, `place_a_pos_or_place_b_pos`, in `TauCeti/NumberTheory/Quaternion/Fuchsian/RealSplitting.lean`).
- Cross-roadmap citations resolved: 2 (FuchsianOrbifolds §2.1 and §0.2, on main).
- Merge-base record: 3 layers at the merge base, none removed, renumbered or retitled; 2 old lines changed, each by text added at its end; 2 headings added.
- Changes outside the six folders of this pull request, against the merge base: none.
- Automatic checks re-run: all pass except the one set aside below. `Suggested.lean` (unchanged) elaborates with 17 warnings, all `declaration uses sorry`; no `set_option`, no sorried data.
- Dependency check: `depcheck: 30 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.

Overlap check: read QuaternionArithmetic, FuchsianOrbifolds, KleinianGroups; nothing shared. Nothing changed in the folder; ownership stands as in the previous review. No open pull request drops an id this README cites, none conflicts with this one inside this folder, and this pull request drops no id.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage; no layer is added, removed or reordered, so the arrangement was not compared. The comparison of §§1.8–1.9 with voight2021 stands as made at `4f8d072` (4 passages, none shared).

Research link: §§1.8–1.9 supply the unit-group and congruence-subgroup facts under the roadmap's headline results: Borel's finiteness of arithmetic lattices of bounded covolume (Borel 1981), Takeuchi's fixed-signature finiteness (Takeuchi 1983) and Margulis's commensurator criterion (Margulis 1991); Voight 2021, §§38.2–38.3, is the textbook setting. Rests on the README's overview and references and on voight2021 §38.

## Not verifiable

- Maclachlan–Reid 2003 and Margulis 1991 (paywalled, cited by locator only): cited in untouched text alone.
- The description's account of where inside AutomorphicGaloisRepresentationsPartII and QuaternionArithmetic the conflicts fall, and its statements on the sources of the four theorems of the other roadmaps: they concern other folders, each with a review of its own; only the list of conflicting pull requests was checked here.
- The description's figures from the repository's cycle and topic scripts: not re-run.
- The external Lean development the description names as the origin of the section list: not read.

Automatic checks set aside as false positives: the changes in the five other roadmap folders were reported as not being supplier additions, but they are this pull request's own revisions of those roadmaps, each with a review of its own.

## Source issues

- none

## For the human reviewers

- Licence: the description says the list of new sections came from a survey of a public Lean development on Hilbert modular forms (a GitHub pull request it links), nothing ported. `Suggested.lean` is unchanged; §1.9's proposed names were not compared with that development.
