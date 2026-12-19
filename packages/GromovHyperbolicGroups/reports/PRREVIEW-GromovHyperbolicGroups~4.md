# Review of GromovHyperbolicGroups (pull request #7168 at dea30fa)
**Verdict:** needs changes

**Summary.** Changes are needed. All five findings and all six small corrections of the previous review are repaired, and the ownership question stays deferred. This full read found four new defects: the converse in 3.3 is false at the stated scale of the Rips graph (the constant is copied from a slip in Druţu–Kapovich); two constants in 2.3 are wrong; the new route of 10.2 allows choices of conjugators for which the free product does not embed; and 10.2, now restricted to torsion-free groups, no longer covers the step of Agol's proof it is stated for. There are two small corrections and no format notes. Nothing new is left for a human beyond the deferred ownership question.

## R01 (P2) — The third item of 3.3 is false: a `c`-coarsely connected quasiconvex subset need not be quasi-isometrically embedded for its Rips graph at scale `C ≥ 2c + 1`

8.1 takes the equivalence "quasiconvex subset ⇔ undistorted" from 3.3, so an implementer is asked to prove a false statement (README lines 551–552).

Let `X` be the ladder: two copies of `ℝ` joined at each integer `n` by a segment of length `3`. It is a geodesic space quasi-isometric to `ℝ`, so hyperbolic. Let `Y` be the two rails over `t ≥ 0` together with the joining segment at `0`. `Y` is path connected, so its Rips graph is connected at every scale; take `c = ½`, `C = 2`. `Y` is `3/2`-quasiconvex in the sense of 2.3. The two points of `Y` over `n` are at distance `3` in `X`, and a `2`-chain in `Y` between them cannot jump from one rail to the other except through the segment at `0`, so it has at least `n` steps. The identity from the Rips-graph metric is not a quasi-isometric embedding.

The source has the same slip: the statement of DK18, Theorem 11.50 takes `c` from coarse connectedness, while its proof (DK18 lines 17566–17575) uses `c` with `H(Y) ⊆ N_c(Y)`, the quasiconvexity constant. With that constant the statement is true and needs no connectedness hypothesis. Replace the item by: an `R`-quasiconvex subset, with the path metric of its Rips graph at scale `C ≥ 2R + 1` (which is then connected), is quasi-isometrically embedded. The ladder would make a Check.

## R02 (P2) — Two constants in 2.3 are wrong: geodesics are `δ`-quasiconvex, not `0`-quasiconvex, and the projection constant must depend on `ε`

Both are in the "Prove" list (lines 421 and 424–427).

