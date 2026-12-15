<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34652#issuecomment-7719209210 -->
Review (claude) of f4c24d3

Verdict: accepted

**Source independence:** 17 passages compared with 5 sources (DK18, Bow12, Bow99, BV25, SpW13), none shared beyond forced formulas; largest share DK18, 67 of 139 locators; contents compared with DK18: independent (Layer 1 ↔ chapters 2, 8, 7, 9 in that order; Layer 2 ↔ chapter 5; Layers 3 and 4 ↔ sections of chapter 11 regrouped; Layers 5 to 7 from other sources).

**Research link:** the roadmap states the notions in which Bowditch (2012, relative hyperbolicity), Blayac–Viaggi (2025, Definition 6.7) and Špakula–Willett (2013, Definitions 1.2 to 2.1) work and in which the eleven papers of the README's consumer table state their theorems; this rests on those three texts, read at the cited definitions, and on the README's table.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted. Both findings of the round 2 review are repaired, the repaired passages are correct, and a full pass over all seven layers found no false statement, no missing hypothesis and no second owner of any object. `Suggested.lean` elaborates with `sorry` as its only warning, states all ten headline theorems and contains no padding. There is one small correction (a binder the route of one theorem does not use) and no format note; neither blocks.

## C01 — The route of `HasConvergenceProperty.isConvergenceAction` uses no continuity of the action, so its binder `[ContinuousConstSMul G Y]` is not needed

An implementer who proves the theorem as 5.1 sketches it will find the hypothesis unused, and a user with an action that is not by homeomorphisms cannot apply the theorem although it holds. How I know: let `K`, `L` be compact sets of distinct triples and suppose infinitely many `γ` have `γK ∩ L ≠ ∅`. The convergence property gives an infinite subset `Ψ` of them collapsing for a pair `(a, b)`. Choose `t_γ ∈ K` with `γ t_γ ∈ L` and a non-principal ultrafilter on `Ψ`; compactness of `K` and `L` gives limits `t ∈ K` and `t′ ∈ L`. Two coordinates of `t` differ from `a`, and at least one of the corresponding coordinates of `t′` differs from `b`; compact neighbourhoods of those two points avoiding `a` and `b` (the space is compact Hausdorff) are met by infinitely many `γ ∈ Ψ`, against collapsing. No step applies continuity of a group element. The companion theorem `HasConvergenceProperty.isClosed_limitSet` does use it (the set of attracting points is shown invariant by moving a compact set with `g⁻¹`), so its binder stays.

The smallest change: drop `[ContinuousConstSMul G Y]` from the first theorem and "by homeomorphisms" from its docstring; or, if the author prefers the section's standing hypothesis on both theorems, say so in the docstring. Either is fine; the statement is true as it stands.

## Repairs of the round 2 review

- **F01 (2.2, `ProperSMul` on a space that is not Hausdorff): repaired.** The bullet on geometric actions on proper spaces now reads "If `X` is moreover Hausdorff (a metric space), then with the discrete topology on `G` proper discontinuity is also Mathlib's `ProperSMul` (`properlyDiscontinuousSMul_iff_properSMul`, which asks for a Hausdorff `X` with `X × X` compactly coherent; here `X × X` is metrisable, hence compactly coherent)". A new Check gives the counterexample (two points at distance `0`, trivial group) and the space is listed in the layer's Examples. I elaborated the lemma under `[MetricSpace X] [ProperSpace X] [IsIsometricSMul G X] [DiscreteTopology G]`: it applies. The Check is true (row in the table).
- **F02 (`stabilizerCompl` restated Mathlib): repaired.** `Suggested.lean` no longer declares it; `IsParabolicPoint` reads `ProperlyDiscontinuousSMul (MulAction.stabilizer G p) (SubMulAction.ofStabilizer G p)`, and 5.3 says "this action is Mathlib's `SubMulAction.ofStabilizer G p`". The *Needs:* line of 5.3, the Dependencies of Layer 5, the Scope list and the Mathlib contract name it, with `SubMulAction.ofStabilizer.conjMap` for the invariance route. Both declarations resolve at the pin (`Mathlib/GroupTheory/GroupAction/SubMulAction/OfStabilizer.lean`); `conjMap` has the type the README describes (an equivariant map between the complements of `a` and `b = g • a` along `MulAction.stabilizerEquivStabilizer`), and `conjMap_bijective` exists.

