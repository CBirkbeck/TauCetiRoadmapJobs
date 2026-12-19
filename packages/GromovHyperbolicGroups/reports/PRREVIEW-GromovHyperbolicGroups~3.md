# Review of GromovHyperbolicGroups (pull request #7168 at d47d258)
**Verdict:** needs changes

**Summary.** Changes are needed. Eight of the nine findings of the previous review are repaired and the ninth is deferred. This full read found five new defects, all missing hypotheses or false sentences in stated targets: the free-product-of-conjugates statement 10.2 fails when the group has a finite normal subgroup (README and Lean); the Lean form of 3.3 is false for `L = 0`; the order on annuli in 7.4 is reversed, so its crossratio is infinite where the section's own Check computes a finite value; the bound on rungs in 11.3 fails for HNN extensions, by the section's own Check; and 11.2 says geodesics of the Cayley graph project to the Bass–Serre tree without backtracking, which is false. There are six small corrections and one format note. Nothing new is left for a human beyond the deferred ownership question.

## R01 (P2) — 10.2 is false when `G` has a nontrivial finite normal subgroup: no conjugate of `H₁` avoids a central torsion element

An implementer is asked to prove `exists_conj_free_product`, and RelativelyHyperbolicGroupsAndDehnFilling and the cubulation roadmaps are told they can separate any finite `F ⊆ G ∖ H₀` from the join.

Take `G = FreeGroup (Fin 2) × ℤ/2` with central involution `z`, `H₀ = 1`, `H₁ = ⟨a⟩ × ⟨z⟩` and `F = {z}`. `G` is non-elementary hyperbolic, both subgroups are quasiconvex of infinite index, and `z ∉ H₀`. For every `g₁`, `g₁H₁g₁⁻¹ ∋ g₁zg₁⁻¹ = z`, so `F ∩ H ≠ ∅` whatever is chosen. The Lean statement (`Suggested.lean`, lines 644–652) fails on the same data: `H 0 = ⊥`, `H 1 = ⟨a⟩ × ⊤`, and the clause `∀ f ∈ F, f ∉ ⨆ i, …` is refuted. The route's last step ("every element of `H ∖ H₀` has a long normal form", README line 1472) is where it breaks: elements of `gᵢHᵢgᵢ⁻¹` lying in the maximal finite normal subgroup `N` of 4.4 stay short.

The smallest repair is a hypothesis in 10.2 and in the Lean signature: `G` torsion-free, or `N = 1`, or `F ∩ H₀N = ∅`. For the last two the route also has to choose each `kᵢ` with fixed points off the fixed set of each `f ∈ F ∖ N`, which is nowhere dense by 8.4. Add the example as a Check.

## R02 (P2) — The Lean form of 3.3, `isHyperbolicWith_of_isQuasiIsometricEmbedding`, has no hypothesis `1 ≤ L` and is false at `L = 0`

The signature (`Suggested.lean`, lines 350–353) quantifies over all real `δ, L, C`. In Lean `0⁻¹ = 0`, so `IsQuasiIsometricEmbedding f 0 0` says only `dist (f x) (f x') ≤ 0`: every constant map satisfies it. A scratch `example : IsQuasiIsometricEmbedding (fun _ : X => (0 : ℝ)) 0 0` closes by `constructor <;> intro x x' <;> simp` for every pseudometric `X`.

