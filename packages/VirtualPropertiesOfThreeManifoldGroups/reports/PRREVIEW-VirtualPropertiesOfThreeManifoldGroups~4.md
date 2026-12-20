# Review of VirtualPropertiesOfThreeManifoldGroups (pull request #7251 at 8b5cc7e)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding: a sentence of the properness step of §7.1 says that finitely many closed-surface walls already give a proper action of a cusped lattice, which is false, since a cusp group `ℤ²` has bounded orbits in the cube complex dual to such walls; the conclusion of §7.1 is not affected and the repair is one sentence. Both findings of the previous round are repaired: §1.3 now carries the compactness hypothesis, and Layer 0 states what the roadmap uses of its open suppliers, so every `*Needs:*` line resolves. There are four small corrections, none blocking, and one point for a human to decide.

## R01 (P2) — §7.1 says the relative boundary criterion "gives finitely many closed-surface walls with a proper action"; closed-surface walls alone never act properly on a cusped lattice

In the properness step of §7.1 (lines 1251–1253) the text reads "It gives finitely many closed-surface walls with a proper action; adding the `2m` cusped walls keeps the action proper, since the number of walls separating `1` from `g` only grows". An implementer who follows this would try to prove properness for the closed-surface walls first, and that statement is false.

Let `H` be a closed quasi-Fuchsian subgroup of the torsion-free lattice `Γ` with a cusp group `P_i ≅ ℤ²` fixing `ξ`, and `Z` the convex hull of `Λ(H)`. `Z/H` is compact, so the image of `ΓZ` in `ℍ³/Γ` is compact and misses a horoball `B` at `ξ`. A translate `gZ` whose wall separates `o` from `p·o`, `p ∈ P_i`, meets the geodesic from `o` to `p·o`; the part of that geodesic outside `B` consists of two end segments of length bounded independently of `p`, and only finitely many translates of `Z` meet a ball of that radius about `o`, and likewise about `p·o`. So the number of walls of finitely many closed quasi-Fuchsian subgroups separating `1` from `p` is bounded on `P_i`, the orbit of a vertex of the dual cube complex under `P_i` is bounded, and the action is not proper. This is the same phenomenon as the Check of 0.7 on walls of one slope, and it is why §2.5 has a peripheral hypothesis at all.

What §2.5 gives is a finite family taken from all the walls it was applied to: finitely many closed-surface walls together with the cusped walls of the `H_{α,i}` and `H_{β,i}` that meet its peripheral hypothesis. The smallest change is to say so: "It gives finitely many closed-surface walls which, together with the `2m` cusped walls, act properly". The clause on adding walls is then not needed, and the rest of the step stands as written.

## Deferred findings

- D01 — resolved: at its open head RelativelyHyperbolicGroupsAndDehnFilling §12.1 now states HW14, Theorem 7.10 (1) with the complexes `C*(P_i)`; see C01 for the sentence here that this leaves out of date.
- D02 — stands
- D03 — stands

## C01 — §2.4 and the Scope section describe RelativelyHyperbolicGroupsAndDehnFilling §12.1 as it no longer is

The opening of §2.4 (lines 860–863) says that §12.1 of that roadmap "states HW14, Theorem 7.10 with the peripheral subcomplexes left unspecified", and the Scope section repeats it (lines 1517–1519). At its head that section now defines the hemiwallspaces `U*(Y)` and `C*(Y)` and states Theorem 7.10 (1) in the form `X = GK ∪ ⋃ g C*(P_i)`, the form of §2.4. The section still has its place here while that roadmap is not on main; only the reason given is out of date. It would be enough to say, as the sections of Layer 0 do, that §2.4 belongs to RelativelyHyperbolicGroupsAndDehnFilling Layer 12, whose §12.1 states it.

## C02 — 0.2 does not say which form of relative hyperbolicity it takes from CoarseGeometryOfGroupsDictionary §6.2, and the two forms differ on the roadmap's own examples

