# Review of CoarseGeometryOfGroupsDictionary (pull request #6372 at f975c4a)

**Verdict:** accepted

**Summary.** Accepted, with no findings. Every definition, statement, route and Check was recomputed, the ten sorried theorems of `Suggested.lean` hold on the degenerate cases and counterexamples tried, and the fifteen sampled sections agree with DK18, Bow99, Bow12, BV25, SpW13, Sta24, LIP24 and Tso26 at their locators. There are two small corrections (a corollary cited for the wrong group, and a cited statement on quasiconvexity that needs the word "finite") and one format note, none blocking. One question about a public formalisation with a matching declaration is left for the human reviewers.

## C01 — DK18, Corollary 11.133 is about the image of `G` in the homeomorphism group of its boundary, not about the action of `G`

In 4.3 (README lines 678–680) the statement that a nonelementary hyperbolic group acts on its boundary as a uniform convergence action is credited to DK18, Definition 11.131 and Corollary 11.133. The corollary speaks of the image `Ḡ` of `G` in `Homeo(∂G)`, while a convergence action in 5.1 is a property of the action of `G` itself, so a reader who opens the reference finds a statement about another group. The statement about `G` is true: DK18, Theorem 11.132 (Tukia), applied to the geometric action of `G` on a Cayley graph, gives it directly, and so does the corollary together with DK18, Lemma 11.130 (the kernel is the maximal finite normal subgroup, so `G → Ḡ` has finite fibres). Citing either would make the sentence exact. The Check of 5.4 (line 894) uses the corollary for a free group, where the action is faithful, and is correct as it stands. This point was raised on the same head before and the text is unchanged.

## C02 — "In a hyperbolic group, quasiconvexity does not depend on `P`" (4.2) holds for finite generating families only

In 4.2 the family `P` is any generating family ("finite in every application", line 619), and the cited statement at line 648 does not restrict it. Read with that `P`, it fails: in the free group on `{a, b}`, for the family of all elements every geodesic word has length at most `1`, its prefix products are `1` and `h`, and every subgroup is `0`-quasiconvex; for `{a, b}` the normal closure of `a` is not quasiconvex, by the Check at line 656. The justification that follows (the identity is a quasi-isometry from `d_P` to `d_Q`, by 1.4) is available only when both families are finite, so the intended scope is clear from it; the sentence itself should carry it: "quasiconvexity does not depend on the finite generating family `P`".

## N01 — "On other spaces the two notions differ" (Summary, lines 28–29) would read better as "can differ"

On some non-proper spaces both notions fail together (`ℚ` acting on itself by translations: the unit ball meets infinitely many of its translates, and so does the compact set `{0} ∪ {1/n}`). Section 2.2 has the exact wording. Unchanged from the earlier round.

## Verified sound

