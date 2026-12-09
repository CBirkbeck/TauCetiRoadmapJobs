# Review of FreeGroupsAndLimitGroups (pull request #2205 at a20ee95)

**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed since `3165910`: the added import `TauCeti.GroupTheory.GroupAlgGeom.CoordGroup` is correct and needed, because the merge of `main` moved the pins and `CoordGroup` now lives in that module; the file elaborates with `sorry` as its only warning. No finding, so the folder is accepted. The pin move leaves four small corrections: three `sorry` statements of `Suggested.lean` are now theorems of the pinned Tau Ceti, several library names, files and commit hashes in the docstring and the README no longer resolve at the pins, the Grushko definitions now have library counterparts with another convention for the trivial group, and the description still describes the earlier pins. Two format notes are carried; two questions of licence remain for the human reviewers.

## C01 — Three `sorry` statements of `Suggested.lean` are theorems of the pinned Tau Ceti, so they ask an implementer for nothing

At the Tau Ceti pin of this head (`f98bd9c`), each closes with one term on a copy of the file:

- `fg_inf` (Howson, §2.10) by `hH.inf_of_isFreeGroup hK`: `Subgroup.FG.inf_of_isFreeGroup` (TauCeti/GroupTheory/FreeGroup/Howson.lean) states it for every `IsFreeGroup`.
- `rank_sub_one_eq_index_mul` (Schreier, §2.11) by `simpa using H.rank_sub_one_eq_index_mul_natCard_sub_one`: `Subgroup.rank_sub_one_eq_index_mul_natCard_sub_one` and `Subgroup.rank_sub_one_eq_index_mul_rank_sub_one` (TauCeti/GroupTheory/FreeGroup/Schreier.lean); the library needs no `[Group.FG H]`.
- `isFullyResiduallyFree_centralizerExt` (§8.6) by `TauCeti.LimitGroup.isFullyResiduallyFree_centralizerExt hG hadmissible.ne_one` (TauCeti/GroupTheory/LimitGroup/CentralizerExtension/Discrimination.lean): the library asks only `u ≠ 1` and allows every `n`, so the hypotheses "nonabelian" and "not a proper power" are not used.

None of the three files existed at the previous pin `2fd255d`, so this is new with the merge. The smallest repair follows the file's own practice ("headline theorems that the pinned Tau Ceti already proves are not restated"): move the three to that list of the module docstring, and add an `*In Tau Ceti:*` line with the names to §§2.10, 2.11 and 8.6, whose statements stay. The sentence of the supplier contracts "Layer 2 asks for the exact integer equality for free groups" (line 2791) and "The equality for finite-index free subgroups is Layer 2" (line 2696) would then say that the pin has the equality.

## C02 — Library names, files and commit hashes in the docstring and the supplier contracts do not resolve at the pins of this head

A reader who looks these up finds nothing, or the wrong file. Checked by elaboration and by search at Tau Ceti `f98bd9c` and Mathlib `9a422c5`:

- Module docstring of `Suggested.lean`: `TauCeti.GroupAlgGeom.isEquationallyNoetherian_of_freeGroupBasis` is an unknown identifier. The pin has `TauCeti.GroupAlgGeom.isEquationallyNoetherian_of_isFreeGroup` (TauCeti/GroupTheory/GroupAlgGeom/Linear.lean), for `[IsFreeGroup H]` of any rank, so "of countable rank" becomes "of any rank".
- README line 2694: `IsFreeGroup.commute_iff_exists_common_zpow` exists nowhere; the common-root criterion is now `commute_iff_exists_zpow` in Mathlib/GroupTheory/FreeGroup/Center.lean. "MaximalRoot.lean" is now TauCeti/GroupTheory/FreeGroup/MaximalRoot/Basic.lean.
- README lines 2794–2795: `CoordGroup`, `CoordGroup.coeff`, `CoordGroup.gHom_ext` and `CoordGroup.homOfMapsToWordMap_mk` are in TauCeti/GroupTheory/GroupAlgGeom/CoordGroup.lean, not AlgebraicSet.lean (the reason for the new import); "at the pinned commit `2fd255d`" is the old pin.
- The headings "From Mathlib (commit 1b1ccf4)" and "From Tau Ceti (commit 2fd255d)" and the [LEAN] reference name the old pins.

The other names of the Tau Ceti contract list and of the docstring resolve unchanged (see the counts below). Repair: the names and files above, and the two hashes.

## C03 — The Grushko definitions of `Suggested.lean` now have library counterparts with a different convention for the trivial group