At `(δ, L, C) = (0, 0, 0)` take `Y = ℝ` (geodesic, `IsHyperbolicWith ℝ 0`) and `X = EuclideanSpace ℝ (Fin 2)` (a geodesic space by Tau Ceti's instance) with `f` constant. The conclusion would make `ℝ²` satisfy Gromov's inequality with one constant `δ'`, which the README's own Check in 2.4 refutes. The README states the result under the Dictionary's convention `L ≥ 1`; the other values of `L` are harmless (`L < 0` or `0 < L < 1` force `X` bounded in terms of `L, C`). Add `(hL : 1 ≤ L)`, as `exists_isQuasiIsometricEmbedding_of_local` already has.

## R03 (P2) — 7.4 defines `A < B` by `Y = int A⁻ ∪ int B⁺`, which reverses the order; the crossratio it defines is infinite where the section's Check computes a finite value

Line 1171 writes "`A < B` when `Y = int A⁻ ∪ int B⁺`", and then asks for chains with `K ⊆ int A₁⁻` and `L ⊆ int Aₙ⁺`. With that order `A⁻` shrinks and `A⁺` grows along a chain, so `K` and `L` sit in the two largest sets and nothing separates them from the rest of the chain.

In the Check's own system on the free group (annuli `(U, V)` of ends beyond two edges at a vertex), let the geodesics `(x, y)` and `(z, w)` be at distance `d ≥ 2`, with bridge `v₀, …, v_d`. Take `A₁` at `v₁` (`A₁⁻` beyond the edge to `v₀`), `A₂` at `v₀` with `A₂⁺` beyond the edge to `v₁`, and continue towards `x` with `Aᵢ⁺` always the side containing the previous vertex. Each step has `int Aᵢ⁻ ∪ int Aᵢ₊₁⁺ = Y`, `K ⊆ A₁⁻`, `L ⊆ Aₙ⁺`, and `n` is unbounded: `(x y | z w) = ∞`. The Check says it is `d − 1`, and the second bullet says it is finite. Both are right for `Y = int A⁺ ∪ int B⁻`, which is what Bowditch's two parenthetical equivalents give (`Y ∖ int A⁺ < B`); the displayed formula in his §6 is a misprint (see Source issues). Replace the formula by `Y = int A⁺ ∪ int B⁻`.

## R04 (P2) — The second bullet of 11.3 is false for HNN extensions, and the section's first Check is a counterexample

The bullet (lines 1562–1565) says that when an edge group is quasiconvex and almost malnormal in an adjacent hyperbolic vertex group, consecutive rungs meeting in that vertex space are bounded in terms of `ρ`, since "they lie in distinct cosets of the edge group (no backtracking)". No backtracking gives distinct edges of the tree, and in an HNN extension two distinct edges at a vertex `gA` can be a coset of `C` and a coset of `tCt⁻¹`, which are not cosets of one subgroup.

In `ℤ² = ⟨a⟩ ∗_{⟨a⟩}`, `C = A = ⟨a⟩` is quasiconvex and (vacuously) almost malnormal in the hyperbolic group `A`. The hallway of the Check, `σᵢ = [tⁱ, tⁱaⁿ]`, is `1`-thin with `|σᵢ| = n` for every `n`. The bullet holds when both rungs lie in cosets of the same image of the edge group (if `c = x c′ y⁻¹` for two values of `c′` with `|x|, |y| ≤ ρ` and `x ∉ C`, then their quotient lies in `C ∩ x⁻¹Cx`, which is finite). State it for that case, and for two different images under the conjugate-separation hypothesis that 11.5 already uses for HNN extensions.

## R05 (P2) — 11.2 says a geodesic of `X_P` projects to a path without backtracking in the Bass–Serre tree; this is false

The clause is in the normal-forms target (line 1530), and 11.4's piecewise paths cross edge spaces "along the projection of `[x, y]` to `T`", so the route rests on it.

In the trefoil group `⟨a⟩ ∗_{a² = b³} ⟨b⟩` with `P = (a, b)`, the word `b a a b` represents `b⁵`. The abelianization sends `a ↦ 3`, `b ↦ 2`, so `b⁵ ↦ 10`, while a word of length at most `3` maps into `[−9, 9]`; hence `b a a b` is geodesic. Its edges lie in the vertex spaces `B`, `bA`, `bA`, `ba²B = b⁴B = B`: the projection goes `B, bA, B` and backtracks, because the syllable `a²` lies in the edge group. A geodesic takes such shortcuts whenever an edge-group element is shorter in the neighbouring vertex group, which is the situation the combination theorem has to handle.

Drop the clause, or replace it by what is true and used: the projection of an edge path from `x` to `y` contains the geodesic of `T` between the projections of its ends. The next clause (Britton-reduced iff no backtracking) can stay.

## C01 — The *Needs:* lines of 4.5 and 5.5 omit sections their statements use

4.5 proves that cocompact groups are hyperbolic by "(1.2, 4.3, 5.1)" and its Dependencies paragraph lists 5.1, but its *Needs:* line (line 758) does not. 5.5 concludes that torsion subgroups are finite "(7.2)", which its *Needs:* line (line 936) omits. Neither creates a cycle. Add `5.1` to the first and `7.2` (for that clause only) to the second.

## C02 — In 5.2 the third bullet is called "the step behind the first item", but it gives relators of length up to `16δ + 1`, not `12δ`

With `k > 8δ` and 3.4's first item, a minimal non-geodesic subword has length at most `k = ⌊8δ⌋ + 1`, and the relator `u v⁻¹` has length at most `2k − 1`. The constant `12δ` of the first bullet comes from DK18, Theorem 11.45 with `k = 6δ` and a `(3, 4δ)`-quasi-geodesic (a closed one has length at most `12δ`), which 3.4 quotes. Say that the first item uses the `k = 6δ` form, or state the bullet with it.

## C03 — 6.2 cites items 2 and 3 of DK18's list after Problem 11.127 for both bullets, but neither item states the centralizer result

Item 2 there is the absence of `ℤ²` and item 3 is that solvable subgroups are virtually cyclic. The first bullet (finite index of `⟨g⟩` in its centralizer) rests on the Bridson–Haefliger citation alone; attach DK18's items to the second bullet, and item 3 to 7.2's fourth bullet if wanted.

## C04 — 7.5 attributes to Bowditch a graph `Γ` that his §§4–6 do not contain, and its adjacency is not determined

Bowditch defines `ρ(X, Y)` on distinct triples as the largest crossratio `(xᵢxⱼ | y_k y_l)` and proves that `ρ` is a hyperbolic path quasimetric (his Proposition 4.2 and Lemma 4.3). The README's "adjacent when they share two points or their crossratios are bounded by a fixed constant" does not say which crossratios. Define adjacency as `ρ(X, Y) ≤ c` for a constant `c` from the path property, and say that the graph is this roadmap's packaging of `ρ`.

## C05 — In 11.2 the projection `X_P → T` is described on vertices, where it is not defined

Each element `g` lies in the vertex space of `gA_v` for every `v` (the section's first Check glues the two copies "along all vertices"), so no map on vertices has the vertex spaces as preimages, and "`1`-Lipschitz on vertices" has no meaning. The projection is defined on edges: an edge labelled by `P_v` with ends in `gA_v` goes to `ṽ`, and a stable-letter edge to the edge of `T` it crosses. Say that.

## C06 — The converse of 5.2 (linear isoperimetry gives hyperbolicity with `δ = δ(K, M)`) is neither stated in `Suggested.lean` nor named in its docstring

RelativelyHyperbolicGroupsAndDehnFilling §8.2 takes its uniform hyperbolicity constant from this statement. For presentations it can be stated at the pins: a scratch theorem `∀ K M, ∃ δ, ∀ G n (P : Group.Presentation G (Fin n))`, with relators of word length at most `M` and every `w` in the kernel a product of at most `K·|w|` conjugates of relators and inverses, concluding `IsHyperbolicWithGenerators P.toGenerators δ`, elaborates with the file's imports. State it, or name it in the docstring with the reason it is left out.

## N01 — Mathlib pull-request numbers in the Conventions, the Mathlib contracts and three docstrings will date

`mathlib4#43723` and `mathlib4#44339` appear at README lines 103–104 and 1800–1803 and in the docstrings of `IsHyperbolicWith`, `IsHyperbolicWithGenerators` and `IsHyperbolicGroup`. The intended names can be given without the numbers.

## Questions for the author

- 11.5 and 11.6 rest on Kapovich 2001 for almost malnormal edge groups and for acylindrical graphs of groups. Which statements of that paper are meant, and do they assume torsion-freeness or almost malnormality in one factor only? The text could not be read legally.
- 10.1 is given as Gitik's main theorem "in this form". Does the paper's constant depend only on `δ` and the quasiconvexity constant, as 10.1 says? The text could not be read legally.

## Earlier findings

- R01 — repaired: `infDist_geodesic_le` now has `[IsGeodesicSpace X]` (line 322), with a Check in 2.1.
- R02 — repaired: Layers 2–3 assume `δ ≥ 0`; both theorems carry `(hδ : 0 ≤ δ)`.
- R03 — repaired: `IsHyperbolicGroup.isFinitelyPresented` is a theorem proved from `exists_isDehnPresentation`.
- R04 — repaired: the Check uses `ℝ × {0, 4}`; `B̄((0, 0), 3)` misses the second line and `S = {(n, 0) : |n| ≤ 6}`.
- R05 — repaired: the Check is the Klein-bottle group `⟨a, b | a² = b²⟩`.
- R06 — repaired: local-to-global, `∂ℍⁿ⁺¹`, types `FP_∞` and `FL`, and Bowditch's identification are stated.
- R07 — not repaired: deferred (D01).
- R08 — repaired: 5.2 states the converse with `δ = δ(K, M)`; "Not treated" keeps only the gap theorem.
- R09 — repaired: 5.4 cites FinitenessAndDualityOfGroups §§4.4 and 8.4.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 Švarc–Milnor (sampled) | `ℝ × {0, 4}`, `R = r = 1`; `r ≤ 0` in Lean | ball radius 3 misses line 4; `S = {(n,0): \|n\| ≤ 6}`; `r ≤ 0` forces a point, `G` finite | holds; DK18 Thm 8.37 matches | none |
| 1.4 commensurability (sampled) | kernel `F₂ → ℤ/k` | index `k`, rank `k + 1`; `k = 2` gives 3 | holds; DK18 §8.2 | none |
| 2.1 insize implies thin | `a ∈ [x,y]`, `d(x,a) ≤ (y\|z)_x` | `d(a,z) ≤ d(x,z) − d(x,a) + δ`; `(a\|z)_x ≥ d(x,a) − δ/2`; total `2δ` | holds | none |
| 2.2 polygons, bigons, trees (sampled) | `n = 2, 3`; `n = 1` | `δ·1`, `δ·2`; GdlH count `2^k + 2` gives `⌈log₂(n−1)⌉ ≤ ⌈log₂ n⌉`; DK18 11.3, 11.4, 11.6 match | holds | none |
| 2.4 Checks | `ℝ²` square; `4n`-cycle | `t/√2` vs `(1 − 1/√2)t`; `n, n, 0` | hold | none |
| 3.3 Lean | `L = 0`, constant `ℝ² → ℝ` | hypothesis holds by `simp`; `ℝ²` not hyperbolic | false at `L = 0` | R02 |
| 3.3 Check, graph of `\|x\|` | `(±t, t)`, `(±t/2, t/2)` | pair sums `3t`, `√2 t`, `√10 t` | holds | none |
| 3.4 local geodesics | closed loop, `k > 8δ`; circle | `b − a ≤ 2δ(k+4δ)/(k−4δ) < 6δ < k`; circle `δ ≈ ℓ/4`, loop `2δ`-local | holds; DK18 11.45 is `k = 6δ`, `(3, 4δ)` | C02 |
| 3.2, 3.4 Lean with degenerate constants | `δ < 0`; `L ≤ 0`; `C < 0` | `δ < 0` gives Rips `0`; `L ≤ 0` bounds the domain or image by `C`; `C < 0` empty | hold | none |
| 4.4 boundary of a group (sampled) | cone types of `ℤ`; `D∞` | three types; `\|ρ(m)uᵏ\| = m + k(n − m)`; kernel `⟨r⟩` infinite at `\|∂\| = 2` | holds; DK18 11.130 matches | none |
| 5.1 Check, family `(1, 2)` | base `0`, points `1, 3, 2` | products `1, 1, ½`; `δ ≥ ½` | holds | none |
| 5.2 Dehn (sampled) | `⟨a \| a²⟩`; minimal non-geodesic `u` | `u = aa`, `v = []`; `u·v′⁻¹` reduced at the junction, so `toWord = u ++ v` | holds; DK18 11.150, 11.146, 11.148, 11.181 match | C02, C06 |
| 5.3 word, conjugacy (sampled) | DK18 Thm 11.213 | statement matches | holds | none |
| 5.4 Rips complex (sampled) | slim-triangle cases for `x′` | `d(x′, y) ≤ ⌊d/2⌋ + 2δ` or `d + 2δ − ⌊d/2⌋`; needs `⌊d/2⌋ ≥ 2δ`; Lean `12(δ+3)+2 = 4·3(δ+3)+2` | holds; DK18 11.211 | none |
| 6.2 centralizers (sampled) | DK18 items 2–5 | item 2 `ℤ²`, item 3 solvable, item 4 Tits | true; locator partial | C03 |
| 7.1 uniform convergence (sampled) | trivial group on a tripod | 6 triples compact; `X` unbounded | holds; DK18 11.131–11.135, 11.89 match | none |
| 7.2 Tits alternative (sampled) | `A × B`; `PSL(2, ℤ)` | infinite subgroup of hyperbolic group has infinite order element; item 4 matches | holds | none |
| 7.3 limit sets (sampled) | `⟨g⟩` | `{g^{+∞}}` closed invariant; HS25 Lemma 3.10 lacks `\|ΛH\| ≥ 3` | holds as stated here | none |
| 7.4 annuli (sampled) | free group, bridge of length `d ≥ 2` | README order: chain unbounded, `∞`; Bowditch's intended order: `d − 1`; 12 orbits | definition reversed | R03 |
| 7.5 quasimetric (sampled) | Bowditch §4 | `ρ = max (xᵢxⱼ\|y_k y_l)`; no graph in the source | true in substance | C04 |
| 7.6 Bowditch, Lean | finite `G`; virtually `ℤ` | `Θ₃(Y)` not compact; two-point boundary not perfect | holds | none |
| 9.1 height (sampled) | `G₀`, `H₀ = H ∩ G₀`; `BS(1,2)`; `n = 0` | `gᵢ⁻¹gⱼ ∈ H ∩ G₀ = H₀`; `⟨a^(2^(n−1))⟩` infinite; empty meet gives `0` | holds; AGM16 3.23, 3.24 match | none |
| 9.3 intersections (sampled) | `H = ⟨a⟩`, `g = b` | trivial intersection, commensurator `G`; AGM09 3.4, 3.5 match | holds | none |
| 9.4 Check | `H = ⟨a, bab⁻¹⟩` | `H ∩ bHb⁻¹ = ⟨bab⁻¹⟩`, `H ∩ b⁻¹Hb = ⟨a⟩`; not `H`-conjugate; `P = (⟨a⟩)` | holds | none |
| 10.1 Gitik, Lean | `A = B`; `A ≤ B`; `K < 0` | hypothesis vacuous, `A ∗_A A = A`; `K < 0` has no quasiconvex subgroup | holds | none |
| 10.2 conjugates | `F₂ × ℤ/2`, `H₀ = 1`, `H₁ = ⟨a⟩ × ⟨z⟩`, `F = {z}` | `z ∈ g₁H₁g₁⁻¹` for all `g₁` | false | R01 |
| 11.2 normal forms | trefoil, `b a a b` | image `10 > 9`: geodesic; projection `B, bA, B` | false clause | R05, C05 |
| 11.3 rungs | `ℤ² = ⟨a⟩ ∗_{⟨a⟩}`; amalgam case | `C = A` almost malnormal, rungs of length `n`; amalgam: quotient in `C ∩ x⁻¹Cx` | false for HNN | R04 |
| 11.5 Check, Klein bottle | `⟨a, b \| a² = b²⟩` | `⟨a²⟩` index 2 in each factor; `ℤ² = ⟨a², ab⁻¹⟩` | holds | none |
| 11.6 second bullet | `C` almost malnormal in `A` only | edges at a `B`-vertex: finite height of `C` in `B` by 9.2 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.4, 1.5 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.2 | main | yes | coarse Lipschitz maps and quasi-isometries; word metrics; geometric actions |
| 1.3 | PolyhedralAndCubicalComplexesDictionary §§2.2, 4.1, 7.3 | open head | yes | string pseudometric; dimension ≤ 1 complexes are Serre graphs; `d₁` combinatorial on vertices |
| 1.3 | CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 3.1, 3.2, 3.3 | main | yes | `dist_cayleySimpleGraph`; Gromov's inequality; boundary; Rips–Gromov with factor 3 |
| 2.1–2.4 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | both forms of hyperbolicity |
| 2.3 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | Gromov and Rips hyperbolicity with their constants, for the projection and quasiconvexity bounds |
| 3.1–3.4 | CoarseGeometryOfGroupsDictionary §§1.2, 1.3, 3.1, 3.3 | main | yes | quasi-geodesics not assumed continuous |
| 4.1–4.4 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 1.5, 3.2, 4.3 | main | yes | extended product is the infimum of `liminf`, as the Lean copy has |
| 4.5 | CoarseGeometryOfGroupsDictionary §§1.5, 3.2, 4.3 | main | yes | ends; boundary |
| 4.5 | GeometricTopology §7.1 | main | yes | closed hyperbolic manifolds as `ℍⁿ/Γ`, `Γ` torsion-free cocompact discrete |
| 4.5 | FuchsianOrbifolds §2.3 | main | yes | Poincaré's polygon theorem |
| 4.3 (text) | TeichmullerGeometry §5.2, GeometricTopology §7.2 | main | yes | comparison only: both extend by their own arguments |
| 5.1, 5.2, 5.5 | CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 3.1, 4.1 | main | yes | hyperbolic groups for some finite set |
| 5.3 | FreeGroupsAndLimitGroups §1.1 | main | yes | conjugacy by cyclic reduction |
| 5.4 | FinitenessAndDualityOfGroups §§1.2, 1.6, 4.1, 4.4, 8.4 | main | yes | finiteness types; finite index; vcd; finite homological type; `χ(G) = χ_ℚ(H)/[G : H]` in §8.4 |
| 6.1 | CoarseGeometryOfGroupsDictionary §§1.3, 4.2, 5.2; FreeGroupsAndLimitGroups §4.6 | main | yes | `IsLoxodromic`; translation length on trees |
| 6.2 | FreeGroupsAndLimitGroups §1.6 | main | yes | centralizers are cyclic on the maximal root |
| 7.1–7.4, 7.6 | CoarseGeometryOfGroupsDictionary §§2.1, 2.2, 5.1, 5.2 | main | yes | `IsCocompactAction`, convergence actions, conical points |
| 7.2 | CoarseGeometryOfGroupsDictionary §§5.1, 5.2 | main | yes | convergence actions and limit sets (§5.1); loxodromic elements with their two fixed points (§5.2) |
| 7.3 | CoarseGeometryOfGroupsDictionary §§5.1, 5.2 | main | yes | `limitSet` of a subgroup acting on `∂G` (§5.1); dynamical conical points (§5.2) |
| 7.1 (text) | RelativelyHyperbolicGroupsAndDehnFilling §4.1 | open head | yes | proper actions induce convergence actions; not a *Needs* |
| 7.5 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | Gromov's inequality |
| 8.1 | CoarseGeometryOfGroupsDictionary §4.2 | main | yes | `IsQuasiconvex` |
| 10.1 | FreeGroupsAndLimitGroups §4.5 | main | yes | one-edge graphs of groups are amalgams and HNN extensions |
| 10.2 | FreeGroupsAndLimitGroups §§4.1, 4.2 | main | yes | graphs of groups and `π₁` |
| 11.1, 11.2, 11.5 | FreeGroupsAndLimitGroups §§4.1, 4.2, 4.5, 4.7, 4.9 | main | yes | Bass–Serre tree; elliptic–hyperbolic dichotomy |
| 11.3 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | change of finite family |
| Scope | RelativelyHyperbolicGroupsAndDehnFilling §7.4; CATZeroSpacesPartII §§3.5, 11.3, 12.3 | open heads | yes | hulls and multiplicity; negatively curved spaces; flat plane theorem; Gromov boundary comparison |

- Downstream use: Agol's Lemma 4.1 ping-pong step (10.2; Summary and Agol's text), 7 clauses: non-elementary hyperbolic `G` → 5.1 and Mathlib `Group.IsVirtuallyCyclic`; quasiconvex `Hᵢ` → Dictionary §4.2; infinite index → Mathlib `Subgroup.index`; finite `F ⊆ G ∖ H₀` → `Finset`; conjugates → `MulAut.conj`; join quasiconvex and disjoint from `F` → 10.2, false without a hypothesis on finite normal subgroups (R01); free product → Mathlib `Monoid.CoprodI.lift`.
- Downstream use: RelativelyHyperbolicGroupsAndDehnFilling §8.2, uniform hyperbolicity of fillings, 2 clauses: linear isoperimetric function with relators of bounded length → README 5.2, fourth bullet; `δ = δ(K, M)` → same bullet; absent from `Suggested.lean` although the scratch statement elaborates (C06).
- Downstream use: GeometricallyFiniteKleinianGroups, `∂ℍ³ ≃ₜ Ĉ`, 3 clauses: `ℍ³` → Tau Ceti `TauCeti.UpperHalfSpace`; visual metrics → `IsVisualMetric` (4.2); the homeomorphism → `nonempty_homeomorph_gromovBoundary_upperHalfSpace` (4.5).
- Source locators checked against the text: 52. DK18 36 (Thm 8.37, §8.2, Lemmas 11.3, 11.4, 11.6, 11.22, 11.53, 11.57, Prop. 11.58, 11.75, 11.83, Ex. 11.85, 11.86, Cor. 11.89, 11.103–11.105, 11.108, the list after Problem 11.127, 11.128, 11.130–11.135, 11.45, 11.146, 11.148–11.150, 11.181, 11.211–11.213); Bowditch 1998 7; AGM16 3; AGM09 2; Halder–Sardar 3; Agol 1.
- Library declarations opened at the pins: Tau Ceti `TauCeti/GroupTheory/TrivialIntersection.lean` (`IsTISubgroup` is malnormality), `TauCeti/Geometry/Manifold/Riemannian/Geodesic/MetricSegment.lean` (`isGeodesicSpace_of_completeSpace`), `TauCeti/Topology/MetricSpace/Length.lean` (the normed-space instance of `IsGeodesicSpace`); Mathlib `IsMulTorsionFree` (for groups: no element of finite order). No hyperbolicity statement exists in the pinned Tau Ceti; nothing in `Suggested.lean` duplicates the pins.
- Cross-roadmap citations resolved: 40 sections in 9 roadmaps (table above); all exist and state what is used. The seven named consumers and the five roadmaps of the Scope are all on main or open.
- Elaboration: `lake env lean` on `Suggested.lean` gives `sorry` warnings only. The elaborated types of the 86 declarations were compared with the README; no needed section binder is lost (the instance binders the listing flags are present unnamed). One-tactic probes (`infer_instance` on `isGeodesicSpace_upperHalfPlane`, `simp` on `exists_orderOf_eq_zero` and on height ≤ width) do not close.
- Dependency check: `depcheck: 48 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.

Overlap check: read CoarseGeometryOfGroupsDictionary, AsymptoticDimension and FreeGroupsAndLimitGroups (main), and RelativelyHyperbolicGroupsAndDehnFilling, HyperbolicGroups, QuasiIsometries, CubicalHierarchiesAndCombination and GeometricallyFiniteKleinianGroups (open). The vocabulary is the Dictionary's and is cited; graphs of groups are FreeGroupsAndLimitGroups'; proper actions inducing convergence actions are RelativelyHyperbolicGroupsAndDehnFilling §4.1's, with the cocompact case here; graphs of spaces are CubicalHierarchiesAndCombination's; finite asymptotic dimension is AsymptoticDimension's and not treated here. The Švarc–Milnor lemma, the Morse lemma, quasi-isometry invariance, Dehn presentations and centralizers are shared with HyperbolicGroups and QuasiIsometries (D01).

Source independence: 12 passages compared with 6 sources (DK18, Bowditch 1998, AGM09, AGM16, Halder–Sardar, Agol), none shared beyond statements the mathematics forces; largest share DK18, 56 of about 190 locators; contents compared with DK18 Chapters 8 and 11: independent (Layer 2 groups §§11.8, 11.1, 11.6–11.7 in another order, Layer 3 puts local geodesics last, Layers 5–11 draw on other sources). Bridson–Haefliger, the second largest share, could not be read.

Research link: Layers 8–11 are the hyperbolic-group inputs to Agol's proof of the virtual Haken conjecture (Agol 2013, with Groves–Manning): finite height (Gitik–Mitra–Rips–Sageev 1998), the malnormal core (Definition A.5), the ping-pong step of Lemma 4.1 and the Bestvina–Feighn combination theorem (1992). Rests on Agol's text, read, and the README's consumers.

Scope: mainstream mathematics — geometric group theory; headlines stated in Druţu–Kapovich (AMS Colloquium Publications 63, 2018; authors' file read), Bowditch (J. Amer. Math. Soc. 11, 1998; author's preprint read), Agol–Groves–Manning (Geom. Topol. 13, 2009; arXiv read), Bridson–Haefliger (Springer, 1999; not opened). No cited author is the pull request's author.

## Not verifiable

- Bridson–Haefliger (Springer, no open copy): I.8.19, I.1.9, III.H.1.6, 1.7, 1.11, 1.13, 1.17, 2.9, 3.9, 3.21, III.Γ.2.6, 2.11, 3.2, 3.3, 3.10, 3.15, 3.17, 3.23.
- Ghys–de la Harpe (Birkhäuser): Chapitre 2 (2.2), Chapitre 7 §3 (4.2), Chapitre 8 §3 and Corollaire 36 (4.4, 7.2). Coornaert–Delzant–Papadopoulos, Chapitre 3, Théorème 1.4 (3.4).
- Gitik–Mitra–Rips–Sageev (Trans. AMS, publisher refuses automated access): Definitions 0.1–0.3, Lemma 1.2, Theorem 2.2, Lemmas 2.6–2.10 (8.2, 8.3, 9.1, 9.2).
- Gitik 1999 (10.1), Kapovich 2001 (11.5, 11.6), Bowditch 2012, Proposition 6.1 (7.2), Tukia 1994 (7.2), Brown 1987, Proposition 1.1 (5.4), Bestvina–Feighn 1992 and its addendum (11.3–11.5), Swenson 2001 (8.2), Ol'shanskii 1993, Lemma 1.16 (6.3): no legal copy reached.
- Druţu–Kapovich: read in the authors' file; the publisher's page for the printed numbering was refused.

## Source issues

- **Misprint** in Bow98 at §6, the definition of `A < B` (author's preprint, p. 16): the source says `A < B` means `M = int A⁻ ∪ int B⁺`; it should be `M = int A⁺ ∪ int B⁻`, as its two parenthetical equivalents state; affects a stated result.
- **Error** in DK18 at Theorem 11.132, p. 411: the source says a boundary uniform convergence action makes the isometric action geometric; it should assume every point lies uniformly near a centroid of an ideal triangle (the trivial group on a tripod fails); affects a stated result.
- **Error** in HS25 at Lemma 3.10: the source says the limit set of every infinite subgroup is the minimal closed invariant set; it should assume the subgroup non-elementary (for `⟨h⟩` one fixed point is a smaller invariant set); affects a stated result.

## For the human reviewers

- Ownership (D01): HyperbolicGroups and QuasiIsometries, open and by another author, still state the Švarc–Milnor lemma, the Morse lemma, quasi-isometry invariance and Dehn presentations; neither cites this roadmap, and CoarseGeometryOfGroupsDictionary on main routes these results to them (its README, line 1329).
- Licence: 2.4 and the Checks of 1.1 and 1.2 take the `log 24` proof and counterexamples from HyperbolicGroups and QuasiIsometries with credit (README lines 472–473, 1739–1746); whether that reuse needs the other author's agreement is open.
