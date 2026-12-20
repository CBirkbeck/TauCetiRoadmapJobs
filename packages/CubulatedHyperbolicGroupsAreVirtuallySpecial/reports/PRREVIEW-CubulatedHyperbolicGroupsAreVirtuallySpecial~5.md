# Review of CubulatedHyperbolicGroupsAreVirtuallySpecial (pull request #7250 at b8a752c)
**Verdict:** needs changes

**Summary.** Incremental re-review of the 47 lines changed since 64478c1. The change itself is sound: Hruska's Theorem 10.5 is now cited from RelativelyHyperbolicGroupsAndDehnFilling §6.4, which states it with hypotheses that cover the use. The previous finding is not repaired: the route of Agol's quotient lemma (8.3) still applies GromovHyperbolicGroups §10.2 to hyperplane stabilisers with torsion, which that section excludes. There are also five small corrections (two from the change, three carried) and two format notes (both carried), none blocking. Nothing is left for a human to decide.

## R01 (P2) — 8.3 takes from GromovHyperbolicGroups §10.2 a free-product statement for subgroups with torsion, which that section does not make

Not repaired since the previous review: the text of 8.3 and its needs line are unchanged at this head. Agol's Lemma 4.1 produces the quotient complex of Layers 8 to 11, so Theorem 1.1 (12.1) rests on it, and an implementer who follows the route is stuck at its first step. The route says that §10.2, with `H₀ = G⁺_{W_i}` and the `G_{W_j}`, "gives a quasiconvex `H_i` containing `G⁺_{W_i}` and conjugates of the `G_{W_j}`, disjoint from `E_i`, and splitting as a tree of groups with finite edge groups" (8.3, lines 887–892).

At its head today, GromovHyperbolicGroups §10.2 proves `exists_conj_free_product` for torsion-free quasiconvex subgroups of infinite index only (its `Suggested.lean` carries `htf : ∀ i, IsMulTorsionFree (H i)`), concludes a free product and not a tree of groups with finite edge groups, and says "Subgroups with torsion are not treated: the last two Checks show that the conclusion can then fail whatever the conjugators". Its scope section says a roadmap needing the step for subgroups with torsion applies it to torsion-free finite-index subgroups, "which it has to supply". Hyperplane stabilisers do have torsion here: for `G = F(a, b) × ℤ/2` acting on the Cayley tree of `F(a, b)` through the first factor, `G` is non-elementary, every hyperplane stabiliser is the central `ℤ/2`, of infinite index, and no reduction of 8.1 applies.

The smallest repair keeps the statement of 8.3 and changes its route. Each `G_{W_j}` is virtually compact special, so has a torsion-free finite-index subgroup `L_j` (RightAngledArtinGroupsAndSpecialCubeComplexes §4.6); take `L_i ≤ G⁺_{W_i}`. Let `T_i` be left coset representatives of `L_i` in `G_{W_i}`, with `1` for the trivial coset, and `E_i = {t⁻¹g : t ∈ T_i, g a representative of a double coset in A_i} ∪ (T_i ∖ {1})`, a finite subset of `G ∖ L_i`. Apply §10.2 to `H₀ = L_i` and the `L_j`, `j ≠ i`, with `F = E_i`: `H_i` is a quasiconvex free product of virtually compact special groups, so virtually compact special by CubicalHierarchiesAndCombination §9.1. With `φ_i` from 7.1: `φ_i(G_{W_j})` is finite, since it contains a conjugate of the finite `φ_i(g_jL_jg_j⁻¹)` with finite index; if `g = t l k` with `l ∈ L_i`, `k ∈ K`, then `φ_i(t⁻¹g) ∈ φ_i(H_i)`, against the choice of `E_i`, so `gK ∉ G_{W_i}K`; and if `t l ∈ K` with `t ≠ 1` then `φ_i(t) ∈ φ_i(H_i)`, so `K ∩ G_{W_i} ≤ L_i ≤ G⁺_{W_i}`. Add RightAngledArtinGroupsAndSpecialCubeComplexes §4.6 to the needs line of 8.3.

## C01 — After the move of Hruska's theorem to its supplier, 4.2 and the supplier contracts still point at the old place

