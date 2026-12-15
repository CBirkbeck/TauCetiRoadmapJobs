# Review of CoarseGeometryOfGroupsDictionary (pull request #6372 at f975c4a)

**Verdict:** accepted

**Summary.** Accepted, with no findings. The fifteen sampled sections agree with DK18, Bow99, Bow12, BV25, SpW13 and Sta24 at their locators. All ten sorried theorems hold under the degenerate cases and counterexamples tried, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction (the corollary cited for the boundary action of a hyperbolic group is about the group's image in the homeomorphism group) and one format note, neither blocking. One question is left for the human reviewers: a public formalisation declares a predicate whose name and body nearly match `IsGromovHyperbolicWith`.

## C01 — DK18, Corollary 11.133 is about the image of `G` in the homeomorphism group of its boundary, not about the action of `G` itself

In 4.3 (README lines 679–680) the statement that a nonelementary hyperbolic group acts on its boundary as a uniform convergence action is credited to DK18, Corollary 11.133. That corollary is about the image `Ḡ` of `G` in `Homeo(∂G)`. Someone checking the reference will find a statement about a different group, while `IsConvergenceAction G Y` in `Suggested.lean` is about `G`. The statement about `G` follows in either of two ways. DK18, Theorem 11.132 (Tukia), applied to the geometric action of `G` on a Cayley graph, gives it directly. Or one can use the corollary together with DK18, Lemma 11.130, which says the kernel is the maximal finite normal subgroup, so each fibre of `G → Ḡ` is finite. Either citation would fix the sentence. The Check of 5.4 (line 894) applies the corollary to a free group, where the action is faithful, so that use is correct as it stands.

## N01 — "On other spaces the two notions differ" (Summary, lines 28–29) would read better as "can differ"

The two notions agree on some non-proper spaces. One example is `ℚ` acting on itself by translations, where both fail: the unit ball meets infinitely many translates, and for the compact set `{1/n} ∪ {0}` and the point `0` infinitely many translates meet. The README body (2.2) gives the right reading.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Close maps, Conventions | `ℤ ⊂ ℝ`, floor; a coarse inverse with `C < 1` | inclusion is a `(1,0)`-quasi-isometric embedding and `½`-dense; floor after inclusion is 1-close to id; `C < 1` would force `ℝ → ℤ` locally constant | holds | none |
| 1.2 Coarse Lipschitz maps, quasi-isometries | floor; composites of coarse inverses | floor: `|⌊5⌋−⌊0⌋| = 5 ≤ 1·5+1`, so `(1,1)`; composite bounds `(L,3C)` and `(L,L(2D+C))` recomputed | holds | none |
| 1.3 Quasi-geodesics | `t ↦ t + sin t`; extending a discrete quasi-geodesic | `(2,2)`-quasi-geodesic; `f(π+h)−f(π−h) = 2h − 2 sin h ≈ h³/3`, not bi-Lipschitz; extension gets constants `(L, C+L)` | holds | none |
| 1.4 `dist_mulCayley_eq_wordLength` | `ℤ` with `{2,3}`; trivial group with empty family; `1 ∈ S` | lengths `|1|=2, |2|=|3|=1, |4|=|5|=|6|=2, |7|=3` equal Cayley distances; `dist 1 1 = 0 = |1|`; adjacency needs `u ≠ v`, so 1 is irrelevant | holds | none |
| 1.4 `wordLength_le_iSup_mul_wordLength` | empty `ι`; infinite `P` (all of `ℤ`) | empty: `0 ≤ 0`; with `P` all of `ℤ`, `|n|_P = 1` but `|n|_{1} = |n|`, so finiteness is needed | holds, hypothesis needed | none |
| 1.4 left invariance | free group, `a` and `ab` | `d(a, ab) = |b| = 1`; right translation by `a⁻¹`: `|(a·a⁻¹)⁻¹·ab·a⁻¹| = |aba⁻¹| = 3`, so right multiplication is not isometric | holds | none |
| 1.5 Ends | `F₂` ball of radius `n`; finite group; `ℤ` | `4·3ⁿ` complementary components of `Bₙ` in the tree; finite graph: Mathlib's `IsEmpty G.end` instance; `ℤ`: 2 ends | holds | none |
| 2.1 Cocompact and cobounded actions | dense countable subgroup `D` of `ℓ²` by translations | cobounded (`D` dense); `D + K` meagre for compact `K`, so not cocompact; quotient indiscrete | holds | none |
| 2.2 `isGeometricAction_iff` | one-point `X` with `G` infinite / finite; empty `X`; two-point indiscrete space | infinite `G`: both sides fail (`{γ : γ·pt = pt} = G`); finite `G`: both hold; empty `X` excluded by `Nonempty`; README's `ProperSMul` caveat confirmed | holds | none |
| 3.1 Gromov product convention | `0, 1, 2 ∈ ℝ` | `gromovProduct 0 1 2 = (1+2−1)/2 = 1`, `gromovProduct 1 0 2 = (1+1−2)/2 = 0`: base point first, as in Mathlib line 42 | holds | none |
| 3.1 `IsGromovHyperbolicWith` | `ℝ²`, square of side `n`; `ℍ²` ideal triangle | four-point form: `2√2 n ≤ 2n + 2δ` fails as `n → ∞`; ideal triangle: `cosh d = t/4 + 2/t`, minimum `√2` at `t = 2√2` | holds | none |
| 3.1 `isGromovHyperbolicWith_two_mul_of_basepoint` | both cases of the route; `δ < 0` | 2δ route checked case by case; `δ < 0`: hypothesis at `x=y=z=p` reads `−δ ≤ 0`, false, so vacuous | holds | none |
| 3.2 Boundaries, Gromov bordification | `∂ℝ`; inf-liminf product; Poincaré disc | `∂ℝ = {±∞}`, `(+∞|x)_0 = max(x,0)`; same `δ` on `X̄` via liminf of min; pseudo-hyperbolic distance `|u−v|/|1−ūv| → 1` | holds | none |
| 3.3 `isGromovHyperbolicWith_three_mul` | one-point space, `δ = −1`; Euclidean equilateral triangle | Rips(−1) holds (closure), but `−3`-hyperbolic needs `0+3 ≤ 0`: false, so `hδ` is needed; Euclidean slimness grows like `n√3/2` | holds | none |
| 3.3 `isRipsHyperbolicWith_four_mul` | both cases of Gromov's inequality in DK18 Lemma 11.28 | case `(x|y)_p ≥ (x|z)_p − δ` gives `2δ`; the other gives `4δ`; README's `4δ` route checked in both cases | holds at `4δ` | none |
| 4.1 Hyperbolic groups | `ℤ²` with `ℓ¹` word metric; `½`-dense vertex set | square of side `n`: `4n ≤ 2n + 2δ` fails; passing to realised graph changes the four-point constant by at most 4 | holds | none |
| 4.2 `IsQuasiconvex` | normal closure of `a` in `F(a,b)`; diagonal of `ℤ²`; `K < 0` | normal closure not quasiconvex; diagonal quasiconvex for `{x,y,xy}`, not `{x,y}` (`xⁿyⁿ` passes `(n,0)`); `K < 0` false at empty word | holds | none |
| 4.2 `IsQuasiconvex.exists_prod_eq` | `2ℤ ⊂ ℤ`, `{1}`, `K = 1` | consecutive `h` at distance `≤ 2K+1 = 3`; `T = {0, ±2}`; `|2m|_T = |m|`, `|2m|_{1} = 2|m|`: bi-Lipschitz | holds | none |
| 4.3 Boundary of a hyperbolic group (C01) | `F(a,b)`; DK18 Corollary 11.133 vs Theorem 11.132 | `(aⁿ|aⁿb)_1 = n`, `(aⁿ|bᵐ)_1 = 0`; corollary is about `Ḡ`; kernel finite (Lemma 11.130) | true, citation imprecise | C01 |
| 5.1 `HasConvergenceProperty.isConvergenceAction` | no continuity assumed; distinct triples | complete accumulation point argument: some coordinate has `tᵢ ≠ a`, `sᵢ ≠ b`, so compact sets meet finitely often; continuity unused | holds | none |
| 5.1 `HasConvergenceProperty.isClosed_limitSet` | disc twist `re^{iθ} ↦ re^{i(θ+2πr)}`; `OnePoint ℝ` translations, dilations | twist: `Λ` is circles of irrational radius, dense and not closed, so hypothesis needed; translations `Λ = {∞}`, dilations `{0, ∞}` | holds | none |
| 5.2 Loxodromic, conical | `x ↦ 2x`, translations, `x ↦ −x` on `OnePoint ℝ` | `2ⁿx` loxodromic, `0` and `∞` conical; translations: `∞` not conical; `x ↦ −x` order 2, elliptic | holds | none |
| 5.3 `IsParabolicPoint.not_isLoxodromic` | loxodromic `g` in stabiliser of `p` | powers `gⁿ` fix the other fixed point `q`, so `{γ : γK ∩ L ≠ ∅}` infinite for `K = L = {q}` | holds | none |
| 5.4 Geometrically finite | `F₂` on its boundary; `ℤ` on `OnePoint ℝ` | `γₙ = (w₁⋯wₙ)⁻¹`: limits start with `w_{n+1}` and `wₙ⁻¹ ≠ w_{n+1}`, so conical; translations: real points neither conical nor parabolic | holds | none |
| 6.1 Fine graphs | locally finite graph; Bass–Serre tree of `ℤ² ∗ ℤ` | finitely many circuits through each edge of bounded length; tree has no circuits: fine, 0-hyperbolic | holds | none |
| 6.2 Relatively hyperbolic groups | `ℤ²` coned off along `ℤ×0`; family `{G}`; Cayley graph | coned graph not fine: hexagon `H,(0,0),(0,1),(0,1)+H,(n,1),(n,0)` for every `n ≠ 0`; Cayley edge stabilisers of order `≤ 2` | holds | none |
| 7.1 Propagation, bounded geometry | shift `S` on `ℓ²(ℤ)`; projection onto `vₙ = 2^{−|n|}` | `prop(Sᵏ) = |k|`; projection has every entry nonzero, infinite propagation | holds | none |

- Source locators: about 70 locators read in the text across DK18, Bow99, Bow12, BV25, SpW13 and Sta24. Also six research-table locators: LR24 Theorems 1.1–1.2, MT26 Corollary 1.2, GT24 Theorem 1.4 and Corollary 1.5, OS24 Theorem 1.1.
- Library: 56 cited Mathlib and Tau Ceti names checked with `#check` at the pins. Opened `Mathlib/Geometry/Group/WordMetric.lean:43` (a TODO: the Cayley distance is not yet related) and `Mathlib/Combinatorics/SimpleGraph/Ends/Properties.lean:26,48`.
- Also opened: `Mathlib/Topology/MetricSpace/GromovProduct.lean:42`, `Mathlib/Topology/Algebra/ProperAction/CompactlyGenerated.lean:95`, `Mathlib/Combinatorics/SimpleGraph/Cayley.lean:36,46`, `Mathlib/Analysis/Normed/Group/Basic.lean:41`, `TauCeti/Topology/MetricSpace/Length.lean:219`.
- Cross-roadmap citations: 3 supplier citations and 13 comparison citations resolved, all present.
- Elaboration: only `declaration uses 'sorry'` warnings (10 theorems). No `set_option`, and no definition has a sorry'd body.
- One-tactic probe: `simp`, `aesop`, `exact?` and `grind` on all 10 sorried theorems. None closes a goal, so none is padding.
- Duplication: no declaration at the pins states any of the 24. Object searches (word metric vs Cayley distance, Gromov hyperbolicity, convergence and cocompact actions) found nothing.
- Pull-request text: the title, the description and the summary block match the head. It adds a new roadmap with no change outside the folder, and the merge-order paragraph (no dependency) is correct.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 Checks, contracts | ContinuumRandomTrees 1.3 | yes, main | yes: four-point condition, `fourPointCondition_iff_gromovProduct`, real trees | supplier |
| 7.1 Checks, contracts | OperatorAlgebraDynamics D2.BoundedSequenceTranslation | yes, main | yes: `⟨δᵢ, Tδⱼ⟩ = 0` for `|i−j| > N` | supplier |
| 1.4, Dependencies | GraphSymmetryAndCayleyGraphs 3.1 | yes, main | yes: `connected_mulCayley_iff` | via Tau Ceti declaration |
| Scope, 6.2 | FreeGroupsAndLimitGroups 4.7 | yes | yes: Bass–Serre tree | comparison |
| Scope | FuchsianOrbifoldsPartII 0.1 | yes | yes: limit set | comparison |
| Scope | ArithmeticFuchsianGroups 2.2 | yes | yes: convergence action on `ℙ¹` | comparison |
| Scope | TropicalAndBerkovichArithmetic 7.3 | yes | yes: Schottky groups, loxodromic elements | comparison |
| Scope | GeometricTopology 7.2; TeichmullerGeometry 5.2 | yes | yes: Mostow rigidity; Dehn–Nielsen–Baer | comparison |
| Scope | BallQuotientsAndComplexHyperbolicLattices 4.1, 5.1, 5.2, 6.1 | yes | yes: `PU(1,n)` elements and lattices | comparison, special case |
| Scope, Summary | InjectiveMetricSpacesAndTightSpans Conventions, 4.5 | yes, open head | yes: `IsFourPointHyperbolic`, `δ′ = 2δ` | comparison, neither supplies the other |
| Scope | LengthSpacesAndPointedLimitsDictionary 2.4 | yes, open head | yes: asymptotic cones | comparison |
| Scope | PolyhedralAndCubicalComplexesDictionary 2.2 | yes | yes: 1-dimensional cube complexes | comparison |
| Downstream | HigherTeichmullerTheoryDictionary | yes | cites 1.2, 1.4, 2.1, 2.2, 3.1–3.3, 4.1, 4.3, 5.1 | consumer, ordered after |

Downstream use: "G is a hyperbolic group" (4.1; HigherTeichmullerTheoryDictionary, LR24 Theorem 1.2), 4 clauses: group → Mathlib `Group`; finite `S` with closure `⊤` → Mathlib `Group.Generators.ofSet`; `d_S` → Mathlib `Group.Generators.normedGroup` (1.4); `∃ δ` Gromov's inequality → `IsGromovHyperbolicWith` (3.1). A trial definition elaborated with no extra hypothesis.

Downstream use: "G acts geometrically on X" (2.2; LR24, MT26, Sta24 §1), 6 clauses: group → Mathlib; pseudometric `X` → Mathlib; action → `MulAction`; nonempty → `Nonempty`; isometric → Mathlib `IsIsometricSMul`; metrically proper and cobounded → `IsMetricallyProperAction`, `IsCoboundedAction` (2.1, 2.2). `IsGeometricAction G G` for a word metric elaborated.

Downstream use: "∂_S G with its topology, G acting by homeomorphisms" (4.3; HigherTeichmullerTheoryDictionary), 4 clauses: sequences and their equivalence → 3.2; topology → 3.2 via Mathlib `TopologicalSpace.mkOfNhds`, `nhds_mkOfNhds`; action → 1.4 and 3.2; independence of `S` → 4.3 (DK18 Theorem 11.108, cited). Prose only; no headline needs it in Lean.

Overlap check: read InjectiveMetricSpacesAndTightSpans, LengthSpacesAndPointedLimitsDictionary, BallQuotientsAndComplexHyperbolicLattices, CATZeroSpaces; four-point hyperbolicity predicate owned by InjectiveMetricSpacesAndTightSpans, Gromov-product predicate by this roadmap (comparison `δ′ = 2δ` stated, neither supplies the other); `PU(1,n)` elements and lattices owned by BallQuotientsAndComplexHyperbolicLattices (comparison only); asymptotic cones owned by LengthSpacesAndPointedLimitsDictionary 2.4; CATZeroSpaces shares nothing.

Dependency check: 27 roadmaps, 113 edges, 0 problems. The diff outside the folder is empty.

Source independence: about 25 passages compared with 6 sources (DK18, Bow99, Bow12, BV25, SpW13, Sta24), none shared beyond forced definitions; largest share DK18, about 48 of 83 locators; contents compared with DK18: independent (Layer 1 merges Ch. 8, 7, 9 out of order; Layer 2 ↔ §5.6 placed after; Layer 3 reorders §§11.1–11.3, 11.11–11.12; Layers 5–7 from Bow99, Bow12, BV25, SpW13).

Research link: Layers 1, 2 and 4–6 give the hypotheses of Lafont–Ruffoni 2024 (LR24, Theorems 1.1–1.2, cocompact cubulation of hyperbolized groups), Magee–Thomas 2026 (MT26, Corollary 1.2), Genevois–Tessera 2024 (GT24, Theorem 1.4) and BV25's relative hyperbolicity (Definition 6.7). This rests on the README's downstream table and on those texts, read at the locators.

## Not verifiable

- Research-table locators of Lin25, Tso26, LIP24, OP25, Choi25 and GLW26 (README lines 1074–1084): not opened, because they are outside the sample and cited only as consumers.

Automatic checks set aside as false positives: three README names were reported as declared nowhere. They are `HasConvergenceProperty.isConvergenceAction`, `IsParabolicPoint.not_isLoxodromic` and `IsQuasiconvex.exists_prod_eq`, and all three are declared in `TauCetiRoadmap/CoarseGeometryOfGroupsDictionary/Suggested.lean`.

## Source issues

- **Error** in DK18 at Example 8.6(1), p. 254: the source says the floor map from the reals to the integers is (0, 1)-coarse Lipschitz; it should be (1, 1)-coarse Lipschitz, since floor(5) − floor(0) = 5 exceeds 1; affects nothing.
- **Misprint** in DK18 at Exercise 11.26, p. 370: the source says the three-term minimum has (x, z)_p as its middle term, which makes the claim immediate; it should be (y, z)_p, giving the chained inequality; affects nothing.
- **Misprint** in DK18 at Lemma 11.27, proof, p. 370: the source says dist(p, xy) is at most (x, y)_p minus 2δ, and then (y, z)_p is at most (x, y)_p minus 3δ; it should be plus 2δ and plus 3δ; affects nothing.
- **Gap** in DK18 at Lemma 11.28, pp. 370–371: the source says Gromov δ-hyperbolic geodesic spaces have 2δ-thin triangles, treating one case of Gromov's inequality without loss of generality; it should be 4δ, which the other case gives; affects a stated result.
- **Misprint** in DK18 at Lemma 11.100, p. 399: the source says the extended product satisfies Gromov's inequality with plus δ added to the minimum; it should be minus δ; affects nothing.
- **Error** in Bow99 at §2, p. 12: the source says x is a limit point exactly when some net of group elements moves a point y ≠ x to x; it should require the net to be wandering (pairwise distinct elements), since x = γy alone qualifies otherwise; affects nothing.
- **Misprint** in BV25 at Definition 6.7, p. 49: the source says p is conical but writes the converging sequences at x and at all y ≠ x; it should write p in place of x; affects nothing.

## For the human reviewers

- google-deepmind/formal-papers, `PaperLib/Topology/MetricSpace/GromovHyperbolic.lean` (Apache-2.0 per the InjectiveMetricSpacesAndTightSpans README; no header in the file), declares `Metric.IsGromovHyperbolicWith` with the binders and inequality of `Suggested.lean` line 114, plus a `0 ≤ δ ∧` conjunct; the README does not mention it.
- The same file has `IsGromovHyperbolicWith.of_basepoint` (2δ from one base point), the content of `isGromovHyperbolicWith_two_mul_of_basepoint` (`Suggested.lean` line 128), with different binders (`hδ`, `w₀` against `p`, `h`).
