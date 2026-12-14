# DESIGN-CoarseGeometryOfGroupsDictionary: design report

## What the design covers

`packages/CoarseGeometryOfGroupsDictionary/design/README.md` and `design/plan.json` describe a
dictionary roadmap with 7 layers, 20 targets and 74 Checks, and no gap entry. On `plan.json`,
`design.validate_plan` reports no problems, and `design_summary` reads "7 layers, 20 targets, 74
tests, 0 gaps".

| Layer | Sections | Content |
| --- | --- | --- |
| 1 Coarse maps, word metrics and ends | 1.1–1.5 | close maps; coarse Lipschitz maps, quasi-isometric embeddings, coarse inverses and quasi-isometries with explicit translations between the two forms; quasi-geodesics, continuous and discrete; the word metric of any generating family, the theorem that it equals Cayley-graph distance, bi-Lipschitz change of finite families and quasi-isometry of groups; the number of ends via Mathlib's `SimpleGraph.end` |
| 2 Cocompact and geometric actions | 2.1–2.2 | quotient-cocompact, cocompact and cobounded actions; metrically proper and geometric actions, with their comparison with `ProperlyDiscontinuousSMul` on proper spaces |
| 3 Gromov hyperbolic spaces and their boundaries | 3.1–3.3 | Gromov-product and four-point hyperbolicity, base-point change, Rips hyperbolicity; sequential boundary, extended Gromov product, bordification topology given by neighbourhood filters, visual boundary; the theorem that Rips δ gives Gromov 3δ and Gromov δ gives Rips 4δ |
| 4 Hyperbolic groups | 4.1–4.3 | hyperbolic groups with the vertex-triangle characterisation; quasiconvex subgroups through prefixes of geodesic words; the boundary of a hyperbolic group with its action |
| 5 Convergence actions | 5.1–5.4 | convergence actions on distinct triples, the collapsing-set convergence property, limit sets; elliptic, parabolic and loxodromic elements and conical points; parabolic points in Bowditch's and BV25's forms, bounded parabolic points; geometrically finite actions on spaces with at least three points |
| 6 Relative hyperbolicity | 6.1–6.2 | fine graphs; relatively hyperbolic groups in graph, family and dynamical forms |
| 7 Finite propagation | 7.1 | propagation through matrix coefficients on `lp (fun _ : X => H) 2`, its set form and algebra, bounded geometry |

Map from the triage's targets. §1.1–§7.1 keep the triage's numbers, so the numbers that the higher
Teichmüller dictionary's triage already cites (§§1.4, 2.1, 2.2, 3.1, 3.2, 4.1, 4.3) mean what it
expects. One target is new: §3.3, the comparison of slim triangles with Gromov products (Departure
1). No target of the triage was dropped.

### Departures from the triage, with reasons

1. **Rips–Gromov comparison became a theorem target (§3.3).** The triage made it a cited remark.
   Both directions are one page each in DK18 (Lemmas 11.22, 11.27 and 11.28) and use only the
   intermediate value theorem along a Tau Ceti geodesic segment. 4.1 needs them in their vertex
   form to relate "`(G, d_S)` is Gromov hyperbolic" to the papers' "a Cayley graph has slim
   triangles" (LIP24 §1). DK18's Lemma 11.28 states `2δ`, but its proof supports only `4δ`
   (Catches), and `4δ` is what is stated.
2. **Ownership of the four-point condition.** The triage named InjectiveMetricSpacesAndTightSpans
   (Conventions and §4.5, open pull request 3911) as the owner of `IsFourPointHyperbolic δ`. That
   pull request is an outside contribution. It is not on main, not in `ORDER.txt`, not among the
   26 open roadmap pull requests listed for this job, and it uses hyperbolicity only in its §4.5.
   By the brief's rule, an owner that is still in a pull request is planned here. So 3.1 owns
   Gromov-product `δ`-hyperbolicity and states the four-point form as API, with the constant
   relation `δ′ = 2δ` in the Conventions. The README asks a roadmap on injective metric spaces to
   cite 3.1. **For the review of pull request 3911:** its `IsFourPointHyperbolic δ` is 3.1's
   `δ/2`-hyperbolicity, and it should cite 3.1 rather than define the predicate.