4.2 says the image `Ā` is "finitely generated and fully relatively quasiconvex, so undistorted by 4.1" (line 477). At this head 4.1 proves no undistortion: it only reports that AGM, Lemma 8.3(2) uses the fully relatively quasiconvex case of Hruska's Theorem 10.5, and Lemma 8.3 is the target of 4.2, not of 4.1. A reader of 4.2 is sent to a section that sends them on. Write "undistorted by RelativelyHyperbolicGroupsAndDehnFilling §6.4" in 4.2 and put §6.4 on the needs line of 4.2 (it may stay on that of 4.1 too).

The list of sections used from RelativelyHyperbolicGroupsAndDehnFilling under the supplier contracts (lines 1576–1577: "§§5.1, 6.2, 6.3, 7.4, 10.2 …, 12.5") lacks §6.4. Add it, for example "§6.4 (Hruska's Theorem 10.5 and the undistortion of fully relatively quasiconvex subgroups)".

## C02 — The description still says that this roadmap states Hruska's undistortion theorem in 4.1

The description ends its second paragraph with "VirtualPropertiesOfThreeManifoldGroups consumes its results for cocompact Kleinian groups (14.1) and Hruska's undistortion theorem for fully relatively quasiconvex subgroups (4.1)". At this head 4.1 no longer proves that theorem, the README's consumer paragraph no longer mentions it, and the theorem is RelativelyHyperbolicGroupsAndDehnFilling §6.4. The sentence would be right as "VirtualPropertiesOfThreeManifoldGroups consumes its results for cocompact Kleinian groups (14.1)". For the same reason, VirtualPropertiesOfThreeManifoldGroups at its open head still says that the full case of Hruska's Theorem 10.5 "is stated in CubulatedHyperbolicGroupsAreVirtuallySpecial Layer 4" and lists it as owned by this roadmap; that citation should follow the theorem to RelativelyHyperbolicGroupsAndDehnFilling §6.4, in that roadmap's own pull request.

## C03 — In the second Check of 1.1 the `1`-neighbourhoods of two adjacent lines meet in a strip, not in a line

Carried from the previous review, unchanged. The Check says the elevations are "parallel lines at distance `1`, whose `1`-neighbourhoods meet in a line" (line 158). For the lines `y = 0` and `y = 1` the closed `1`-neighbourhoods are `−1 ≤ y ≤ 1` and `0 ≤ y ≤ 2`, which meet in the strip `0 ≤ y ≤ 1`; the `1/2`-neighbourhoods meet in the line `y = 1/2`. Either set has infinite diameter, so the conclusion stands. Write "whose `1`-neighbourhoods meet in a strip" or "whose `1/2`-neighbourhoods meet in a line".

## C04 — The section "Copied from GromovHyperbolicGroups" of `Suggested.lean` is not a verbatim copy of the section it names

Carried from the previous review, unchanged. The section comment (lines 277–282) says its definitions "are copied verbatim from the section of the same name in the `Suggested.lean` of CubicalHierarchiesAndCombination". At that roadmap's head the body of `IsHyperbolicWithGenerators` is `IsHyperbolicWith (WordMetric P) δ`, as in GromovHyperbolicGroups, while this file has `letI := P.normedGroup; IsHyperbolicWith G δ`, the body that RelativelyHyperbolicGroupsAndDehnFilling carries. The two say the same, but the comment names the wrong file. Name RelativelyHyperbolicGroupsAndDehnFilling as the file copied from, or drop "verbatim" for this one definition.

## C05 — `metadata.toml` does not say that the roadmap is core

Carried from the previous review, unchanged. The file has only `topic = "math.GR"`. Geometric group theory is in the core areas, and the neighbouring roadmaps on main (FreeGroupsAndLimitGroups, CoarseGeometryOfGroupsDictionary) carry `core = true`. Without the line, workers that choose among core roadmaps pass this one over. Add `core = true` after the topic.

## N01 — Two docstrings of `Suggested.lean` point at the wrong place in the README

Carried, unchanged. The module docstring (lines 37–38) says that Layer 10 is not stated, and the file states the integer lemma of 10.3 (`exists_nat_solution`); "10.1, 10.2" would be right. The docstring of `Splitting.isVirtuallyTorsionFree_of_isUndistorted` (line 558) says "README 6.5, second consequence"; virtual torsion-freeness is in the first consequence.