The two repaired patterns were looked for in the rest of the package. Library lemmas applied outside their hypotheses: every lemma the README names was read with its binders (`isOpenMap_quotient_mk'_mul` needs `ContinuousConstSMul`, which 2.1 assumes; `SimpleGraph.nonempty_ends_of_infinite` needs local finiteness, preconnectedness, an infinite vertex type in `Type`, all stated in 1.5; `Topology.RelCWComplex.isCompact_closedCell` needs nothing further). Definitions that restate the library: the thirteen remaining definitions were searched by object in the pinned Mathlib and Tau Ceti; none is there. No further instance of either pattern.

## Verified sound

**Elaboration.** `lake env lean` on `packages/CoarseGeometryOfGroupsDictionary/Suggested.lean` from the content repository: exit 0; ten warnings, each "declaration uses `sorry`", on the ten theorems; nothing else. No `set_option`, no sorried data; thirteen definitions with real bodies and one `SubMulAction` with a proved closure field; eleven Mathlib imports and one Tau Ceti import, all existing at the pins. The elaborated types of the 24 declarations were compared with the README statements: every binder is present (`Finite ι` in the change of generators; `ProperSpace`, `Nonempty`, `IsIsometricSMul` in `isGeometricAction_iff`; `IsGeodesicSpace` and `0 ≤ δ` in `isGromovHyperbolicWith_three_mul`; `CompactSpace`, `T2Space`, `ContinuousConstSMul` in the two convergence theorems). Nothing lost.

**Headline theorems and padding.** The README's summary names ten statements: Cayley-graph distance is word length; change of generators; geometric actions on proper spaces; one base point suffices; slim triangles give `3δ`; Gromov's inequality gives `4δ`-slim triangles; finite generation of quasiconvex subgroups; the convergence property gives a convergence action; closed limit sets; no loxodromic in a parabolic stabiliser. All ten are stated; the docstring's claim that none is unstatable is right. One-tactic probe on a copy of the file, each of the ten theorems tried with `simp`, `rfl`, `infer_instance`, `exact?`, `simp` with all thirteen predicates unfolded, `aesop` and `grind`: none closes any of them. No declaration restates a definition, mirrors a Check, computes a value or treats a boundary case.

**Names.** The 24 backticked names the README gives as its own are the 24 declarations of the Lean file, and conversely. Library names opened at the pins, in the files the contract gives: `Metric.gromovProduct` with `gromovProduct_comm`, `gromovProduct_nonneg`, `gromovProduct_le_dist_left`; `Group.Generators`, `ofSet`, `wordProd`, `wordLength` (values in `ℕ`), `IsGeodesic` (`wordLength (wordProd l) = l.length`), `exists_isGeodesic`, `wordLength_le_iff`, `wordLength_eq_zero_iff`, `wordLength_inv`, `wordLength_mul_le`, `groupNorm`, `normedGroup` (a `def`); `dist_eq_norm_inv_mul`; `SimpleGraph.mulCayley`, `mulCayley_adj'` (`u ≠ v ∧ ∃ g ∈ s, u * g = v ∨ u = v * g`), `mulCayley_insert_one`; `SimpleGraph.dist`, `Walk.IsCycle`, `ComponentCompl`, `end`, `nonempty_ends_of_infinite`, the instance `SimpleGraph.instIsEmptyElemForallObjOppositeFinsetComponentComplFunctorEndOfFinite` (both for `V : Type`, as the README says), `LocallyFinite`; `ENat.card`; `ProperlyDiscontinuousSMul`, `ContinuousConstSMul`, `isOpenMap_quotient_mk'_mul`; `SubMulAction.ofStabilizer`, `SubMulAction.ofStabilizer.conjMap`; `ProperSMul`, `properlyDiscontinuousSMul_iff_properSMul`; `AccPt`; `TopologicalSpace.mkOfNhds`, `nhds_mkOfNhds`; `Topology.RelCWComplex.isCompact_closedCell`; `UpperHalfPlane.dist_eq`, `cosh_dist`; `lp.single`, `lp.instInnerProductSpace`. Tau Ceti: `TauCeti.IsGeodesicSegment` (fields `γ 0 = x`, `γ 1 = y`, `dist (γ s) (γ t) = |s − t| * dist x y` on `[0, 1]`), `TauCeti.IsGeodesicSpace`; `TauCeti.connected_mulCayley_iff` (connected exactly when the set generates), `mulCayley_reachable_iff`, `fintypeNeighborSetMulCayley`; `TauCeti.Group.conedOffCayleyGraph`; `TauCeti.PoincareDisc.radialGeodesic` (`u·tanh t`), `isometry_radialGeodesic`, `instProperSpace`; `Subgroup.limitSet`, `limitSet_zpowers_upperRightHom`, `limitSet_zpowers_dilation`, `limitSet_eq_empty_of_finite`. The module documentation of Mathlib's word-metric file still lists the comparison with the Cayley-graph distance as not done, as 1.4 says.