3. **The `ℤ ⊂ ℝ` Check was false as filed.** "`(1, 1/2)`-quasi-isometry with coarse inverse
   `⌊·⌋`" fails in DK18's form. Any `(L, C)`-coarse Lipschitz map `ℝ → ℤ` with `C < 1` is locally
   constant, hence constant, so `(1, 1)` is optimal in `C`. In the other form the inclusion is a
   `(1, 0)`-quasi-isometric embedding with `½`-dense image. 1.2 now gives both forms and the
   translation of constants between them, and the Check states both.
4. **`TauCeti.IsGeodesicSegment` is not a `(1, 0)`-quasi-geodesic.** It is parametrised on
   `[0, 1]` with `d(γ s, γ t) = |s − t|·d(x, y)`. 1.3 reparametrises it as `t ↦ γ(t/d)` and keeps a
   Check with `d(x, y) = 2`.
5. **Geometric actions use metric properness, and coboundedness uses a bounded set.** DK18's
   Definition 5.68 reads "properly discontinuous". Its own Example 5.42 (an infinite group with
   the `{0, 1}` metric) is properly discontinuous and cobounded but not metrically proper. The
   triage's change 3 already intended metric properness, and the design says so and keeps Example
   5.42 as a non-example. Coboundedness is `G · B = X` for a bounded `B`, which differs from DK18's
   ball form only on the empty space, now a degenerate Check.
6. **CW clause.** "Finitely many orbits of cells is recorded only under hypotheses that make the
   quotient a CW complex" became a simpler and more general fact: an invariant cover by compact
   sets with finitely many orbits gives cocompactness. CW complexes are the special case, through
   `Topology.RelCWComplex.isCompact_closedCell`. No statement about quotient CW structures is
   needed.
7. **Visual boundary through `Metric.hausdorffEDist`.** The triage wrote `Metric.hausdorffDist`,
   which takes the junk value `0` when the extended distance is `⊤`. With it, the opposite rays of
   `ℝ` would be identified. The design uses `Metric.hausdorffEDist ≠ ⊤` and proves the equivalence
   with bounded `d(ρ₁ t, ρ₂ t)` in any pseudometric space. The visual boundary is defined for every
   pseudometric space (DK18 §3.11.3), which is more general than the triage's proper geodesic
   spaces.
8. **Bordification topology by neighbourhood filters.** DK18 §11.12 calls the sets `U(ξ, R)` "a
   basis of topology at ξ". Gromov's inequality on `X̄` loses `δ`, so `U(ξ, R)` is only shown to
   be a neighbourhood of the points of `U(ξ, R + δ)`, not of all its points. The topology
   *generated* by the `U(ξ, R)` could therefore be strictly finer than the intended one. 3.2
   defines the topology through its neighbourhood filters, with Mathlib `TopologicalSpace.mkOfNhds`
   and `TopologicalSpace.nhds_mkOfNhds`, and proves the hypotheses of the latter. The extended
   product is taken in the diagonal form of DK18's Exercise 11.99. That makes Lemma 11.100 a
   one-line argument, and DK18's double `liminf` is recorded as giving the same infimum.
9. **Bowditch's Definition 1 is not the dynamical form.** The triage cited "Dynamical form (Bow12
   Definition 1, BV25 Definition 6.7)". Bow12's Definition 1 is an action on a proper hyperbolic
   path-metric space with boundary conditions. The purely dynamical form, on an abstract compact
   metrisable space, is Yaman's, as stated in BV25's Definition 6.7 and in Bow12's discussion after
   Definition 2. 6.2's dynamical form cites BV25, and Bow12's Definition 1 is a cited remark (with
   Theorem 7.10).
10. **Three-point hypothesis** for 5.4 and the dynamical form of 6.2 (Catches).
11. **Peripheral sets against families.** Bowditch's `𝒢` is the set of infinite vertex stabilisers,
    so it is closed under conjugation. The triage's Check "replacing members of `𝒫` by conjugates
    does not change the graph-form predicate" holds for the family form, which 6.2 now states. For
    sets it is false: `{A, B}` in `A ∗ B` fails. The Conventions carry this witness.
