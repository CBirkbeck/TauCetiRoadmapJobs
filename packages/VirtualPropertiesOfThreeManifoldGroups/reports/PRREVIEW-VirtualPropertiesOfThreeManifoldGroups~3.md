# Review of VirtualPropertiesOfThreeManifoldGroups (pull request #7251 at 011854a)
**Verdict:** needs changes

**Summary.** Changes are needed for two findings. First, two sentences of §1.3 about spaces that fibre over the circle are false for the pinned predicate `TauCeti.FibersOverCircle`, whose fibre may be any nonempty space: `ℝ³` satisfies it, and its fundamental group is trivial. Second, 86 citations on the `*Needs:*` lines name roadmaps that are still open pull requests, so the needs cannot be scheduled until those merge. Both findings of the previous round that could be repaired in this folder are repaired, and the two deferred ones stand. There are also two small corrections and one format note, none blocking, and one point for a human to decide.

## R01 (P2) — Two sentences of §1.3 are false for the pinned `TauCeti.FibersOverCircle`: `ℝ³` fibres over the circle in that sense, and its `π₁` does not surject onto `ℤ`

An implementer cannot prove the first two statements of §1.3 as written. The Conventions (lines 60–62) fix "fibring over the circle" as `TauCeti.FibersOverCircle` and "virtually fibred" as `TauCeti.IsVirtuallyFibered`. §1.3 then says, with no hypothesis on the space, "a space that fibres over the circle has `π₁` surjecting onto `ℤ`" (line 199) and "a virtually fibred `M` has `vb₁(M) ≥ 1`" (line 203).

At the pin, `TauCeti.MappingTorusPresentation` (`TauCeti/Topology/MappingTorus/Basic.lean`) asks only for a nonempty fibre type with a topology, a self-homeomorphism, and a homeomorphism to `MappingTorus φ = (F × ℝ)/ℤ`, with `n` acting by `(x, t) ↦ (φⁿ x, t + n)`. Take `F = X × ℤ` and `φ(x, k) = (x, k + 1)`. The map `((x, k), t) ↦ (x, t − k)` is continuous, open and surjective, and its fibres are the orbits, so the mapping torus is `X × ℝ`. With `X = ℝ²` this gives `FibersOverCircle ℝ³`, and `IsVirtuallyFibered ℝ³` through the identity cover, while `π₁(ℝ³) = 1` and `vb₁ = 0`. The same holds for `ℍ³` and for `S² × ℝ`. The first sentence is consumed from GeometricTopology §7.4, which states it on main in the same unrestricted form; that text is outside this pull request, but the sentence is repeated here and the second one is this roadmap's own.

The same looseness leaves a step of the second item of §1.3, and so of §3.3, without a provider. "A fibre with finite `π₁` would be `S²` or `ℝP²`" needs the fibre of a presentation of a closed 3-manifold to be a closed surface. The predicate does not say so, GeometricTopology §7.4 assumes it ("with fibre a closed connected surface"), and VirtualFibering §2.1 proves it only for a fibration given as a bundle map.

The smallest change is to add the hypothesis. For compact connected `M` both sentences are true: if the image of `π₁(M) → π₁(S¹)` were trivial, the projection would lift to a map `M → ℝ` that is unbounded along each line `{x} × ℝ`. So state the two sentences for compact `M`. For the Haken step there are two options. One is to add, as an item of §1.3 with a source, that a mapping torus presentation of a closed 3-manifold has a closed surface with finitely many components as fibre. The other avoids the fibre: a fibred finite cover has `b₁ ≥ 1`, so does its orientable cover, and a closed orientable irreducible 3-manifold with infinite `H₁` is Haken by GeometricTopology §8.3, which §8.1 already uses. The headline theorems are not affected: for a finite-volume hyperbolic manifold a product `F₀ × ℝ` is excluded, its group being neither free nor a closed surface group.

## R02 (P2) — 86 citations on the `*Needs:*` lines name roadmaps that are not on main, so the section-by-section needs cannot be resolved