0.2 (lines 186–188) defines `(G, P)` to be relatively hyperbolic "in the family form of CoarseGeometryOfGroupsDictionary §6.2". That section has the family form in two versions, a graph form and a dynamical form, and its last Check records that they differ on elementary pairs: no group is hyperbolic relative to `{G}` in the dynamical form, and a finite group has no geometrically finite action. The roadmap uses `ℤ²` relative to itself as a relatively hyperbolic pair (Layer 0 Examples, the second Check of §2.3, the second Check of §2.5), and relies on pairs with `P` empty and on fillings whose peripheral images are finite or virtually cyclic. All of these are pairs of the graph form. Writing "in the graph form, for families" in 0.2 settles it.

## C03 — The locator for "quasiconvex image" in 0.3 gives only the map

0.3 (lines 247–249) cites AGM09, Lemma 3.1 for an `H`-equivariant Lipschitz map of cusped spaces "with quasiconvex image". Lemma 3.1 constructs the map for a homomorphism respecting the peripheral structures and says it is proper when the homomorphism is injective; quasiconvexity of the image is AGM09's definition of relative quasiconvexity, and its agreement with the definition 0.2 uses (Osin's, equivalently Hruska's) is MMP, Appendix A. Adding that locator makes the item follow from what 0.2 defines.

## C04 — The locator for "lattices are geometrically finite" in 0.6 has a hypothesis the item does not supply

0.6 (lines 402–403) derives geometric finiteness of a Kleinian group of finite covolume from Kapovich–Liu, Theorem 1.4, (4). Condition (4) there asks for a neighbourhood of the convex core of finite volume and for a bound on the orders of the finite subgroups of `Γ`. The first is immediate for a lattice; the second is not addressed, and it cannot come from Selberg's lemma here, because the same item deduces finite generation from geometric finiteness. Say where the bound comes from, or cite a statement of the implication for `ℍ³` that does not need it (Bowditch 1993 is already in the references).

## Earlier findings

