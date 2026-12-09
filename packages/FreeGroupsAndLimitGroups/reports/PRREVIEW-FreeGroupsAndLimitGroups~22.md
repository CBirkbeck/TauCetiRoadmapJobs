# Review of FreeGroupsAndLimitGroups (pull request #2205 at 4c55b09)

**Verdict:** accepted

**Summary.** An incremental re-review of the 121 lines changed since `a20ee95`, and of the title and description against this head. The four small corrections of the previous review are repaired and the repairs are correct: the three statements the pinned Tau Ceti proves have left `Suggested.lean` and §§2.10, 2.11 and 8.6 keep their statements and name the declarations; every library name, file and commit hash in the changed passages resolves at the pins; the Grushko headlines are stated on Tau Ceti's `TauCeti.GrushkoDecomposition` and the Check of §4.11 on the trivial group agrees with the library's convention; the description describes this head. No finding and no small correction; two format notes are carried, one question to the author stands, and two questions of licence remain for the human reviewers.

## N01 — `comm` is declared in `Suggested.lean` and not named in the README

Carried: the source commutator `[x, y] = x⁻¹ y⁻¹ x y` is used throughout the README, but the Lean name `comm` appears nowhere in it; one mention in the Conventions would match the two files.

## N02 — A doubled phrase in the source line of §2.10

Carried: "finitely generated subgroups of free groups have finitely generated intersections, finitely generated." (line 498); the last two words are left over.

## Questions for the author

- §7.10: the pin has `TauCeti.GroupAlgGeom.exists_isFormalSolution` (TauCeti/GroupTheory/GroupAlgGeom/FormalSolution.lean), Merzljakov's theorem for arbitrary systems over a nonabelian free group, on the carriers `GX`, `ForallExistsAlt` and `IsFormalSolution`. Does it give `merzljakov` as stated on `FreeGroup` words? The encodings differ and I did not derive one from the other, so the statement is left as it is.

## Previous findings

The previous review, of `a20ee95`, had no finding (no R-numbered point); its small corrections and format notes are accounted for here.

- C01 — repaired: `fg_inf`, `rank_sub_one_eq_index_mul` and `isFullyResiduallyFree_centralizerExt` are gone from `Suggested.lean` and listed in its docstring as proved; §§2.10, 2.11, 8.6 keep their statements with `*In Tau Ceti:*` lines.
- C02 — repaired: `isEquationallyNoetherian_of_isFreeGroup` ("of any rank"), `IsFreeGroup.commute_iff_exists_zpow` and `IsFreeGroup.commute_trans` under Mathlib's Center.lean, MaximalRoot/Basic.lean, CoordGroup.lean; headings and [LEAN] name `9a422c5` and `f98bd9c`.
- C03 — repaired: `nonempty_grushkoDecomposition` and `grushkoDecomposition_unique` are stated on `TauCeti.GrushkoDecomposition`; §4.11 says "Tau Ceti's `TauCeti.IsFreelyIndecomposable G` … holds for the trivial group, and the nontriviality of each factor is a separate condition."
- C04 — repaired: the description lists the four imports of this head, says "The branch contains the pin bump #4770", names the pins `9a422c5` and `f98bd9c`, and writes "(merged, at the pin)".
- N01 — not repaired: written again above as N01.
- N02 — not repaired: written again above as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `nonempty_grushkoDecomposition` (§4.11(3)) | trivial group; `ℤ`; `ℤ/2 ∗ ℤ` | `p=q=0` (`free : F₀ →* 1` bijective); `p=0,q=1`; `p=1,q=1`, factor `⟨s⟩`. Structure fields read at the pin. | True on each; not closed by `infer_instance` or `simp` | none |
| `grushkoDecomposition_unique` (§4.11(3)) | trivial group; `ℤ`; `ℤ/2 ∗ ℤ` with `t=c` and `t=sc` | `0=0`, `Fin 0 ≃ Fin 0`; `ℤ`: `p=1` excluded by `isEmpty_mulEquiv_int`, so `q=1` both sides; `q=1=1`, factor `⟨s⟩` both, `g=1`. | True; `simp` leaves the goal | none |
| Check of §4.11 on the trivial group | trivial group | Library: freely indecomposable (`TauCeti.isFreelyIndecomposable_of_subsingleton` resolves); a trivial factor fails `nontrivial`, so `p=0`; `q=0` by injectivity of `free`. | Check true, agrees with §4.11 and the library | none |
| `*In Tau Ceti:*` of §2.10 | `H=⟨a²⟩`, `K=⟨a³⟩` | `Subgroup.nonempty_iso_core_prod_subgroupGraph`: core of product ≅ graph of `H ⊓ K = ⟨a⁶⟩`; `Subgroup.FG.inf_of_isFreeGroup` for `[IsFreeGroup G]`. | The four names resolve and state the item | none |
| `*In Tau Ceti:*` of §2.11 | `n=2`, index 2; `α` empty | `3−1 = 2·(2−1)`; `0−1 = 1·(0−1)`. Library: `rank H − 1 = index · (Nat.card α − 1)` in `ℤ`, `[Finite α] [H.FiniteIndex]`. | The four names resolve; same statement | none |
| `*In Tau Ceti:*` of §8.6 | `G=F₂`, `u=a`; hypotheses compared | Library: `IsBP`, `IsCSA`, `u ≠ 1` for the retraction and discrimination statements; `¬IsMulCommutative G` for `G[X]`; README assumes these and more. | The seven names resolve; library at least as general | none |
| Docstring list "already proves" of `Suggested.lean` | `#check` at the pin | All eight names elaborate; `isFullyResiduallyFree_centralizerExt` asks `IsFullyResiduallyFree G`, `u ≠ 1`, any `n`, as the docstring says. | True | none |
| Scope: `IsMulTorsionFree` through `HasUniqueRoots` | `FreeGroup (Fin 2)` | `IsMulTorsionFree (FreeGroup (Fin 2))` is found by instance search; the `HasUniqueRoots` instance is in Mathlib/GroupTheory/FreeGroup/CyclicallyReduced.lean. | True | none |