The project schedules work from the `*Needs:*` lines, and its check of them resolves a roadmap's name only against the roadmaps in the tree. Run on this head it reports 86 unresolved citations, every one of the form "no roadmap has that name". They fall on twelve suppliers: RelativelyHyperbolicGroupsAndDehnFilling (24), ResidualFinitenessAndSubgroupSeparability (16), GeometricallyFiniteKleinianGroups (12), RightAngledArtinGroupsAndSpecialCubeComplexes (10), GeometrizationAndItsConsequences, SurfaceSubgroupsOfHyperbolicThreeManifolds and VirtualFibering (5 each), TamenessAndTheCoveringTheorem (3), CubulatedHyperbolicGroupsAreVirtuallySpecial and GromovHyperbolicGroups (2 each), GeometricConvergenceOfHyperbolicManifolds and SeifertFiberedSpaces (1 each). The citations of CATZeroCubeComplexes (§§2.4, 3.1, 7.1) are in the same state, although the check does not report them. PolyhedralAndCubicalComplexesDictionary is cited only in the Conventions.

Every cited section exists at the head of its open pull request and states what is used (table under "Verified sound"), and the dependency check finds no upward or cyclic edge. So nothing is wrong with the mathematics of the citations; they resolve as soon as the suppliers are on main.

There are two repairs. For a roadmap whose whole purpose is to assemble these fourteen suppliers, the natural one is to wait: once they merge, the lines resolve with no change to the text. The other is to state in this roadmap what is used from each open supplier, in sections of its own that say where each belongs, as §2.4 already does for one theorem. That would be a large addition here and is sensible only if this roadmap must merge before its suppliers.

## Deferred findings

- D01 — stands
- D02 — stands

## C01 — `isLERF_of_cocompact` is the special case of `isLERF_of_isCofiniteKleinian` in the same file, so as a target it asks for nothing more

In `Suggested.lean`, `exact isLERF_of_isCofiniteKleinian Γ hΓ` closes `isLERF_of_cocompact` (line 230); the hypothesis `hpar` is not used. The README needs the cocompact case first, since §5.2 rests on §3.4, so the statement has a place in the plan. In the Lean file, either say in its docstring that it is the cocompact step of the route to the lattice theorem, or leave it to the README.

## C02 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.GT"`. The roadmap is topology, and its neighbours on main (GeometricTopology, GraphManifolds) carry `core = true` after the topic. Without the key, workers that pick core roadmaps pass this one over.

## N01 — The Summary's third headline is stated in Lean for lattices only

The Summary claims virtual compact specialness, linearity, largeness and virtual RFRS for `π₁` of every finite-volume hyperbolic 3-manifold; `Suggested.lean` states them for lattices in `PSL(2, ℂ)` and states only LERF and infinite `vb₁` for `FundamentalGroup M x`. The remaining four conclusions would fit the same Layer 8 signature if the manifold form is wanted.

## Earlier findings