- R01 — repaired: §1.3 now reads "a compact connected manifold `M` that fibres over the circle has `π₁(M, x)` surjecting onto `ℤ`", with the lifting argument, a Check on `ℝ³`, and the Haken step through `b₁ ≥ 1` and GeometricTopology §8.3; §3.3 follows that route.
- R02 — repaired: Layer 0 (0.1–0.12) states what is used of the open roadmaps, each section naming the roadmap and layer it belongs to; the check of the needs of sections reports no finding.
- C01 — repaired: the docstring of `isLERF_of_cocompact` says "It is the cocompact case of `isLERF_of_isCofiniteKleinian`, stated separately because the route to that theorem (README 5.2) rests on it".
- C02 — not repaired: deferred (D03)
- N01 — repaired: `isVirtuallyConvexInRAAG_fundamentalGroup_of_isFiniteVolumeHyperbolic` states the four conclusions for `FundamentalGroup M x`, and §8.2 names it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 separability, virtual-fibre lemma | `ℤ ≤ ℚ`; `F(a,b)`, `N = ker(a ↦ 1)`, `K = ker(N → ℤ/2)` | `ℚ` has no proper finite-index subgroup; `L ∩ N = K`, `aⁿ ∈ L`, `b_n ∈ K` but `b_n ∉ aⁿKa⁻ⁿ` | Checks true | none |
| 0.1 Selberg in `PSL(2, ℂ)` | image of `λ ∈ Λ` of order `n` | `λⁿ = ±1`, `λ²ⁿ = 1`, `λ = 1`; `−1 ∉ Λ` | true from BallQuotients §6.3 | none |
| 0.2 `H`-fillings | `H = ⟨a²⟩`, `N = ⟨aⁿ⟩`, `n = 0, 1, 2, 3` | `gPg⁻¹ ∩ H` infinite iff `g ∈ ⟨a⟩`; `N ≤ H` iff `n` even (`n = 0` included) | Check true | C02 on the form |
| 0.3 Dehn filling, quasiconvex filling | `F(a,b)` rel `(⟨a⟩, ⟨[a,b]⟩)`, `N₂ = ⟨[a,b]²⟩`; `H = ⟨a²⟩`, `N = ⟨aⁿ⟩` odd `n` | `φ([a,b]) = 1`, `ker ∩ P₂ = P₂`; `a = aⁿ·a^{−(n−1)}` so `φ(a) ∈ φ(H)` for every odd `n` | Checks true; Agol A.15, AGM16 7.11 match | C03 |
| 0.4 wallspaces, dual complexes | `ℤ²` with one `ℤ × 0`-wall; with two walls | frontiers `ℤ × {0}`, `ℤ × {−1}` are `H`-finite; dual is a line with `ℤ × 0` trivial; two walls give the square tiling | Checks true; HW14 2.10, 3.21, 5.2, 7.2 match | none |
| 0.8 cocompact lattices | `PSL(2, ℤ[i])`; torsion | contains `ℤ²`, excluded; properties pass from torsion-free `Γ₀` by 0.1, 0.5 | Agol 1.1, 1.2, 9.3 match | none |
| 0.10 orbifold fillings | figure-eight, `c = n(1,0)`, `n = 1, 2, 3, 4` | `S³`; spherical; Euclidean; hyperbolic from `n = 4`; neighbourhood of `(∞,…,∞)` contains a product of cofinite sets | Thurston 4.5, 5.8.2 support it | none |
| 0.11 Seifert case | `Σ(2,3,7)`; base `S²`; `S² × S¹` | Klein quartic cover: genus 3, `b₁ ≥ 6`; circle bundles over `S²` have finite `π₁` or are `S² × S¹` | true; Scott not read | none |
| 0.12 fibering criterion | `S³`, `ℝP³`; `Σ₂ × S¹` | trivial group is RFRS, no surjection to `ℤ`; covers have Euler number 0, norm ball is a slab with 2 opposite faces | Agol 2008 5.1, 7.2; AFW 8.12, 8.14 match | none |
| 1.3 fibrations and Betti numbers | `ℝ³` with fibre `ℝ² × ℤ`; compact `M`; `S² × S¹`; `T³` | lift `M → ℝ` differs from `t` by a constant on each line, unbounded; `π₁(ℝ³) = 1`; `S² × S¹` reducible; `b₁(T³) = 3` | true with compactness | none |
| 2.2 GF = relatively quasiconvex | figure-eight: peripheral `ℤ²`, fibre `F₂`, `⟨μ⟩` | `ℤ²` both; fibre has `Λ = Ĉ`, infinite index, neither; `⟨μ⟩` not full | Hruska 1.3 matches | none (D02) |
| 2.3 virtually cyclic peripherals | `P = ∅`; `ℤ²` rel itself; `⟨a², b⟩ ≤ F(a,b)` | infinite subgroup of virtually cyclic has finite index; `[⟨a⟩ : ⟨a²⟩] = 2`; Hruska 10.5 bounds distortion by peripheral ones | true | none |
| 2.4 HW14 7.10 (1) | text of HW14 7.4 (4), 7.6, 7.7, 7.8, 7.10 | conclusion (1) reads `C = GK* ∪ ⋃ G C*(P)` with the same isolation clause | matches | C01 |
| 2.5 relative boundary criterion | `P = ∅`; `ℤ²` rel `(ℤ²)`; Bergeron–Wise 6.1, 6.4–6.6 | boundary one point, separation vacuous; source has the same two hypotheses and conclusion "proper" | matches in wall form | none |
| 3.2, 3.3 closed hyperbolic | Weeks manifold; fibred cover `N` | `b₁ = 0`; `b₁(N′) ≥ b₁(N) ≥ 1`, `N′` irreducible, Haken by GeometricTopology §8.3 | true | none |
| 4.2 Agol 9.1 | `S³`, `ℝP³`, `S² × S¹`; Nil; `K × S¹` | not aspherical; `b₁ = 2`; cover `T³` | Agol 9.1 matches | none |
| 5.1 fillings as quotients | `n = μᵏ`, `k = 2, 3, 4`; `π(P_i)` | spherical, Euclidean, hyperbolic; `P_i/⟨n_i⟩ ≅ ℤ × ℤ/k` | true | none |
| 5.2, 6.1 LERF | `Q = ⟨μ⟩`, `g = λ`, `N = ⟨λμᵏ⟩` | `π(λ) = π(μ⁻ᵏ) ∈ π(Q)`: fullness needed | true | none |
| 7.1 properness step | closed quasi-Fuchsian walls, `p ∈ P_i → ∞` | separating walls bounded by twice the number of translates of `Z` meeting a fixed ball; `P_i`-orbit bounded | sentence false | R01 |
| 7.3 double cosets | `F = {h⁻¹}`, `Ψ = Q₁`, `Θ = Q₂` | `1 ∉ Q₁Q₂h⁻¹` iff `h ∉ Q₁Q₂`; kernel misses it iff `π(h) ∉ π(Q₁)π(Q₂)` | GM21 6.2 matches | none |
| 7.4, 7.5 cusped case | `ℤ²`; preimage of a large subgroup | special, not hyperbolic; preimage has finite index and surjects onto `F₂` | GM21 Theorem A, Corollary B match | none |
| 8.1, 8.2 | unit tangent bundle of `Σ₂`; Sol bundle | every class has norm 0, not fibred; `vb₁ = 1` | Checks true; AFW 5.5, (C.17) match | none |
| Lean `IsSeparable`, `IsLERF` | `g ∉ H`, basic open `gK` | `gN ∩ H = ∅` for the core `N` iff `g ∉ HN`, a finite-index subgroup containing `H` | the intended notion | none |
| Lean `limitSet`, `IsConicalLimitPoint`, `IsBoundedParabolicPoint` | finite, cyclic loxodromic, cyclic parabolic | `∅`; two points, conical with `γ⁻ⁿ`; one point, `K = ∅`, not conical (`a = b`) | elementary groups geometrically finite | none |
| Lean `IsVirtuallyConvexInRAAG`, `HasInfiniteVirtualBettiNumber` | trivial group; `n = 0` | `n = 0`, `E = {1}`; `Fin 0 → ℤ` trivial | non-vacuous | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | BallQuotientsAndComplexHyperbolicLattices §6.3 | main | yes | finitely generated subgroup of `GL_ι(F)`, normal `Λ′` |
| 0.1, 0.9, 1.1 | FreeGroupsAndLimitGroups §§2.11, 4.11 | main | yes | Schreier; Grushko decompositions |
| 0.2, 0.3, 0.4, 0.5 | CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 3.1, 3.2, 4.1, 4.2, 5.4, 6.2 | main | yes | §6.2 has two forms (C02) |
| 0.6 | CoarseGeometryOfGroupsDictionary §§2.2, 3.2, 4.1–4.3, 5.1–5.4, 6.2 | main | yes | convergence-group notions |
| 0.6 | KleinianGroups §§1.1, 1.3 | main | yes | discreteness, covolume |
| 0.6, 0.7, 0.9, 0.10 | GeometricTopology §§5.2, 7.1, 7.3, 7.3.1 | main | yes | fillings, quotients, cusps |
| 0.11 | GeometricTopology §§8.1, 8.3, 8.4, 8.6; SingularRicciFlows §7.2 | main | yes | asphericity, Haken, Seifert, Poincaré, Claim 18.8 |
| 0.12 | GeometricTopology §§7.3, 8.1, 8.3 | main | yes | |
| 1.1 | CoarseGeometryOfGroupsDictionary §§2.2, 4.1, 4.3; FreeGroupsAndLimitGroups §2.11 | main | yes | DK18 11.43 is cited in §4.1 |
| 1.2, 4.2 | DifferentialGeometry Layer 2 | main | yes | orientation double cover |
| 1.3, 8.1 | GeometricTopology §8.3; GraphManifolds §1.2 | main | yes | infinite first homology gives Haken |
| 2.1 | GeometricTopology §§7.1, 7.3, 7.3.1 | main | yes | irreducible, torsion-free, atoroidal |
| 2.3, 2.5 | CoarseGeometryOfGroupsDictionary §§3.2, 4.2, 5.4 | main | yes | quasiconvex equals undistorted |
| 4.1 | SingularRicciFlows §7.2; ClassifyingSpaces §2.1; AlgebraicTopology §§4.7, 6.3; GeometricTopology §§8.1, 8.6, 11.2 | main | yes | |
| 4.2 | GeometricTopology §§1.5, 7.4, 8.6, 11.2 | main | yes | |