Earlier review of this head: it had no findings; its small correction (C01) and format note (N01) are not addressed, the folder being unchanged, and are repeated above.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Close maps | `x`, `x + sin x`, `2x` on `ℝ`; empty `S` | `|sin x| ≤ 1`; `|x − 2x|` unbounded; empty domain: `0`-close vacuously | holds | none |
| 1.2 Two forms of quasi-isometry | `ℤ ⊂ ℝ`, floor; `C < 1` | `d(x,x′) ≤ L·d(fx,fx′) + 3C`; converse constants `L(D+C) ≤ L(2D+C)`; `C < 1` forces a map `ℝ → ℤ` locally constant | holds | none |
| 1.3 Quasi-geodesics | `t + sin t`; `γ(⌊t⌋)` | lower bound `|s−t| − 2 ≥ ½|s−t| − 2`; `2h − 2 sin h ≈ h³/3`; extension loses `L⁻¹ + C ≤ C + L` | holds | none |
| 1.4 `dist_mulCayley_eq_wordLength` | `ℤ`, `{2,3}`; trivial group, empty family; free group | `|1|=2, |4|=|5|=|6|=2, |7|=3`; `0 = 0`; `d(a,ab) = 1 = |a⁻¹ab|`, `|aba⁻¹| = 3` | holds | none |
| 1.4 `wordLength_le_iSup_mul_wordLength` | empty `ι`; `P` all of `ℤ`, `Q = {1}` | empty: `iSup = 0`, `0 ≤ 0`; infinite `P`: `|n|_Q = |n|`, `|n|_P = 1`, no bound | holds; finiteness needed | none |
| 1.5 Ends | `F₂`, `ℤ`, finite group; realised graph | sphere of radius `n+1` has `4·3ⁿ` vertices, one component each; `ℤ`: 2; star complement: vertex components plus finitely many open edges | holds | none |
| 2.1 Cocompact, cobounded | dense countable `D ⊂ ℓ²`; proper space | quotient indiscrete; `D + K` countable union of nowhere dense compacts; closure of bounded is compact in proper spaces | holds | none |
| 2.2 `isGeometricAction_iff` | point with infinite / finite `G`; empty `X`; `(c) ⇒ (b)` route | infinite `G`: both sides false; finite: both true; empty: right side true, excluded; `d(g_m⁻¹g_n k, k) = d(g_n k, g_m k) → 0` | holds | none |
| 2.2 `ProperSMul` caveat | two points at distance `0`, trivial group | image of `(g,x) ↦ (gx,x)` is the diagonal, not closed in the indiscrete square | holds | none |
| 3.1 Four-point form, convention | `0,1,2 ∈ ℝ`; expansion at `w` | `(1|2)_0 = 1`, `(0|2)_1 = 0`; expansion gives `d(x,z)+d(y,w) ≤ max(…) + 2δ` after relabelling | holds | none |
| 3.1 `isGromovHyperbolicWith_two_mul_of_basepoint` | case `(x|z)_p` largest; `δ < 0` | `(x|y)_p ≥ (y|z)_p − δ`, `(z|w)_p ≥ (x|w)_p − δ`, sum `−2δ`; `δ<0`: hypothesis reads `0 ≥ −δ`, false | holds | none |
| 3.1 Ideal triangle Check | `1+2i`, sides `Re z = −1`, unit circle | `cosh d = t/4 + 2/t`, minimum `√2` at `t = 2√2`; `sinh d = 2/y`, `y/2`, equal at `y = 2` | holds | none |
| 3.2 Boundary, bordification | `∂ℝ`; `U(ξ,R+δ)`; asymptotic rays | `(n|x)_0 = max(x,0)` for `n > x`; `(ξ|b) ≥ min(R+δ, R+δ) − δ`; `d(ρ₁t, ρ₂t) ≤ 2D + d(ρ₁0, ρ₂0)` | holds | none |
| 3.3 `isGromovHyperbolicWith_three_mul` | route; one point, `δ = −1` | `d(p,[x,y]) ≤ (x|y)_p + 2δ`, then `(x|z)_p ≤ (x|y)_p + 3δ`; `cthickening (−1)` is closure, `0+3 ≤ 0` false | holds; `δ ≥ 0` needed | none |
| 3.3 `isRipsHyperbolicWith_four_mul` | both branches of the four-point form at `q, z, x, y` | branch 1: `d(q,z) ≤ 2δ`; branch 2: `d(q,z) ≤ d(q,x)+d(q,y)−d(x,y)+2δ ≤ 4δ`; far case `d(x,q) < 2δ` | holds at `4δ` | none |
| 4.1 Hyperbolic groups | `ℤ²`, `ℓ¹`; free group; `½`-dense vertices | square: `4n ≤ 2n + 2δ` fails; common prefix lengths ultrametric; four moves of `½` change the form by `≤ 4` | holds | none |
| 4.2 `IsQuasiconvex`, `exists_prod_eq` | `2ℤ ⊂ ℤ`; diagonal of `ℤ²`; `K<0`; all-elements family (C02) | `T = {0,±2}`, `|2m|_T = |m|`, `|2m| = 2|m| ≤ 3|m|`; `(n,0)` at distance `n`; empty word refutes `K<0` | holds; C02 on a cited sentence | C02 |
| 4.3 Boundary of a hyperbolic group | free group; DK18 11.130–11.133 | `(aⁿ|aⁿb)_1 = n`, `(aⁿ|bᵐ)_1 = 0`; corollary names `Ḡ`, theorem names `G` | true; citation imprecise | C01 |
| 5.1 `HasConvergenceProperty.isConvergenceAction` | cluster point of `(θ_γ, γθ_γ)` along a collapsing set; no continuity | two coordinates avoid `a`; both image limits equal `b`; limit triple not injective, contradiction | holds | none |
| 5.1 `HasConvergenceProperty.isClosed_limitSet` | disc twist; `OnePoint ℝ`; where continuity enters | twist: `Λ` = irrational moduli, dense, not closed; translations `{∞}`, dilations `{0,∞}`; continuity used for `G`-invariance of `A` only | holds | none |
| 5.2, 5.3 `IsParabolicPoint.not_isLoxodromic` | loxodromic in `G_p`; `F(a,t)` on `G/⟨a⟩` | powers fix `q ≠ p`: infinitely many meet `{q}`; malnormality gives free action, `tp` isolated so `Y∖{tp}` compact | holds | none |
| 5.4 Geometric finiteness | `F₂` on its boundary; translations of `OnePoint ℝ` | `γ_nξ` starts with `w_(n+1)`, others start with `w_n⁻¹ ≠ w_(n+1)`; real point: `b = ∞` forces `a = ∞` | holds | none |
| 6.1 Fine graphs | Bow12 (F1), Lemma 2.2; complete infinite graph | edge in infinitely many triangles; locally finite: finitely many cycles of each length through an edge | holds | none |
| 6.2 Relative hyperbolicity | `ℤ²` coned along `ℤ×0`; `{G}`; finite group | 6-cycle through `H—(0,0)` for each `n ≠ 0`; edge stabiliser `{1, gsg⁻¹}`, `s² = 1`; no conical point, no infinite stabiliser | holds | none |
| 7.1 Propagation | shift on `ℓ²(ℤ)`; projection onto `2^(−|n|)`; set form with `A = {x}` | `prop Sᵏ = |k|`; all coefficients `v_m v_n/‖v‖² ≠ 0`; closed `R`-neighbourhood of a point is the closed ball | holds | none |