- R01 — not repaired: deferred (D01)
- R02 — not repaired: deferred (D02)
- R03 — repaired: `_root_.Subgroup.IsSeparable` is gone; "Its subgroup predicate `Subgroup.IsSeparable` is not copied, since that name lies outside this file's namespace", and `IsLERF` uses `IsSeparable (H : Set G)`.
- R04 — repaired: `isLERF_fundamentalGroup_of_isFiniteVolumeHyperbolic` and `hasInfiniteVirtualBettiNumber_fundamentalGroup_of_isFiniteVolumeHyperbolic` stand under Layer 8 and elaborate; 8.1 names both.
- C01, C02 — repaired: the two declarations are removed; 5.2 and 6.1 keep the "Deduce" sentences.
- C03 — repaired: "Morgan–Tian, proof of Claim 18.8" in 4.1 and in the supplier contracts.
- C04 — repaired: HW09 is expanded under Conventions and listed in References.
- C05 — repaired: "Downstream consumers" lists GeometricTopology §7.4 only.
- N01–N05 — repaired: the code span of 5.1 is on one line; no roadmap module is imported; no pull-request number remains in a docstring; every declaration is named in the README; the twelve works are in References.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `vb₁`, largeness | Klein bottle group; integer Heisenberg group; `F₂`; trivial group | `b₁ = 1`, `vb₁ = 2`; Heisenberg lattices have abelianisation of rank `3 − 1 = 2`; trivial group: `vb₁ = 0` | Checks true | none |
| 1.1 `IsLarge.hasInfiniteVirtualBettiNumber`, `IsLarge.subgroup` | `n = 0`; `F₂`; one-tactic `simp` | `ℤ⁰` trivial; index-`k` subgroup of `F₂` has rank `k + 1`; `simp` leaves both goals open | true, not padding | none |
| 1.3 fibrations and `π₁` | `M = ℝ³` with fibre `ℝ² × ℤ`, shift | mapping torus `≅ ℝ² × ℝ`; `π₁ = 1`, `vb₁ = 0`; for compact `M` the lift argument gives a surjection onto `ℤ` | false without compactness | R01 |
| 1.3 interior of a fibred compact manifold | figure-eight knot exterior | boundary of `F × ℝ` is `B × ℝ`, invariant; interior is the mapping torus of `F ∖ B` | true | none |
| 2.1 quotients | figure-eight knot; `PSL(2, ℤ[i])` | index 12 in `PSL(2, 𝒪₋₃)`, one cusp `ℤ²`; `ℤ[i]` group has torsion | Checks true | none |
| 2.4 HW14 Theorem 7.10 (1) | HW14 text; `P = ∅` | conclusion (1) reads `C = GK* ∪ ⋃ G C*(P)` with the same isolation clause; `U*` is Definition 7.4 (4) | matches | none (D01) |
| 3.1 virtual retracts | fibre `K ⊴ Γ₀` | retraction gives `N ≅ ℤ` normal with `N ∩ K = 1`, so `ℤ × K ⊇ ℤ²`: contradiction | Check true | none |
| 3.2 `virtual_fibering_conjecture` | Weeks manifold; `Σ₂ × S¹`; `simp` | Weeks `b₁ = 0`; closed case: compact fibre, honest fibration; `simp` only unfolds | true | none |
| 3.3 `virtual_haken_conjecture` | fibred closed cover | Haken via the fibre needs it to be a closed surface; via `b₁ ≥ 1` and GeometricTopology §8.3 it does not | true; route step unowned | R01 |
| 3.4 `isLERF_of_cocompact` | `exact isLERF_of_isCofiniteKleinian Γ hΓ` | closes, `hpar` unused; `F₂ × F₂ ⊇ ℤ²` | true, subsumed | C01 |
| 4.1 torsion-free, irreducible | `ℤ/p ≤ π₁`; `ℝP² × S¹` | `H_{2k+1}(ℤ/p) = ℤ/p`, while `H_i = 0` for `i > 3` (Hatcher 3.27, 3.29); `π₂(ℝP² × S¹) = ℤ` | true | none |
| 4.2 `agol_virtually_haken_of_aspherical` | `S³`, `ℝP³`, `S² × S¹`; Nil; `Σ(2,3,7)`; `K × S¹` | first three not aspherical; Nil `b₁ = 2`; `(2,3,7)` kernel has genus 3, `b₁ ≥ 6`; `T³` cover | true | none |
| 5.2 `isLERF_of_isCofiniteKleinian` | `Q = ⟨μ⟩`, `g = λ`, `N = ⟨λμᵏ⟩`; `simp` | `π(λ) = π(μ⁻ᵏ) ∈ π(Q)`; MMP 5.3 as stated; `simp` leaves closedness open | true | none |
| 5.2 `isSeparable_of_isGeometricallyFinite` | `exact` with LERF and `infer_instance` | fails: `(H.subgroupOf Γ).FG` is not found, it is 2.2's content | not padding | none |
| 6.1 `isLERF_of_fg_kleinian` | `Λ₁ ∗ Λ₂`; Agol's statement | `cd = 3`, a non-compact quotient has `cd ≤ 2`, a closed one is freely indecomposable; Agol omits "finitely generated" | true as stated here | source issue |
| 7.1 cubulation | three slopes; one slope; CF 1.3, 8.1, 8.3 | three directions give `ℝ³` with `ℤ²` not cocompact; CF 8.3 requires exactly two slopes | Checks true | none |
| 7.2 wide fillings | GM21 Definitions 3.1–3.3, Example 4.8; full `H` | `N ≤ B`, `bs ∈ N` gives `s = b⁻¹(bs) ∈ B`; induced `D` are infinite, so finite index | true | none |
| 7.3 double cosets | `Q₁ = Q₂ = P_i`; GM21 Proposition 6.2 | `P_i P_i = P_i`; statement has free abelian `P`, finite `S`, `F`, as here | true | none |
| 7.4 `isVirtuallyConvexInRAAG_of_isCofiniteKleinian` | largeness by filling; `ℤ²` | preimage of a finite-index subgroup has finite index and surjects onto `F₂`; `ℤ²` special, not hyperbolic | true | none |
| 7.5 `isVirtuallyFibered_of_isFiniteVolumeHyperbolic` | incomplete open ball in `ℍ³`; `F₀ × ℝ` | `HyperbolicMetric` has a `complete` field, so the ball is excluded; a lattice is not a surface group | true | none |
| 8.1 Q15, Q17 manifold forms | trivial `π₁`; non-orientable `M` | completeness excludes simply connected finite-volume examples; index-2 `π₁(M′)` is a lattice | true | none |
| 8.2 summary | `N` with a torus decomposition | 4.2 gives Haken cover in the torus case, no `b₁`; statement claims only virtually Haken | consistent | none |
| `metadata.toml` | topic, core key | `topic = "math.GT"`, no `core` line | key missing | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ResidualFinitenessAndSubgroupSeparability §§1.5, 2.2 | yes (open head) | yes | LERF of subgroups; finite index |
| 1.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §§4.1, 4.4, 4.6, 8.3 | yes (open head) | yes | covers, convex subgroups, linearity, RFRS |
| 1.1 | GromovHyperbolicGroups §5.1 | yes (open head) | yes | quasi-isometry invariance |
| 1.1 | FreeGroupsAndLimitGroups §2.11 | main | yes | Schreier formula |
| 1.2, 4.2 | DifferentialGeometry Layer 2 | main | yes | orientation double cover |
| 1.3, 4.2 | GeometricTopology §7.4 | main | partly | unrestricted `π₁ ↠ ℤ`; surface fibre assumed (R01) |
| 1.3 | VirtualFibering §2.1 | yes (open head) | yes | bundle map gives a presentation |
| 2.1 | GeometricTopology §§7.1, 7.3 | main | yes | quotients; cusps |
| 2.1 | GeometricallyFiniteKleinianGroups §§2.4, 4.4 | yes (open head) | yes | loxodromic fixed points; lattices |
| 2.1, 4.1, 4.2 | GeometrizationAndItsConsequences §§1.3, 2.2, 3.5 | yes (open head) | yes | cores; Poincaré; hyperbolization |
| 2.2 | GeometricallyFiniteKleinianGroups §§4.3, 4.4, 5.2, 5.3, 5.4 | yes (open head) | yes | §5.4 leaves the last step here (D02) |
| 2.2 | RelativelyHyperbolicGroupsAndDehnFilling §§5.1, 6.1, 6.2 | yes (open head) | yes | undistortion; QC-1; slender, intersections |
| 2.3 | CubulatedHyperbolicGroupsAreVirtuallySpecial §4.1 | yes (open head) | yes | Hruska 10.5, full case, `G` finitely generated |
| 2.3 | RelativelyHyperbolicGroupsAndDehnFilling §§5.2, 6.2, 6.3 | yes (open head) | yes | |
| 2.3 | GromovHyperbolicGroups §8.1 | yes (open head) | yes | quasiconvex = undistorted |
| 2.4 | RelativelyHyperbolicGroupsAndDehnFilling §§2.1, 6.1, 6.2, 7.2 | yes (open head) | yes | §7.2's route names HW09 Proposition 1.3 |
| 2.4 | CATZeroCubeComplexes §§6.2, 8.1 | yes (open head) | yes | dual complex; `H`-walls |
| 3.1 | CubulatedHyperbolicGroupsAreVirtuallySpecial §14.1 | yes (open head) | yes | torsion allowed; GF subgroups separable |
| 3.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §§4.2, 5.3, 7.5 | yes (open head) | yes | |
| 3.1 | CATZeroCubeComplexes §9.4; GeometricallyFiniteKleinianGroups §5.2 | yes (open heads) | yes | |
| 3.2, 7.5 | VirtualFibering §§5.4, 6.1 | yes (open head) | yes | §5.4 concludes `TauCeti.IsVirtuallyFibered` for compact `M` |
| 3.4, 5.2 | TamenessAndTheCoveringTheorem §8.2 | yes (open head) | yes | torsion-free lattices |
| 3.4, 5.2, 6.1, 7.4, 8.1 | ResidualFinitenessAndSubgroupSeparability §§1.5, 2.2, 3.3, 5.2, 7.2, 8.2 | yes (open head) | yes | |
| 3.4, 5.1 | GeometricallyFiniteKleinianGroups §4.4 | yes (open head) | yes | |
| 4.1 | SingularRicciFlows §7.2; ClassifyingSpaces §2.1; AlgebraicTopology §§4.7, 6.3 | main | yes | |
| 4.1, 4.2 | GeometricTopology §§1.5, 11.2 | main | yes | |
| 4.2 | SeifertFiberedSpaces §7.2 | yes (open head) | yes | |
| 5.1 | GeometricConvergenceOfHyperbolicManifolds §4.2 | yes (open head) | yes | orbifold fillings |
| 5.2, 7.3 | RelativelyHyperbolicGroupsAndDehnFilling §§8.1, 9.2, 9.3, 11.2 | yes (open head) | yes | |
| 6.1 | TamenessAndTheCoveringTheorem §10.4 | yes (open head) | yes | Grushko factors |
| 7.1 | SurfaceSubgroupsOfHyperbolicThreeManifolds §§7.1, 7.2, 7.3, 11.7, 11.8 | yes (open head) | yes | §11.7 routes through Hruska 1.3 (D02) |
| 7.1 | RelativelyHyperbolicGroupsAndDehnFilling §§6.2, 12.3 | yes (open head) | yes | |
| 7.1 | CATZeroCubeComplexes §§6.2, 7.1, 8.1, 8.2, 9.1 | yes (open head) | yes | §9.1 has HW14 Lemma 7.2 |
| 7.1 | GeometricallyFiniteKleinianGroups §§4.1, 4.3 | yes (open head) | yes | finite-index invariance |
| 7.2 | RelativelyHyperbolicGroupsAndDehnFilling §§1.3, 3.2, 6.1, 6.2, 8.1, 8.2, 9.1 | yes (open head) | yes | |
| 7.2 | ResidualFinitenessAndSubgroupSeparability §1.2 | yes (open head) | yes | |
| 7.4 | RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 7.3, 8.3 | yes (open head) | yes | |
| 8.1 | GraphManifolds §1.2; GeometricTopology §8.3 | main | yes | §8.3 is for orientable `M` |

