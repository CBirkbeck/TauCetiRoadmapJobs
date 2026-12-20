# Review of GromovHyperbolicGroups (pull request #7168 at 760dcf0)
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason. The four findings and the correction of the previous review that this folder can settle are repaired. This full read found one new defect in the mathematics: 10.1 and `gitik_ping_pong` are not Gitik's theorem; as stated, the hypothesis forces `A = B = A ∩ B`, and the statement is proved in a few lines with `C = 2K + 1` and no hyperbolicity. There are two small corrections and no format notes. Nothing new is left for a human beyond the deferred ownership question.

## R01 (P1) — 10.1 and `gitik_ping_pong` are vacuous: for `C ≥ 2K + 1` the hypothesis forces `A = B = L`

An implementer closes this headline without ping-pong, and a consumer gets nothing from it: no pair of subgroups with `A ≠ L` or `B ≠ L` satisfies the hypothesis once `C ≥ 2K + 1` (README lines 1464–1469, `Suggested.lean` lines 650–655).

The reason is the finite generation of quasiconvex subgroups, CoarseGeometryOfGroupsDictionary §4.2: every element of a `K`-quasiconvex subgroup `A` is a product of elements of `A` of length at most `2K + 1`. Sharper: along a geodesic word for `a ∈ A`, with `h_k ∈ A` within `K` of the `k`-th prefix, `d(h_{k−1}, h_k) ≤ 2K + 1`; if `h_{k−1} ∈ L` and every element of `A ∖ L` is farther than `2K + 1` from `L`, then `h_k ∈ L`. So `a ∈ L`, hence `A ≤ L`, and likewise `B ≤ L`. The injectivity clause is then empty and `⟨A, B⟩ = A`. I checked this in Lean at the pins: the statement below, which is `gitik_ping_pong` without its hyperbolicity hypothesis, elaborates with a complete proof (axioms `propext`, `Classical.choice`, `Quot.sound` only).

    theorem gitik_trivial {G : Type*} [Group G] {n : ℕ} (P : Group.Generators G (Fin n)) (K : ℝ) :
        ∃ C : ℝ, ∀ A B : Subgroup G, IsQuasiconvex P A K → IsQuasiconvex P B K →
          (∀ a : G, (a ∈ A ∨ a ∈ B) → a ∉ A ⊓ B → ∀ l ∈ A ⊓ B, C < P.wordLength (a⁻¹ * l)) →
          (∀ l : List G, l ≠ [] → (∀ x ∈ l, (x ∈ A ∨ x ∈ B) ∧ x ∉ A ⊓ B) →
            l.IsChain (fun x y => (x ∈ A ∧ y ∈ B) ∨ (x ∈ B ∧ y ∈ A)) → l.prod ∉ A ⊓ B) ∧
          ∃ K', IsQuasiconvex P (A ⊔ B) K'      -- proved with C = 2 * K + 1

The source has two layers of subgroups, and the README merged them. Gitik, Theorem 1 (arXiv:math/9612211, p. 2): `H, K` are `μ`-quasiconvex, and the conclusion is for subgroups `H₁ ≤ H`, `K₁ ≤ K` with `H₁ ∩ K₁ = H ∩ K = G₀` whose elements shorter than `C₀` lie in `G₀`; then `⟨H₁, K₁⟩ = H₁ ∗_{G₀} K₁`, quasiconvex when `H₁` and `K₁` are (with constants of their own). The constant `C₀` "depends only on `G`, `δ` and `μ`": the proof counts the elements of `G` shorter than `2μ + δ` (p. 4), so "for all `δ, K` there is `C(δ, K)`" is not what the source gives; the Lean quantifier order, with `G` and `P` fixed first, is. The first Check shows the same collapse: `⟨a³⟩` is `1`-quasiconvex and its generator is at distance `3 = 2K + 1`, so it is an instance only if `C < 2K + 1`.