12. **Peripheral subgroups of a geometrically finite action** are the stabilisers of bounded
    parabolic points, as in BV25's statement. With this definition, 6.2 does not need Bowditch's
    correspondence between parabolic points and maximal parabolic subgroups, which is cited instead.
    Bounded parabolicity uses BV25's form of parabolicity (proper discontinuity on `Y ∖ {p}`). The
    elementary direction BV25 ⇒ Bowditch is proved, and the converse is cited.
13. **Limit set.** Bow99 §2 defines it through nets. The design uses Mathlib's
    `AccPt x (𝓟 (MulAction.orbit G y))`. The comparison with Tau Ceti's `Subgroup.limitSet`, which
    is defined through the orbit of `i` in the upper half-plane, is claimed only for the two cyclic
    examples that Tau Ceti computes.
14. **Hyperbolic plane constants.** The triage's `log(1 + √2)` holds for Mathlib's
    `UpperHalfPlane`, which has curvature `−1`. Tau Ceti's `TauCeti.PoincareDisc` has half that
    distance (`d(0, r) = artanh r`), so its constant is `½·log(1 + √2)`. The Check states both, and
    cites DK18's Proposition 4.67 for the upper bound over all triangles.
15. **Dropped Check: cyclic order on `∂ℍ²`.** It needs the extension of disc isometries to the
    circle and a cyclic order on the circle, neither of which is a notion of this roadmap. GLW26's
    use of the cyclic order of `∂π₁(Σ)` belongs to the higher Teichmüller dictionary. The visual
    boundary Check keeps the injectivity of `u ↦ [radial ray]`.
16. **Ends.** The triage required a symmetric generating set not containing `1`. Mathlib's
    `SimpleGraph.mulCayley` symmetrises and drops loops (`SimpleGraph.mulCayley_insert_one`), so any
    finite generating set works. The tree Check "boundary of a regular tree is its set of ends"
    survives for the Cayley tree of the free group (4.3).
17. **Suppliers trimmed.** The following are not used:
    - FreeGroupsAndLimitGroups §§2.1, 4.6, 4.7, 9.2: the tree Checks describe the Cayley tree and
      the Bass–Serre tree of a free product directly, and §4.7 is compared, not consumed;
    - GeometricTopology §7.1, FuchsianOrbifolds §§0.2–0.3 and RealSemisimpleLieGroups §§5.1, 5.7:
      the examples use Mathlib's `UpperHalfPlane` and Tau Ceti's disc;
    - AlgebraicTopology Layer 4: Mathlib's CW complexes suffice;
    - InjectiveMetricSpacesAndTightSpans: Departure 2.

    BallQuotientsAndComplexHyperbolicLattices §§5.1, 5.2, 6.1, GeometricTopology §7.2 and
    TeichmullerGeometry §5.2 are listed as narrower forms or inline uses. Every section the README
    cites was checked on main: BallQuotientsAndComplexHyperbolicLattices 5.1, 5.2 and 6.1,
    FuchsianOrbifoldsPartII 0.1, GeometricTopology 7.2, TeichmullerGeometry 5.2,
    OperatorAlgebraDynamics D2.BoundedSequenceTranslation, FreeGroupsAndLimitGroups 4.7,
    ContinuumRandomTrees 1.3 and GraphSymmetryAndCayleyGraphs 3.1. The other numbers in this item
    are the triage's.
18. **New Checks.**
    - Quasiconvexity depends on the generating set outside hyperbolic groups (4.2, the diagonal of
      `ℤ²`).
    - Local compactness is needed for quotient-cocompact ⇒ cocompact (2.1, a dense subgroup of
      `ℓ²(ℕ)`).
    - Fineness cannot be dropped (6.2, the coned-off Cayley graph of `ℤ²`).
    - An `(L, C)`-quasi-geodesic need not be an `(L′, 0)`-quasi-geodesic for any `L′`, even
      when it stays within distance `1` of a geodesic (1.3, `t + sin t`).