Downstream use: Agol, Theorem 9.1 (Summary; GeometricTopology §7.4), 9 clauses: compact Hausdorff 3-manifold → Mathlib `ChartedSpace`, `IsManifold`, `CompactSpace`; aspherical → `TauCeti.IsAspherical`; smoothing → GeometricTopology §11.2; orientable cover → 1.2; irreducible, torsion-free → 4.1; torus case → 4.1, GeometricTopology §1.5; Seifert case → SeifertFiberedSpaces §7.2; hyperbolic case → GeometrizationAndItsConsequences §3.5 with 3.3; conclusion → `TauCeti.IsVirtuallyHaken`. Stated in Lean with GeometricTopology's signature; elaborates.

Downstream use: Agol, Theorem 9.2, 5 clauses: closed hyperbolic `M` → `TauCeti.VirtualFiberingConjecture`; virtually RFRS → CubulatedHyperbolicGroupsAreVirtuallySpecial §14.1; fibering criterion → VirtualFibering §5.4; LERF → 3.4; large → CubulatedHyperbolicGroupsAreVirtuallySpecial §14.1. Stated in Lean; elaborates.

Downstream use: lattices and finitely generated Kleinian groups are LERF, 5 clauses: Kleinian → Mathlib `Subgroup`, `DiscreteTopology`; finitely generated → `Group.FG`; LERF → ResidualFinitenessAndSubgroupSeparability §1.5; lattice case → 5.1, 5.2 with RelativelyHyperbolicGroupsAndDehnFilling §§8.1, 9.2, 9.3, 11.2; general case → TamenessAndTheCoveringTheorem §10.4, ResidualFinitenessAndSubgroupSeparability §§7.2, 8.2. Stated in Lean; the manifold form needs `LindelofSpace M` for `TauCeti.IsFiniteVolumeHyperbolic`.