## N02 — Mathlib pull-request numbers remain in the text

Carried, unchanged. The Mathlib contracts of the README (lines 1547–1548) and three docstrings of `Suggested.lean` (lines 287, 292, 299) cite Mathlib pull requests by number. The owners' docstrings now say "the class proposed for Mathlib as `Group.IsHyperbolic`" with no number, which reads the same a year from now.

## Previous findings

- R01 — not repaired: 8.3 still reads "GromovHyperbolicGroups §10.2, with `H₀ = G⁺_{W_i}`, the other subgroups the `G_{W_j}` (`j ≠ i`)", and its needs line has no source of torsion-free finite-index subgroups. Raised again as R01.

The previous small corrections (the strip in 1.1, the copied section comment, `core = true`) and format notes (docstring pointers, Mathlib pull-request numbers) are unchanged at this head; they are C03–C05, N01 and N02 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.1 as changed: undistortion of fully relatively quasiconvex subgroups, now from RelativelyHyperbolicGroupsAndDehnFilling §6.4 (Hruska Thm 10.5) | full `H`; `P = ∅`; `⟨(1,0)⟩ ≤ ℤ²` rel `(ℤ²)`; centre of Heisenberg peripheral | full: `δ_O` linear, `f ≃ n`, `f̄ ≃ n`, `Δ ≃ n`; `P = ∅`: `f = 0`, `Δ ≃ n`; `ℤ²`: not full, still linear; Heisenberg centre: `δ_O ≃ n²`, fullness needed | sound; supplier covers the use | none |
| 4.2, use of the undistortion (AGM Lemma 8.3(2)) | `Ā` in hyperbolic `Ḡ`; trivial filling | `Ā` f.g. and full ⇒ undistorted (§6.4) ⇒ quasiconvex (GromovHyperbolicGroups §8.1); AGM proof line cites Hruska 10.5 exactly so | sound; pointer says "by 4.1" | C01 |
| 8.3 Agol Lemma 4.1, route | `F₂ × ℤ/2` on the tree of `F₂` | stabilisers `ℤ/2`, infinite index, central `z` in every conjugate: `IsMulTorsionFree` fails; with `L_j`, enlarged `E_i`: `K ∩ G_{W_i} ≤ L_i` | statement sound, route's citation not | R01 |

The rows for the untouched statements stand as in the previous review, of 64478c1.

- Source locators checked this round: 3 (Hruska, Theorem 10.5 with its remark on empty `O`, Hru10 line 1734; AGM, Lemma 8.3 and its proof, AGM line 1482; AGM Lemma 8.3(2) citing Hruska, AGM line 1493). The sampled sections 4.1 and 8.3 fall in the changed or carried passages and were read again; the other sampled sections are untouched.
- Cross-roadmap citations resolved at the suppliers' heads today: 8 for 4.1, 1 for 8.3 (table below).
- Dependency check: `depcheck: 55 roadmaps, 189 edges, 0 problem(s)`.
- Section check: 128 lines, all `UNRESOLVED … no roadmap has that name`, for citations of eight suppliers that are still open pull requests (27 CubicalHierarchiesAndCombination, 38 GromovHyperbolicGroups, 38 RelativelyHyperbolicGroupsAndDehnFilling, 17 RightAngledArtinGroupsAndSpecialCubeComplexes, 3 ResidualFinitenessAndSubgroupSeparability, 2 GeometricallyFiniteKleinianGroups, 2 PolyhedralAndCubicalComplexesDictionary, 1 SurfaceSubgroupsOfHyperbolicThreeManifolds); no `CYCLE`, `HELD`, `NO-NEEDS` or `UNSECTIONED` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with the 17 `sorry` warnings and nothing else. The file is unchanged since 64478c1, so the signature comparison and the one-tactic probe of the previous review stand.
- Nothing changes outside the folder since 64478c1 or against main.

Overlap check: read RelativelyHyperbolicGroupsAndDehnFilling, VirtualPropertiesOfThreeManifoldGroups, CubicalHierarchiesAndCombination and GromovHyperbolicGroups at their open heads; the one object the change touches, Hruska's Theorem 10.5, is owned by RelativelyHyperbolicGroupsAndDehnFilling (§6.4, which names this roadmap as its consumer "for the filled hierarchy"), and this roadmap no longer states it. VirtualPropertiesOfThreeManifoldGroups still assigns its full case to this roadmap (C02). Nothing else shared; the rest stands as in the previous review.

