# Review of ResidualFinitenessAndSubgroupSeparability (pull request #7164 at eb0bb8e)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, with a two-sentence repair: the proof of Burns–Romanovskii in §8.2 calls `A ∩ w⁻¹Hw` a vertex stabilizer of `H` and a conjugate in `H` of a free factor of `H`, and it is neither (it is the conjugate by `w` of one). All four findings of the previous review are repaired. There are also two small corrections and four format notes, none blocking. Nothing is left for a human to decide.

## R01 (P2) — In the proof of §8.2, `A ∩ w⁻¹Hw` is not a vertex stabilizer of `H`, and is not conjugate in `H` to a free factor of `H`: it need not lie in `H` at all.

An implementer who follows the second bullet of the route is asked to apply Kurosh's theorem to a subgroup of `A` as if it were a subgroup of `H`. The text (§8.2, lines 741–744) says: "The subgroup `A ∩ w⁻¹Hw` is a vertex stabilizer of `H` acting on the Bass–Serre tree of `A ∗ B`. It is conjugate in `H` to a free factor of `H`".

Take `G = ℤ/2 ∗ ℤ = ⟨a⟩ ∗ ⟨b⟩`, `A = ⟨a⟩`, `H = ⟨b a b⁻¹⟩` and `w = b`. Then `w⁻¹Hw = ⟨a⟩`, so `A ∩ w⁻¹Hw = ⟨a⟩`. But `a ∉ H = {1, b a b⁻¹}`, so `⟨a⟩` is not a subgroup of `H`: it stabilizes no vertex as a subgroup of `H` and is conjugate in `H` to nothing in `H`. What is true: the stabilizer in `H` of the vertex `wA` is `H ∩ wAw⁻¹ = w (A ∩ w⁻¹Hw) w⁻¹` (here `⟨b a b⁻¹⟩ = H`). The conclusion drawn, that `A ∩ w⁻¹Hw` is finitely generated, is unaffected, and so is the rest of the route.

Repair: replace the two sentences by "Its conjugate `H ∩ wAw⁻¹ = w (A ∩ w⁻¹Hw) w⁻¹` is the stabilizer in `H` of the vertex `wA` of the Bass–Serre tree of `A ∗ B`. It is conjugate in `H` to a free factor of `H` (Kurosh, FreeGroupsAndLimitGroups §4.11), hence a retract of a finitely generated group, hence finitely generated, and so is `A ∩ w⁻¹Hw`."

## C01 — The second Check of §3.3 points at "Check 4" of BallQuotientsAndComplexHyperbolicLattices §6.3, but the characteristic-`p` group is the fifth Check there.

The fourth Check of that section is the group of all roots of unity in `GL_1(ℚ̄)`, which is in characteristic `0`; a reader who follows the pointer (lines 428–429) finds the wrong group. The characteristic-`p` group `⟨diag(t, 1), [[1, 1], [0, 1]]⟩ ≤ GL_2(𝔽_p(t))` is the fifth. A count breaks whenever that list changes: write "the characteristic-`p` Check of BallQuotientsAndComplexHyperbolicLattices §6.3", or name the group.

## C02 — The second Check of §4.2 says it is the induction step of §4.5, but §4.5 uses the other inequality.

The Check (line 488) states `h(N) < h(G)` when `G ⧸ N` is infinite. The induction of §4.5 (line 529) uses `h(G ⧸ A^m) < h(G)` for the infinite normal subgroup `A^m`, that is `h(G ⧸ N) < h(G)` when `N` is infinite. Both follow from additivity and "`h = 0` exactly for finite groups"; state the one §4.5 uses, or both.

## N01 — The Dependencies of Layer 12 write "FuchsianOrbifolds Layer 2 and §4.5" (line 1370), and this roadmap has a §4.5 of its own. Name the roadmap again: "FuchsianOrbifolds Layer 2 and FuchsianOrbifolds §4.5".

## N02 — Conventions (line 85) call the profinite topology "a type synonym's topology". No type synonym is introduced: `profiniteTopology G` is a `TopologicalSpace G` on `G` itself, used through `IsClosed[profiniteTopology G]`. "A definition, never an instance", as the Lean docstring says, would match.

