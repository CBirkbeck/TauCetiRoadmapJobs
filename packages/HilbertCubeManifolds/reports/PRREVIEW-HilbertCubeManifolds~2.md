# Review of HilbertCubeManifolds (pull request #7209 at 6e363da)
**Verdict:** accepted

**Summary.** Accepted: this head repairs the three findings of the previous review that could be settled in this folder, and the full pass found no false or unsupported statement. The fourth earlier finding (a second owner of Q-manifolds) is settled outside this folder, since WhiteheadTorsionAndSCobordism now cites this roadmap. There is one small correction (four targets still cite a source without a number, and §6.1 cites "West" without saying which paper) and one format note, neither blocking. One item is left for the human reviewers: the most-cited sources (West 1977, van Mill, Sakai) could not be read, so the wording and arrangement checks ran against Toruńczyk 1980 only.

## Earlier findings

- R01 — repaired. `Suggested.lean` now defines `IsAbsoluteNeighborhoodRetract` locally with the retraction on the open set only ("there are an open set `U ⊇ range e` and a continuous `r : U → X`"), so the empty Q-manifold is an ANR and `isAbsoluteNeighborhoodRetract_of_chartedSpace_hilbertCube` holds for it.
- R02 — repaired. §5.2 now reads "Chapman's theorem that compact contractible Q-manifolds are homeomorphic to `Q`, item (E) of its §1, p. 34, which omits the compactness hypothesis".
- R03 — repaired. `nonempty_homeomorph_mappingCylinder`, `exists_isCellLikeMap_mappingCylinder_const`, `nonempty_homeomorph_mappingCylinder_const_hilbertCube` and `nonempty_homeomorph_compl_singleton` are stated and elaborate.
- R04 — not repaired: deferred (D01)
- C01 (route of §1.2) — repaired: the integer-valued function is gone; the target is the local statement for open `U ⊆ Q` and the gluing.
- C02 (cone end in §4.2 item 6) — repaired: the slit is along `X × [0, 1/2]`, reflected about `X × {1/4}`.
- C03 (one-term corollary) — repaired: the declaration is removed and the stability docstring carries "in particular".
- C04 (sources without numbers) — partly repaired: §2.2 now gives Theorem 1, Lemma 1 and Remarks 2–3 with pages; §§1.2, 4.1, 6.1 and 6.2 are unchanged (C01 below).
- N01, N02 — repaired: the file imports Mathlib and one Tau Ceti module, and `IsCellLikeMap` is now declared in this namespace, so `hf.isNearHomeomorph` resolves.

## Deferred findings

- D01 — resolved: WhiteheadTorsionAndSCobordism §§4.1–4.2 at its head cite HilbertCubeManifolds §§1.1, 3.1 and 4.2, and its scope lists Q-manifolds as owned here.

## C01 — Four targets cite a source with no theorem, section or page, and §6.1 cites "West" without naming the paper

A reader who wants to check the stability theorem, West's theorem for polyhedra, the infinite product theorem or Keller's theorem against its source has to search a whole paper or book. §1.2 (line 114) cites Anderson–Schori and Chapman by title only; §4.1 (line 292) cites West's *Infinite products which are Hilbert cubes* by title only; §6.2 (lines 539–540) cites Keller by title only and names Klee in the statement with no locator. §6.1 (line 512) cites "West" alone, and the references list five papers by West; the one whose title concerns infinite products treats, as far as its title says, a narrower class than all compact ARs. Add the theorem or section number in each place, and in §6.1 name the paper and say for which factors it proves the statement.

## N01 — The Needs line of §2.1 may lack §1.2