The pin now has `TauCeti.IsFreelyIndecomposable` and the structure `TauCeti.GrushkoDecomposition` (TauCeti/GroupTheory/Coprod/FreelyIndecomposable/Basic.lean). The library's predicate has no nontriviality conjunct: `TauCeti.isFreelyIndecomposable_of_subsingleton` makes the trivial group freely indecomposable, while the roadmap's `IsFreelyIndecomposable` and the Check of §4.11 ("The trivial group is not freely indecomposable") exclude it. The two notions of Grushko decomposition agree, because the library structure asks each factor to be nontrivial separately, so no statement is wrong; but an implementer meets two predicates of the same name that differ on one group. Existence and uniqueness are not proved at the pin, so `exists_isGrushkoDecomposition` and `IsGrushkoDecomposition.unique` stay. Would you state them on `TauCeti.GrushkoDecomposition`, or keep the definitions and add one sentence to §4.11 saying how the library's convention differs?

## C04 — The description describes the pins and the imports of the earlier head

- "It imports `TauCeti.GroupTheory.GroupAlgGeom.AlgebraicSet`, `TauCeti.GroupTheory.LimitGroup.ResiduallyFree` and `TauCeti.GroupTheory.LimitGroup.CentralizerExtension.Basic`": the head imports `TauCeti.GroupTheory.GroupAlgGeom.CoordGroup` as well.
- "#4770 (the Mathlib and Tau Ceti pin bump) conflicts with it in `Suggested.lean` … which reaches `CoordGroup` through `TauCeti.GroupTheory.GroupAlgGeom.AlgebraicSet`": #4770 is merged and is in this branch; the file now imports the module directly. Right text: "The branch contains the pin bump #4770; `Suggested.lean` imports `TauCeti.GroupTheory.GroupAlgGeom.CoordGroup`, which holds `CoordGroup` at the new pin."
- "the manifest's pins, Mathlib `1b1ccf4` and Tau Ceti `2fd255d`": the manifest's pins are Mathlib `9a422c5` and Tau Ceti `f98bd9c`.
- "(merged, later than the Tau Ceti pin `2fd255d`)", in corrections 1 and 4: the pin now contains that work (`solutionEquivRemovePair` is in TauCeti/GroupTheory/FreeGroup/GenEq/Elementary/Matched.lean); "merged, at the pin" would be right.

## N01 — `comm` is declared in `Suggested.lean` and not named in the README

Carried: the source commutator `[x, y] = x⁻¹ y⁻¹ x y` is used throughout the README, but the Lean name `comm` appears nowhere in it; one mention in the Conventions would match the two files.

## N02 — A doubled phrase in the source line of §2.10

Carried: "finitely generated subgroups of free groups have finitely generated intersections, finitely generated." (line 496); the last two words are left over.

## Questions for the author

- §7.10: the pin now has `TauCeti.GroupAlgGeom.exists_isFormalSolution` (TauCeti/GroupTheory/GroupAlgGeom/FormalSolution.lean), Merzljakov's theorem for arbitrary systems over a nonabelian free group, on the carriers `GX`, `ForallExistsAlt` and `IsFormalSolution`. Does it give `merzljakov` as stated on `FreeGroup` words? I did not derive one from the other (the encodings differ, and it is not a one-term consequence), so it is not part of C01.

## Previous findings

The previous review, of `3165910`, had no finding (no R-numbered point); its small corrections and format notes are accounted for here.

- C01 — repaired: the description has "Order with the other open pull requests that change this folder", naming #4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629 and #4770; its sentence on #4770 is now out of date (C04).
- C02 — repaired: "Tau Ceti PR #38211 (merged, later than the Tau Ceti pin `2fd255d`)"; the pin clause is now out of date (C04).
- N01 — not repaired: written again above as N01.
- N02 — not repaired: written again above as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Added import (changed line); `coordGroup_iso_iff_wordMap_iso`, `HasLift`, `HasCompleteLift` use `CoordGroup` | Elaboration at the pins | `def CoordGroup`/`coeff`: CoordGroup.lean at `f98bd9c`; AlgebraicSet.lean no longer imports it. Exit 0, 13 `sorry` warnings. | Import needed and correct | none |
| `fg_inf` (§2.10) | `⟨a²⟩ ∩ ⟨a³⟩`; `⟨a, bab⁻¹⟩ ∩ ⟨b⟩` | `⟨a⁶⟩`, rank 1; `⊥`, rank 0: both finitely generated. One-term proof from `Subgroup.FG.inf_of_isFreeGroup`. | True; proved at the pin | C01 |
| `rank_sub_one_eq_index_mul` (§2.11) | `n=2`, index 2; `n=0`, `H=⊤`; `n=1`, index `i` | `3−1 = 2·(2−1)`; `0−1 = 1·(0−1)`; `1−1 = i·0`. `simpa` from the library closes it. | True; proved at the pin | C01 |
| `isFullyResiduallyFree_centralizerExt` (§8.6) | `G=F₂`, `u=a`, `n=1`; abelian `G=ℤ`, `u` a generator | `F₂ ∗_{⟨a⟩} (⟨a⟩×ℤ)`: fully residually free. `ℤ(u,ℤ) ≃ ℤ²`: also fully residually free, so "nonabelian" is unused. | True; library has `u ≠ 1`, any `n` | C01 |
| `IsFreelyIndecomposable` against `TauCeti.IsFreelyIndecomposable` (§4.11) | trivial group; `ℤ`; `ℤ/2 ∗ ℤ/2` | Roadmap: false, true, false. Library: true (`isFreelyIndecomposable_of_subsingleton`, elaborated), true, false. Grushko `p` for `1`: 0 in both. | Differ on the trivial group only; decompositions agree | C03 |
| Docstring claim "free groups of countable rank are equationally Noetherian" | `#check` at the pin | `isEquationallyNoetherian_of_freeGroupBasis`: unknown identifier. `isEquationallyNoetherian_of_isFreeGroup : [IsFreeGroup H] (ι : G →* H) → IsEquationallyNoetherian ι`. | True statement, stale name | C02 |