## N03 — Targets still without a source locator: §5.1, Layer 11 (Haglund 2008 is "not consulted"), §§12.1–12.4 and §12.6; Gruenberg is credited in §8.2 with no entry under References. A theorem or section number where a source states the result would let a reader check it.

## N04 — Five open roadmaps now cite this one (RelativelyHyperbolicGroupsAndDehnFilling, RightAngledArtinGroupsAndSpecialCubeComplexes, CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial, VirtualPropertiesOfThreeManifoldGroups); Downstream consumers and the "Not treated here" paragraph describe their subjects without naming them. Naming them would let a reader find where QCERF, RFRS and the 3-manifold assembly live; the text is true as it stands.

## Previous findings

- R01 (the "Moreover" clause of §9.2): repaired. The text now reads "every `N ∈ 𝒩_v` contains `K ∩ A_v` for some finite-index normal `K ⊴ G`, so the topology `G` induces on `A_v` is at least as fine as the one with the `N ∈ 𝒩_v` as a basis at `1`", and the counterexample `𝒩_v = {2ᵏℤ}` is a Check.
- R02 (second Check of §5.2): repaired. "Finite generation of `N` is needed", with the index-2 subgroup `K` of the kernel of `F₂ → ℤ` shown non-separable; recomputed below.
- R03 (three statable headlines absent): repaired. `inducesFullProfiniteTopology_iff_injective`, `exists_finiteIndex_isFreeGroup_π₁Tree` and `hempel_criterion` are stated and elaborate; the last includes separability of the vertex groups.
- R04 (Layer 2 example): repaired. "RF quotient `ℤ`".
- C01: repaired (no roadmap is named that did not exist; see N04 for what has changed since). C02: repaired (`IsLERF`, `IsPolycyclic`, `IsVirtuallyPolycyclic`; Hirsch length and virtually free in prose). C03: repaired ("this clause is proved here"). C04: repaired ("the vertex-group clauses of the efficiency of WZ Definition 1.7"). C05: repaired. C06: repaired in the description.
- N01: repaired (no pull-request number left). N02: partly (§§4.1, 4.5 now cite MMP §1; see N03). N03: repaired (the quotation is gone). N04: repaired (`Group.IsSolvable`).

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.2 `isSeparable_iff_forall_exists_finiteIndex` | `ℤ ≤ ℚ`; `⟨s⟩ ≤ D_∞` | `ℚ`: only finite-index subgroup `ℚ ∋ 1/2`; `D_∞`: `r^k s ∉` image of `⟨s⟩` in `D_2n`, `n ∤ k` | holds | none |
| 1.2 `isSeparable_iff_map_mk`; Minasyan Lemma 2.4 | `N ≤ H ≤ K`; `A = H ⊔ a_iH` | `K ⊇ N`, image separates `gN`; `L = HN`, `a_i ∉ HN` gives `A ∩ L = H` | holds | none |
| 1.3 RF, `finite_setOf_index_eq` | `ℚ`; `ℤ`, `n = 3`; `n = 0` | `{0}` not closed in `ℚ`; `{3ℤ}`; index `0` means infinite index, excluded | holds | none |
| 1.5 `IsLERF.subgroup` | `K ∩ A` | `a ∉ K ⇒ a ∉ K ∩ A`, index of `K ∩ A` in `A` at most `[G:K]` | holds | none |
| 1.6 `inducesFullProfiniteTopology_iff_injective` | `H = ⊥`; `ℤ ≤ ℚ`; `⟨a⟩ ≤ BS(1,2)` | trivial both sides; `ℚ ∩ ℤ ⊄ 2ℤ` and `ℤ̂ → 1` not injective; `G' ∩ ⟨a⟩ = ⟨a^d⟩`, `d` odd, kernel `ℤ₂` | holds | none |
| 2.2 `isSeparable_iff_subgroupOf`; Layer 2 example | `G₀ = 2ℤ × ℤ`, `H = ⟨(1,0)⟩` | `H ∩ G₀ = 2ℤ × 0`, quotient `(2a, b) ↦ b` is `ℤ` | holds | none |
| 3.1 finite-index ideals | `A = 0`; `ℤ`; `ℚ` | zero ring: only ideal `A`, intersection `0`; `⋂ nℤ = 0`; `ℚ` not finite type, only ideal `ℚ` | holds | none |
| 3.2 `residuallyFinite_of_fg_GL` | `BS(1,2) ≤ GL₂(ℤ[1/2])`; zero ring | `t a t⁻¹ = [[1,2],[0,1]] = a²`; `GL` over `0` trivial | holds | none |
| 3.3 `exists_torsionFree_of_fg_GL`, PSL route | `Γ(3)`; `λ̄ⁿ = 1` | `|SL(2,𝔽₃)| = 24`, `−1 ∉ Γ(3)`; `λ^(2n) = 1 ⇒ λ = 1` | holds | C01 (pointer) |
| 4.1 `IsPolycyclic`, `isPolycyclic_iff` | `n = 0`; `BS(1,2)`; `A₅` | `⊥ = ⊤`, trivial group; `ℤ[1/2]` not f.g.; `A₅` not solvable, virtually polycyclic through `1` | holds | none |
| 4.2 Hirsch length | Heisenberg; `G ⧸ A^m` | `1 + 2 = 3`; `h(G) = h(A^m) + h(G ⧸ A^m)`, `h(A^m) ≥ 1` | holds | C02 (label) |
| 4.4 class-2 power map | `N = 2|[C,C]|` | `N(N−1)/2 = |[C,C]|(N−1)`, so `[y,x]^(N(N−1)/2) = 1`; `[x^N, y^N] = [x,y]^(N²) = 1` | holds | none |
| 4.5 `isLERF_of_isVirtuallyPolycyclic` | `ha ∈ HA^m`; `BS(1,2)` control | `a ∈ (H∩A)A^m` all `m` ⇒ `a ∈ H∩A`; `x = t⁻¹at`, `x² = a`, `x̄` odd order ⇒ `x̄ ∈ ⟨ā⟩` | holds | none |
| 5.2 `isSeparable_of_le_fiber`, second Check | `N = ker(F₂ → ℤ)`, `K = ker(b₀ ↦ 1)` | `L ∩ N = K`; `aⁿKa⁻ⁿ = ker(b_n ↦ 1)`; `b_n ∈ K ∖ aⁿKa⁻ⁿ`: contradiction | holds; Check now true | none |
| 5.3 `residuallyFinite_of_metabelian` | lamplighter; `ℚ` | `A` f.g. over `ℤ[Q]`, `G ⧸ B` finite-by-abelian; `ℚ` not f.g., not RF | holds | none |
| 6.1–6.2 `IsVirtualRetract.isSeparable`, `HasLR`, `HasVRC` | Heisenberg centre | `[x^p, y^q] = z^(pq)`, `ρ` kills commutators: no retraction onto `⟨z⟩` | holds | none |
| 7.1 `exists_finiteIndex_freeFactor` | `⟨a²⟩`, `S = {a}`; `⟨a, bab⁻¹⟩` | `F' = ⟨a², b, aba⁻¹⟩`, index 2, rank `3 = 2·1 + 1`; `⟨a, bab⁻¹, b²⟩` index 2 | holds | none |
| 8.2 `isLERF_coprod`, route | `G = ℤ/2 ∗ ℤ`, `H = ⟨bab⁻¹⟩`, `w = b` | `A ∩ w⁻¹Hw = ⟨a⟩`, `a ∉ H`; `H ∩ wAw⁻¹ = H` is the stabilizer of `wA` | theorem holds; sentence false | R01 |
| 8.2 `residuallyFinite_coprod` | `H = 1` | stabilizers `A ∩ w⁻¹w = 1`, only RF of factors used | holds | none |
| 9.1 `exists_finiteIndex_isFreeGroup_π₁Tree` | `ℤ/4 ∗_{ℤ/2} ℤ/6` | `n = 24`, free `ℤ/2`-actions on 24 points isomorphic; kernel meets vertex conjugates trivially | holds | none |
| 9.2 `hempel_criterion` | one vertex `ℤ`, `𝒩 = {2ᵏℤ}`; double of `BS(1,2)` over `⟨a⟩` | (H1)–(H3) hold, `G = ℤ` RF, `3ℤ` open, no `2ᵏℤ` inside; `φ(x) = φ(a)^((m+1)/2) = φ(x̄)`, `x x̄⁻¹` dies | holds; Lean `α e = ω (rev e)` covers both ends | none |
| 9.3 `residuallyFinite_pushoutI` | `ι = ∅`; HNN over finite `C` | pushout is `H`, finite; families with `N ∩ C = 1`: `α⁻¹(M) = 1 = ω⁻¹(M)` | holds | none |
| 9.4 `residuallyFinite_pushoutI_int` | quasi-potency; (H3) | order of `h` in `P ⧸ mB₀` is `n·m/gcd(m,e)`, `m = ke` gives `kn`; `M_A ∩ ⟨c⟩ = ⟨c^t⟩`, `t = pqn_An_B` | holds | none |
| 10.2 `isSeparable_iff_scott` | unbased `f`; `⟨a⟩ ≤ BS(1,2)` | `f(b) = y`: `H ≤ Stab y`, a conjugate of `K`, `g ∉` it; lift of `t⁻¹at` closes in every `X_K` | holds both ways | none |
| 11.1 `IsWallConvex` | `ℤ/2 × ℤ/2`; `E = ∅` | half-spaces `{s₁, s₁s₂}`, `{1, s₂}`, `{s₂, s₁s₂}`, `{1, s₁}`: 11 intersections; `∅` convex iff a reflection exists | holds | none |
| 11.2 folding | path of `k` chambers | `k = 2`: `(12)`, order 2; `k = 3`: `(12)(23)`, order 3 ∤ 2 only if `m = 3` | holds | none |
| 11.3 `exists_finiteIndex_of_isWallConvex`, `isVirtualRetract_of_isWallConvex` | `D_∞`, `H = ⟨s₁⟩`, `E = {s₂, 1, s₁, s₁s₂}` | `|H\E| = 2`; `s₁` fixes both classes, `s₂` swaps; `K = ⟨s₁, s₂s₁s₂⟩`, `s₂ ∉ K` | holds | none |
| 12.1 surface groups | octagon; parabolic displacement | `6π − 8·π/4 = 4π = 4π(g−1)`, `g = 2`; minimum over `K` of finitely many conjugates is positive | holds | none |
| 12.2 pentagon group | `Q = P ∪ r₁P`; presentation of `W₅⁺` | `4π − 6·π/2 = π = 2·π/2`; relators `y₀², y₂², (y₃⁻¹y₂)², (y₃⁻¹y₄)², (y₄⁻¹y₀)²` on both sides | holds | none |
| 12.3 wall separation | `D(R) = 2R + λ + 2 log(1/κ)` | `2s > D(R)` gives `e^(R−s) < κe^(−λ/2)` and `e^s > e^(λ/2)/κ` | holds | none |
| 12.4 `isLERF_pentagon`, `hasLR_pentagon` | `H` finite; `H` infinite, `F = {1, g}` | `N ∩ H = 1`, `hn ↦ h`; `E ⊇ H ∪ Hg`, §11.3 | holds | none |
| 12.5 `isLERF_*`, `hasLR_*` | `K₅`; `K'`; `g = 0, 1, 2`; `m ≥ 1` | index 8, covolume `8·π/2 = 4π`, `g = 2`; `4 − 10 + 5 = −1`, `s₀s₁s₄ ↦ 0`; Klein `x ↦ g^(ε(x)/m)`; free | holds | none |
| 12.6 `isLERF_of_fg_fuchsian` | elementary; `Γ(2)/±1`; boundary stabilizers | `0, 1, 2` limit points: finite, `ℤ`, virtually `ℤ`; free of rank 2; a rotation by `π` on a boundary geodesic would swap its sides | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | BallQuotientsAndComplexHyperbolicLattices §6.3 | main | yes | characteristic 0 gives `Λ′` torsion-free and normal; the characteristic-`p` group is its fifth Check (C01) |
| 7.1 | FreeGroupsAndLimitGroups §§2.7, 2.8, 2.11 | main | yes | Stallings correspondence, bases, finite index |
| 7.2 | FreeGroupsAndLimitGroups §6.2 | main | yes | surface groups with boundary are free |
| 8.2 | FreeGroupsAndLimitGroups §§4.5, 4.7, 4.11 | main | yes | Kurosh applies to `H ∩ wAw⁻¹` (R01) |
| 9.1 | FreeGroupsAndLimitGroups §§4.2, 4.7, 4.8 | main | yes | `π₁`, Bass–Serre tree, structure theorem |
| 9.2 | FreeGroupsAndLimitGroups §4.3 | main | yes | normal form theorem |
| 9.3 | FreeGroupsAndLimitGroups §§4.5, 4.8, 4.11 | main | yes | one-edge cases, structure theorem, Kurosh |
| 12.1 | FuchsianOrbifolds §§2.1, 2.3, 2.4, 4.5; FreeGroupsAndLimitGroups §§6.0a, 6.0c, 6.1a | main | yes | Dirichlet polygon presentation; surface models |
| 12.2 | FuchsianOrbifolds §§2.2–2.3 | main | yes | side pairings, Poincaré's theorem |
| 12.3 | FuchsianOrbifoldsPartII §§0.1–0.3 | main | yes | §0.3 assumes discrete, nonelementary, finitely generated: the `|Λ| > 2` case |
| 12.5 | FreeGroupsAndLimitGroups §§6.0a, 6.1a, 6.4; FuchsianOrbifolds §2.4 | main | yes | §6.4: `χ′ = nχ`, orientable when `Σ` is; the route supplies orientability otherwise |
| 12.6 | FuchsianOrbifolds §§2.3, 2.4; FuchsianOrbifoldsPartII §§0.1, 0.3, 3.1 | main | yes | §3.1 wants boundary geodesics without cone points; true for nonelementary `Γ` |
| Scope | AdelicAlgebraicGroups §4.3; FreeGroupsAndLimitGroups §§5.3, 8.1 | main | yes | deferrals |
| Scope | PolyhedralAndCubicalComplexesDictionary §9.4 | open head | yes | special groups |