Smallest change: state 10.1 for `K`-quasiconvex `A, B` and subgroups `A₁ ≤ A`, `B₁ ≤ B` with `A₁ ∩ B₁ = A ∩ B = L`, every element of `A₁ ∪ B₁` of length at most `C` lying in `L`, the constant depending on `δ`, `K` and the generating family; conclusion `A₁ ∗_L B₁ → G` injective, and `⟨A₁, B₁⟩` quasiconvex when `A₁, B₁` are quasiconvex. Change `gitik_ping_pong` to match, and the Check to `A = ⟨a⟩`, `B = ⟨b⟩`, `A₁ = ⟨aⁿ⟩`, `B₁ = ⟨bⁿ⟩`. This is the form the family uses: RightAngledArtinGroupsAndSpecialCubeComplexes §7.5 (open) states Gitik's combination with `A' ≤ A`, `B' ≤ B` itself and does not cite 10.1.

## C01 — The docstring of `subgroupLimitSet` points to 7.2 for a statement of 7.3

It says "README 7.2 and 8.2: the limit set of `H` … README 7.2 proves that it is the Dictionary's `limitSet`" (`Suggested.lean` lines 259–261). 7.2 is the Tits alternative; the comparison is the first item of 7.3. Write 7.3 in both places.

## C02 — 5.4 installs the word metric on `G` by `letI`, against the Conventions

The Conventions say the word metric "is never an instance on `G` itself" and lives on the synonym `WordMetric P`; 5.4 defines the Rips complex "for the word metric of `P` (installed by `letI := P.normedGroup`)" (line 877), while `contractibleSpace_ripsComplex` uses `fun g : WordMetric P => g`. Say in 5.4 that the complex is taken on `WordMetric P`.

## Questions for the author

- 11.5 and 11.6 rest on Kapovich 2001 for almost malnormal edge groups and acylindrical graphs of groups. Which statements are meant, and does that paper's acylindricity allow finite (not only trivial) segment stabilizers? The text could not be read legally.
- 11.4 cites "Bestvina–Feighn 1992, the main theorem, with the 1996 addendum" and 11.3 "§1, the annuli flare condition in this form". Is the hallway condition of 11.3 (one `λ`, one `m`, `H(ρ)` for each `ρ`) the one the addendum's corrected statement uses? The publisher's server refused the file.

## Earlier findings

- R01 — repaired: 3.3 reads "a nonempty `R`-quasiconvex subset `Y` (2.3), with the graph metric of its Rips graph (1.1) at scale `C > 2R + 1`"; a geodesic cut into unit pieces gives a chain of at most `d + 1` steps, and the ladder is a Check.
- R02 — repaired: 2.3 has "geodesics are `δ`-quasiconvex, by the bigon bound of 2.2" and `C(δ, R, ε)` in both clauses, with the circle of length `4` as a Check.
- R03 — repaired: the route of 10.2 chooses the `kᵢ` "outside the orbit `H₀ · {kⱼ^{±∞} : j < i}`" and bounds the breaks `kᵢ⁻ⁿ h kⱼⁿ` for all `h ∈ H₀`; the earlier counterexample (`k₂ = c k₁ c⁻¹`) is excluded, and the avoided set is nowhere dense as claimed.
- R04 — repaired: 10.2 is now for torsion-free `Hᵢ` in a group that "may have torsion", and the Scope section says a consumer with torsion "applies it to torsion-free subgroups of finite index in them, which it has to supply". CubulatedHyperbolicGroupsAreVirtuallySpecial §8.3 (open) still applies §10.2 to `G⁺_{W_i}` and uses a tree-of-groups conclusion that 10.2 does not state; that is for that roadmap to change.
- C01 — repaired: 11.3 defines rungs ("the `σᵢ` are its *rungs*") and its Check uses the word in that sense.
- C02 — not repaired: deferred (D02)

## Deferred findings