**Sources: the fifteen sampled targets, each read at its locator.** No locator was flagged by the author as unverified.

- 1.1: DK18 §2.1, the distance between two maps as a supremum (DK18 line 1878–1882); Exercise 8.11(4) (line 12119).
- 1.2: DK18 Definitions 8.5, 8.9, 8.10 (line 12049–12106), Exercise 8.11 (line 12113–12125), Examples 8.2(1) (line 12023), Example 8.6(1) (line 12056).
- 1.3: DK18 §8.1, the paragraph after Lemma 8.8 (line 12086–12090).
- 1.4: DK18 §7.9, the word metric as the restriction of the Cayley-graph metric with `dist_S(g, h) = |g⁻¹h|_S` (line 11045–11052), Exercise 7.83 (line 11211), Convention 7.84 (line 11220).
- 1.5: DK18 Definitions 9.3, 9.6, 9.8, Lemma 9.5, Corollary 9.20 and its use for groups (line 13562, 13639, 13667, 13592, 13846, 13864); the remark that `η` and the cardinality of `ϵ` agree when either is finite (line 13565–13567).
- 2.2: DK18 §5.6: metric properness (line 6848–6852), the remark before Exercise 5.41 (line 6853), Exercise 5.41, Example 5.42 (line 6864), Definition 5.68 (line 7211, in §5.6.5; it does say "properly discontinuous"). Also 2.1: cocompact, Exercise 5.39, Lemma 5.40, coboundedness with a ball (line 6813–6842).
- 3.3: DK18 Lemmas 11.22, 11.27, 11.28, Corollary 11.29 (line 17138–17214). The README's account of the proof of Lemma 11.28 is accurate: Part 1 treats the case `(x, y)_p ≥ (x, z)_p − δ`, which gives `2δ`; the other case gives `4δ` (computed below).
- 4.2: DK18 Definition 11.47 (line 17521), Remark 11.128 (line 18816), Theorems 11.40, 11.49, 11.50.
- 4.3: DK18 §11.15 (line 18857–18860), Theorems 11.104 and 11.108 (the latter for proper Rips hyperbolic spaces, line 18591), Definition 11.131, Corollary 11.133 (line 18960).
- 5.1: Bow99 §1: ordered and unordered triples (Bow99 line 158–174), the three definitions under the standing assumption of at least three points (line 187–203), Proposition 1.1, Lemma 1.2 (line 241–252); §2, the limit set (line 493–497). Bow12 §6 (Bow12 line 1514–1517); BV25 Definition 6.7 (BV25 line 2255); DK18 Definition 11.131.
- 5.2: Bow99 §2, the three kinds of element and Lemma 2.1 (line 436–452); Bow12 §6, conical limit points (line 1533–1535); BV25 Definition 6.7.
- 5.3: Bow12 §6, parabolic subgroups and points, bounded parabolic points (line 1519–1532), Proposition 6.1 (line 1540); Bow99, the remark after Lemma 2.2 (line 467–469); BV25 Definition 6.7.
- 5.4: Bow12 §6, the definition after Proposition 6.1 and the remark that the space is perfect (line 1558–1563); BV25 Definition 6.7 and Remark 6.8 (line 2272).
- 6.1: Bow12 §2: graphs without loops or multiple edges, circuits up to cyclic permutation (Bow12 line 319–328), property (F1) (line 362), the definition of fine graphs (line 428), Lemma 2.2 (line 436); Definition 2(1) (line 62–63).
- 7.1: SpW13 Definitions 1.2, 1.3, 2.1 and the coefficient `T_xy = e_xx T e_yy` (SpW13 line 55–57, 64–67, 282–291).

15 of 15 verified. Also read, for 3.1 and 3.2: DK18 Definitions 11.1, 11.2, 11.24, Exercises 11.23, 11.25, 11.26, Proposition 4.67, Definition 3.78, §11.12 with Definition 11.97, Exercises 11.99, 11.102, Lemmas 11.100, 11.101, 11.103, Theorem 11.104, Definition 11.120, Example 11.121; Bow12 Definition 2 and its reference to Theorem 7.10 (line 60–70).