Overlap check: read CubulatedHyperbolicGroupsAreVirtuallySpecial, RelativelyHyperbolicGroupsAndDehnFilling, SurfaceSubgroupsOfHyperbolicThreeManifolds, RightAngledArtinGroupsAndSpecialCubeComplexes, ResidualFinitenessAndSubgroupSeparability, GeometricallyFiniteKleinianGroups (open) and GeometricTopology, GraphManifolds (main); CubicalHierarchiesAndCombination and KleinianGroups were read in the previous round only. HW14 Theorem 7.10 is shared with RelativelyHyperbolicGroupsAndDehnFilling §12.1 (D01); geometrically finite ⇒ relatively quasiconvex with SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7 (D02); Agol's statements are owned by GeometricTopology §7.4 and proved here. A search of all roadmaps for wide fillings, Thurston's Questions 15–18 and Groves–Manning's Theorem A found no other owner.

Dependency check output: `depcheck: 53 roadmaps, 181 edges, 0 problem(s)`.

Section check output: `sections: 86 finding(s)`, all `UNRESOLVED … no roadmap has that name`; no `CYCLE`, `HELD`, `NO-NEEDS` or `UNSECTIONED` line (R02).

- Source locators checked against the text this round: Agol (arXiv v1) Theorems 1.1, 9.1, 9.2, 9.3, Corollaries 1.2, 9.4; MMP Proposition 5.3, Theorems 1.7, 4.4, Corollary 1.5, Definition 1.6; GM21 Theorem A, Corollary B, Definitions 2.9, 3.1–3.3, Propositions 4.5–4.7, 6.2, Lemmas 5.1, 5.2, Example 4.8; CF Corollaries 1.3, 8.2, Theorems 7.3, 8.1, 8.3; HW14 Definitions 3.18, 7.4, Construction 3.21, Remark 3.22, Lemmas 2.8, 3.23, 3.24, 7.2, 7.9, Proposition 7.6, Theorems 7.7, 7.10 with its proof; Hruska Corollaries 1.3, 9.2, 9.5, Theorem 10.5; AFW Corollary 5.5, (C.17); Hatcher Lemma 3.27, Proposition 3.29 (about 50 locators).
- Venues confirmed through Crossref this round: Doc. Math. 18 (2013) 1045–1087; Amer. J. Math. 143 (2021) 95–124; Pacific J. Math. 244, 309–334. Those of Cooper–Futer, Hruska and Hruska–Wise were confirmed in the previous round.
- Library declarations opened at the pins: `TauCeti.HyperbolicMetric` (field `complete`), `TauCeti.IsHyperbolic`, `TauCeti.HyperbolicMetric.HasFiniteVolume`, `TauCeti.IsFiniteVolumeHyperbolic`, `TauCeti.MappingTorus`, `TauCeti.MappingTorus.action_vadd`, `TauCeti.MappingTorusPresentation`, `TauCeti.FibersOverCircle`, `TauCeti.IsVirtuallyFibered`, `TauCeti.FibersOverCircle.isVirtuallyFibered`.
- Cross-roadmap citations resolved: about 100 section citations in 21 roadmaps (14 at open heads, 7 on main); every heading found, and 73 keyword checks of the fact used, with RelativelyHyperbolicGroupsAndDehnFilling §§2.1, 7.2, 8.2, 12.1, GeometricallyFiniteKleinianGroups §§4.3, 5.4, CubulatedHyperbolicGroupsAreVirtuallySpecial §§4.1, 14.1, VirtualFibering §§2.1, 5.4, TamenessAndTheCoveringTheorem §8.2 and GeometricTopology §§7.4, 8.3 read in full.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else. `#check @` of the 11 theorems with binders shows no dropped binder. One-tactic probes close only `isLERF_of_cocompact` (C01).
- Copying: 12 passages compared with 7 sources (statements of Agol 9.1, 9.2, 9.4; MMP 5.3 and its proof; GM21 Definitions 3.1–3.3 and Proposition 6.2; HW14 3.18, 3.21, 7.10 and its proof; CF 1.3; Hruska 1.3); nothing shared beyond what a definition forces.