- D01 — stands
- D02 — stands

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 Švarc–Milnor (sampled) | `ℝ × {0, 4}`, `R = r = 1`; `r ≤ 0` in Lean | `2R + r = 3 < 4`, `S = {\|n\| ≤ 6}`; `r ≤ 0` forces a one-point space, `G` finite; DK18 8.37 proper geodesic | holds | none |
| 1.3 Cayley realization (changed) | loop dart; two parallel darts; `ℤ/3`; vertex as `(e, 0)` | loop: `min(\|s−t\|, 1−\|s−t\|)`; parallel: `min(s+t, 2−s−t)`; `½ + 1 = 3/2`; `s = 0` gives `\|u⁻¹b\| + τ` | holds | none |
| 1.3 transfer | four points moved by `≤ ½` | each product changes by `≤ 3/2`, both sides: `δ + 3` | holds | none |
| 1.4 commensurability (sampled) | DK18 Cor. 8.47; kernel `F₂ → ℤ/2` | finite index and finite normal subgroup both there; rank `2·1 + 1 = 3` | holds | none |
| 2.3 (changed) | circle of length 4; ladder | midpoint at distance `1 = δ`; DK18 list has balls and unions only | holds | none |
| 3.1 taming (sampled) | piecewise geodesic through `c(ℤ ∩ [a, b])` | `d(c t, c' t) ≤ 2(L + C)`; additive constant `C + 4(L + C)`; `⌊t⌋ ↦` identity | holds; BH not read | none |
| 3.3 converse (changed) | ladder, rungs of length 3, scale 2 | `3/2`-quasiconvex; `2R + 1 = 4 > 2`; chain `≥ n` steps against distance 3; DK18 proof uses `H(Y) ⊆ N_c(Y)` | holds | none |
| 3.4 local geodesics | `k = 6δ`; closed loop, `k > 8δ` | DK18 11.45: `(3, 4δ)` ✓; `b − a ≤ 2δ(k+4δ)/(k−4δ) < 6δ < k` | holds | none |
| 4.1 ray model (sampled) | DK18 11.74, 11.75, 11.83, 11.85, 11.86, 11.89, 11.103, 11.104 | `2δ`, `2δ`, `5δ`, `60δ` all as cited; star of segments of length `n`: `(x_m\|x_n)_0 = 0` | holds | none |
| 4.2 visual metrics | Dictionary's product (inf of liminf) | boundary inequality loses `δ'`, so BH's bound with `e^{2εδ'}` holds a fortiori; tree: `3 − 2 = 1` | holds; BH not read | none |
| 4.3 extension (sampled) | DK18 11.108, Cor. 11.111; `x ↦ −x` | continuity at boundary points, both functoriality clauses, equivariance; swap of two points | holds | none |
| 4.4 boundary of a group (sampled) | DK18 11.130; `D∞`; cone types of `ℤ` | 0, 2 or continuum; kernel `⟨r⟩` infinite at `\|∂\| = 2`; `v^k` stays in the cone type, `\|ρ(m)u^k\| = m + k(n−m)` | holds | none |
| 4.5 examples (sampled) | `n = 0`; `ℤ/2 ∗ ℤ/3` | space `≅ ℝ`, `OnePoint` of a point has 2 points; virtually `F₂` | holds | none |
| 5.1 Check | `ℤ`, family `(1, 2)`, points `1, 3, 2` | `(1\|3)_0 = (3\|2)_0 = 1`, `(1\|2)_0 = ½`: `δ ≥ ½` | holds | none |
| 5.2 Dehn | least integer `k > 8δ`; DK18 11.150 | `2k + 1 ≤ 16δ + 3`; `12δ` in the source | holds | none |
| 6.1 infinite order (sampled) | `ab`, `aba⁻¹`; DK18 Remark 11.128 | `τ = 2`, `1`; remark cites BH III.Γ 3.10, 3.15 as said | holds; BH not read | none |
| 6.3 `E(g)` (sampled) | `D∞`; `x` fixing one of `g^{±∞}` | `s rᵐ s⁻¹ = r⁻ᵐ`; `xgx⁻¹` shares a fixed point, so the pair: `x ∈ E(g)` | holds; Ol'shanskii not read | none |
| 7.1 uniform convergence (sampled) | DK18 11.131–11.135; tripod with trivial group; Dictionary's collapsing pair | statement of 11.132 lacks the centroid hypothesis, 11.135 has it; 6 triples, `X` unbounded; `(a, b)` = (repelling, attracting) = `(lim gₙ⁻¹, lim gₙ)` | holds | none |
| 7.4 annuli Check | bridge `v₀ … v_d` in the tree | annuli at `v₁ … v_{d−1}`: `d − 1`; `4·3 = 12` orbits | holds | none |
| 8.1 equivalences (sampled) | DK18 11.49, 11.50, 11.128; Halder–Sardar 4.1(1), (2), (3), (7) | each item of 8.1 found there | holds | none |
| 8.4 nowhere density | Halder–Sardar 4.2, 4.3; `H` virtually cyclic | source uses minimality for infinite `H`; README treats `\|ΛH\| ≤ 2` apart | holds | none |
| 9.1 height | `BS(1, 2)`; `H₀ = H ∩ G₀` | conjugates of `⟨a⟩` are `⟨a^{2^k}⟩`, cosets `t^k⟨a⟩` distinct; `gᵢ⁻¹gⱼ ∈ G₀ ∖ H₀ ⇒ ∉ H` | holds | none |
| 9.4 Check | `H = ⟨a, bab⁻¹⟩ ≤ F₂` | `H ∩ bHb⁻¹ = ⟨bab⁻¹⟩`, `H ∩ b⁻¹Hb = ⟨a⟩`; cosets `H, bH`; `D` two classes, `P = (⟨a⟩)` | holds | none |
| 10.1 Gitik (sampled) | `C = 2K + 1`; `⟨a³⟩`, `K = 1`; Gitik Thm 1 | `A ≤ L`, `B ≤ L` forced; generator at distance `3 = 2K + 1`; source has `H₁ ≤ H`, `K₁ ≤ K` and `C₀(G, δ, μ)` | vacuous | R01 |
| 10.2 statement (sampled) | `F₂ × ℤ/2`, `H₀ = ⟨a⟩`, `H₁ = ⟨az⟩`, `F = {z, az}`; `m = 0` | `⟨a, gag⁻¹z⟩` maps onto a free group of rank 2, so is free; `z, az ∉ H`; `m = 0` trivial | holds | none |
| 10.2 route (changed) | `h k^{+∞} = k^{±∞}`; closure of `H₀·ξ` | forces `h ∈ E(k)`; accumulation in `ΛH₀`, which `kᵢ^{±∞}` avoid; countable ∪ nowhere dense closed is nowhere dense in a perfect compactum | holds | none |
| 10.2 Checks | `F₂ × (ℤ/2)²` | `H₀ ∩ gH₁g⁻¹ = 1`; `z₁z₂` of order 2, of infinite order in the free product | holds | none |
| 11.2 tree of spaces (sampled) | `ℤ ∗_ℤ ℤ`; `ℤ² = ⟨a⟩∗_{⟨a⟩}` | `T` one edge, family `(1, 1)`: two copies glued along vertices; horizontal lines, `T` a line | holds | none |
| 11.4 Bestvina–Feighn (sampled) | `ℤ²`; `A ∗ B` | rungs of constant length `n`: no flaring, not hyperbolic; edge spaces points: flaring vacuous | consistent; source not read | none |
| 11.5 Check | `⟨a, b \| a² = b²⟩` | `a²` central, `ab⁻¹` of infinite order: `ℤ²` | holds | none |
| 11.6 Check | double of `F₂` along `⟨a⟩`; `BS(1, 2)` | `⟨a, b, b'⟩` free of rank 3; infinite height | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.4, 1.5 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.2 | main | yes | `(L, C)` with `L ≥ 1`, `C ≥ 0`; word metrics, change of family; geometric = nonempty, isometric, metrically proper, cobounded |
| 1.3 | CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 3.1, 3.2, 3.3 | main | yes | `dist_cayleySimpleGraph`; Gromov's inequality; sequential boundary; factor `3` |
| 2.1–2.4 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | Gromov's inequality and slim triangles |
| 3.1–3.4 | CoarseGeometryOfGroupsDictionary §§1.2, 1.3, 3.1, 3.3 | main | yes | quasi-geodesics as quasi-isometric embeddings of intervals |
| 4.1–4.4 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 1.5, 3.2, 4.3 | main | yes | extended product as infimum of `liminf`; `∂_S G` with the left action |
| 4.5 | CoarseGeometryOfGroupsDictionary §§1.5, 3.2, 4.3; GeometricTopology §7.1; FuchsianOrbifolds §2.3 | main | yes | ends; hyperbolic space and its isometries; Poincaré's polygon theorem |
| 5.1, 5.2, 5.5 | CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 3.1, 4.1 | main | yes | hyperbolic groups by some finite generating set |
| 5.3 | FreeGroupsAndLimitGroups §1.1 | main | yes | conjugacy by cyclic reduction (Check) |
| 5.4 | FinitenessAndDualityOfGroups §§1.2, 1.6, 4.1, 4.4, 8.4 | main | yes | `FP_n`, `FL`; finite index; vcd; finite homological type; `χ(G)` |
| 6.1 | CoarseGeometryOfGroupsDictionary §§1.3, 4.2, 5.2; FreeGroupsAndLimitGroups §4.6 | main | yes | loxodromic = infinite order with exactly two fixed points; translation length on trees |
| 6.2 | FreeGroupsAndLimitGroups §1.6 | main | yes | centralizers and maximal roots (Check) |
| 7.1–7.4, 7.6 | CoarseGeometryOfGroupsDictionary §§2.1, 2.2, 5.1, 5.2 | main | yes | `distinctTriples`, convergence property, limit set, conical points |
| 7.2 | CoarseGeometryOfGroupsDictionary §§5.1, 5.2 | main | yes | §5.1 convergence actions and the convergence property; §5.2 loxodromic elements (infinite order, exactly two fixed points) and conical points |
| 7.3 | CoarseGeometryOfGroupsDictionary §§5.1, 5.2 | main | yes | §5.1 `limitSet G Y` as accumulation points of orbits; §5.2 dynamical conical points, on compact metrisable `Y` |
| 7.5 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | Gromov's inequality for the path metric |
| 8.1 | CoarseGeometryOfGroupsDictionary §4.2 | main | yes | `IsQuasiconvex`, finite generation with `2K + 1` (used in R01) |
| 10.1 | FreeGroupsAndLimitGroups §4.5 | main | yes | amalgams as `Monoid.PushoutI` |
| 11.1, 11.2, 11.5 | FreeGroupsAndLimitGroups §§4.1, 4.2, 4.5, 4.7, 4.9 | main | yes | graphs of groups, `π₁` by a maximal tree, Bass–Serre tree, elliptic–hyperbolic dichotomy |
| 11.3 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | change of finite family |
| 7.1, Scope | RelativelyHyperbolicGroupsAndDehnFilling §§4.1, 7.4; CATZeroSpacesPartII §§3.5, 11.3, 12.3; PolyhedralAndCubicalComplexesDictionary §§2.2, 4.1, 7.3; TeichmullerGeometry §5.2; GeometricTopology §7.2 | open heads, main | yes | not *Needs*; headings exist with these subjects |

- Downstream use: Gitik's combination as RightAngledArtinGroupsAndSpecialCubeComplexes §7.5 needs it, 4 clauses: `A, B` quasiconvex → Dictionary §4.2; `A' ≤ A`, `B' ≤ B` with `A' ∩ B' = A ∩ B` → no provider (R01); short elements of `A' ∪ B'` in `A ∩ B` → 10.1 only for `A' = A`, where it forces `A = L`; `⟨A', B'⟩` quasiconvex → 10.1 after the repair.
- Downstream use: Agol's Lemma 4.1 ping-pong step (10.2; Summary), 6 clauses: non-elementary hyperbolic `G` → 5.1, Mathlib `Group.IsVirtuallyCyclic`; quasiconvex `Hᵢ` → Dictionary §4.2; infinite index → Mathlib `Subgroup.index`; `Hᵢ` torsion-free → Mathlib `IsMulTorsionFree`, the consumer supplying finite-index torsion-free subgroups (Scope); finite `F ⊆ G ∖ H₀` → `Finset`; quasiconvex free product missing `F` → 10.2, Mathlib `Monoid.CoprodI.lift`.
- Downstream use: RelativelyHyperbolicGroupsAndDehnFilling, uniform hyperbolicity from a linear isoperimetric inequality, 2 clauses: relators of length `≤ M` and area `≤ K·|w|` → 5.2, fourth item; `δ = δ(K, M)` → `exists_isHyperbolicWithGenerators_of_area_le`.
- Source locators checked against the text this round: 34. DK18 27 (Thm 8.37, Cor. 8.47, Lemmas 11.3, 11.4, 11.6, Cor. 11.43, Thm 11.45, Def. 11.47 with its list, Ex. 11.48, Thms 11.49, 11.50, Lemmas 11.53, 11.74, 11.75, 11.83, Ex. 11.85, 11.86, Cor. 11.89, Lemma 11.103, Thm 11.104, Lemma 11.105, Thm 11.108, Obs. 11.125, Remark 11.128, Lemma 11.130, Def. 11.131 to Thm 11.135, Lemma 11.150); Halder–Sardar 4 (Lemma 3.10, Prop. 4.1, Lemma 4.2, Cor. 4.3); Gitik 2 (Theorem 1 and its proof with Lemma 5); Agol 1 (Lemma 4.1).
- Library declarations opened at the pins: Mathlib `Geometry/Group/WordMetric.lean` (`wordLength`, `IsGeodesic`, `exists_isGeodesic`, `wordLength_mul_le`, `wordLength_inv`, `wordLength_wordProd_le`) and `Geometry/Group/WordProd.lean` (`wordProd_append`, `wordProd_nil`). No pinned declaration states a target of this roadmap.
- Cross-roadmap citations resolved: every *Needs* citation (5 roadmaps, table above) exists on main and states what is used; the four roadmaps named only in prose exist at their heads.
- Elaboration: `lake env lean` on `Suggested.lean` gives 50 `sorry` warnings and nothing else. Each sorried theorem was tried with `rfl`, `infer_instance` and `simp`: none closes. `gitik_ping_pong` closes with the argument of R01. The twelve signatures listed as having lost `[PseudoMetricSpace _]` or `[IsHyperbolicGroup G]` have it, as an unnamed instance binder.
- Dependency check: `depcheck: 53 roadmaps, 182 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- No change outside the folder. No process words, pull-request numbers, machine paths or `set_option` in the two files.

Overlap check: read CoarseGeometryOfGroupsDictionary, AsymptoticDimension and FreeGroupsAndLimitGroups (main), and RelativelyHyperbolicGroupsAndDehnFilling, HyperbolicGroups, QuasiIsometries, CubicalHierarchiesAndCombination, GeometricallyFiniteKleinianGroups and RightAngledArtinGroupsAndSpecialCubeComplexes (open). The vocabulary is the Dictionary's and is cited; graphs of groups are FreeGroupsAndLimitGroups'; proper actions inducing convergence actions are RelativelyHyperbolicGroupsAndDehnFilling §4.1's, which names this roadmap as owner of the absolute theory; graphs of spaces are CubicalHierarchiesAndCombination's. The Švarc–Milnor lemma, the Morse lemma, quasi-isometry invariance and Dehn presentations are shared with HyperbolicGroups and QuasiIsometries, neither of which cites this roadmap (D01). Gitik's combination is stated again in RightAngledArtinGroupsAndSpecialCubeComplexes §7.5; this roadmap is the earlier owner once 10.1 is repaired (R01).

Source independence: 20 passages compared with 4 sources (DK18, Halder–Sardar, Gitik, Agol), none shared beyond statements the mathematics forces; largest share DK18, 57 of about 130 locators; contents compared with DK18 Chapter 11 (§§11.1–11.26): independent (Layer 2 draws on §§11.1, 11.6–11.8, Layer 3 on §§11.4, 11.5, 11.10 with local geodesics last, Layer 4 on §§11.11–11.13 and 11.15, Layers 6–11 on other sources). Bridson–Haefliger, the second largest share, could not be read.

Research link: Layers 8–11 are the hyperbolic-group inputs to Agol's proof of the virtual Haken conjecture (Agol 2013, with Groves–Manning): finite height (Gitik–Mitra–Rips–Sageev 1998), the malnormal core (Definition A.5), the ping-pong step of Lemma 4.1 and the Bestvina–Feighn combination theorem (1992). Rests on Agol's text, read, and the README's consumers.

Scope: mainstream mathematics — geometric group theory; headlines stated in Druţu–Kapovich (AMS Colloquium Publications 63, 2018; authors' file read), Gitik (J. Algebra 217, 1999; arXiv text read through its DOI), Agol (Doc. Math. 18, 2013; arXiv read), Bestvina–Feighn (J. Differential Geom. 35, 1992; journal page reached, text refused). No cited author is the pull request's author.

## Not verifiable

- Bridson–Haefliger (Springer, no open copy): every BH locator, among the sampled targets III.H.1.11 (3.1), III.H.3.9 (4.3), III.Γ §2 (4.4), III.Γ.3.10, 3.15, 3.17 (6.1).
- Bestvina–Feighn 1992 and its addendum (11.3–11.5): the journal's server refused the file; no other legal copy looked for.
- Ghys–de la Harpe (4.4, 7.2), Gromov 8.5.S (6.1), Coornaert–Delzant–Papadopoulos (3.4), Ol'shanskii 1993, Lemma 1.16 (6.3), Bowditch 1998 (the publisher refused the page this round; read in the previous round), Bowditch 1999 and 2012, Tukia 1994, Brown 1987, Swenson 2001, Kapovich 2001, Gitik–Mitra–Rips–Sageev: no legal copy reached.

## Source issues

- **Error** in DK18 at Theorem 11.50, p. 380: the source says the Rips-graph metric of a coarsely connected quasiconvex subset is quasi-isometrically embedded at scales above `2c + 1`, `c` the connectedness constant; it should take `c` to be the quasiconvexity constant, as its proof does; affects a stated result.
- **Error** in DK18 at Theorem 11.132, p. 411: the source says a boundary uniform convergence action makes the isometric action geometric; it should assume every point lies uniformly near a centroid of an ideal triangle (the trivial group on a tripod fails); affects a stated result.
- **Error** in HS25 at Lemma 3.10(2): the source says the limit set of every infinite subgroup is the minimal closed invariant set; it should assume the subgroup non-elementary (for `⟨h⟩` one fixed point is a smaller invariant set); affects a stated result.
- **Gap** in Agol at Lemma 4.1, proof, p. 6 of arXiv v1: the source says conjugates of the hyperplane stabilizers generate their free product by standard ping-pong; it should restrict to torsion-free subgroups or amalgamate over finite subgroups (a central involution lies in every conjugate); affects the proof.

## For the human reviewers

- Ownership (D01): HyperbolicGroups and QuasiIsometries, open and by another author, still state the Švarc–Milnor lemma, the Morse lemma, quasi-isometry invariance and Dehn presentations; neither cites this roadmap, and CoarseGeometryOfGroupsDictionary on main routes these results to them (its README, line 1329).
- Licence: 2.4 and the Checks of 1.1 and 1.2 take the `log 24` proof and counterexamples from HyperbolicGroups and QuasiIsometries with credit (README lines 473–474, 1782–1799); whether that reuse needs the other author's agreement is open.
- Not tested: Bridson–Haefliger, the source with the second largest share of locators (about 21), could not be read; its wording and contents were not compared.