Source independence: changed passages only: 2 passages (the sentence of 4.1 on Hruska's theorem, the consumer paragraph) compared with 2 sources (Hruska, Theorem 10.5; AGM, proof of Lemma 8.3), none shared; no layer added, removed or reordered, so the arrangement was not compared again. Largest share AGM, as in the previous review.

Research link: Agol's Theorem 1.1 and the malnormal special quotient theorem (Agol 2013; Agol–Groves–Manning 2016) are the cubulation inputs of Agol's virtual Haken and virtual fibering theorems (Agol 2013, Theorems 9.1 and 9.2, with Bergeron–Wise 2012, Theorem 5.3), which VirtualPropertiesOfThreeManifoldGroups consumes; Groves–Manning 2023 extend them to improper actions. Rests on the README and on Agol §9.

Scope: mainstream mathematics — AGM, Forum Math. Pi 4 (2016) (arXiv abstract page); Agol, Doc. Math. 18 (2013) (AGM's reference list); Bergeron–Wise, Amer. J. Math. 134 (2012) 843–859 (Crossref); Groves–Manning, Geom. Topol. 27 (2023) 3387–3460 (arXiv journal reference). Geometric group theory; no author matches kim-em.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | CubicalHierarchiesAndCombination §4.2 | yes | yes | every group of a quasiconvex hierarchy undistorted |
| 4.1 | CubicalHierarchiesAndCombination §5.1 | yes | yes | (fully) `P`-elliptic hierarchies |
| 4.1 | CubicalHierarchiesAndCombination §5.2 | yes | yes | the induction on levels the route follows |
| 4.1 | RelativelyHyperbolicGroupsAndDehnFilling §1.3 | yes | yes | fillings, `H`-fillings, induced fillings |
| 4.1 | RelativelyHyperbolicGroupsAndDehnFilling §6.2 | yes | yes | structure of relatively quasiconvex subgroups |
| 4.1 | RelativelyHyperbolicGroupsAndDehnFilling §6.3 | yes | yes | quasiconvex ⇒ relatively quasiconvex; full quasiconvexity |
| 4.1 | RelativelyHyperbolicGroupsAndDehnFilling §6.4 | yes | yes | Hruska Thm 10.5 for f.g. relatively quasiconvex `H`; first consequence: fully relatively quasiconvex ⇒ undistorted |
| 4.1 | GraphsOfSpaces §1.1 | yes (main) | yes | pre-graphs of groups |
| 8.3 | GromovHyperbolicGroups §10.2 | yes | no | torsion-free subgroups only; 8.3 applies it to stabilisers with torsion (R01) |

## Not verifiable

- Bridson–Haefliger, Corollary III.Γ.3.6, which AGM's proof of Lemma 8.3(2) cites beside Hruska: a Springer monograph with no legal open copy; the README takes the step from GromovHyperbolicGroups §8.1 instead, which was read.
- The items of the previous review (Bridson–Haefliger II.6.2(4) and III.Γ.3.9(1); AGM09, Proposition 3.12; Wise's monograph; AGM's published numbering) are untouched by the change and stand as there.

Automatic checks set aside as false positives: the check that every section cited on a needs line exists reported 128 citations as naming no roadmap. All 128 cite the eight suppliers that are still open pull requests, which the check does not see in this branch's tree; the one citation the change adds (RelativelyHyperbolicGroupsAndDehnFilling §6.4) was found at that supplier's open head, the others stand as resolved in the previous review, and the description's dependency list names all eight. The six Lean names reported as found nowhere are supplier declarations of CubicalHierarchiesAndCombination and RightAngledArtinGroupsAndSpecialCubeComplexes, declared at their heads, and `Hierarchy.IsQuasiconvex`, which this file declares.

## Source issues

- none

No new issue this round; those of the previous review (Agol, proof of Lemma 4.1 and the definition of `A_i`; AGM, Theorems 2.11 and 2.12) stand as reported there.

## For the human reviewers

- none