"`Q` and every Q-manifold have the disjoint cells property" (line 192) has no route. For an open subset of `Q` the far-coordinate argument of the product bullet works directly, but for a general Q-manifold the evident route is `M ≅ M × Q`, which is §1.2, and the Needs line (line 196) lists §1.1 only. Add §1.2, or say which route is meant.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 Q-manifold ⇒ ANR (Lean) | `M = ∅`; `M = Q` | local ANR definition: `U = ∅`, `r : C(∅, ∅)` exists, so ∅ is an ANR; AR definition fails for ∅ (`Z` a point) | holds | — |
| §1.1 products, Checks | `Q × [0,1)`; uncountable sum of `Q`; `N × Q` | `{x ∣ x 0 < 1}` open in `Q`; sum Hausdorff, not second countable; `[0,1) × (0,1)ⁿ × Q` open in a product of intervals | holds | — |
| §1.2 stability (Lean) | `M = Q`, `M = ∅`, `ℝ` for `M` | interleaving with `k` coordinates fixed: `ρ`-distance `≤ Σ_{n≥k} 2⁻ⁿ⁻¹ = 2⁻ᵏ`; ∅ trivial; `ℝ × Q ≇ ℝ` | holds | — |
| §1.3 unknotting (Lean) | `A = B = ∅`; `S¹ × Q` reflection; `Q ⊔ S¹ × Q`; non-proper homotopy | identity works; degree −1 ≠ 1 yet extends; components not homeomorphic; with `𝒱` locally finite, relatively compact, a `𝒱`-homotopy from a closed inclusion is proper | holds | — |
| §1.3 Z-embedding approximation (Lean) | `A = ∅`; `M = ∅`, `A ≠ ∅`; `A = M = Q`, `f = id` | empty map is a closed embedding onto the Z-set ∅; no proper map into ∅; insertion of a `0` coordinate within `2⁻ⁿ` | holds | — |
| §1.3 complement of a Z-set | `M = [0,1] × Q`, `A = {0} × Q` | `h_t` pushes off `A` for `t > 0`, restricts to `M ∖ A`; gives both homotopies of the fine equivalence | holds | — |
| §2.1 definition and Checks | `[0,1]`, `Iᵐ` (`m = 0` too), isolated point, ∅ | maps within 1/4 of id contain `[1/4, 3/4]`; cube maps cover the centre; constants inseparable; ∅ vacuous (no map from `Iⁿ`) | holds | — |
| §2.1 open subsets | `U ⊆ X` open, cover `𝒰 ∪ {X ∖ (f(Iⁿ) ∪ g(Iⁿ))}` | a map close to `f` for this cover stays in `U` and is `𝒰`-close | holds | — |
| §2.1 `Q` form (Lean) | both directions | ⇐ through the section `Iⁿ → Q`; ⇒ through `f ∘ s ∘ π` and a star-refinement (metrizable) | holds | — |
| §2.1 `X × Q` (Lean), `X × Y` | `X = ∅`; general | finitely many boxes cover the images; coordinate `m` beyond all of them set to 0 and 1; for `X × Y` a Lebesgue number on the compact images | holds | N01 |
| §2.2 equivalence (Lean) | `X = ∅`; `K = Iⁿ ⊕ Iⁿ : Type`; `X = I²` | both sides true for ∅; injectivity on the sum gives disjoint ranges; map within 1/4 of id covers `(1/4, 3/4)²`, not a Z-set | holds | — |
| §3.1 approximation (Lean) | `Q × [0,1] → [0,1]`; `Q → pt`; `M = ∅` | targets fail the property; neither is a near-homeomorphism; `M = ∅` forces `X = ∅` | holds | — |
| §3.1 converse | proper surjective near-homeomorphism | a homeomorphism exists for the cover `{univ}`; cell-like by CellLikeMapsAndNearHomeomorphisms §4.2 | holds | — |
| §4.1 factors, sums, West | triod, `S¹`, point | triod `× Q ≅ Q`; `π₁(S¹ × Q) = ℤ`; point `× Q = Q`; sums are compact ARs/ANRs, consistent with §4.2 items 7–8 | holds | C01 |
| §4.2 item 2 (Lean) | `f = id`; `Q × [0,1] → [0,1]`; `M = ∅` | cylinder `M × [0,1] ≅ M`; top at `t = 0`, base glued at `t = 1`, so `M(f) ∖ X ≅ M × [0,1)`; ∅ ≃ ∅ | holds | — |
| §4.2 item 3 (Lean) | `X = ∅`, point, `[0,1]` | cone(∅) = point, `Q → pt` cell-like; cone(pt) = arc; cone(`[0,1]`) = triangle; each a compact AR | holds | — |
| §4.2 items 6–8 (Lean) | `X` = ∅, point, `[0,1]`, Cantor set, sine curve | ∅ a Q-manifold; `X × Q ≅ Q` for point and arc; Cantor `× Q` not locally connected; `X × [0,1/2]` avoids the cone point at `t = 1` | holds | — |
| §4.2 item 8 chain | `q : X × I → C(X)` | only nondegenerate fibre `X × {1}`, a compact AR; `X × Q ≅ X × I × Q ≅ C(X) × Q ≅ Q` | holds | — |
| §5.1 (Lean) | ∅, point, `[0,1]`, dendrite, `Q ∨ Q`, `ℕ → ℝ` | ∅: both sides true; point: both false; finite-dimensional fail; wedge paths meet at the wedge point; `ℕ → ℝ` not locally compact | holds | — |
| §5.2 (both Lean forms) | ∅, point, `[0,1]`, `S¹ × Q`, Cantor set | ∅ fails the retract clause (no `C(PUnit, ∅)`); point and arc fail disjointness; `S¹ × Q`, Cantor set not ARs | holds | — |
| §6.1 (Lean) | all `[0,1]`; triods; circles; almost all points | definition of `Q`; `(S¹)^ℕ` not an ANR; finite product when cofinitely many points, excluded by `Nontrivial` | holds | C01 |
| §6.2 Keller (Lean) | `K = ∅`; finite-dimensional `K`; weak ball of `ℓ²`; non-Hausdorff `E` | `∅ ⊆ ⊥` excluded; span finite-dimensional excluded; weak ball compact metrizable; metrizable `K` injects into the Hausdorff quotient | holds | C01 |
| §6.3 (Lean) | cone of `Q`; `Q ∖ {p}`; compact `M`, `M = ∅` | continuous bijection compact → Hausdorff onto the hull; cone minus apex `= Q × [0,1)`; cone(∅) = point, ∅ not contractible | holds | — |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | HilbertCubeAndZSets Conventions, Layers 1, 2 | yes | yes | `ρ`, endfaces, Z-sets |
| Conventions | AbsoluteRetractsAndExtensors Conventions, §§1.1, 2.1 | yes | yes | ANR, AR, covers |
| Conventions | CellLikeMapsAndNearHomeomorphisms Conventions, §§1.1, 3.2, 4.1 | yes | yes | proper, cell-like |
| 1.1 | HilbertCubeAndZSets §1.1 | yes | yes | reindexing |
| 1.1 | HilbertCubeAndZSets §2.2 | yes | yes | points are Z-sets, local nature |
| 1.1 | HilbertCubeAndZSets §3.2 | yes | yes | homogeneity |
| 1.1 | AbsoluteRetractsAndExtensors §3.1 | yes | yes | manifolds modelled on an ANR |
| 1.2 | HilbertCubeAndZSets §1.1 | yes | yes | reindexing, `ρ` |
| 1.2 | CellLikeMapsAndNearHomeomorphisms §1.1 | yes | yes | near-homeomorphisms |
| 1.2 | CellLikeMapsAndNearHomeomorphisms §1.2 | yes | yes | complete form |
| 1.2 | CellLikeMapsAndNearHomeomorphisms §1.3 | yes | yes | Bing, completely metrizable |
| 1.3 | HilbertCubeAndZSets §2.2 | yes | yes | Z-sets in ANRs |
| 1.3 | HilbertCubeAndZSets §2.3 | yes | yes | Z-embeddings in `Q` |
| 1.3 | HilbertCubeAndZSets §3.1 | yes | yes | estimated extension |
| 1.3 | AbsoluteRetractsAndExtensors §2.2 | yes | yes | homotopy extension |
| 1.3 | AbsoluteRetractsAndExtensors §2.3 | yes | yes | small homotopies |
| 1.3 | AbsoluteRetractsAndExtensors §5.1 | yes | yes | homotopy dense |
| 1.3 | CellLikeMapsAndNearHomeomorphisms §1.2 | yes | yes | — |
| 1.3 | CellLikeMapsAndNearHomeomorphisms §4.1 | yes | yes | inclusion of a homotopy dense set |
| 2.1 | HilbertCubeAndZSets §1.1 | yes | yes | projections, sections |
| 2.1 | AbsoluteRetractsAndExtensors §2.1 | yes | yes | star-refinements, Lebesgue numbers |
| 2.1 | AbsoluteRetractsAndExtensors §2.3 | yes | yes | — |
| 2.2 | HilbertCubeAndZSets §2.2 | yes | yes | statement 3 |
| 2.2 | HilbertCubeAndZSets §2.3 | yes | yes | Check |
| 2.2 | AbsoluteRetractsAndExtensors §2.2 | yes | yes | — |
| 2.2 | AbsoluteRetractsAndExtensors §2.3 | yes | yes | — |
| 3.1 | CellLikeMapsAndNearHomeomorphisms §1.3 | yes | yes | — |
| 3.1 | CellLikeMapsAndNearHomeomorphisms §2.2 | yes | yes | shrinkable ⇔ near-homeomorphism |
| 3.1 | CellLikeMapsAndNearHomeomorphisms §3.2 | yes | yes | projections cell-like |
| 3.1 | CellLikeMapsAndNearHomeomorphisms §4.2 | yes | yes | fine equivalence, lifting, converse |
| 4.1 | HilbertCubeAndZSets §1.1 | yes | yes | — |
| 4.1 | HilbertCubeAndZSets §3.1 | yes | yes | — |
| 4.1 | CellLikeMapsAndNearHomeomorphisms §1.3 | yes | yes | — |
| 4.1 | CellLikeMapsAndNearHomeomorphisms §1.4 | yes | yes | Brown |
| 4.1 | CellLikeMapsAndNearHomeomorphisms §4.3 | yes | yes | collapse cell-like |
| 4.1 | AbsoluteRetractsAndExtensors §3.4 | yes | yes | unions, mapping cylinders |
| 4.1 | AlgebraicTopology §8.11 (main) | yes | yes | metric realization |
| 4.2 | HilbertCubeAndZSets §2.2 | yes | yes | statement 3 |
| 4.2 | HilbertCubeAndZSets §2.3 | yes | yes | embedding in `Q` |
| 4.2 | HilbertCubeAndZSets §3.1 | yes | yes | extension without estimates |
| 4.2 | AbsoluteRetractsAndExtensors §1.3 | yes | yes | contractible ANR is an AR |
| 4.2 | AbsoluteRetractsAndExtensors §3.4 | yes | yes | proper case; cones are ARs |
| 4.2 | CellLikeMapsAndNearHomeomorphisms §3.1 | yes | yes | compact AR cell-like, `UV^∞` |
| 4.2 | CellLikeMapsAndNearHomeomorphisms §3.2 | yes | yes | products |
| 4.2 | CellLikeMapsAndNearHomeomorphisms §4.2 | yes | yes | lifting |
| 4.2 | CellLikeMapsAndNearHomeomorphisms §4.3 | yes | yes | collapse cell-like |
| 5.1 | CellLikeMapsAndNearHomeomorphisms §3.2 | yes | yes | — |
| 5.2 | HilbertCubeAndZSets §1.1 | yes | yes | `Q` is an AR |
| 5.2 | AbsoluteRetractsAndExtensors §1.1 | yes | yes | AR definition |
| 5.2 | AbsoluteRetractsAndExtensors §1.3 | yes | yes | — |
| 6.1 | AbsoluteRetractsAndExtensors §1.4 | yes | yes | countable products |
| 6.2 | AbsoluteRetractsAndExtensors §1.2 | yes | yes | metrizable convex sets are ARs |
| 6.2 | HilbertCubeAndZSets §1.1 | yes | yes | convex model |
| 6.3 | HilbertCubeAndZSets §1.1 | yes | yes | convex model |
| 6.3 | HilbertCubeAndZSets §3.2 | yes | yes | homogeneity |