Source independence: 12 passages compared with 7 sources, none shared; largest shares HW14 and Agol, 16 of about 75 locators each; contents compared with HW14 and GM21: independent. The order 7.2 → 7.3 → 7.4 follows GM21 §§3–6 because the needs force it (7.3 needs 7.2, 7.4 needs 7.3); 7.2 merges three of GM21's sections.

Research link: Layers 3–4 prove Agol's Theorems 9.1 and 9.2 (Agol 2013); Layers 5–6 prove Manning–Martínez-Pedroza 2010, Proposition 5.3 unconditionally and Agol's Corollary 9.4; Layer 7 proves Groves–Manning 2021, Theorem A and Corollary B; Layer 8 answers Thurston's 1982 Questions 15–18 as in Aschenbrenner–Friedl–Wilton, Corollary 5.5. Rests on the README and the sources read.

Scope: mainstream mathematics — headline targets are in Agol, Doc. Math. 18 (2013); Groves–Manning, Amer. J. Math. 143 (2021); Manning–Martínez-Pedroza, Pacific J. Math. 244 (2010); Cooper–Futer, Geom. Topol. 23 (2019); Hruska, Algebr. Geom. Topol. 10 (2010). Venues confirmed through Crossref. No cited author matches the pull request's author.

## Not verifiable