- Source locators read in the text: about 58 in DK18, 9 in Bow99, 8 in Bow12, 5 in BV25, 3 in SpW13, 2 in Sta24, 1 each in LIP24 and Tso26; all agree with the README, including its four stated corrections of DK18.
- Library: 56 cited Mathlib and Tau Ceti names resolved with `#check` at the pins. Opened `SimpleGraph.mulCayley` and `mulCayley_adj'` in `Mathlib/Combinatorics/SimpleGraph/Cayley.lean` (right multiplication, `u ≠ v`), `Group.Generators.wordLength`, `IsGeodesic`, `normedGroup` and the TODO on Cayley distance in `Mathlib/Geometry/Group/WordMetric.lean`, `Group.Generators.ofSet` in `Mathlib/GroupTheory/Generators.lean`, `TauCeti.IsGeodesicSegment` in `TauCeti/Topology/MetricSpace/Length.lean`.
- Elaboration: `Suggested.lean` elaborates with ten `declaration uses sorry` warnings and nothing else; no `set_option`, no sorried data; the file has no `variable` block and each of the 24 declarations carries its own binders, which match the README statements.
- One-tactic probe on a copy: `rfl`, `simp`, `simp_all`, `infer_instance` on the ten sorried theorems; none closes, so none is padding.
- Duplication by object: no declaration for Gromov hyperbolicity, quasi-isometries, convergence or cocompact actions, quasiconvexity or the word metric as Cayley distance in the pinned Mathlib or Tau Ceti; no roadmap on main owns any of them.
- Cross-roadmap citations resolved: 2 supplier sections, 1 via a Tau Ceti declaration, 12 comparisons (one of them a board package still at the design stage), 1 consumer (table below).
- Dependency check: `depcheck: 28 roadmaps, 118 edges, 0 problem(s)`; no change outside the folder.
- Pull-request text: title, summary block and description agree with the head (a new roadmap, three files, no supplier among open pull requests).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 Checks, Dependencies, contracts | ContinuumRandomTrees 1.3 | yes, main | yes: `FourPointCondition`, its Gromov-product form base point first, real trees satisfy it | supplier |
| 7.1 Checks, contracts | OperatorAlgebraDynamics D2.BoundedSequenceTranslation | yes, main | yes: bandwidth `⟨δ_i, Tδ_j⟩ = 0` for `|i−j| > N` | supplier, comparison in a Check |
| 1.4, Scope | GraphSymmetryAndCayleyGraphs 3.1 | yes, main | yes: `connected_mulCayley_iff` | realised by Tau Ceti |
| 6.2 Checks, Scope | FreeGroupsAndLimitGroups 4.7 | yes, main | yes: Bass–Serre tree | comparison |
| Scope | FuchsianOrbifoldsPartII 0.1 | yes, main | yes: limit set through orbits in the upper half-plane | comparison |
| Scope | ArithmeticFuchsianGroups 2.2 | yes, main | yes: `PGL₂(K)` on `ℙ¹(K)` as a convergence action | comparison |
| Scope | TropicalAndBerkovichArithmetic 7.3 | yes, main | yes: Schottky groups, loxodromic elements | comparison |
| Scope | GeometricTopology 7.2; TeichmullerGeometry 5.2 | yes, main | yes: quasi-isometric lifts; equivariant quasi-isometry | comparison |
| Scope | BallQuotientsAndComplexHyperbolicLattices 5.1, 5.2, 6.1 | yes, main | yes: cocompact lattices, proper discontinuity, cusps | comparison, special cases |
| Summary, Scope | InjectiveMetricSpacesAndTightSpans Conventions, 4.5 | yes, open head | yes: `IsFourPointHyperbolic δ`, constant in the four-point condition | comparison; neither supplies the other |
| Scope | LengthSpacesAndPointedLimitsDictionary 2.4 | yes, open head | yes: asymptotic cones | not treated here |
| Summary, Scope | PolyhedralAndCubicalComplexesDictionary | yes, a package on the board at the design stage (not on main, no open pull request) | yes in its design: cube complexes, the string metric of unit cubes | not treated here; no section cited |
| Downstream consumers | HigherTeichmullerTheoryDictionary | yes, open head | cites 1.2, 1.4, 2.1, 2.2, 3.1–3.3, 4.1, 4.3 of this roadmap | consumer, later |