Downstream use: Toruńczyk's characterisation of `Q` (§5.2, the title; `nonempty_homeomorph_hilbertCube_iff`), 6 clauses: compact space → Mathlib `CompactSpace`; `Q` → `ℕ → unitInterval`; homeomorphism → Mathlib `Homeomorph`; AR → AbsoluteRetractsAndExtensors §1.1, local `IsAbsoluteRetract`; disjoint cells → §2.1 `HasDisjointCells`; covers and closeness → AbsoluteRetractsAndExtensors §2.1, local `IsOpenCoverSet`, `CoverClose`.
Downstream use: characterisation of compact Q-manifolds (§5.1; `nonempty_chartedSpace_hilbertCube_iff`), 5 clauses: compact → `CompactSpace`; ANR → AbsoluteRetractsAndExtensors Conventions, local `IsAbsoluteNeighborhoodRetract`; Q-manifold → Conventions, Mathlib `ChartedSpace`; disjoint cells → §2.1; cubes → `Fin n → unitInterval`.
Downstream use: Toruńczyk's approximation theorem (§3.1; `IsCellLikeMap.isNearHomeomorph`; used by WhiteheadTorsionAndSCobordism §4.2), 6 clauses: Q-manifold → Conventions; locally compact separable → Mathlib `LocallyCompactSpace`, `SecondCountableTopology`; ANR → as above; disjoint cells → §2.1; cell-like map → CellLikeMapsAndNearHomeomorphisms §3.2, local `IsCellLikeMap`; near-homeomorphism → CellLikeMapsAndNearHomeomorphisms §1.1, local `IsNearHomeomorph`.