Downstream use: Agol, Theorem 9.1 (Summary; GeometricTopology §7.4), 9 clauses: compact Hausdorff 3-manifold → Mathlib `ChartedSpace`, `IsManifold`, `CompactSpace`; aspherical → `TauCeti.IsAspherical`; smoothing → GeometricTopology §11.2; orientable cover → 1.2; irreducible, torsion-free → 4.1; torus case → 4.2 with GeometricTopology §1.5; Seifert case → 0.11; hyperbolic case → GeometricTopology §8.6 with 3.3; conclusion → `TauCeti.IsVirtuallyHaken`. In Lean with GeometricTopology's signature; elaborates.

Downstream use: Agol, Theorem 9.2, 5 clauses: closed hyperbolic `M` → `TauCeti.VirtualFiberingConjecture`; virtually RFRS → 0.8, 3.1; fibering criterion → 0.12; LERF → 3.4 with 0.9, 0.1; large → 0.8. In Lean; elaborates.

Downstream use: finite-volume hyperbolic 3-manifold groups are virtually compact special and LERF, and the manifolds virtually fibre, 6 clauses: finite-volume hyperbolic → `TauCeti.IsFiniteVolumeHyperbolic` (needs `LindelofSpace M`); lattice comparison → 2.1; cubulation → 7.1 with 2.4, 2.5, 0.7; double cosets → 7.2, 7.3; special → 7.4 with 0.5; fibering → 7.5 with 0.12, 1.3. In Lean for lattices and for `FundamentalGroup M x`; elaborates.