- Source locators checked against the text: 31 (Minasyan Definitions 1.1, 1.2, Lemmas 2.2–2.4, Remark 3.1, Lemma 3.2, Lemma 5.1, Corollary 5.3, Definition 8.1, Lemma 8.2, the Rips sentence of §8; Wilton Definition 1.1 and the remark after it, Lemmas 1.2–1.4, Corollary 3.4, Theorem 3.5, Corollary 3.8; MMP §1, Lemma 2.2, Claim 2.3, Corollary 2.4, §5.1, Proposition 5.3; AFW (A.17), (A.20), (C.23), (C.25); WZ Definition 1.7, proof of Theorem 3.7; AGM §5.5). All support the statements as written.
- Library declarations opened at the pins: `TauCeti.GraphOfGroups` (`ω`, `α e = ω (rev e)`), `π₁Tree`, `π₁Tree.of`, `π₁Tree.lift` (`TauCeti/GroupTheory/GraphOfGroups/Basic.lean`, `Presentation.lean`), `SerreGraph.SpanningTree` (`TauCeti/Combinatorics/Graph/Serre/SpanningTree.lean`), `Group.ResiduallyFinite` and its 3 instances (`Mathlib/GroupTheory/ResiduallyFinite.lean`), `Group.ResiduallyFinite.injective_of_surjective`. Neither pin has a LERF, polycyclic, separability or virtual-retract declaration.
- Cross-roadmap citations resolved: 33 section ids across 6 roadmaps (table above), all present at main b5b363c or at the open head. Dependency check: `depcheck: 45 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. The citation-sign check reports 0 problems.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (37 sorried theorems). `#check` of `hempel_criterion`, `exists_finiteIndex_isFreeGroup_π₁Tree`, `isSeparable_iff_scott` and `isSeparable_of_le_fiber` agrees with the README statements; the worker's elaborated signatures show no lost binder. One-tactic probes (`infer_instance`, `simp` with the definitions, `rfl`) close none of the 8 tried (`IsLERF.subgroup`, `residuallyFinite_iff_isSeparable_bot`, `residuallyFinite_of_finiteIndex`, `residuallyFinite_coprod`, `inducesFullProfiniteTopology_iff_injective`, `isLERF_pentagon`, `isPolycyclic_of_isNilpotent`, `isLERF_freeGroup`).
- Downstream use: closed and bordered surface groups are LERF with (LR) (SeifertFiberedSpaces; README Downstream consumers), 5 clauses: surface group → Tau Ceti `TauCeti.SurfaceGroup.Orientable`, `Nonorientable`; finitely generated → Mathlib `Subgroup.FG`; finite index → Mathlib `Subgroup.FiniteIndex`; virtual retract → §6.1 `IsVirtualRetract`; LERF → §1.5 `IsLERF`. Lean: `isLERF_orientable`, `hasLR_orientable` and the nonorientable pair.
- Downstream use: Hempel's criterion (README summary, §9.2), 7 clauses: graph of groups → Tau Ceti `TauCeti.GraphOfGroups`; finite connected graph → `Finite Γ.V`, `Finite Γ.E`, `SerreGraph.SpanningTree`; `π₁` → `π₁Tree`; families (H1) → Mathlib `Subgroup.Normal`, `FiniteIndex`, `⨅`; (H2) → `GraphOfGroups.α`; (H3) → `α`, `ω` with `comap`; RF and vertex separability → Mathlib `Group.ResiduallyFinite`, §1.2 `Subgroup.IsSeparable`, `π₁Tree.of`. Lean: `hempel_criterion`.
- Downstream use: virtual-fibre separability (MMP §5.1; README §5.2), 6 clauses: `G₀` finite index → Mathlib; `N ⊴ G₀` finitely generated → Mathlib `subgroupOf`, `Normal`, `FG`; quotient virtually polycyclic → §4.1 `IsVirtuallyPolycyclic`; `K` finite index in `N` → Mathlib; separable → §1.2. Lean: `isSeparable_of_le_fiber`.
- Headlines: every headline bullet of the summary has its statement in `Suggested.lean`; the module docstring names none as not statable, and none is missing.