- Source locators checked against the text: 5 places citing Toruńczyk 1980 (§2.2: Theorem 1, Lemma 1, p. 34, Remarks 2–3 and the proof of Remark 3, p. 36; §3.1: Theorem 1 and Lemma 4 use Edwards's theorem and Bing's criterion; §5.1; §5.2 item (E), p. 34; the reference entry, pp. 31–40), at Torunczyk1980 lines 66–68, 129, 137–150, 209–234. All agree.
- Library declarations opened at the pins: `TauCeti.MappingCylinder`, `mkCyl_one` (the face `(1, x)` is glued to `f x`), `incl` (height 0), `proj` in `TauCeti/Topology/Homotopy/MappingCylinder.lean`; `TauCeti.IsCellLike` in `TauCeti/Topology/Stratification/CellLike.lean` is a notion for stratifications, not a duplicate; no ANR, near-homeomorphism, Z-set or Hilbert cube manifold declaration in Mathlib or Tau Ceti.
- Supplier definitions compared with the local copies: `IsAbsoluteNeighborhoodRetract`, `IsAbsoluteRetract`, `IsOpenCoverSet`, `CoverClose`, `IsNearHomeomorph`, the cell-like compactum and map, `IsZSet`, `IsZEmbedding` in the three suppliers' `Suggested.lean`: the same statements.
- Cross-roadmap citations resolved: 55 rows above, all found at this head (AlgebraicTopology on main) and stating what is used.
- Elaboration: `lake env lean` on `Suggested.lean` gives 20 `sorry` warnings and nothing else. The elaborated types of all 30 declarations were compared with the README; every binder is in place.
- One-tactic probe: each of the 20 theorems tried with `rfl`, `simp`, `infer_instance`, `trivial`; none closes.
- Automatic checks: all passed. Dependency check: `depcheck: 48 roadmaps, 160 edges, 0 problem(s)`. Nothing changes outside the five folders the pull request adds.
- Pull request text: the title and the paragraph on this roadmap agree with the head (it adds the roadmap; imports as described).