- HW09 (Hruska–Wise, Geom. Topol. 13), Theorem 8.9 and Propositions 1.3 and 7.8: read only through HW14's restatements (Theorem 7.7, Proposition 7.8); whether Proposition 1.3 is the introduction's form of Theorem 8.9 was not checked.
- Wise, Annals of Mathematics Studies 209, Theorem 14.29 and Corollary 14.3: no legal copy; matched through GM21's and Agol's citations of the manuscript.
- Bergeron–Wise, Amer. J. Math. 134, Theorem 5.3: matched only through Agol's Theorem 9.3.
- Morgan–Tian, proof of Claim 18.8; Bing 1954; Moise; Chesebro–DeBlois–Wilton, Theorem 1.3; Burns; Romanovskii; Minasyan: not read this round.
- That the fibre of a mapping torus presentation of a closed 3-manifold is a closed surface: no source was located for it in this round; it is offered in R01 as one of two repairs.

Automatic checks set aside as false positives: the report that the name `IsLarge.hasInfiniteVirtualBettiNumber` is found nowhere in the pinned libraries, since `Suggested.lean` itself declares it and README 1.1 cites that declaration.

## Source issues

- **Gap** in Agol 2013 (arXiv 1204.2810v1) at proof of Corollary 9.4, p. 16: the source says any Kleinian group embeds in a finite-covolume Kleinian group; it should be restricted to finitely generated groups, and holds only factor by factor of a free decomposition; affects the proof.
- **Gap** in Manning–Martínez-Pedroza (arXiv 0811.4001) at proof of Proposition 5.3, pp. 13–14: the source says Theorem 4.4 makes the image of `H` quasiconvex; it should say relatively quasiconvex, then quasiconvex because the peripheral images are virtually cyclic; affects the proof.
- **Misprint** in Manning–Martínez-Pedroza (arXiv 0811.4001) at proof of Proposition 5.3, p. 13: the source says finitely many conjugates of `P_i` meet `H` in a nonempty set; it should say finitely many `H`-conjugacy classes with infinite intersection; affects nothing.
- **Gap** in Groves–Manning (arXiv 1708.07968) at proof of Theorem A, pp. 21–22: the source applies a double-coset theorem for quasiconvex subgroups to images shown only to be relatively quasiconvex; it should add the upgrade through virtually cyclic peripheral images; affects the proof.

## For the human reviewers

- Fourteen suppliers of this roadmap are open pull requests (thirteen by the same author, one other). Whether it waits for them or restates what it uses (R02) is a decision about the order of merging.