**Adversarial table.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2 `ProperSMul` sentence (repaired) | metric `X`: the lemma elaborated; two points at distance `0`, trivial group | on `MetricSpace` the lemma applies; on the two-point space the image of `(g, x) ↦ (gx, x)` is the diagonal, not closed in the indiscrete square | true with the Hausdorff clause; the Check isolates it | none |
| 5.3 `IsParabolicPoint` through `SubMulAction.ofStabilizer` (repaired) | `ℤ` on `OnePoint ℝ` at `∞`; dilations at `0`; unfolding | `(K + n) ∩ L ≠ ∅` only for `|n| ≤ diam(K ∪ L)`; all powers of `x ↦ 2x` fix `∞ ∈ Y ∖ {0}`; the definition is `Iff.rfl` to its two clauses | same object as before | none |
| 5.3 `IsParabolicPoint.not_isLoxodromic` | loxodromic `g ∈ G_p` with fixed points `p, q` | powers `gⁿ` distinct (`orderOf g = 0`), all in `G_p`, all send `{q}` to `{q}` | true on every topological space | none |
| 5.3 invariance Check | free group on `a, t` on `G/⟨a⟩`, compactified at `p` | `p`: at most `|K|·|L|` elements of `⟨a⟩`; `tp` isolated, `Y ∖ {tp}` compact and preserved by all of `t⟨a⟩t⁻¹` | Check true | none |
| 1.1 Checks | `x`, `x + sin x`, `2x`; empty `S` | `sup |sin x| = 1`; `|x|` unbounded; vacuous | true | none |
| 1.2 two forms | constants | `d(x, x′) ≤ 2C + L·d(fx, fx′) + C`, so lower constant `3C/L ≤ 3C`; converse: `d(f̄y, f̄y′) ≤ L·d(y, y′) + L(2D + C)`, `d(f̄fx, x) ≤ L(D + C)`, `d(ff̄y, y) ≤ D` | as stated | none |
| 1.2 `ℤ ⊂ ℝ` | floor; `C < 1` | `|⌊x⌋ − ⌊y⌋| ≤ |x − y| + 1`, `|⌊x⌋ − x| < 1`; a `(L, C)`-coarse Lipschitz map `ℝ → ℤ` with `C < 1` moves nearby points by less than `1`, so is constant | `(1, 1)` and no `C < 1` | none |
| 1.3 quasi-geodesics | `γ(⌊t⌋)`; `t + sin t`; segment of length `2` | upper `L(|s − t| + 1) + C`, lower `L⁻¹|s − t| − L⁻¹ − C ≥ L⁻¹|s − t| − (C + L)`; slope in `[0, 2]`, `|f(s) − f(t)| ≥ |s − t| − 2`, `f(π + h) − f(π − h) = 2h − 2 sin h`; `d = 2|s − t|` | true | none |
| 1.4 `dist_mulCayley_eq_wordLength` | empty family (trivial group); free group, `a` and `ab`; family of all elements; a letter equal to `1` | `0 = 0`; `|a⁻¹·ab| = 1`, `|ab·a⁻¹| = 3`; `1` off the diagonal; loops are not edges and a geodesic word has no trivial letter | true | none |
| 1.4 `wordLength_le_iSup_mul_wordLength` | `ι` empty; `ℤ` with `P = {2, 3}`, `Q = {1}`; `P` all of `ℤ` | supremum `0` and `G` trivial: `0 ≤ 0`; `M = 3`, `|7|_Q = 7 ≤ 3·3`; `|n|_P = 1`, `|n|_Q = |n|` | true; `Finite ι` needed | none |
| 1.4 Check on `{2, 3}` | `n = 1, …, 7` | `2, 1, 1, 2, 2, 2, 3`; `|n|/3 ≤ |n|_{2,3} ≤ 2|n|` | true | none |
| 1.5 | finite `G`; `ℤ`; `ℤ²`; free group of rank 2 | `0`; `2`; `1`; sphere of radius `n + 1` has `4·3ⁿ` points, each the root of an infinite component, so `⊤` | true | none |
| 2.1 | empty space; countable dense `D ≤ ℓ²(ℕ)`; proper space; invariant family of compacta | `K = B = ∅`; quotient indiscrete, `D + K` a countable union of nowhere dense sets; bounded sets lie in compact balls; `K = ⋃` of orbit representatives | true | none |
| 2.2 `isGeometricAction_iff` | empty `X`; infinite group on a point; two points at distance `0`; `G` with the `{0, 1}` metric | right side true and left false, so `Nonempty` is needed and present; both false; both true; not proper, outside the statement | true both ways | none |
| 2.2 three equivalent forms | route from the local form | `d(g_n k, k′) ≤ d(k, k_n) + d(g_n k_n, k′) → 0`, so `d(g_m⁻¹g_n k, k) = d(g_n k, g_m k) → 0` | holds on pseudometric spaces | none |
| Conventions, 3.1 four-point form | expansion at `w`; square of side `n` | `−d(w, y) − d(x, z) ≥ min(−d(w, z) − d(x, y), −d(w, x) − d(y, z)) − 2δ`; `2√2·n ≤ 2n + 2δ` fails | equivalent with `2δ` | none |
| 3.1 `isGromovHyperbolicWith_two_mul_of_basepoint` | target `(x|y)_p + (z|w)_p ≥ min((x|z)_p + (y|w)_p, (x|w)_p + (y|z)_p) − 2δ`; the smallest of the four products | with `(x|z)_p` smallest, the four cases of `(x|y)_p ≥ min((x|w)_p, (w|y)_p) − δ` and `(z|w)_p ≥ min((z|y)_p, (y|w)_p) − δ` each give the bound | true | none |
| 3.1 half-plane Check | `1 + 2i` | `cosh d = t/4 + 2/t ≥ √2` at `t = 2√2`; `sinh d = 2/y` and `y/2`, equal to `1` at `y = 2` | `arsinh 1 = log(1 + √2)` | none |
| 3.3 `isGromovHyperbolicWith_three_mul` | route; one-point space with `δ = −1` | the two closed sets `{(x|p)_z ≤ δ}`, `{(y|p)_z ≤ δ}` cover the side and are nonempty because `δ ≥ 0`, so they meet; `d(p, [x, y]) ≤ (x|y)_p + 2δ`; then `(y|z)_p ≤ (x|y)_p + 3δ`; Rips `(−1)` holds, Gromov at `−3` reads `3 ≤ 0` | true; `0 ≤ δ` needed | none |
| 3.3 `isRipsHyperbolicWith_four_mul` | route; DK18's two cases | `(z|y)_q = d(q, z)/2`, `(x|z)_q ≥ d(q, z)/2`, `(x|y)_q ≤ δ`, so `d(q, z) ≤ 4δ`; DK18's treated case gives `d(z, p) ≤ 2δ`, the other `4δ`; if `d(q, y) > d(x, y)` then `d(x, q) < 2δ` | `4δ` proved | none |
| 3.2 extended product and topology | `ℝ`; inequality on the bordification; `U(ξ, R + δ)` | `(n|x)_0 → max(x, 0)`; sequences nearly realising `(a|c)` and any for `b` give the same `δ`; `(ξ|a) ≥ min((ξ|η), (η|a)) − δ > R` | true | none |
| 3.2 rays | Hausdorff distance `D` | `|s − t| ≤ D + d(ρ₁0, ρ₂0)`, so `d(ρ₁t, ρ₂t) ≤ 2D + d(ρ₁0, ρ₂0)` | true | none |
| 4.1 Checks | free group; `ℤ²`; half-dense vertex set | `(g|h)_1` the common prefix length, an ultrametric inequality; diagonals `2n + 2n`, sides `n + n`: `4n ≤ 2n + 2δ` fails; four points moved by `½` change the four-point form by at most `4` | true | none |
| 4.2 `IsQuasiconvex.exists_prod_eq` | `K < 0`; `2ℤ ≤ ℤ`; diagonal of `ℤ²`; normal closure of `a`; finite index | hypothesis false at the empty word; `T = {0, ±2}`, `|2m|_T = |m| ≤ 2|m| ≤ 3|m|`; `xⁿ` at distance `≥ n`, and coordinate sum `2n` forces `n` letters `xy`; `bⁿ` at distance `≥ n`; `g = hr` gives `d(g, h) = |r|` | true; `d(h_(k−1), h_k) ≤ K + 1 + K` | none |
| 4.3 Checks | free group; `ℤ` | `(aⁿ|aⁿb)_1 = n`, `(aⁿ|bᵐ)_1 = 0`; two classes | true | none |
| 5.1 `HasConvergenceProperty.isConvergenceAction` | `|Y| ≤ 2`; finite `G`; route | no triples; hypothesis vacuous and conclusion true; the ultrafilter argument of C01 | true, without continuity | C01 |
| 5.1 `HasConvergenceProperty.isClosed_limitSet` | both inclusions; `|Y| ≤ 2`; disc twist; `OnePoint ℝ` | two of three fixed points enter `U` and at most one image is `x`; inverses collapse for `(b, a)`; `gΨ` collapses for `(a, gb)` because `g⁻¹L` is compact; discrete, empty; irrational radii dense and not closed; `{∞}`, `{0, ∞}` | true; hypothesis and continuity needed | none |
| 5.1 ordered and unordered triples | quotient by `S₃` | preimage of the image of a closed set is a union of six closed sets; finite fibres | the two conditions agree | none |
| 5.2 | dilations; translations; `x ↦ −x`; finite group | `2ⁿ·0 = 0`, `2ⁿy → ∞`; `y + k_n → b` for two real `y` is impossible; order `2`; a single homeomorphism cannot send two points to `b` | true | none |
| 5.4 Checks | free group on its boundary; translations of `OnePoint ℝ` | `γ_nξ` begins with `w_(n+1)`, `γ_nη` with `w_n⁻¹ ≠ w_(n+1)`; for a real point `b = ∞` forces `|k_n| → ∞` and then `a = ∞ = b` | true | none |
| 6.1 | complete graph; locally finite graph | infinitely many triangles on an edge; finitely many walks of each length from a vertex | true | none |
| 6.2 | Cayley graph; one-vertex graph; coned-off graph of `ℤ²` over `ℤ × 0`; `{G}` in the dynamical form | at most `|S|` edge orbits, edge stabilisers of order `≤ 2`, trivial vertex stabilisers; no edges, stabiliser `G`; distance between `|b − b′|` and `|b − b′| + 2`, a six-cycle for each `n ≠ 0`; a second point is neither bounded parabolic nor conical | true | none |
| 7.1 | shift; rank-one projection; set form with `A = {x}`; products | `prop Sᵏ = |k|`; coefficients `v_i v_j/‖v‖² ≠ 0`; the closed neighbourhood of a point is the closed ball; supports add | true | none |