Overlap check: read RelativelyHyperbolicGroupsAndDehnFilling (§§12.1, 12.3), GeometricallyFiniteKleinianGroups (§5.4), SurfaceSubgroupsOfHyperbolicThreeManifolds (§11.7), ResidualFinitenessAndSubgroupSeparability and RightAngledArtinGroupsAndSpecialCubeComplexes (Lean definitions) at their open heads, and GeometricTopology, CoarseGeometryOfGroupsDictionary, GraphManifolds on main; CubulatedHyperbolicGroupsAreVirtuallySpecial and CubicalHierarchiesAndCombination were read in earlier rounds only. Every section of Layer 0 and §§2.4, 2.5 names the open roadmap that owns its subject; HW14 Theorem 7.10 is shared with RelativelyHyperbolicGroupsAndDehnFilling §12.1 (D01, C01); geometrically finite ⇒ relatively quasiconvex with SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7 (D02); Agol's statements are owned by GeometricTopology §7.4 and proved here. Nothing is shared with a roadmap on main.

Dependency check output: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`.

Section check output: `sections: 0 finding(s)`.

- Source locators checked against the text this round (about 60): Agol 1.1, 1.2, 9.1–9.4, A.15, A.22, A.23, A.36; Osin 2007 1.1, 1.2; Osin 2006 1.14, 2.41 (headings of 1.1, 1.4, 2.36, 4.9, 4.10); AGM16 7.1, 7.8–7.11, proof of 6.2; AGM09 2.3, 3.1, 4.3; GM08 3.12, 7.2; MMP 1.5–1.7, 2.4, proof of 1.5, Appendix A; HW14 §2.1, 2.10, 2.11, 3.2, 3.13, 3.14, 3.18, 3.21–3.24, 5.2, 7.2, 7.4, 7.6–7.10; Hruska 1.3, 1.5, 1.6, 7.2, 9.1, 9.2, 9.5, 10.5; Bergeron–Wise 1.4, 5.1–5.3, 6.1, 6.2, 6.4–6.6 and §6.2; Agol 2008 2.1, 2.3, 5.1, 7.2; AFW 5.5, 8.12, 8.14, (C.17); GM21 Theorem A, Corollary B, 6.2; CF 1.3, 7.3; Thurston's notes 4.5.1, 5.8.2; Canary 8.1; Kapovich–Liu 1.4; Kahn–Wright 1.1; Wilton 1.2, 1.4, 3.4, 3.5.
- Library declarations opened at the pins: Mathlib `SimpleGraph.mulCayley` (`Mathlib/Combinatorics/SimpleGraph/Cayley.lean`); Tau Ceti `TauCeti.GrushkoDecomposition`, `TauCeti.GeometrizationConjecture`, and the Fuchsian `limitSet` of `TauCeti/Analysis/Complex/Fuchsian/LimitSet.lean` (a subset of `OnePoint ℝ`, a different object from the one defined here). No pinned declaration of LERF, the profinite topology of a group, right-angled Artin groups, largeness, RFRS or Kleinian geometric finiteness was found.
- Cross-roadmap citations resolved: 42 section citations in 11 roadmaps on main, every heading found; CoarseGeometryOfGroupsDictionary §§4.1–4.3, 5.4, 6.2, BallQuotientsAndComplexHyperbolicLattices §6.3, FreeGroupsAndLimitGroups §4.11 and KleinianGroups §1.3 read in full, the others by the fact used.
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings and nothing else. The theorems carry all their binders explicitly; the definitions of 0.6 take `Γ` as an explicit section variable that each type mentions.
- Padding: the one-tactic probes of the previous round stand for the unchanged statements; the new Layer 8 statement asks for the comparison of `π₁(M)` with a lattice and closes by no single tactic.
- Copying: 16 passages compared with 13 sources; nothing shared beyond what a definition or a list of hypotheses forces.

Source independence: 16 passages compared with 13 sources, none shared; largest share HW14, 30 of about 170 locators; contents compared with HW14: independent (0.4 merges its §§2, 3, 5 and 7.2 into one section, §2.4 takes its §§3.4 and 7.3–7.4). The order 7.2 → 7.3 → 7.4 follows GM21 §§3–6 because the needs force it.

Research link: Layers 3–4 prove Agol's Theorems 9.1 and 9.2 (Agol 2013); Layers 5–6 prove Manning–Martínez-Pedroza 2010, Proposition 5.3 unconditionally and Agol's Corollary 9.4; Layer 7 proves Groves–Manning 2021, Theorem A and Corollary B; Layer 8 answers Thurston's 1982 Questions 15–18 as in Aschenbrenner–Friedl–Wilton, Corollary 5.5. Rests on the README and the sources read.

Scope: mainstream mathematics — headline targets are in Agol, Doc. Math. 18 (2013); Groves–Manning, Amer. J. Math. 143 (2021); Manning–Martínez-Pedroza, Pacific J. Math. 244 (2010); Cooper–Futer, Geom. Topol. 23 (2019); Hruska, Algebr. Geom. Topol. 10 (2010). Venues confirmed through Crossref in the earlier rounds. No cited author matches the pull request's author.

## Not verifiable

- Haglund–Wise, *Special cube complexes* (all locators of 0.5): no legal copy was read.
- Scott, *The geometries of 3-manifolds*, Lemmas 3.1, 3.2, 3.7 (0.11): the only copy at hand is on a third party's course page and was not used.
- Bowditch 2012, Propositions 10.1 and 10.2 and §9; Bowditch 1993 and 1995; Beardon–Maskit; Yaman: not read; Bowditch's accessibility was matched only through Bergeron–Wise's citation.
- Minasyan 2006, Corollary 2.7; Haglund, Theorem 2.28 (matched through AGM16, proof of Theorem 6.2); Morgan 1984; Mal'cev: not read.
- HW09, Theorem 8.9 and Proposition 7.8: read through HW14's restatements (Theorem 7.7, Proposition 7.8) only.
- Wise, Annals of Mathematics Studies 209, Theorem 14.29: matched through GM21's citation.
- Morgan–Tian, proof of Claim 18.8; Bing 1954; Moise; Chesebro–DeBlois–Wilton, Theorem 1.3; Burns; Romanovskii; Hatcher: not read this round.

## Source issues

- **Gap** in Agol 2013 (arXiv 1204.2810v1) at proof of Corollary 9.4, p. 16: the source says any Kleinian group embeds in a finite-covolume Kleinian group; it should be restricted to finitely generated groups, and holds only factor by factor of a free decomposition; affects the proof.
- **Gap** in Manning–Martínez-Pedroza (arXiv 0811.4001) at proof of Proposition 5.3, pp. 13–14: the source says Theorem 4.4 makes the image of `H` quasiconvex; it should say relatively quasiconvex, then quasiconvex because the peripheral images are virtually cyclic; affects the proof.
- **Gap** in Groves–Manning (arXiv 1708.07968) at proof of Theorem A, pp. 21–22: the source applies a double-coset theorem for quasiconvex subgroups to images shown only to be relatively quasiconvex; it should add the upgrade through virtually cyclic peripheral images; affects the proof.

## For the human reviewers

- Layer 0 and §§2.4–2.5 state, in this folder, material whose owners are twelve roadmaps that are still open pull requests (eleven by the same author). Once those are on main, these sections duplicate them; whether this roadmap merges first is a decision about the order of merging.