The rows for every untouched statement stand as in the previous review, of `a20ee95`.

- Source locators checked against the text: 0; no changed passage adds or changes a source locator, and no target of the seeded sample (§§2.1a, 2.2a, 2.9, 3.3, 4.1, 4.3, 5.5, 6.2, 7.1, 7.10, 9.1, 10.4, 11.1, 11.2, 11.7) falls in a changed passage.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): 41 by `#check` in one probe file, all resolving: the 15 names of the three `*In Tau Ceti:*` lines, the two of §5.8, the four of Mathlib/GroupTheory/FreeGroup/Center.lean, the six of §§1.4–1.8 in MaximalRoot/Basic.lean and CSA.lean, the Schreier inequality, the four `CoordGroup` names, the docstring's remaining four, and the Grushko and centralizer-extension carriers. Files confirmed by search: `CoordGroup` and `CoordGroup.coeff` in GroupAlgGeom/CoordGroup.lean, `V` in AlgebraicSet.lean, `Subgroup.isFreeGroupOfIsFreeGroup` in Mathlib.
- One-tactic probe of the changed statements: `nonempty_grushkoDecomposition`, `grushkoDecomposition_unique` and `rank_coprod` do not close with `simp` or `infer_instance`; the pin has no existence or uniqueness theorem for `TauCeti.GrushkoDecomposition`.
- README searched for the removed Lean names (`fg_inf`, `rank_sub_one_eq_index_mul`, `isFullyResiduallyFree_centralizerExt`, `IsGrushkoDecomposition`, `exists_isGrushkoDecomposition`), the old pins and the old file names: none left.
- Cross-roadmap citations: none changed; no id dropped in either direction; no file changed outside the folder against `main`.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 10 warnings, each "declaration uses `sorry`" (the description's "10 theorems").
- Title and description read against the head: the imports, the theorem count, the stated and removed declarations, the pins, the moved Mathlib supplier, the §5.8 files, the eight other pull requests on this folder and "merged, at the pin" for the Tau Ceti changes numbered 38211, 38230 and 38249 (all three in the pinned history) agree with the head; nothing to correct.

Overlap check: as in the previous review, read GraphsOfSpaces, RandomGraphs, SequentCalculusAndCutElimination (on main) and GraphConnectivityAndFlows; graphs of groups and Bass–Serre trees are owned here and cited by GraphsOfSpaces, multigraph walks and forests by GraphConnectivityAndFlows and cited here, the first-order language of groups here and cited by RandomGraphs; nothing has two owners.

Source independence: changed passages only; the changed passages state library facts and cite no new source text, so 0 passages compared with 0 sources (the §4.11 sentence and Check were set beside the docstrings of the Tau Ceti file they describe: own wording); largest share IFT, 59 of 293 bracketed citations (earlier review); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7, 10 and 11 state Makanin's decidability theorems (1982, 1984), Merzljakov's theorem, finite Makanin–Razborov diagrams (Kharlampovich–Myasnikov 2005; Sela 2001) and the implicit function theorem of Kharlampovich–Myasnikov (2005), the prerequisites of their solution of Tarski's problem (2006); README references and IFT §§1–2.

## Not verifiable

- The conflicts reported with #2221, #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 in the README: the description states an order for each; their heads were not merged again in this review.
- ALG, VAR-I, VAR-II, SUBGROUPS, MRS-REGULAR, TREES, HATCHER, SURFACES, MAK, MAK82, SELA-I, KM06, CHISWELL, INFINITE-WORDS: not read, as in the previous review; no changed passage changes a citation of them.

## Source issues

- none

## For the human reviewers

- Licence: the reference [DIESTEL] links a copy of Diestel's *Graph Theory* on another mathematician's university page (`README.md`, References; the same link is on `main`). Whether to link the author's own free edition instead is yours to decide.
- Licence: ALG, VAR-I, VAR-II, SUBGROUPS and MRS-REGULAR are linked as author copies on a `web.stevens.edu` path that the sources service did not classify as an author's page; their texts were not read in this review.