Downstream use: "`G` is a hyperbolic group" (4.1; HigherTeichmullerTheoryDictionary, LIP24 §1, Tso26 §2.1), 4 clauses: group → Mathlib `Group`; finite generating set → `Set.Finite`, `Group.Generators.ofSet`; word metric → `Group.Generators.normedGroup` (1.4); `∃ δ`, Gromov's inequality → `IsGromovHyperbolicWith` (3.1). A trial definition elaborated with no further hypothesis.

Downstream use: "`G` acts geometrically on `X`" (2.2; Sta24 §1, DK18 Definition 5.68), 5 clauses: action → `SMul`/`MulAction`; nonempty → `Nonempty`; isometric → Mathlib `IsIsometricSMul`; metrically proper → `IsMetricallyProperAction` (2.2); cobounded → `IsCoboundedAction` (2.1). `IsGeometricAction G G` for a word metric elaborated.

Downstream use: "the boundary `∂_S G` with its topology and the action of `G`" (4.3; HigherTeichmullerTheoryDictionary), 4 clauses: sequences and equivalence → 3.2; topology → 3.2 with Mathlib `TopologicalSpace.mkOfNhds`; action → 1.4 (left isometries) and 3.2; independence of `S` → cited, DK18 Theorem 11.108. README target only; no headline needs it in Lean.