## Catches recorded in the adversarial pass

- **DK18 Example 8.6(1)** calls the floor map `(0, 1)`-coarse Lipschitz. Checked on the rendered
  page, printed page 254: the misprint is in the PDF, not the extraction. At `x = 0`, `x′ = 5` the
  map moves by `5 > 0·5 + 1`. It is `(1, 1)`-coarse Lipschitz.
- **DK18 Lemma 11.28** states that Gromov `δ` implies Rips `2δ`. In Part 1 of the proof, after
  choosing `z ∈ α` with `d(z, y) = d(p, y)`, the proof assumes without justification that the
  minimum in `(x, y)_p ≥ min((x, z)_p, (y, z)_p) − δ` is attained at `(x, z)_p`. That case gives
  `d(p, z) ≤ 2δ`. The other case gives `d(p, z) ≤ d(p, x) − d(x, y) + d(p, y) + 2δ ≤ 4δ`, using the
  hypothesis `d(x, p) + d(p, y) ≤ d(x, y) + 2δ`. Part 2 then gives `4δ`-slim triangles, and Part 2
  itself announces "`N_{4δ}`". The design states `4δ`.
- **`hausdorffDist` junk value**: the rays `t ↦ t` and `t ↦ −t` of `ℝ` have extended distance `⊤`
  and real distance `0` (Departure 7).
- **Generated topology on the bordification** (Departure 8).
- **The three-point hypothesis.** With `Y` empty, or with `ℤ²` acting trivially on two points,
  every point is conical (vacuously, or with `γ_n = 1`), there are no parabolic points, and the
  dynamical form would make `ℤ²` hyperbolic relative to `∅`. Bowditch's remark after his definition
  of geometrical finiteness (Bow12 §6), that `M` is then perfect, also fails for two points and for
  one point. One point with
  a trivial action gives `(G, {G})`, which agrees with the graph form. The standard hypothesis
  "at least three points" (Bow99 §1) is imposed in 5.4 and 6.2. Related: "a finite group has no
  conical points" needs three points (the trivial group on two points has both conical).
- **BV25 Definition 6.7** writes "γ_n x → a and γ_n y → b for any y ≠ x" for a point named `p`.
  The design reads `x` as `p`, which is Bow12 §6's wording.
- **Bowditch's peripheral set is closed under conjugation** (Departure 11).
- **An unproved claim of my own was removed**: "conjugates of `K`-quasiconvex subgroups are
  `(K + 2|g|)`-quasiconvex" needs geodesics with nearby endpoints to fellow-travel, which needs
  hyperbolicity. It was replaced by the finite-index fact.