"Geodesics are `0`-quasiconvex" fails as soon as geodesics are not unique. On the circle of length `4` with its arc metric (Rips `1`-hyperbolic; 3.4's own Check uses this space), a half circle `Y` between antipodal points is a geodesic, the other half circle is a geodesic with endpoints in `Y`, and its midpoint is at distance `1` from `Y`. By the bigon bound of 2.2 the right constant is `δ`. DK18, §11.6, lists balls and unions, not this item.

The second item fixes `ε > 0` and then says that for `d(π x, π x') > C(δ, R)` every geodesic `[x, x']` passes within `C(δ, R)` of `π x`. In `ℝ` with `Y = ℝ`, let `π` move `0` to `−ε` and fix every other point: it satisfies `d(x, π x) ≤ d(x, Y) + ε`, and for `x = 0`, `x' = t > 0` the geodesic `[0, t]` stays at distance `ε` from `π x`, however large `t` is. Write `C(δ, R, ε)`, as the first clause of the same item does.

## R03 (P2) — The route of 10.2 allows conjugators for which the free product does not embed

10.2 is "Proved here", so its route (lines 1478–1487) is the proof on offer. It asks only that the `kᵢ` have pairwise distinct fixed points outside `⋃ ΛHⱼ`, and then claims that every reduced word is a uniform quasi-geodesic for large `n`.

In `G = FreeGroup (Fin 3) = ⟨a, b, c⟩` take `H₀ = ⟨c⟩`, `H₁ = H₂ = ⟨a⟩`, `k₁ = b`, `k₂ = c b c⁻¹`. The four fixed points `b^{±∞}`, `c·b^{±∞}` are distinct and lie outside `Λ⟨a⟩ ∪ Λ⟨c⟩`, so the route accepts them. Then `g₂ = c g₁ c⁻¹`, hence `g₂H₂g₂⁻¹ = c (g₁H₁g₁⁻¹) c⁻¹`, and the reduced word `c · (g₁ a g₁⁻¹) · c⁻¹ · (g₂ a⁻¹ g₂⁻¹)` of the free product maps to `1`, for every `n`. The break the route does not control is `kᵢ⁻ⁿ h kⱼⁿ` with `h ∈ H₀`: its Gromov product is unbounded when `h kⱼ^{+∞} = kᵢ^{+∞}`.

The statement is unaffected. In the route, choose the `kᵢ` one after another with `kᵢ^{±∞}` also outside the closure of `H₀ · {kⱼ^{±∞} : j < i}`; that closure is the orbit together with `ΛH₀`, a countable set plus a nowhere dense closed set, so it is nowhere dense in the perfect space `∂G` and 6.4's density still supplies `kᵢ`. Then say that the breaks `kᵢ⁻ⁿ h kⱼⁿ` are bounded for every `h ∈ H₀`, not only that the fixed points are distinct.

## R04 (P2) — 10.2 now covers torsion-free groups only, while the step it is stated for is applied to groups with torsion

The Summary says the roadmap feeds the cubulation roadmaps with ping-pong, and 10.2 names its purpose as the ping-pong step of Agol's Lemma 4.1. That lemma produces a quotient with torsion-free kernel, so its group has torsion in general, and CubulatedHyperbolicGroupsAreVirtuallySpecial §8.3 (open) applies GromovHyperbolicGroups §10.2 to an arbitrary non-elementary cubulated hyperbolic group and uses a conclusion ("a tree of groups with finite edge groups and these vertex groups") that the section no longer states. For a group with torsion no section of this roadmap now provides the step.

Two instances constrain the statement with torsion. In `FreeGroup (Fin 2) × ℤ/2` the central involution lies in every conjugate (the section's third Check). In `FreeGroup (Fin 2) × (ℤ/2)²` with `H₀ = ⟨a⟩ × ⟨z₁⟩` and `H₁ = ⟨b⟩ × ⟨z₂⟩`, every `⟨H₀, gH₁g⁻¹⟩` contains `z₁z₂` of order `2`, while `H₀ ∩ gH₁g⁻¹ = 1` and in the free product `z₁z₂` has infinite order: so the subgroup is not a tree of groups on the conjugates themselves, and the earlier wording was false as well.

Keep the torsion-free statement and add the one the step needs, with its hypothesis on the maximal finite normal subgroup `N` of 4.4 tested on these two instances (for example for `N = 1`, or with vertex groups `HᵢN`). If the torsion case is meant to stay outside this roadmap, say so in 10.2 and in the Scope section, naming what a consumer still has to prove, so that no roadmap cites 10.2 for it.

## C01 — "Rung" is used in 11.3–11.5 without a definition, and in two senses

The bounded-rungs item of 11.3 and the routes of 11.4 and 11.5 call the geodesics `σᵢ` rungs ("middle rung", "consecutive rungs … have length bounded"), while the first Check of 11.3 writes "(rungs `t`)" for the paths joining `σᵢ` to `σᵢ₊₁`. Define the word where hallways are defined (line 1572) and use it for one of the two.

## C02 — `metadata.toml` has the topic `math.GR` and no `core = true`

Geometric group theory is in the core areas, and the neighbouring roadmaps CoarseGeometryOfGroupsDictionary and FreeGroupsAndLimitGroups carry the key. Without it, workers that pick core roadmaps pass this one over. Add the line `core = true` after the topic.

## Questions for the author

- 10.1 says "for all `δ, K` there is `C(δ, K)`", while `gitik_ping_pong` fixes `G` and `P` before choosing `C`. Does Gitik's constant depend only on `δ` and `K`, or also on the group? The paper could not be read legally.
- 11.5 and 11.6 rest on Kapovich 2001 for almost malnormal edge groups and acylindrical graphs of groups. Which statements are meant, and does that paper's acylindricity allow finite (not only trivial) segment stabilizers? The text could not be read legally.
- For R04: is there a loxodromic `k` with `E(k) = ⟨k⟩ × N` and fixed points in a prescribed open set (Ol'shanskii 1993)? That would give the form with `N = 1`; the paper could not be read legally.

## Earlier findings

- R01 — repaired: 10.2 and `exists_conj_free_product` assume `G` torsion-free (`[IsMulTorsionFree G]`), with the counterexample as a Check; see R03 and R04 for what the repair leaves.
- R02 — repaired: `isHyperbolicWith_of_isQuasiIsometricEmbedding` has `(hL : 1 ≤ L)`.
- R03 — repaired: 7.4 writes "`A < B` when `Y = int A⁺ ∪ int B⁻`"; with it the Check's chain along a bridge of length `d` has `d − 1` annuli.
- R04 — repaired: the bounded-rungs item of 11.3 separates `e = e'` (almost malnormal) from `e ≠ e'` (`C ∩ aC'a⁻¹` finite), which excludes `ℤ² = ⟨a⟩ ∗_{⟨a⟩}`.
- R05 — repaired: 11.2 says only that the projected path contains the geodesic of `T` between the images of its first and last edges.
- C01–C06 — repaired: 4.5 needs 5.1; 5.5 drops the clause resting on 7.2; 5.2 gives `2k + 1 ≤ 16δ + 3` and attributes `12δ` to DK18; 6.2 and 7.2 split the DK18 items; 7.5 defines `ρ` and Bowditch's graph `G_r(Q)`; 11.2 defines the projection on edges; `exists_isHyperbolicWithGenerators_of_area_le` is stated.
- N01 — repaired: no Mathlib pull-request numbers remain.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 coarsely geodesic (sampled) | `ℤ ⊂ ℝ`; `(ℝ, √\|x−y\|)`; criterion | chain needs `≥ t/r²` steps vs `d = √t`; constants `(max(1, KL), KC)` from `K·(L d + C)` | holds | none |
| 1.2 Švarc–Milnor (sampled) | `ℝ × {0, 4}`, `R = r = 1`; `log(1+\|m−n\|)` | `B̄` radius 3 misses line 4; `S = {\|n\| ≤ 6}`; generator moves `x₀` by `≤ 2(2R + r)`; DK18 Thm 8.37 is proper geodesic | holds | none |
| 1.4 commensurability (sampled) | kernel `F₂ → ℤ/k` | index `k`, rank `k(2−1)+1 = k+1`; `k = 2` gives 3 | holds | none |
| 1.5 undistorted (sampled) | `BS(1,2)`; Heisenberg; diagonal of `ℤ²` | `2k+1` vs `2^k`; `4n` vs `n²`; `xⁿyⁿ` passes `(n,0)` at distance `n` | holds | none |
| 2.1 thin triangles (sampled) | DK18 11.57, 11.58, 11.22; isolated point | `6δ`, `14δ` match; `d(p,[x,y]) = 1 > √2 − 1` | holds | none |
| 2.3 quasiconvex sets | circle of length 4; `ℝ`, `π(0) = −ε` | other half circle at distance `1 = δ` from `Y`; `[0,t]` at distance `ε` from `π 0` | two constants wrong | R02 |
| 2.4 `ℍ` is `log 24`-hyperbolic | `M` quasi-ultrametric with `K = 2` | `cosh d ∈ [M²/2pq, 3M²/2pq]`; `K² = 4`; `2δ = 2log4 + 2log3 + 2log2` | holds | none |
| 3.2 Morse lemma (sampled) | DK18 11.40, 11.105; `L ≤ 0`, `δ < 0` in Lean | statements match; `L ≤ 0` bounds the image by `C`; `δ < 0` gives Rips `0` | holds | none |
| 3.3 converse | ladder with joins of length 3, `c = ½`, `C = 2` | `X`-distance 3, Rips distance `≥ n`; DK18 proof uses the quasiconvexity constant | false as stated | R01 |
| 3.4 local geodesics | closed loop, `k > 8δ` | `b − a ≤ 2δ(k+4δ)/(k−4δ) < 6δ < k`, then geodesic, so `b = a` | holds | none |
| 4.2 visual metrics (sampled) | tree, `δ' = 0`, `ε = 1`; `ξ = η` | constant `3 − 2e⁰ = 1`; `(ξ\|ξ) = ∞`, weight `0` | holds; BH not read | none |
| 4.4 boundary of a group (sampled) | DK18 11.130; `D∞` | 0, 2 or continuum; kernel `⟨r⟩` infinite at `\|∂\| = 2` | holds | none |
| 4.5 examples (sampled) | `n = 0`; `PSL(2, ℤ)` | half-space over a point is `ℝ`, `OnePoint` of a point has 2 points; free subgroup of rank 2 and index 6 | holds | none |
| 5.2 Dehn, third item | least integer `k > 8δ`; minimal non-geodesic `u` | subpath of length `≤ k` in `≤ k+1` edges; relator `≤ 2k+1 ≤ 16δ+3`; no cancellation at the junction of `u` and `v⁻¹` | holds | none |
| 5.2 converse, Lean | `K = 0`; `M = 0`; `n = 0` | kernel trivial, free group, `δ = 0`; relators trivial; trivial group | holds | none |
| 6.1 infinite order (sampled) | `ab`, `aba⁻¹` in `F₂`; `BS(1,2)` | `τ = 2`, `1`; `τ(a) = 0`; DK18 Remark 11.128 defines `τ` | holds | none |
| 6.3 `E(g)` (sampled) | `D∞`; `F₂`; `BS(1,2)` | `s rᵐ s⁻¹ = r⁻ᵐ`; `E(a²) = ⟨a⟩`; `\|1\| ≠ \|2\|` | holds; Ol'shanskii not read | none |
| 7.2 trichotomy | Bowditch 1999, Lemmas 2.1, 2.2 | a subgroup fixing a point is parabolic or loxodromic type; pair stabilizers virtually cyclic | holds | none |
| 7.3 limit sets (sampled) | `⟨g⟩` | `{g^{+∞}}` closed invariant, so `\|ΛH\| ≥ 3` needed | holds | none |
| 7.4 annuli | free group, bridge `v₀ … v_d` | annuli at `v₁ … v_{d−1}`: `d − 1`; 4·3 = 12 orbits; Bowditch's equivalents give `int A⁺ ∪ int B⁻` | holds | none |
| 9.1 height (sampled) | `G₀`, `H₀`; infinite `H`, `n = 1` | `gᵢ⁻¹gⱼ ∈ G₀ ∖ H₀ ⇒ ∉ H`; height `≥ 1`; AGM16 3.23, 3.24 match | holds | none |
| 10.1 Gitik (sampled) | `pℤ, qℤ ≤ ℤ`; `A = B`; `K < 0` | `pℤ` is `K`-quasiconvex only for `p ≤ 2K+1`, so `C > 2K+1` excludes it; trivial; vacuous | holds; Gitik not read | none |
| 10.2 route | `F₃`, `H₀ = ⟨c⟩`, `H₁ = H₂ = ⟨a⟩`, `k₁ = b`, `k₂ = cbc⁻¹` | `g₂H₂g₂⁻¹ = c g₁H₁g₁⁻¹ c⁻¹`; a reduced word of length 4 maps to `1` | route false | R03 |
| 10.2 with torsion | `F₂ × (ℤ/2)²`, `H₀ = ⟨a⟩×⟨z₁⟩`, `H₁ = ⟨b⟩×⟨z₂⟩` | `z₁z₂` of order 2 in `H`, infinite order in `H₀ ∗ gH₁g⁻¹` | not covered | R04 |
| 11.2 normal forms | trefoil word `b a a b` | projection `B, bA, B`; the path contains the (trivial) geodesic of `T` | holds | none |
| 11.3 bounded rungs | `ℤ² = ⟨a⟩ ∗_{⟨a⟩}`; `e = e'` | `C ∩ aC'a⁻¹ = ⟨a⟩` infinite, excluded; `c₁⁻¹c₂ ∈ c₁⁻¹(C ∩ xC'x⁻¹)c₁` | holds | C01 |
| 11.5 corollaries (sampled) | `A = F₂`, `C = ⟨a⟩`, `B = ℤ × ℤ/2`; Klein bottle | segments of length 3 contain a length-2 segment at an `A`-vertex, finite stabilizer; `ℤ² = ⟨a², ab⁻¹⟩` | holds; BF, Kapovich not read | none |
| 11.6 Mitra | Mitra, Theorem 4.6 | amalgam and HNN, hyperbolic vertex and edge groups, q.i. embedded edge group | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | PolyhedralAndCubicalComplexesDictionary §§2.2, 4.1, 7.3 | open head | yes | string pseudometric; cube complexes and Serre graphs; `d₁` on vertices is the combinatorial distance |
| 4.5 | CoarseGeometryOfGroupsDictionary §§1.5, 3.2, 4.3 | main | yes | ends; sequential boundary; boundary of a hyperbolic group |
| 4.5 | GeometricTopology §7.1 | main | yes | hyperbolic space and its isometries, closed hyperbolic manifolds |
| 4.5 | FuchsianOrbifolds §2.3 | main | yes | Poincaré's polygon theorem |
| 5.2 | CoarseGeometryOfGroupsDictionary §3.1 | main | yes | Gromov's inequality |
| 5.5 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | word metrics |
| 6.2 | FreeGroupsAndLimitGroups §1.6 | main | yes | centralizers are cyclic on the maximal root (Check) |
| 7.2 | CoarseGeometryOfGroupsDictionary §§5.1, 5.2 | main | yes | convergence actions, limit sets; loxodromics, conical points |
| 7.4 | CoarseGeometryOfGroupsDictionary §§2.1, 5.1 | main | yes | cocompact actions; `distinctTriples` |
| 7.5 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | Gromov's inequality and slim triangles |
| 11.2 | FreeGroupsAndLimitGroups §§4.1, 4.2, 4.5, 4.7 | main | yes | graphs of groups, `π₁` via a maximal tree, amalgams and HNN, Bass–Serre tree |
| 11.3 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | change of finite family |
| 1.1 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4 | main | yes | quasi-isometries and coarse Lipschitz maps; word metrics |
| 1.2 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.2 | main | yes | quasi-isometries; word metrics; metrically proper and geometric actions |
| 1.3 | CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 3.1, 3.2, 3.3 | main | yes | word metrics; geometric actions; hyperbolic spaces, boundary and slim triangles for the Cayley graph |
| 1.4 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.2 | main | yes | quasi-isometries; word metrics; geometric actions |
| 1.5 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4 | main | yes | quasi-isometric embeddings; word metrics |
| 2.1 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | Gromov's inequality; slim triangles and Gromov products |
| 2.2 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | same two notions, for polygons |
| 2.3 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | same two notions, for projections |
| 2.4 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | same two notions, for the examples |
| 3.1 | CoarseGeometryOfGroupsDictionary §1.3 | main | yes | quasi-geodesics |
| 3.2 | CoarseGeometryOfGroupsDictionary §§1.3, 3.3 | main | yes | quasi-geodesics; slim triangles |
| 3.3 | CoarseGeometryOfGroupsDictionary §§1.2, 3.1, 3.3 | main | yes | quasi-isometries; hyperbolic spaces; slim triangles |
| 3.4 | CoarseGeometryOfGroupsDictionary §1.3 | main | yes | quasi-geodesics |
| 4.1 | CoarseGeometryOfGroupsDictionary §3.2 | main | yes | sequential boundary and bordification |
| 4.2 | CoarseGeometryOfGroupsDictionary §3.2 | main | yes | Gromov products extended to the boundary |
| 4.3 | CoarseGeometryOfGroupsDictionary §§1.2, 3.2, 4.3 | main | yes | quasi-isometries; boundary; boundary of a hyperbolic group |
| 4.4 | CoarseGeometryOfGroupsDictionary §§1.4, 1.5, 4.3 | main | yes | word metrics; ends; boundary of a hyperbolic group |
| 5.1 | CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 3.1, 4.1 | main | yes | word metrics; geometric actions; hyperbolic spaces; hyperbolic groups |
| 5.3 | FreeGroupsAndLimitGroups §1.1 | main | yes | conjugacy criterion by cyclic reduction, the free-group case of the Check |
| 5.4 | FinitenessAndDualityOfGroups §§1.2, 1.6, 4.1, 4.4, 8.4 | main | yes | finiteness types; finite-index subgroups; virtual cohomological dimension; virtual finiteness types; finite homological type |
| 6.1 | CoarseGeometryOfGroupsDictionary §§1.3, 4.2, 5.2 | main | yes | quasi-geodesics; quasiconvex subgroups; loxodromic elements |
| 6.1 | FreeGroupsAndLimitGroups §4.6 | main | yes | elliptic and hyperbolic elements of an action on a tree |
| 7.1 | CoarseGeometryOfGroupsDictionary §§2.1, 2.2, 5.1, 5.2 | main | yes | cocompact and proper actions; convergence actions; conical points |
| 7.3 | CoarseGeometryOfGroupsDictionary §§5.1, 5.2 | main | yes | limit sets; loxodromics and conical points |
| 7.6 | CoarseGeometryOfGroupsDictionary §§2.1, 5.1 | main | yes | cocompact actions; convergence actions |
| 8.1 | CoarseGeometryOfGroupsDictionary §4.2 | main | yes | quasiconvex subgroups |
| 10.1 | FreeGroupsAndLimitGroups §4.5 | main | yes | amalgams as one-edge graphs of groups |
| 11.1 | FreeGroupsAndLimitGroups §§4.1, 4.2, 4.7 | main | yes | graphs of groups; fundamental group; Bass–Serre tree |
| 11.5 | FreeGroupsAndLimitGroups §§4.7, 4.9 | main | yes | Bass–Serre tree; elliptic–hyperbolic dichotomy |
| Scope | RelativelyHyperbolicGroupsAndDehnFilling §§4.1, 7.4; CATZeroSpacesPartII §§3.5, 11.3, 12.3 | open heads | yes | not *Needs* |

- Downstream use: Agol's Lemma 4.1 ping-pong step (10.2; Summary and CubulatedHyperbolicGroupsAreVirtuallySpecial §8.3), 6 clauses: non-elementary hyperbolic `G` → 5.1; `G` with torsion → no provider (R04); quasiconvex `Hᵢ` of infinite index → Dictionary §4.2, Mathlib `Subgroup.index`; finite `F ⊆ G ∖ H₀` → `Finset`; join quasiconvex and disjoint from `F` → 10.2 (torsion-free only); splitting of the join → 10.2 as a free product, Mathlib `Monoid.CoprodI.lift`.
- Downstream use: RelativelyHyperbolicGroupsAndDehnFilling §8.2, uniform hyperbolicity, 2 clauses: linear isoperimetric inequality with relators of length `≤ M` → 5.2, fourth item; `δ = δ(K, M)` → `exists_isHyperbolicWithGenerators_of_area_le`.
- Downstream use: GeometricallyFiniteKleinianGroups, `∂ℍ³ ≃ₜ Ĉ`, 3 clauses: `ℍ³` → Tau Ceti `TauCeti.UpperHalfSpace`; visual metrics → `IsVisualMetric` (4.2); homeomorphism → `nonempty_homeomorph_gromovBoundary_upperHalfSpace` (4.5).
- Source locators checked against the text this round: 27. DK18 13 (Thm 8.37, Lemma 11.22, Thm 11.40, Def. 11.47 and the list after it, Ex. 11.48, Thms 11.49, 11.50, Lemmas 11.53, 11.57, Prop. 11.58, Lemma 11.105, Remark 11.128, Lemma 11.130); Bowditch 1998 5 (§3 graph, Prop. 4.2, Lemma 4.3, §6 order and axioms, Prop. 6.5); Bowditch 1999 2; AGM16 3 (Lemma 3.20, Def. 3.23, Lemma 3.24); Halder–Sardar 2 (Lemma 4.2, Cor. 4.3); Agol 1 (Lemma 4.1); Mitra 1 (Theorem 4.6).
- Library declarations opened at the pins: Mathlib `IsMulTorsionFree` (`Algebra/Group/Monoid.lean`); no declaration on hyperbolic spaces or groups, quasi-isometries or quasiconvexity exists in the pinned Mathlib or Tau Ceti, so nothing in `Suggested.lean` duplicates the pins.
- Cross-roadmap citations resolved: every *Needs* citation (7 roadmaps, table above) exists at main or at the open head and states what is used.
- Elaboration: `lake env lean` on `Suggested.lean` gives `sorry` warnings only. `#check @` of the three changed declarations agrees with the README; the twelve signatures listed as having lost a binder have it (unnamed instance) or never needed it. One-tactic probes (`infer_instance` on `isGeodesicSpace_upperHalfPlane`, `simp` on `exists_orderOf_eq_zero`, on height ≤ width and on the 5.2 converse) do not close.
- Dependency check: `depcheck: 50 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 3 finding(s)`, all three `UNRESOLVED: … README.md:267: PolyhedralAndCubicalComplexesDictionary §2.2 / §4.1 / §7.3: no roadmap has that name` (set aside below).
- No change outside the folder.

Overlap check: read CoarseGeometryOfGroupsDictionary, AsymptoticDimension and FreeGroupsAndLimitGroups (main), and RelativelyHyperbolicGroupsAndDehnFilling, HyperbolicGroups, QuasiIsometries, CubicalHierarchiesAndCombination and GeometricallyFiniteKleinianGroups (open). The vocabulary is the Dictionary's and is cited; graphs of groups are FreeGroupsAndLimitGroups'; proper actions inducing convergence actions are RelativelyHyperbolicGroupsAndDehnFilling §4.1's; graphs of spaces are CubicalHierarchiesAndCombination's; asymptotic dimension is AsymptoticDimension's. The Švarc–Milnor lemma, the Morse lemma, quasi-isometry invariance, Dehn presentations and centralizers are shared with HyperbolicGroups and QuasiIsometries, neither of which cites this roadmap (D01).

Source independence: 16 passages compared with 7 sources (DK18, Bowditch 1998, Bowditch 1999, AGM16, Halder–Sardar, Agol, Mitra), none shared beyond statements the mathematics forces; largest share DK18, 56 of about 190 locators; contents compared with DK18 Chapters 8 and 11: independent (Layer 2 draws on §§11.8, 11.1, 11.6–11.7 in another order, Layer 3 puts local geodesics last, Layers 5–11 draw on other sources). Bridson–Haefliger, the second largest share, could not be read.

Research link: Layers 8–11 are the hyperbolic-group inputs to Agol's proof of the virtual Haken conjecture (Agol 2013, with Groves–Manning): finite height (Gitik–Mitra–Rips–Sageev 1998), the malnormal core (Definition A.5), the ping-pong step of Lemma 4.1 and the Bestvina–Feighn combination theorem (1992). Rests on Agol's text, read, and the README's consumers.

Scope: mainstream mathematics — geometric group theory; headlines stated in Druţu–Kapovich (AMS Colloquium Publications 63, 2018; authors' file read), Bowditch (J. Amer. Math. Soc. 11, 1998; author's preprint read), Agol–Groves–Manning (Geom. Topol. 13, 2009; arXiv read), Bridson–Haefliger (Springer, 1999; not opened). No cited author is the pull request's author.

## Not verifiable

- Bridson–Haefliger (Springer, no open copy): I.8.19, I.1.9, III.H.1.6, 1.7, 1.11, 1.13, 1.17, 2.9, 3.9, 3.21, III.Γ.2.6, 2.11, 3.2, 3.3, 3.10, 3.15, 3.17, 3.23.
- Ghys–de la Harpe (Birkhäuser): Chapitre 2 (2.2), Chapitre 7 §3 (4.2), Chapitre 8 §3 and Corollaire 36 (4.4, 7.2). Coornaert–Delzant–Papadopoulos, Chapitre 3, Théorème 1.4 (3.4).
- Gitik–Mitra–Rips–Sageev: Definitions 0.1–0.3, Lemma 1.2, Theorem 2.2, Lemmas 2.6–2.10 (8.2, 8.3, 9.1, 9.2); no text in reach.
- Gitik 1999 (10.1), Kapovich 2001 (11.5, 11.6), Bowditch 2012, Proposition 6.1 (7.2), Tukia 1994 (7.2), Brown 1987, Proposition 1.1 (5.4), Bestvina–Feighn 1992, Corollary 7, and its addendum (11.3–11.5), Swenson 2001 (8.2), Ol'shanskii 1993, Lemma 1.16 (6.3): no legal copy reached.

Automatic checks set aside as false positives: the check that every cited section resolves reports the three citations of PolyhedralAndCubicalComplexesDictionary in 1.3 as naming no roadmap; that roadmap is an open pull request adding a new folder, earlier in the merge order and named in the description's dependency list, and §§2.2, 4.1 and 7.3 exist at its head and state what 1.3 uses.

## Source issues

- **Error** in DK18 at Theorem 11.50, p. 380: the source says the Rips-graph metric of a coarsely connected quasiconvex subset is quasi-isometrically embedded at scales above `2c + 1`, `c` the connectedness constant; it should take `c` to be the quasiconvexity constant, as its proof does; affects a stated result.
- **Gap** in Agol at Lemma 4.1, proof, p. 6 of arXiv v1: the source says conjugates of the hyperplane stabilizers generate their free product by standard ping-pong; it should restrict to torsion-free groups or amalgamate over finite subgroups (a central involution lies in every conjugate); affects the proof.
- **Misprint** in Bow98 at §6, the definition of `A < B` (author's preprint, p. 16): the source says `A < B` means `M = int A⁻ ∪ int B⁺`; it should be `M = int A⁺ ∪ int B⁻`, as its two parenthetical equivalents state; affects a stated result.
- **Error** in DK18 at Theorem 11.132, p. 411: the source says a boundary uniform convergence action makes the isometric action geometric; it should assume every point lies uniformly near a centroid of an ideal triangle (the trivial group on a tripod fails); affects a stated result.
- **Error** in HS25 at Lemma 3.10: the source says the limit set of every infinite subgroup is the minimal closed invariant set; it should assume the subgroup non-elementary (for `⟨h⟩` one fixed point is a smaller invariant set); affects a stated result.

## For the human reviewers

- Ownership (D01): HyperbolicGroups and QuasiIsometries, open and by another author, still state the Švarc–Milnor lemma, the Morse lemma, quasi-isometry invariance and Dehn presentations; neither cites this roadmap, and CoarseGeometryOfGroupsDictionary on main routes these results to them (its README, line 1329).
- Licence: 2.4 and the Checks of 1.1 and 1.2 take the `log 24` proof and counterexamples from HyperbolicGroups and QuasiIsometries with credit (README lines 472–473, 1757–1774); whether that reuse needs the other author's agreement is open.