The rows for every untouched statement stand as in the previous review, of `3165910`.

- Source locators checked against the text: 0; the change touches no cited passage, and no target of the seeded sample falls in the changed line.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): 22. By `#check`: the nine names of the module docstring and of the `coordGroup_iso_iff_wordMap_iso` docstring (eight resolve, one does not), and the three library theorems of C01. By search: the eleven further names of the README's Tau Ceti contract list (ten resolve, `IsFreeGroup.commute_iff_exists_common_zpow` does not).
- One-tactic probe: `fg_inf`, `rank_sub_one_eq_index_mul` and `isFullyResiduallyFree_centralizerExt` close on a copy of the file; `exists_isGrushkoDecomposition`, `IsGrushkoDecomposition.unique` and `rank_coprod` have no library proof (only `Monoid.Coprod.rank_le_add`, the inequality).
- Old pin compared: TauCeti/GroupTheory/FreeGroup/Howson.lean, FreeGroup/Schreier.lean, Coprod/FreelyIndecomposable/Basic.lean, LimitGroup/CentralizerExtension/Discrimination.lean and GroupAlgGeom/FormalSolution.lean are absent at `2fd255d`; `isEquationallyNoetherian_of_freeGroupBasis` and `commute_iff_exists_common_zpow` are present there.
- Cross-roadmap citations: none changed; no id dropped in either direction; the unresolved-name leads are the same proposed names as before, plus the one of C02.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder against `main`.
- Elaboration of `Suggested.lean`: exit 0, 13 warnings, each "declaration uses `sorry`".
- Description read against the head: four sentences out of date (C04); #4770 is merged.

Overlap check: as in the previous review, read GraphsOfSpaces, RandomGraphs, SequentCalculusAndCutElimination (on main) and GraphConnectivityAndFlows; graphs of groups and Bass–Serre trees are owned here and cited by GraphsOfSpaces, multigraph walks and forests by GraphConnectivityAndFlows and cited here, the first-order language of groups here and cited by RandomGraphs; nothing has two owners.

Source independence: changed passages only; the one changed line is an import, so 0 passages compared with 0 sources; largest share IFT, 59 of 293 bracketed citations (previous review); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7, 10 and 11 state Makanin's decidability theorems (1982, 1984), Merzljakov's theorem, finite Makanin–Razborov diagrams (Kharlampovich–Myasnikov 2005; Sela 2001) and the implicit function theorem of Kharlampovich–Myasnikov (2005), the prerequisites of their solution of Tarski's problem (2006); README references and IFT §§1–2.

## Not verifiable

- The conflicts reported with #2221, #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 in the README: the description states an order for each; their heads were not merged again in this review.
- ALG, VAR-I, VAR-II, SUBGROUPS, MRS-REGULAR, TREES, HATCHER, SURFACES, MAK, MAK82, SELA-I, KM06, CHISWELL, INFINITE-WORDS: not read, as in the previous review; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- Licence: the reference [DIESTEL] links a copy of Diestel's *Graph Theory* on another mathematician's university page (`README.md`, References; the same link is on `main`). Whether to link the author's own free edition instead is yours to decide.
- Licence: ALG, VAR-I, VAR-II, SUBGROUPS and MRS-REGULAR are linked as author copies on a `web.stevens.edu` path that the sources service did not classify as an author's page; their texts were not read in this review.