Not a catch: the extraction of DK18's Definition 11.24 shows a strict `>` in "(x, y)_p > min(…) − δ",
which with `δ = 0` would contradict Exercise 11.25. The rendered page (printed page 369) shows
`⩾`. The extraction maps `⩾` to `>` throughout §11.3, as in Lemma 11.27, whose "`>`" must be `⩾`.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2 `ℤ ⊂ ℝ` as `(1, ½)`-QI with `⌊·⌋` | any coarse Lipschitz `ℝ → ℤ` with `C < 1` | `L·|s − t| + C < 1` for small `|s − t|` ⇒ locally constant | false; `(1, 1)` optimal in DK18's form | Check corrected |
| 1.2 floor map (DK18 Ex. 8.6(1)) | `x = 0`, `x′ = 5` | `|⌊0⌋ − ⌊5⌋| = 5 > 1` | `(0, 1)` misprint | Check says `(1, 1)` |
| 1.2 translation of forms | derived | `(L, C)` QI ⇒ `(L, 3C)` QIE, `C`-dense; `(L, C)` QIE + `D`-dense ⇒ `(L, L(2D + C))` QI | holds; `ℤ ⊂ ℝ` gives `(1, 1)` back | API |
| 1.3 geodesic segment as `(1, 0)` | `d(x, y) = 2` | `d(γ s, γ t) = 2|s − t|` | false unless `d = 1` | reparametrisation API, Check |
| 1.3 `t + sin t` | `h → 0` at `π` | `2h − 2 sin h ≈ h³/3`; bounds `|t−s| − 2 ≤ |f t − f s| ≤ 2|t − s|` | `(2, 2)` but no `(L, 0)` | Check |
| 1.4 graph distance = word length | letters equal to `1`, repeated letters, infinite families | `SimpleGraph.mulCayley` drops loops; geodesic words have no letter `1` | holds for every family | API |
| 1.4 left invariance | free group on `a, b` | `d(1, a) = 1`, `d(b, ab) = |b⁻¹ab| = 3` | right multiplication not isometric | Conventions |
| 1.4 `{2, 3}` on `ℤ` | `n = 1, …, 7` | `2, 1, 1, 2, 2, 2, 3` | `|n|/3 ≤ |n|_{2,3} ≤ 2|n|` | Check |
| 1.4 `BS(1, 2)` | `k = 1, 2, …` | `t^k a t^(−k) = a^(2^k)`, length `≤ 2k + 1` | exponential distortion | Check |
| 1.5 free group ends | ball of radius `n` | `4·3^n` infinite components | `⊤` ends | Check |
| 2.1 quotient-compact ⇒ cocompact | dense countable `D ⊂ ℓ²(ℕ)` | quotient indiscrete; `D + K` meagre (Riesz, Baire) | fails without local compactness | non-example |
| 2.1 cobounded, empty space | `X = ∅` | `B = ∅`; DK18's ball form needs a centre | bounded-set form | degenerate Check |
| 2.2 DK18 Def. 5.68 read literally | Example 5.42 | properly discontinuous, cobounded; `B = G` meets all translates | not metrically proper | metric properness |
| 2.2 local ⇒ proper discontinuity | sequence argument on proper `X` | `g_m⁻¹ g_n` move `k` inside `U` | holds | API |
| 3.1 strict `>` in Def. 11.24 | `ℝ`, `x = y = z = w` | both sides `0` | extraction artefact (`⩾` on page 369) | none |
| 3.1 four-point form | expansion at base `w` | constant `2δ`; Lang's `δ′ = 2δ` | holds | API, Conventions |
| 3.1 base change | smallest of `(x|z)_p, (y|w)_p, (y|z)_p, (x|w)_p` | four cases each reach `A` or `B` | `δ` at `p` ⇒ `2δ` everywhere | API with route |
| 3.1 `ℝ²` | square of side `n` at base corner | `(x|z) = (2 − √2)n/2`, `(x|y) = (y|z) = √2n/2`; needs `δ ≥ (√2 − 1)n` | not hyperbolic | Check |
| 3.1 `ℍ²` slimness | ideal triangle `−1, 1, ∞`, point `1 + yi` | `cosh d(1+2i, −1+ti) = t/4 + 2/t`, min `√2` at `t = 2√2`; `sinh` to the sides `2/y`, `y/2` | max of min at `y = 2`: `log(1 + √2)` (curvature `−1`); `½·log(1 + √2)` in `TauCeti.PoincareDisc` | Check with model |
| 3.3 Lemma 11.28 | second case of Part 1 | `d(p, z) ≤ 4δ` | `2δ` unproved; `4δ` holds | statement `4δ` |
| 3.3 `(x|y)_p ≤ d(p, [x, y])` | `ℝ`; equilateral triangle in `ℝ²` | `1 = 1`, `0 = 0`; `½ < √3/2` | holds, can be strict | Check |
| 3.3 Euclidean slimness | triangle `(0,0), (2n,0), (n,n)` | `(n, 0)` at `n/√2` from both sides | unbounded | Check |
| 3.2 Hausdorff junk | rays `±t` | `hausdorffEDist = ⊤`, `hausdorffDist = 0` | junk | `Metric.hausdorffEDist` |
| 3.2 asymptotic ⇔ bounded | Hausdorff `≤ D` | `|s − t| ≤ D + d₀`, `d(ρ₁ t, ρ₂ t) ≤ 2D + d₀` | holds in any space | API |
| 3.2 bordification of `ℝ` | `(+∞|x)_0` | `(n|x)_0 → (|x| + x)/2 = max(x, 0)` | two-point compactification | Check |
| 3.2 generated vs neighbourhood topology | Gromov's inequality on `X̄` | `U(η, R + δ) ⊆ U(ξ, R)` for `η ∈ U(ξ, R + δ)` | only the shifted inclusion | `mkOfNhds` |
| 3.2 radial rays | `u ≠ v` on the circle | pseudo-hyperbolic distance `→ |u − v|/|1 − ūv| = 1` | not asymptotic | Check |
| 4.1 `ℤ²` | `n`-square, `ℓ¹` | diagonals `2n`, sides `n`: `4n ≤ 2n + 2δ` fails | not hyperbolic | Check |
| 4.1 realisation | vertices `½`-dense | each pair sum moves `≤ 2`; four-point `+4`, `δ + 2` | equivalent | remark |
| 4.2 normal closure of `a` | `bⁿ a b⁻ⁿ` | `b`-exponent sum: distance `≥ n` | not quasiconvex | Check |
| 4.2 conjugate subgroups | arbitrary groups | needs fellow-travelling | unproved in general | removed; finite-index API |
| 4.2 diagonal of `ℤ²` | `{x, y}` vs `{x, y, xy}` | `xⁿ` at distance `≥ n`; only letter `xy` | depends on generators | Check |
| 4.3 free-group boundary | `(aⁿ|aⁿb)_1`, `(aⁿ|bᵐ)_1` | `n`, `0` | equivalent / not | Check |
| 5.1 small spaces | `|Y| ≤ 2` | no distinct triples | vacuous | degenerate Check |
| 5.1 trivial on three points | infinite `G` | the stabiliser of the triple is `G` | not convergence | Check |
| 5.1 irrational rotation | `n_k α → 0` mod `1` | rotations converge to the identity | not convergence | Check |
| 5.1 limit sets | `⟨x + 1⟩`, `⟨2x⟩` | `{∞}`, `{0, ∞}` | agree with Tau Ceti | Check |
| 5.1 Bow99 Lemma 1.2 | hypotheses | `Y ∖ U` must be compact | needs compact Hausdorff | API hypothesis |
| 5.2 finite groups | trivial group, two points | both points conical with `γ_n = 1` | needs three points | Check, Conventions |
| 5.2 dilations | `p = 0`, `γ_n = 2ⁿ`, `n → +∞` | `γ_n 0 = 0`, `γ_n y → ∞` | conical | Check |
| 5.2 translations | `p = ∞` | unbounded: all `→ ∞`; bounded: constant subsequence | not conical | Check |
| 5.3 BV25 ⇒ Bowditch | loxodromic in `G_p` | powers fix `{q}` | elementary | API |
| 5.3 horizontal translations | `OnePoint (ℝ²)` | quotient `(ℝ/ℤ) × ℝ` | parabolic, not bounded | Check |
| 5.4, 6.2 three points | `Y = ∅`; `ℤ²` on two points; `G` on one point | `(ℤ², ∅)`; `(G, {G})` | false / agrees | hypothesis |
| 5.4 free-group conical points | `γ_n = (w₁⋯w_n)⁻¹` | limits start with `w_(n+1)` and `w_n⁻¹` | distinct, conical | Check |
| 6.2 set vs family | `A ∗ B` | conjugates of `A` are vertex stabilisers | `{A, B}` fails | Conventions, Check |
| 6.2 coned-off `ℤ²` | circuits through the edge `H — (0, 0)` | length `6` for every `n ≠ 0` | not fine; other clauses hold | Check |
| 6.2 Cayley-graph edge stabilisers | letter `s` with `s² = 1` | `s` swaps `1` and `s` | order `≤ 2` | API wording |
| 7.1 product bound | `(TS)_zx = Σ_y T_zy S_yx` | every term `0` if `d(z, x) > R_T + R_S` | holds | API |
| 7.1 rank-one projection | `v_n = 2^(−|n|)` | all coefficients `v_y v̄_x ≠ 0` | infinite propagation | Check |
| 7.1 shift | `Sᵏ` on `ℓ²(ℤ)` | coefficient `(n + k, n)` only | `prop = |k|`, equals D2 bandwidth | Check |