**Duplication audit.** The pinned Mathlib and Tau Ceti have no predicate of Gromov or Rips hyperbolicity, quasi-isometry, cocompact, cobounded, metrically proper or geometric action, convergence action, loxodromic element, quasiconvex subgroup or propagation (searched by object and by the usual names); the one library object the package formerly restated is now cited. Roadmaps on main and at the open heads, searched for quasi-isometric embeddings, hyperbolic and relatively hyperbolic groups, convergence groups and actions, metrically proper and geometric actions, quasiconvex subgroups, Gromov boundaries and products, coarse Lipschitz maps, ends of groups and finite propagation of operators: only inline uses, each of which the README lists under "Compared, not consumed", and the four-point predicate of InjectiveMetricSpacesAndTightSpans, with which the Scope section draws the line. No `Suggested.lean` on main declares a name of this file. The two dictionaries the README calls planned (higher Teichmüller theory; polyhedral and cubical complexes) are not on main, in an open pull request or under review on the board; the README says they are planned and gives them no ownership. No open pull request changes this roadmap, drops an id it cites or adds an id it adds; the package makes no supplier addition and states no gap.

Overlap check: read InjectiveMetricSpacesAndTightSpans, LengthSpacesAndPointedLimitsDictionary, BallQuotientsAndComplexHyperbolicLattices, CATZeroSpaces, FuchsianOrbifoldsPartII; the four-point inequality with a constant is shared with InjectiveMetricSpacesAndTightSpans, which owns the predicate with the constant put directly into the inequality (its Conventions and 4.5), while this roadmap owns the Gromov-product predicate and proves the translation `δ′ = 2δ` (both texts state the same factor, and neither supplies the other); the four-point condition with constant `0` is owned by ContinuumRandomTrees 1.3 and cited; CATZeroSpaces leaves the boundary at infinity untreated and LengthSpacesAndPointedLimitsDictionary owns pointed limits and cones only; nothing else is shared.