Overlap check: read WhiteheadTorsionAndSCobordism, TopologicalManifolds (the on-main lists are empty); WhiteheadTorsionAndSCobordism now cites this roadmap for Q-manifolds, cell-like maps between them and Edwards's theorem (owner: HilbertCubeManifolds); TopologicalManifolds excludes Hilbert cube manifolds; nothing else shared.

Source independence: 7 passages compared with 1 source (Torunczyk1980: the Conventions' definition, the Summary, §§2.2, 3.1, 5.1, 5.2 and the docstring of `nonempty_homeomorph_nat_unitInterval`), none shared beyond the forced wording of the disjointness condition; largest share West1977, about 12 of about 45 locators; contents of West1977, and of van Mill and Sakai, could not be read; §4.2 cites West in the order (A9), 2.4, Appendix B, 3.1, 3.5, 4.1, which the items' uses force.

Research link: Layers 3–5 are Toruńczyk's characterisation (Toruńczyk 1980) on West's resolution of compact ANRs (West 1977); Toruńczyk applies it to the Curtis–Schori hyperspace theorem (his Appendix); Chapman's topological invariance of Whitehead torsion uses §§1.1, 3.1, 4.2 (WhiteheadTorsionAndSCobordism §§4.1–4.2). Rests on Torunczyk1980 and that README.

Scope: mainstream mathematics — Toruńczyk, Fund. Math. 106 (1980), read on the journal's scan; West, Ann. of Math. 106 (1977), Chapman, AMS CBMS 28 (1976), West, Trans. AMS 150 (1970), verified from Toruńczyk's reference list; general topology, in Mathlib's reach (`ChartedSpace`, `unitInterval`); no cited source is the author's.

## Not verifiable

- van Mill, *Infinite-Dimensional Topology* (North-Holland 1989): paywalled; its locators in §§1.3, 2.2, 3.1, 4.1, 4.2, 5.1, 5.2, 6.1, 6.2 not checked.
- Sakai, *Topology of Infinite-Dimensional Manifolds* (Springer 2020): paywalled, cited by locator only; §§1.3, 3.1, 6.1, 6.2 and the scope not checked.
- West 1977 (Ann. of Math.): the DOI resolves to JSTOR only. Theorems 2.4, 3.1, 3.5, 4.1, (A1a), (A9), Appendix B, and the scope's sentence on West's noncompact proof, not checked. Miller 1976: the same.
- Anderson–Schori 1969, West 1970, Klee 1955 (Trans. AMS): ams.org returned HTTP 403. Chapman 1976 (CBMS 28): no open copy.
- West 1974 (Pacific J. Math.): the publisher's host could not be classified. West 1971, 1975 and Keller 1931: cited by locator only. In particular whether West 1975 assumes anything of the closed set `A` in the relative mapping cylinder theorem of §4.1 was not checked; §4.2 uses it with `A = X` only.

## Source issues

- **Error** in Torunczyk1980 at §1, item (E), p. 34: the source says every contractible Q-manifold is homeomorphic to the Hilbert cube, which fails for the noncompact `Q × [0, 1)`; it should be every compact contractible Q-manifold; affects nothing.

## For the human reviewers

- Not tested: the most-cited source, West 1977 (about 12 of about 45 locators), and its contents could not be read, nor could van Mill 1989 or Sakai 2020. The wording and arrangement checks ran against Toruńczyk 1980 only.