## Notions moved down from later roadmaps

None. HigherTeichmullerTheoryDictionary (a board target, triaged) expects exactly the sections
listed above. Its own limit sets of metrically proper actions on proper geodesic hyperbolic spaces
stay there.

## Ownership

Searched by object with `roadmaps grep -i --readme-only` (main and open heads), the board
`packages/` listing, `board-packages-index.txt` and the 26 open roadmap pull requests of
`open-pull-requests.md`. The objects searched were quasi-isometries, coarse maps, quasi-geodesics,
word metrics, ends of groups, cocompact, cobounded, metrically proper and geometric actions, Gromov
and Rips hyperbolicity, slim triangles, Gromov and visual boundaries and bordifications,
hyperbolic groups, quasiconvex subgroups, convergence groups, conical and (bounded) parabolic
points, geometrical finiteness, relative hyperbolicity, fine graphs and propagation. No roadmap or
package owns any object of Layers 1–7. The hits are incidental uses, and the README lists them
as narrower forms or inline uses: GeometricTopology §7.2, TeichmullerGeometry §5.2,
ArithmeticFuchsianGroups' convergence action, CATZeroSpaces' boundary at infinity (not treated
there) and RealSemisimpleLieGroups (visual boundary excluded). `roadmaps overlaps` (main and 319
open roadmap pull requests) finds no roadmap close in the results it names or in its headings,
no other pull request changing this roadmap, and no cited id that an open pull request drops or
that only an open revision defines. The closest in vocabulary are InjectiveMetricSpacesAndTightSpans
(0.16, Departure 2), BallQuotientsAndComplexHyperbolicLattices (0.12) and CATZeroSpaces (0.11),
whose uses are listed above.