**Supplier citations.** No section changed in this round cites another roadmap. All citations of the README were resolved again on main, or at the open head for InjectiveMetricSpacesAndTightSpans.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 (Check), Scope, contracts | ContinuumRandomTrees 1.3 | yes, on main | yes: the four-point condition with the same inequality, its Gromov-product form, real trees satisfy it | |
| 7.1 (Check), contracts | OperatorAlgebraDynamics D2.BoundedSequenceTranslation | yes, on main | yes: the uniform Roe algebra of the integers | comparison |
| 1.4, 1.5 (Dependencies, Scope) | GraphSymmetryAndCayleyGraphs 3.1 | yes, on main | yes: Cayley graphs; realised by `TauCeti.connected_mulCayley_iff` | |
| 6.2 (Check) | FreeGroupsAndLimitGroups 4.7 | yes, on main | yes: the Bass–Serre tree of a graph of groups | comparison |
| Scope | InjectiveMetricSpacesAndTightSpans, Conventions and 4.5 | yes, at its open head | yes: `IsFourPointHyperbolic δ X` in Lang's normalisation | comparison |
| Scope | FuchsianOrbifoldsPartII 0.1 | yes, on main | yes: the limit set | comparison |
| Scope | BallQuotientsAndComplexHyperbolicLattices 5.1, 5.2, 6.1 | yes, on main | yes: cocompact lattices, proper discontinuity, cusps | comparison |
| Scope | ArithmeticFuchsianGroups 2.2 | yes, on main | yes: the convergence action of `PGL₂(K)` on `ℙ¹(K)` | comparison |
| Scope | TropicalAndBerkovichArithmetic 7.3 | yes, on main | yes: loxodromic elements of Schottky groups | comparison |
| Scope | GeometricTopology 7.2; TeichmullerGeometry 5.2 | yes, on main | yes: quasi-isometries in Mostow rigidity and in Dehn–Nielsen–Baer | comparison |
| Scope | CATZeroSpaces | yes, on main | yes: the CAT(0) metric theory | deferral |