Overlap check: read SeifertFiberedSpaces, RightAngledArtinGroupsAndSpecialCubeComplexes, VirtualPropertiesOfThreeManifoldGroups, CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial, RelativelyHyperbolicGroupsAndDehnFilling, FreeGroupsAndLimitGroups, FuchsianOrbifolds and GraphsOfSpaces; nothing shared. The profinite topology, separability, LERF and virtual retracts are owned here; the six open roadmaps cite this roadmap by section and copy its definitions into their own namespaces. Four of them also declare the root-namespace name `Subgroup.IsSeparable` that this roadmap's `Suggested.lean` declares: that is for their reviews, this roadmap being the owner and earlier.

Source independence: 31 passages compared with 6 sources, none shared beyond statements the mathematics forces (the equivalences of MMP Lemma 2.2, the definition of AFW (A.20)); largest share Wilton, 19 of about 88 source mentions (Minasyan 18); contents compared with Wilton's sections 1–3 and Minasyan's 12 sections: independent (Layers 1, 6, 7, 8 and §9.4 draw on them, in the roadmap's own order).

Research link: Scott's criterion and finite-index transfer are the separability inputs of Agol–Groves–Manning 2016 (§5.5) and Manning–Martínez-Pedroza 2010 (Corollary 2.4, §5.1); Layers 6 and 9 serve Minasyan 2021 and Wilton–Zalesskii 2010 (Theorem 3.7); Layers 7–8 are what Wilton 2007 builds on. Rests on the README and the sources read.

Scope: mainstream mathematics — Wilton, Proc. LMS 95 (2007); Minasyan, IMRN 2021; Manning–Martínez-Pedroza, Pacific J. Math. 244 (2010); Wilton–Zalesskii, Geom. Dedicata 147 (2010); Agol–Groves–Manning, Forum Math. Pi 4 (2016); Scott, J. LMS 17 (1978). Venues as verified in the previous round (Crossref, arXiv); kim-em authors none.

## Not verifiable

- Scott 1978, Lemma 1.4 and the surface theorem: J. London Math. Soc., paywalled; read only through Wilton Lemma 1.3 and Corollary 3.8, AGM §5.5 and AFW (C.23).
- Serre, *Trees*, II.2.6 Proposition 11; Wehrfritz, Theorem 4.3; Segal, Chapter 1; Hatcher, Proposition A.4: books, no open copy looked for. Wehrfritz Theorem 4.3 is cited for the same fact at AFW (C.25).
- Hempel 1987; Malcev 1940 and 1958; P. Hall 1959; Baumslag 1963; Baumslag–Tretkoff 1978; Haglund 2008; Brunner–Burns–Solitar 1984; M. Hall 1949; Burns 1971; Romanovskii 1969: the README marks them not consulted or cited through other sources; not fetched.
- AFW item numbers and Wilton's numbering in the published editions: only the arXiv versions (1205.0202v3, math/0511414v1) were read.

## Source issues

- none

## For the human reviewers

- none
