<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34471#issuecomment-7714684430 -->
Review (claude) of a446ca5

Verdict: accepted

**Source independence:** 31 passages compared with 5 sources (DK18, Bow12, Bow99, BV25, SpW13), none shared beyond what a statement of a dozen words forces (the three sentences of 6.1's API state Bow12, Lemma 2.2 and can hardly be put otherwise); largest share DK18, 50 of 86 locators in the layers; contents compared with DK18: independent (Layer 1 draws on its chapters 8, 7 and 9, Layer 2 on 5, Layers 3 and 4 on 11, 3 and 4, and Layers 5 to 7 are not from it).

**Research link:** the sections are the vocabulary in which Bowditch (2012) and Blayac–Viaggi (2025) state relative hyperbolicity, Špakula–Willett (2013) state rigidity of Roe algebras, and the eleven papers of the README's downstream table state their theorems; rests on that table and on the five texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: both findings of the first round are repaired, the nine smaller remarks are applied, and the passages the repair added (the closed limit set under the convergence property, finite generation of quasiconvex subgroups, the nonempty clause in "geometric", the comparison of the two boundaries in 4.3) survive recomputation. No new finding. There are two small corrections and two format notes, none blocking; the main one is that the graph form and the dynamical form of relative hyperbolicity in 6.2 differ on elementary groups and the text does not say so.

## C01 — The graph form and the dynamical form of 6.2 are different predicates on elementary groups, and two API bullets hold only in the graph form

In 6.2 the three "forms" stand under one name, and the API then says "If `G` is hyperbolic (4.1), it is hyperbolic relative to `∅`" and "An infinite group is hyperbolic relative to `{G}`" (lines 854–859) without naming a form. A reader who takes the forms as interchangeable, as the word suggests, would try to prove both in the dynamical form and fail.

Both bullets are true in the graph form, by the routes given. In the dynamical form both fail. A finite group is hyperbolic (4.1 says so), but no action of it on a space with at least three points has a conical point (the API of 5.2) and a bounded parabolic point needs an infinite stabiliser, so it has no geometrically finite action at all. And no group is hyperbolic relative to `{G}` dynamically: if `p` is bounded parabolic with `G_p = G`, a second point `y` cannot be bounded parabolic (its infinite stabiliser would fix `y ∈ Y ∖ {p}`, against proper discontinuity there) and cannot be conical (`γ_n p = p` forces `b = p`, so `γ_n y → a ≠ p`, and proper discontinuity on `Y ∖ {p}` makes `(γ_n)` eventually constant on a subsequence, which would send two points to `p`). Bow12, §6, notes after the definition that the space of a geometrically finite action is perfect (Bow12 line 1563), which is the same phenomenon.

Smallest change: write "in the graph form" in the two bullets, and add one Check to 6.2 saying that the dynamical form excludes finite groups relative to `∅` and every group relative to `{G}`, so the forms agree only away from these cases (the cited direction, from BV25, Definition 6.7, statement (1), is unaffected).

## C02 — The supremum distance between maps is not defined in DK18, Definition 8.9

1.1 cites "DK18, Definition 8.9, where `dist(f, g)` is the supremum of these distances" (lines 103–104). Definition 8.9 only uses the notation (DK18 line 12093–12095); the supremum distance between two maps is defined in §2.1, in the paragraph after the Hausdorff distance (DK18 line 1878–1882). A reader who opens Definition 8.9 does not find the definition. Cite §2.1 for the distance between maps and keep Definition 8.9 for coarse inverses.

## N01 — The independence of quasiconvexity from the generating family (4.2) has no locator to a stated theorem

The cited block of 4.2 says, correctly, that DK18 does not state it and derives it from the Morse lemma (Theorem 11.40) as in the proof of Theorem 11.49; both locators are right (DK18 lines 17303, 17544–17552). A source that states it as a result would serve a reader better; the author would know one. Nothing rests on it here.

## N02 — The route of 3.3 chooses a point `z` with `d(z, y) = d(q, y)` on the geodesic, which exists only when `d(q, y) ≤ d(x, y)`

When `d(q, y) > d(x, y)` the hypothesis gives `d(x, q) < 2δ` directly, so the bound `4δ` holds with `z = x`; one clause would say so. DK18's proof treats the corresponding case separately (DK18 line 17192–17195).

## Verified sound

**Repairs of the first round, finding by finding.**

- First-round F01 (limit set closed without hypothesis): repaired. 5.1 now reads "If `Y` is compact Hausdorff and `G` has the convergence property, the limit set is closed", with a route, and keeps only invariance and emptiness for finite `G` unconditionally; the twisted disc is a negative Check. I recomputed the route in both directions (table below). The cited half agrees with Bow99, §2 (Bow99 line 493–497) under its standing hypothesis (Bow99 line 436).
- First-round F02 (two owners of the four-point form): repaired, differently from the first option offered. The scope now says "This roadmap defines no four-point predicate: it owns `δ`-hyperbolicity in the Gromov-product form, and 3.1 proves that a space is `δ`-hyperbolic exactly when it satisfies that four-point condition with `δ′ = 2δ`. Neither roadmap supplies the other." At the head of InjectiveMetricSpacesAndTightSpans the predicate is `IsFourPointHyperbolic δ X` with `+ δ` (its Conventions and 4.5), and that README itself records the Gromov-product form as corresponding to half its constant. One owner per predicate, the relation a theorem here: settled.
- C01 (2.2 locator): repaired, "for the first two, DK18, the remark before Exercise 5.41; the third, and the route below, are proved here"; the remark is at DK18 line 6853.
- C02 (4.2 locators): repaired; finite generation is now proved here with constants, and the cited block separates what Remark 11.128 with Theorem 11.50 gives from what DK18 does not state.
- C03 (Exercise 11.26): repaired, "after DK18, Exercise 11.26, whose minimum prints `(x|z)_p` as its middle term".
- C04 (planned dictionaries): repaired, "planned as a roadmap of its own, would cite" and "are outside this roadmap and are the subject of a planned dictionary".
- C05 (one-ended): repaired, "for some finite generating set `S`".
- C06 (no peripheral subgroups): repaired; the clause stands under "Cited, not proved here" with Bow12, Proposition 6.1.
- C07 (local finiteness; boundary of 4.3): repaired; local finiteness is cited as `TauCeti.fintypeNeighborSetMulCayley` alone, and 4.3 says why DK18's boundary agrees with `∂_S G`.
- N01 (empty space): applied; "geometric if `X` is nonempty and …", with the Check.
- N02 (circuits): applied; "cycles up to cyclic permutation of their vertices (he also treats them as subgraphs)", as Bow12 line 326–328.

The repaired patterns were looked for elsewhere: no other closedness or compactness claim without hypotheses; no other "should cite" or present-tense ownership by a roadmap that does not exist; no other statement under "proved here" that rests on a cited theorem (5.2, 5.3, 5.4, 6.2, 4.1, 4.3 read for this).

**Dependency check**, run on the design README against the merge order:

    candidate: CoarseGeometryOfGroupsDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 25 roadmaps, 100 edges, 0 problem(s)

No UPWARD or CYCLE line. No supplier gap, no `set_option`, no machine path, no pull-request number, no LaTeX delimiter in the README, the plan or the manifest. The plan parses, has 7 layers, 20 targets and `gaps: []`, and its entries for 1.5, 2.2, 4.2, 5.1 and 6.2 say what the README says. The design has no Lean file; this lane does not elaborate, and nothing was elaborated, so the padding probe and the `#check` comparison do not apply at this stage.

**Adversarial pass** (changed passages, sampled targets, headlines):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.1 closed limit set, `cl A ⊆ Λ` | `b ∈ A ∩ U`, `Φ` collapsing for `(a, b)`, fixed `y₁, y₂ ≠ a` | `K = {y_i}`, `L = Y ∖ U ⊆ Y ∖ {b}`: all but finitely many `γ ∈ Φ` have `γy_i ∈ U`; `γy₁ ≠ γy₂` so one is `≠ x`; three neighbourhoods intersect | holds; needs three points, as stated | none |
| 5.1 closed limit set, `Λ ⊆ cl A` | `x` accumulation point of `G·y`, `cl V ⊆ U` | `y ≠ a`: `L = cl V` would give finitely many `γ`, so `b ∈ cl V`; `y = a`: `Φ⁻¹` collapses for `(b, a)` since `γ⁻¹K′ ∩ L′ ≠ ∅ ⇔ K′ ∩ γL′ ≠ ∅`; `gΦ` collapses for `(a, gb)` | holds | none |
| 5.1, small spaces | `|Y| ≤ 2`; finite `Y` with `|Y| ≥ 3` | discrete, no accumulation points, `Λ = ∅`; `K = Y ∖ {a}`, `L = Y ∖ {b}` meet under every `γ`, so no infinite collapsing set and `G` finite | consistent | none |
| 5.1 twisted disc Check | radii `1/2`, `1/√2`, `1` | orbit of size 2; dense orbit; boundary circle fixed pointwise by all of `ℤ`, so three fixed points | `Λ` = irrational moduli, not closed; not a convergence action | none |
| 5.1 Lemma 1.2 route | nets `t_γ → t`, `γt_γ → s` | two coordinates of `t` avoid `a`; compact neighbourhoods of them are pushed off every compact of `Y ∖ {b}`; `s¹ = s² = b` | holds for compact Hausdorff `Y` | none |
| 4.2 finite generation | general; `2ℤ ≤ ℤ`, `K = 1` | `d(h_(k−1), h_k) ≤ K + 1 + K`; `|h|_T ≤ n = |h|_P ≤ (2K+1)|h|_T`; `T = {0, ±2}`, `|2m|_T = m`, `|2m|_P = 2m ≤ 3m` | holds | none |
| 4.2 finite index, finite subgroups | `g = hr`; prefix `g_k` of a word for `h ∈ H` finite | `d(g, h) = |r|`; `d(g_k, 1) = k ≤ |h|` | holds | none |
| 4.2 Checks | normal closure of `a`; diagonal of `ℤ²` | exponent sum of `bⁿ` is `n`; `ℓ¹` distance of `(n, 0)` to the diagonal `min_m (|n−m| + |m|) = n`; with `{x, y, xy}` sum `2n` in `n` letters forces `xy` | agrees | none |
| 2.2 geometric, nonempty | `X = ∅`; a point; finite index `H ≤ G` | `∅`: metrically proper, cobounded, not geometric; infinite `G` on a point not metrically proper; `B′ = ⋃ r_iB` bounded | holds | none |
| 2.2 third condition ⇒ proper | `g_n k_n → k′`, `k_n → k` | `d(g_m⁻¹g_n k, k) = d(g_n k, g_m k) → 0`, infinitely many distinct `g_m⁻¹g_n` | holds | none |
| 2.1 two forms of cocompact | `ℓ²(ℕ)` with countable dense `D`; proper space | invariant open set `⊇ B + D = ℓ²`; `D + K` meagre; `cl B` compact | agrees | none |
| 1.1, 1.2 | `ℤ ⊂ ℝ`; two forms | `(C + C′)`; `d ≤ 2C + L·d(fx, fx′) + C`; converse `L(2D + C)`, value `1` for `L = 1, C = 0, D = ½` | agrees | C02 (locator) |
| 1.3 | `t + sin t`; `⌊t⌋` extension | `2h − 2 sin h ~ h³/3`; `|s−t| − 2 ≥ |s−t|/2 − 2`; lower bound `(|s−t| − 1)/L − C` | agrees | none |
| 1.5 | finite `G`; `ℤ`; free group | Mathlib `IsEmpty G.end` for finite `V`; `2`; sphere of radius `n + 1` has `4·3ⁿ` points | agrees | none |
| 3.1 one base point | smallest of four products `(x|z)_p` | `(z|w) ≥ (x|z) − δ`; then `(x|y) ≥ min((x|w), (w|y)) − δ`, three subcases, each `≥ min(…) − 2δ` | holds with `2δ` | none |
| 3.1 three-term inequality | two applications | `min(min((x|y), (y|z)) − δ, (z|u)) − δ` | holds | none |
| 3.2 extended product | `ℝ`, base `0`; sequences near the infimum | `(n|x)_0 = max(x, 0)`; `liminf (a_n|c_n) ≥ min(liminf (a_n|b_n), liminf (b_n|c_n)) − δ`; double `liminf` realised by subsequences, which stay in the class | same `δ`; same infimum | none |
| 3.2 topology | `U(ξ, R + δ)`, `δ = 0` included | `(ξ|a) ≥ min((ξ|η), (η|a)) − δ > R`; `U(ξ, R) ∩ X` open by the `1`-Lipschitz bound | hypotheses of `nhds_mkOfNhds` hold | none |
| 3.3 `δ` ⇒ `4δ`-slim | `(x|y)_q ≤ δ`, `d(z, y) = d(q, y)` | case `(x|z)_q`: `d(q, z) ≤ 2δ`; case `(y|z)_q = d(q, z)/2 ≤ (x|y)_q + δ`: `d(q, z) ≤ 4δ` | `4δ` correct | N02 |
| 4.3 boundary comparison | `ℤ`, free group | vertex set `½`-dense; products change by at most a constant | agrees | none |
| 5.2, 5.3, 5.4 Checks | dilations, translations of `OnePoint ℝ`; `OnePoint ℝ²`; trivial group on two points | `2ⁿy → ∞`, `2ⁿ·0 = 0`; translations give `a = b = ∞` or a constant subsequence; quotient `(ℝ/ℤ) × ℝ`; `γ_n = 1` | agrees | none |
| 6.2 forms | finite `G` and `∅`; infinite `G` and `{G}` | graph form: both hold; dynamical form: no conical point for finite `G`; no second point possible beside a global bounded parabolic point | forms differ | C01 |
| 6.2 Cayley graph, coned-off `ℤ²` | edge `{g, gs}`; `H = ℤ × 0` | swap forces `s² = 1`; six-vertex circuit through `H, (0,0)` for each `n ≠ 0` | agrees | none |
| 7.1 | `A = {x}`; `A = ∅`; shift; rank one | `cthickening R {x}` closed ball; empty thickening; `prop Sᵏ = |k|`; all coefficients nonzero | agrees | none |

**Library declarations opened at the pins** (file and name): all names of the supplier contracts resolve. Opened for their content: `Metric.gromovProduct` (`Mathlib/Topology/MetricSpace/GromovProduct.lean`, base point first); `NormedGroup.dist_eq` and `dist_eq_norm_inv_mul` (`Analysis/Normed/Group/Defs.lean`, `Basic.lean`: `dist x y = ‖x⁻¹ * y‖`, so the word metric is left-invariant as the Conventions say); `Group.Generators.normedGroup` (`Geometry/Group/WordMetric.lean`, a `def`; the file's TODO on the Cayley-graph distance is there); `Group.Generators.ofSet` (`GroupTheory/Generators.lean`); `SimpleGraph.mulCayley` (`Combinatorics/SimpleGraph/Cayley.lean`, right multiplication); the instance `IsEmpty G.end` for finite `V` and `SimpleGraph.nonempty_ends_of_infinite` (`Ends/Properties.lean`, needs `LocallyFinite`, `Fact G.Preconnected`, `Infinite V`); `properlyDiscontinuousSMul_iff_properSMul` (`Topology/Algebra/ProperAction/CompactlyGenerated.lean`, needs `DiscreteTopology G`, `ContinuousConstSMul`, a T2 space with compactly generated square); `TopologicalSpace.nhds_mkOfNhds` (`Topology/Order.lean`); `TauCeti.IsGeodesicSegment` (`TauCeti/Topology/MetricSpace/Length.lean`: `dist (γ s) (γ t) = |s − t| * dist x y` on `[0, 1]`, as 1.3 says) and `TauCeti.IsGeodesicSpace` (same file, for pseudometric spaces); `TauCeti.fintypeNeighborSetMulCayley`, `TauCeti.connected_mulCayley_iff` (`TauCeti/Combinatorics/SimpleGraph/Cayley/Basic.lean`); `TauCeti.PoincareDisc.radialGeodesic` (`Poincare/Geodesic.lean`, the point `u * tanh t`); `Subgroup.limitSet` and its three lemmas (`TauCeti/Analysis/Complex/Fuchsian/LimitSet.lean`). Neither pinned library has quasi-isometries, Gromov hyperbolic spaces, convergence actions, quasiconvex subgroups or propagation (searched by object).

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Dependencies; Scope; From Tau Ceti | GraphSymmetryAndCayleyGraphs 3.1 | yes, on main | yes: connectivity (`connected_mulCayley_iff`) | local finiteness no longer attributed to it |
| Scope (ownership) | InjectiveMetricSpacesAndTightSpans, Conventions and 4.5 | yes, at the head of its open pull request | yes: `IsFourPointHyperbolic δ X` with `+ δ`, Lang's normalisation | comparison only; no supplier edge |
| 3.1 Check; Scope | ContinuumRandomTrees 1.3 | yes, on main | yes: four-point condition with constant `0`, Gromov product base point first, real trees | |
| 7.1 Check | OperatorAlgebraDynamics D2.BoundedSequenceTranslation | yes, on main | yes: operators on `ℓ²(ℤ, ℂ)`, shift and matrix coefficients | comparison only |
| 5.1 Check; Scope | FuchsianOrbifoldsPartII 0.1 | yes, on main | yes: limit set by orbit accumulation | comparison only |
| 6.2 Check; Scope | FreeGroupsAndLimitGroups 4.7 | yes, on main | yes: Bass–Serre tree | comparison only |
| Scope | BallQuotientsAndComplexHyperbolicLattices 5.1, 5.2, 6.1; GeometricTopology 7.2; TeichmullerGeometry 5.2; CATZeroSpaces | yes, on main | headings and subjects match | comparison only |

**Sources, the sample.** Read at their locators this round: 1.1 and 1.2 (DK18, Definitions 8.5, 8.9, 8.10, Exercise 8.11(1)–(5), Examples 8.2(1), 8.6); 1.3 (the paragraph after Lemma 8.8); 1.5 (Definitions 9.3, 9.6, the opening of §9.1.2, Lemma 9.5, Corollary 9.20); 2.1 (the definition of cocompact, Exercise 5.39, Lemma 5.40, the definition of cobounded, all in §5.6); 2.2 (metric properness, the remark before Exercise 5.41, Exercise 5.41, Example 5.42, Definition 5.68); 3.1 (Definitions 11.1, 11.24, Exercises 11.23, 11.26, Proposition 4.67); 3.2 (§11.12 to Exercise 11.99, Definition 11.97, Lemmas 11.100, 11.101, Exercise 11.102, Lemma 11.103, Theorem 11.104, Definition 3.78); 3.3 (Lemma 11.28 and its proof, Corollary 11.29); 4.2 (Definition 11.47, Theorems 11.40, 11.49, 11.50, Remark 11.128); 4.3 (§11.15, Theorem 11.108, Definition 11.131, Corollary 11.133); 5.1 to 5.4 (Bow99, §1 definitions, Proposition 1.1, Lemma 1.2, §2 definitions, Lemmas 2.1, 2.2 and the remark after it, the limit-set paragraph; Bow12, §6 definitions, Proposition 6.1, the definition of geometric finiteness; BV25, Definition 6.7, Remark 6.8); 6.1 and 6.2 (Bow12, Definitions 1 and 2, §2 graph conventions, Proposition 2.1, the definition of fine, Lemma 2.2); 7.1 (SpW13, Definitions 1.2, 1.3, §2). Every locator holds and supports its statement, except the attribution in C02. The author flagged no locator as unverified. A maintainer left no notes.

**Completeness.** All 20 targets carry hypotheses, a locator or "proved here", and a needs line; every layer has its dependencies. The layer order is forced: Layer 4 needs 1.4, 3.1, 3.2 and 3.3; 5.3 needs 2.1; 6.2 needs 3.1, 5.4 and 6.1; Layer 7 is independent and last. No README sentence says it follows a source and no layer is named after a chapter.

**Headline theorems** (from the Summary): word metric equals Cayley-graph distance and the bi-Lipschitz change of generators (1.4); one base point with `2δ`, slim `δ` to `3δ`, `δ` to `4δ`-slim (3.1, 3.3); geometric equals properly discontinuous and cocompact on proper spaces (2.2); the convergence property gives proper discontinuity on triples, and a properly discontinuous infinite stabiliser has no loxodromic (5.1, 5.3). Each is a target of its layer with the same hypotheses; each was recomputed above. There is no Lean file at this stage to hold them.

Downstream use: a hyperbolic group with a finite generating set and its boundary with the group action (the planned higher Teichmüller dictionary, README "Downstream consumers" and the plan's consumers), 6 clauses: finite generating set → Mathlib `Group.Generators.ofSet`; word metric → 1.4; Gromov hyperbolic → 3.1; boundary and bordification with topology → 3.2; action by homeomorphisms → 3.2 and 4.3; independence of `S` → cited from DK18, Theorem 11.108 and Corollary 11.43, not a target, so a consumer fixes `S` (the README says so in 4.1 and 4.3).

Downstream use: BV25, Definition 6.7 (README downstream table), 8 clauses: compact metrisable `Y` → Mathlib `TopologicalSpace.MetrizableSpace`; action by homeomorphisms → Conventions; convergence action → 5.1; conical → 5.2; parabolic → 5.3 (BV25's form); bounded → 5.3 with 2.1; geometrically finite, finitely generated peripherals → 5.4; relatively hyperbolic → 6.2, dynamical form (see C01 for how it relates to the graph form).

Downstream use: operators of finite propagation on `ℓ²(X; H)` for a space of bounded geometry (SpW13, Definitions 1.2, 1.3, 2.1), 4 clauses: `ℓ²(X; H)` → Mathlib `lp`; coefficient `T_yx` → Conventions; propagation → 7.1; bounded geometry → 7.1.

Overlap check: read InjectiveMetricSpacesAndTightSpans, BallQuotientsAndComplexHyperbolicLattices, CATZeroSpaces, ContinuumRandomTrees, BodiesOfConstantWidth (title and vocabulary only; convex geometry); the four-point inequality is shared with InjectiveMetricSpacesAndTightSpans, which owns the predicate with constant `δ′` while this roadmap owns the Gromov-product predicate and the equivalence; the four-point condition at constant `0` is ContinuumRandomTrees' and is cited; nothing else shared. No open pull request changes this roadmap, drops an id it cites, or defines one it cites; ownership against the open roadmaps was checked by searching their heads for quasi-isometries, Gromov hyperbolic spaces, convergence actions, relative hyperbolicity, quasiconvex subgroups and finite propagation, with no second owner.

Source independence: 31 passages compared with 5 sources (DK18, Bow12, Bow99, BV25, SpW13), none shared beyond what a statement of a dozen words forces (the three sentences of 6.1's API state Bow12, Lemma 2.2 and can hardly be put otherwise); largest share DK18, 50 of 86 locators in the layers; contents compared with DK18: independent (Layer 1 draws on its chapters 8, 7 and 9, Layer 2 on 5, Layers 3 and 4 on 11, 3 and 4, and Layers 5 to 7 are not from it).

Research link: the sections are the vocabulary in which Bowditch (2012) and Blayac–Viaggi (2025) state relative hyperbolicity, Špakula–Willett (2013) state rigidity of Roe algebras, and the eleven papers of the README's downstream table state their theorems; rests on that table and on the five texts read.

## Not verifiable

- The eleven papers of the downstream table other than BV25 and SpW13 were not opened this round: they are named only as future users and no statement of the roadmap rests on them.
- Bow12, Theorem 7.10 was confirmed only through the paper's own reference to it after Definition 2.
- DK18 was read in the authors' file, whose numbering the README uses; it was not compared with the printed edition.
- No Lean was elaborated: the design has no Lean file and this lane does not elaborate.
- The tight-spans roadmap's remark that a public library outside the pins has Gromov hyperbolicity in the Gromov-product form was read in that README only; the library itself was not opened.

## Source issues

- **Misprint** in DK18 at Example 8.6(1), printed page 254: the source says the floor function is `(0, 1)`-coarse Lipschitz; it should be `(1, 1)`-coarse Lipschitz, since no map with unbounded image is `(0, C)`; affects nothing.
- **Misprint** in DK18 at Definition 8.9, equation (8.3), printed page 255: the source compares `f ∘ f̄` with the distance function of `Y`; it should be the identity map of `Y`; affects nothing.
- **Gap** in DK18 at Lemma 11.28, printed page 370: Part 1 of the proof keeps one of the two cases of Gromov's inequality; the other case gives `4δ`, so the argument proves `4δ`-thin triangles, not `2δ`; affects a stated result.
- **Misprint** in DK18 at Exercise 11.26, printed page 370: the source's minimum has `(x, z)_p` as middle term, which makes the claim immediate; it should presumably be `(y, z)_p`; affects nothing.
- **Misprint** in BV25 at Definition 6.7: the source names the conical point `p` and then states the condition for a point `x`; it should use one letter; affects nothing.

## For the human reviewers

- Scope: the roadmap is a dictionary. Its own results are textbook exercises; the deeper theorems (independence of generators, Tukia, Yaman, Bow12 Theorem 7.10) are cited, not targets (README Summary and each "Cited, not proved here").
- Licence: DK18 was read from the authors' file on an author's page; the README uses that file's numbering, not compared with the AMS edition (manifest, DK18 version note).
- Licence: InjectiveMetricSpacesAndTightSpans (its Scope section) reports a public library outside the pins with `Metric.IsGromovHyperbolicWith`; a later Lean file for 3.1 should be compared with it. Not opened here.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a446ca58ded233aac31c70cb9ee0f1e91c6e670c", "job": "REV-DESIGN-CoarseGeometryOfGroupsDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