**Supplier order.** The dependency check prints

    depcheck: 27 roadmaps, 112 edges, 0 problem(s)

with no UPWARD or CYCLE line. Every supplier is on main; the two comparisons with open or planned roadmaps are not supplies.

**Completeness and organisation.** Every layer ends with its dependencies; every target carries its hypotheses and a locator or the mark "proved here"; every *Needs:* line lists what the statement and its route use. The Checks recomputed above are true and each excludes a named wrong variant (right against left multiplication, strict against weak inequality, the empty space, the missing Hausdorff, three-point, order and fineness clauses). The layers are the roadmap's own and their order is what the dependency lines force (4 needs 1 and 3; 5.3 needs 2.1; 6 needs 3 and 5). No pull-request number, date, hand-off note or machine path in the README, the Lean file or the manifest; all sixteen cited works are in the manifest, each with a locator and no local path.

Downstream use: "`G` is a hyperbolic group" (4.1; the README's consumer table for Lin25, LR24, Tso26, MT26, LIP24), 4 clauses: finite generating set → Mathlib `Group.Generators.ofSet`; word metric → Mathlib `Group.Generators.normedGroup`, introduced locally because it is a definition; `δ`-hyperbolic → `IsGromovHyperbolicWith` (3.1); some `δ` → the statement. Written as a definition in a copy of the file; it elaborates with no further hypothesis.
Downstream use: "`G` acts geometrically on `X`" (2.2; OP25, Sta24, Choi25), 4 clauses: nonempty → `Nonempty X`; isometric → Mathlib `IsIsometricSMul`; metrically proper → `IsMetricallyProperAction`; cobounded → `IsCoboundedAction`. The instance "`G` on its own word metric" elaborates.
Downstream use: "a geometrically finite convergence action" (5.4, 6.2; BV25 Definition 6.7), 4 clauses: convergence action → `IsConvergenceAction`; conical → 5.2 (a README target; written with `Filter.Tendsto`); bounded parabolic → `IsParabolicPoint` and compactness of `MulAction.orbitRel.Quotient` of the stabiliser on `SubMulAction.ofStabilizer G p`; compact metrisable with three points → Mathlib. Written in the same copy; it elaborates with no further hypothesis.

**Copyright and scope.** Seventeen passages were set beside their sources: the definitions of 1.1, 1.2, 1.3, 1.4, 1.5, 2.1, 2.2, 3.1, 4.2, 5.1 (two), 5.2, 5.3, 5.4, 6.1, 6.2 and 7.1, and the routes of 2.1 and 3.3. What is shared is what the mathematics forces: formulas, standard names and lists of hypotheses of a definition (the longest common run is five words, in the clause on orbits of edges of 6.2). The routes are in the roadmap's own words; that of 3.3 reorganises its source's proof and corrects its constant. No table, figure, list of examples or of exercises is taken over.

Source independence: 17 passages compared with 5 sources (DK18, Bow12, Bow99, BV25, SpW13), none shared beyond forced formulas; largest share DK18, 67 of 139 locators; contents compared with DK18: independent (Layer 1 ↔ chapters 2, 8, 7, 9 in that order; Layer 2 ↔ chapter 5; Layers 3 and 4 ↔ sections of chapter 11 regrouped; Layers 5 to 7 from other sources).

Research link: the roadmap states the notions in which Bowditch (2012, relative hyperbolicity), Blayac–Viaggi (2025, Definition 6.7) and Špakula–Willett (2013, Definitions 1.2 to 2.1) work and in which the eleven papers of the README's consumer table state their theorems; this rests on those three texts, read at the cited definitions, and on the README's table.

## Not verifiable

- The eleven research papers of the consumer table (Lin25, LR24, Tso26, MT26, GT24, LIP24, OP25, Sta24, Choi25, GLW26, OS24) were not reread in this round: none is in the sample and no statement of the roadmap rests on them.
- The Tau Ceti modules other than `TauCeti/Topology/MetricSpace/Length.lean` were read in the source at the pin and not elaborated.
- The texts DK18 and Bow12 cite for facts the README lists as "cited, not proved here" (Tukia, Yaman, Bridson–Haefliger) were not opened.
- The public library that InjectiveMetricSpacesAndTightSpans reports as declaring `Metric.IsGromovHyperbolicWith` is not a pinned library and was not opened.

Automatic checks set aside as false positives: four names reported as occurring nowhere in the pinned libraries. Three are this roadmap's own theorems, declared in `Suggested.lean` (`HasConvergenceProperty.isConvergenceAction`, `IsParabolicPoint.not_isLoxodromic`, `IsQuasiconvex.exists_prod_eq`); the fourth is Mathlib's generated instance name `SimpleGraph.instIsEmptyElemForallObjOppositeFinsetComponentComplFunctorEndOfFinite`, which `#check` resolves at the pin.

## Source issues

- **Misprint** in DK18 at Example 8.6(1), printed page 254: the source says the floor function is coarse Lipschitz with constants (0, 1); it should be (1, 1), since no multiplicative constant 0 can hold; affects nothing.
- **Misprint** in DK18 at Definition 8.9, equation (8.3), printed page 255: the source compares the composite on Y with the distance function of Y; it should be the identity map of Y; affects nothing.
- **Misprint** in DK18 at Definition 11.2, printed page 363: the source says a geodesic hyperbolic space is called δ-hyperbolic; it should say a geodesic metric space, as hyperbolicity is being defined; affects nothing.
- **Misprint** in DK18 at Exercise 11.26, printed page 370: the source says the middle term of the minimum is the product of x and z; it should be the product of y and z, otherwise the claim is immediate; affects nothing.
- **Misprint** in DK18 at the proof of Lemma 11.27, printed page 370: the source bounds the distance to the geodesic by the Gromov product minus 2δ and concludes with minus 3δ; it should be plus 2δ and plus 3δ; affects nothing.
- **Gap** in DK18 at Lemma 11.28, printed pages 370–371: the source states 2δ-thin triangles after treating one case of Gromov's inequality as if without loss of generality; the other case gives only 4δ; affects a stated result.
- **Misprint** in DK18 at Lemma 11.100, printed page 399: the source says the extended inequality holds with plus δ; it should be minus δ, as the proof of Lemma 11.101 uses it; affects nothing.
- **Misprint** in BV25 at Definition 6.7, printed page 49: the source calls a point p conical and writes the condition for a point named x; it should name p throughout; affects nothing.
- **Error** in Bow99 at §2, the paragraph defining the limit set, printed page 12: the source says x is a limit point when a net of translates of some other point converges to x; it should require a wandering net, else constant nets qualify; affects nothing.

## For the human reviewers

- Scope: the roadmap is a dictionary; its ten headline statements are textbook facts (DK18, Bow99) and it proves no theorem of the thirteen research papers it names as users (`packages/CoarseGeometryOfGroupsDictionary/README.md`, Summary and Downstream consumers).
- Licence: InjectiveMetricSpacesAndTightSpans (open pull request, Scope section) reports a public library outside the pins declaring `Metric.IsGromovHyperbolicWith`; this package's `IsGromovHyperbolicWith` shares the base name. That library was not opened; the statements were not compared.
- Licence: DK18 and both Bowditch texts were read from their authors' pages (`packages/CoarseGeometryOfGroupsDictionary/sources.toml`, class author-page); the README cites the authors' numbering, which was not compared with the printed editions.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f4c24d33e4c9c1776e8bb3955a7aac25f48181fc", "job": "REV-PKG-CoarseGeometryOfGroupsDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