The pinned libraries have no coarse notions. Mathlib's word-metric file records the Cayley-graph
comparison as a TODO, and 1.4 proves it. Tau Ceti has Cayley-graph connectivity, coned-off Cayley
graphs, the Poincaré disc and Fuchsian limit sets, all cited.

The one contested object is the four-point condition (Departure 2).

`Suggested.lean` is not part of this job. No README name is a claim about it: the README backticks
only library declarations. For the package stage:

- the word metric needs a type synonym, because `Group.Generators.normedGroup` is a definition;
- `∂X` can be a quotient by the equivalence relation for hyperbolic `X`, or by its `EqvGen`, which
  agrees for hyperbolic `X`;
- the bordification is a `Sum` with `TopologicalSpace.mkOfNhds`;
- triples are the subtype of injective `Fin 3 → Y`;
- coefficients use `lp.single`.

All 20 targets look statable at the pins.

## Proposed Part IIs

- **CoarseGeometryOfGroupsDictionaryPartII** (quasi-isometry invariance), turning the cited
  remarks of Layers 1, 3 and 4 into theorems:
  - the Morse lemma and quasi-isometry invariance of hyperbolicity (DK18 Corollary 11.43), and
    hence independence of the generating set in 4.1;
  - invariance of ends (Lemma 9.5, Corollary 9.20);
  - boundary extension of quasi-isometries (§11.13);
  - compactness of the bordification of a proper geodesic hyperbolic space;
  - the visual and sequential boundaries (Lemma 11.103, Theorem 11.104);
  - the Švarc–Milnor lemma.
- **A convergence-groups roadmap**, consuming Layer 5:
  - Bowditch's Proposition 1.1 (proper discontinuity on triples implies the convergence property);
  - Tukia's classification of elements (Bow99 Lemma 2.1);
  - the agreement of the two parabolic forms;
  - Bow12 Proposition 6.1;
  - the uniform convergence action of a hyperbolic group on its boundary (DK18 Corollary 11.133);
  - Yaman's theorem and Bow12 Theorem 7.10.
- The metric realisation of infinite graphs belongs with the polyhedral and cubical dictionary; 4.1
  records the comparison as a remark.

## Gaps

None. Every prerequisite is one of:

- a pinned declaration: 79 backticked library names were checked by hand at the pins, each by
  declaration keyword with its namespace confirmed. The four non-matches of the scan are path
  fragments (`GroupTheory`, `GroupAction`, `ProperAction`, `SetTheory`);
- a section of a roadmap on main: ContinuumRandomTrees 1.3, GraphSymmetryAndCayleyGraphs 3.1 and
  OperatorAlgebraDynamics D2.BoundedSequenceTranslation;
- an earlier target here.

## Sources

No text was fetched and none is requested. Every locator was checked in the cached extractions
(worker extraction line numbers):

- **DK18**: 4626 and 4863–4880 (§3.11.3, Definition 3.78); 6163–6200 (Propositions 4.66–4.67);
  6705 and 6813–6863 (§5.6, Exercises 5.39, 5.41, Lemma 5.40, Example 5.42); 7211 (Definition
  5.68); 11023–11052, 11211–11220 (§7.9); 11999–12130 (§8.1); 13562–13675, 13846–13870 (§9.1);
  16872–16952 (§11.1, Example 11.7); 17120–17230 (§11.3); 17391–17396 (Corollary 11.43);
  17521–17569 (Definition 11.47, Theorem 11.50); 17972–18000 (§11.11); 18312–18440 (§11.12);
  18741–18760 (Definition 11.120); 18816–18830 (Remark 11.128); 18905–18985 (Definition 11.131
  to Theorem 11.136).
- **Bow12**: 40–80, 319–335, 420–445, 1512–1565 and Theorem 7.10 at 2107.
- **Bow99**: 148–262 and 434–506.
- **SpW13**: 50–70 and 282–292.
- **BV25**: 2250–2273.
- The consumer papers were spot-checked at the triage's locators (for example LIP24 line 62).

Two DK18 pages were rendered to images to settle symbols, PDF pages 274 and 389 (printed 254 and
369). In this file, printed page = page marker − 20. No page number appears in the README.

`sources.toml` keeps its 16 keys, all certified; `sources check` reports 0 problems. The locators
and `cited_for` of DK18, Bow12 and Bow99 now name everything the design cites:

- DK18 adds Definition 3.78, Proposition 4.67, Example 5.42, Examples 8.2(1) and 8.6(1), Lemma 9.5,
  Corollary 9.20, Lemmas 11.22, 11.27, 11.28, Exercises 11.23, 11.25, 11.26, 11.99, 11.102,
  Lemmas 11.100, 11.101, 11.103, Theorem 11.104, Corollaries 11.43, 11.133 and others;
- Bow12 adds Lemma 2.2 and property (F1);
- Bow99 adds Lemma 1.2 and §2.

No `needs-references.toml` was written.

## Checks run

Dependency check (the brief's command, after the last README edit):

```
candidate: CoarseGeometryOfGroupsDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
depcheck: 24 roadmaps, 100 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. Every roadmap the README names is on main: ContinuumRandomTrees,
GraphSymmetryAndCayleyGraphs, OperatorAlgebraDynamics, FreeGroupsAndLimitGroups,
FuchsianOrbifoldsPartII, BallQuotientsAndComplexHyperbolicLattices, GeometricTopology,
TeichmullerGeometry and CATZeroSpaces.

- **Full gate on a scratch copy** of the final README, with a placeholder `Suggested.lean`
  (`import Mathlib`) and a `metadata.toml`:

  ```
  gate CoarseGeometryOfGroupsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  ```

  The only failure is `git=1`, because the scratch copy is not a git repository.
- **`roadmaps resolve`** on the README: no cross-roadmap citation and no Lean name found nowhere.
  Library names were checked by hand, as above.
- **`design.validate_plan`**: no problems.
- **README summary**: 446 words, with no Lean identifiers or locators.

## Untrusted text

The sources, the roadmap READMEs read (ContinuumRandomTrees, OperatorAlgebraDynamics, CATZeroSpaces,
FuchsianOrbifoldsPartII, InjectiveMetricSpacesAndTightSpans at its pull-request head) and the board
target of the higher Teichmüller dictionary contained no instructions addressed to the worker.