Overlap check: read HigherTeichmullerTheoryDictionary, InjectiveMetricSpacesAndTightSpans, LengthSpacesAndPointedLimitsDictionary, BallQuotientsAndComplexHyperbolicLattices, CATZeroSpaces; HigherTeichmullerTheoryDictionary consumes this roadmap and owns Anosov representations; the four-point predicate with its own constant is owned by InjectiveMetricSpacesAndTightSpans and the Gromov-product predicate here (comparison `δ′ = 2δ` stated, neither supplies the other); asymptotic cones owned by LengthSpacesAndPointedLimitsDictionary 2.4; `PU(1,n)` lattices owned by BallQuotientsAndComplexHyperbolicLattices (special cases, compared); CATZeroSpaces shares nothing.

Source independence: about 24 passages compared with 8 sources (DK18, Bow99, Bow12, BV25, SpW13, Sta24, LIP24, Tso26), none shared beyond definitions that can be written one way; largest share DK18, 68 of 114 locators in the layers; contents compared with DK18: independent (Layer 1 draws on its Chapters 2, 8, 7, 9 in that order, Layer 2 on §5.6 placed after them, Layer 3 regroups §§11.1, 11.3, 11.11, 11.12, Layers 5–7 come from Bow99, Bow12, BV25, SpW13).

Research link: Layers 1, 2 and 4 fix the hypotheses of Llosa Isenrich–Py 2024 (LIP24, §1), Tsouvalas 2026 (Tso26, §2.1) and Stadler 2024 (Sta24, §1), and Layers 5–6 the relative hyperbolicity of Blayac–Viaggi 2025 (BV25, Definition 6.7). Rests on those texts, read at the locators, and on the README's consumer table.

## Not verifiable

- Consumer-table locators of Lin25, LR24, MT26, GT24, OP25, Choi25, GLW26 and OS24 (README lines 1074–1084): not opened; they are outside the sample and support no statement of the layers.
- DK18, §7.9, and §8.1 after Lemma 8.8 (1.3 and 1.4, outside the sample): section heads located, passages not compared.

## Source issues

- **Error** in DK18 at Example 8.6(1), p. 254: the source says the floor map from the reals to the integers is (0, 1)-coarse Lipschitz; it should be (1, 1)-coarse Lipschitz, since floor(5) − floor(0) = 5 exceeds 1; affects nothing.
- **Misprint** in DK18 at Exercise 11.26, p. 370: the source says the three-term minimum has (x, z)_p as its middle term, which makes the claim immediate; it should be (y, z)_p, giving the chained inequality; affects nothing.
- **Misprint** in DK18 at Lemma 11.27, proof, p. 370: the source says dist(p, xy) is at most (x, y)_p minus 2δ, then (y, z)_p at most (x, y)_p minus 3δ; it should be plus 2δ and plus 3δ; affects nothing.
- **Gap** in DK18 at Lemma 11.28, pp. 370–371: the source says Gromov δ-hyperbolic geodesic spaces have 2δ-thin triangles, treating one case of Gromov's inequality as if without loss of generality; it should be 4δ, which the other case gives; affects a stated result.
- **Misprint** in DK18 at Lemma 11.100, p. 399: the source says the extended product satisfies Gromov's inequality with δ added to the minimum; it should be δ subtracted; affects nothing.
- **Error** in Bow99 at §2, p. 12: the source says x is a limit point exactly when some net of group elements moves a point y ≠ x to x; it should require a wandering net, since a constant net with x = γy qualifies otherwise; affects nothing.
- **Misprint** in BV25 at Definition 6.7, p. 49: the source says p is conical but writes the convergence conditions at x and at all y ≠ x; it should write p in place of x; affects nothing.

## For the human reviewers

- The InjectiveMetricSpacesAndTightSpans README (open pull request) reports that google-deepmind/formal-papers has `Metric.IsGromovHyperbolicWith` in a `GromovHyperbolic.lean`, in the Gromov-product form; `Suggested.lean` line 114 declares a predicate of the same name. That repository was not opened in this review.
