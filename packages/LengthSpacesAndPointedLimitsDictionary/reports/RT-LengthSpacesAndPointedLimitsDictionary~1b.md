<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34357#issuecomment-7710687865 -->
Red team round 1 pass b (claude) of b615c72

Verdict: accepted

**Source independence:** 15 passages compared with 8 sources (the definitions of 1.1, 1.5, 1.6, 2.2, 2.4, 3.1, 3.3, 5.2, 5.3, the statements of 5.4 and of the API of 1.1, 1.6, 3.2, 5.1, and the docstrings of `IsCappedAdmissible` and `SubRiemannianStructure.IsAdmissible`), none shared beyond formulas and lists of hypotheses; largest share `abb-subriemannian`, 28 of about 116 source mentions; contents compared with `abb-subriemannian` Chapter 3: independent (only Layer 5 draws on it; 5.1–5.4 regroup the material of its §3.1, §3.1.1, §3.1.3, §3.2, §3.2.2 and §3.6, and their order is forced by the needs lines 5.2 ← 5.1, 5.3 ← 5.2, 5.4 ← 5.1–5.3). The texts of `bbi-metric-geometry` and `bridson-haefliger` could not be read.

**Research link:** The definitions are those in which Bruè–Pigati–Semola (2026), Sun–Zhang (2024), Dong–Song (2025), Deruelle–Schulze–Simon (2025), Székelyhidi (2025) and Mohsen (2024) state their theorems on tangent cones, asymptotic cones and pointed limits, and Berdnikov–Guth–Manin (2024) theirs on simplexwise metrics; rests on the README's summary and consumers section and on those texts.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Three small corrections and one format note, none blocking. Every line of
`packages/LengthSpacesAndPointedLimitsDictionary/README.md` (1128 lines) and of
`packages/LengthSpacesAndPointedLimitsDictionary/Suggested.lean` (359 lines) was read. The package
makes no supplier addition (`additions.json` is empty) and its pull request changes nothing outside
the package folder.

## C01 — The bound "distortion at most 3ε" in the routes of 1.2 and 1.3 is not what the constructions described there give

An implementer who follows the two routes literally arrives at a larger constant and may think a
step is missing. In 1.2, route (a) ⇒ (c) (line 172), the relation is the graph of an
`(R′, ε)`-approximation `f` together with one approximate preimage `x_y` of each `y ∈ B̄(q, R)`.
Because the closed thickening is an infimum (the README's own remark in the third Check of 1.1),
`x_y` can only be chosen with `d(f(x_y), y) ≤ ε + δ` for a `δ > 0`. Two pairs `(x_y, y)`,
`(x_y′, y′)` then give `|d(x_y, x_y′) − d(y, y′)| ≤ ε + 2(ε + δ) = 3ε + 2δ`, which exceeds `3ε`; a
graph pair against a preimage pair gives `2ε + δ`. In 1.3 (line 199), an approximate inverse
`B̄(q, R) → X_i` has distortion up to `3ε + 2δ` by the same computation, and following it by an
`ε`-approximation to `Y′` gives `4ε + 2δ`, not `3ε`. Both statements remain true after replacing
`ε` by a fraction of it, so no result is affected. The smallest change: write "at most `5ε`" in
both places (the constant the first Check of 1.1 already uses for the same relation with
`d(f(x), y) ≤ 2ε`), or "at most a fixed multiple of `ε`".

## C02 — The ultrafilter limit cited in 1.3 takes one compact metric target, not "the product of these compact balls"

The route of 1.3 (lines 201–202) says the limit is taken with
`TauCeti.exists_isometric_ultrafilter_limit` "on the product of these compact balls". The pinned
declaration (`TauCeti/Topology/MetricSpace/Isometry/CompactLimit.lean`) has the context
`[PseudoMetricSpace A] [MetricSpace B] [CompactSpace B]`, maps `f : ι → A → B`, the hypothesis that
`dist (f k x) (f k y)` tends to `dist x y` along a nontrivial filter `l`, and returns an ultrafilter
`U ≤ l` with an isometric pointwise limit. A product of balls indexed by the points of `Y` is not a
metric space, so the theorem cannot be applied to it; and applying it separately for each radius
returns a different ultrafilter each time, so the limits on `B̄(q, R)` and `B̄(q, R′)` need not
agree. The route works as follows, and the sentence would say so: apply the theorem with
`A = B̄(q, R_k)` and `B = B̄(q′, R_k + 1)` for radii `R_k → ∞`, the first time along `l` and each
later time along the ultrafilter of the previous step (the theorem accepts any nontrivial filter
and returns `U ≤ l`, so the ultrafilter stays the same and the limits agree on the smaller balls).

## C03 — The coupling of an arbitrary relation, proved inside the route of 1.2, is a general lemma that has no name and no section

Route (c) ⇒ (b) of 1.2 (lines 174–181) proves that for any nonempty relation `C` of distortion at
most `2η` between metric spaces in any universes, `φ(x, y) = inf over (x′, y′) ∈ C of d(x, x′) + η +
d(y′, y)` is a metric coupling. I checked the four inequalities for a relation that is not a
correspondence; they hold (the two "mixed" ones use only `|d(x′, x‴) − d(y′, y‴)| ≤ 2η` on pairs of
`C`), and they also hold for the empty relation, where `φ = ∞`. This strictly generalises
`isMetricCoupling_of_isCorrespondence` of GromovHausdorffProkhorov 1.4 (correspondences, carriers in
`Type`), which the pinned Tau Ceti does not yet contain. As written, the general statement lives
only in a proof sketch, so a later reader of GromovHausdorffProkhorov 1.4 cannot find it and the
library may end with both forms proved separately. It would help to give it a bold label of its own
in 1.2 (statement, hypotheses, the sentence that GromovHausdorffProkhorov 1.4 is its case of
correspondences in `Type`), or to state it as a new section at the end of Layer 1 of
GromovHausdorffProkhorov and cite that. Either is the author's choice; nothing stated is false.

## N01 — Two section binders of Layer 5 in `Suggested.lean` are used by no declaration

The `variable` line of the section for Layer 5 (lines 278–279) declares
`[∀ x, IsTopologicalAddGroup (U x)]` and `[∀ x, ContinuousConstSMul ℝ (U x)]`; the elaborated types
of `SubRiemannianStructure`, `horizontalFields`, `IsAdmissible`, `ccEDist`, `ccEDist_pos` and
`rashevskii_chow` contain neither, and the README asks for neither. No hypothesis a statement needs
is lost (the binders that matter, `IsManifold I ∞ M`, `ContMDiffVectorBundle ∞ F U I`,
`FiberBundle`, `VectorBundle`, are all in the elaborated types). The two could be removed.

## The pass: declarations of `Suggested.lean`

27 named declarations (17 definitions, structures and instances; 10 theorems with `sorry`). I ran
no Lean; I compared the elaborated type of each declaration, as supplied with this review for this
head, with its README statement. Nothing differs except the two unused binders of N01.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `IsPointedApprox`, `PointedGHConverges` (1.1) | `X_i = [−i, i]` pointed at `0` and at `i`; `l = ⊥`; `R′ ≤ R` restriction | limits `(ℝ, 0)` and `([0, ∞), 0)`; with `l = ⊥` everything converges (so `NeBot` is needed in 1.3 and is there); a point of `B̄(q, R′ − 3ε)` within `ε + δ` of `f(x)` gives `d(x, p) ≤ R′ − ε + δ ≤ R′` | as README | none |
| `PointedGHConverges.exists_isometryEquiv` (1.3) | constant `(ℝ, 0)` against `(ℚ, 0)`; `([0,1], 0)` against `([0,1], 1/2)` | both are limits of `(ℝ, 0)` and are not isometric, `ℚ` not proper; distances from the base point reach `1` against `1/2`, so no pointed isometry | true with `ProperSpace` on both limits and `l.NeBot`, both present | none |
| `pointedGHConverges_iff_closedBall` (1.4) | `Y` a length space, `δ`-approximation; `Y = {0, 1}` (2.2, Check 4); `X_i = (1/i)ℤ` | forward: point at distance in `(D, D + δ]` moved `< 2δ` into `B̄(q, D)`, distortion `≤ 5δ`; point of `B̄(q, D)` moved `≤ 4δ` into `B̄(q, D − 3δ)`, preimage at distance `≤ D − 3δ + 3δ = D`. Reverse: extend by `q` off the ball, no hypothesis on `Y`. Non-length limit: unit balls `→ {0}`, limit's unit ball `{0, 1}` | true as typed (subtype metrics are the restricted ones; small `R` in the ball statement handled with `ε′ ≤ ε/2`) | none |
| `IsCappedAdmissible`, `cappedPointedDist` (1.5) | `({0, a}, 0)` against a point; a point against `(ℝ, 0)`; no admissible `ε` | admissible set `{ε < 1/2 : ε > a/2 or ε ≥ 1/a}`, value `min(1/2, a/2, 1/a)`, `1/4` at `a = 4`; `2/ε ≤ 2ε` impossible below `1/2`, value `1/2`; `sInf (insert (1/2) ∅) = 1/2` | as README | none |
| `cappedPointedDist_triangle` | `ε₁ + ε₂ < 1/2` | `1/ε₂ − 1/(ε₁ + ε₂) = ε₁/(ε₂(ε₁ + ε₂)) ≥ 2ε₁` since `ε₂(ε₁ + ε₂) < 1/4`; composite coupling has `φ(p, r) ≤ ε₁ + ε₂`; if the sum is `≥ 1/2` the cap gives the inequality | true | none |
| `pointedGHConverges_iff_tendsto_cappedPointedDist` | `l = ⊥`; `ε′ < min(ε, 1/R)` | both sides hold for `⊥`; an admissible `ε′` gives form (b) of 1.2 on `B̄(·, R)` | true for arbitrary metric spaces | none |
| `Rescaled`, `Rescaled.instMetricSpace` (2.1) | `{0, 1}` by `2`; `c ≤ 0` | `{0, 2}`; excluded by the subtype `{c // 0 < c}` | real bodies | none |
| `IsTangentCone`, `isTangentCone_unique_of_tendsto` (2.2) | `{0} ∪ {4^(−k)}`; `[0,1]` at `0`; `c_n = n + 1` | `({0} ∪ 4^ℤ, 0)` and `({0} ∪ 2·4^ℤ, 0)`, distance `1` occurs only in the first; `([0, ∞), 0)`; the filter `comap Subtype.val atTop` is nontrivial and every `c_n → ∞` factors through it | true; `ProperSpace Y′` comes from `IsTangentCone` | none |
| `EuclideanCone`, `coneDist`, `exists_metricSpace_euclideanCone` (3.1) | `Z = ∅`, a point, two points at distance `1`, `π`, `4` | vertex alone; `[0, ∞)`; `2 sin(1/2) ≈ 0.959`; `2`; `2` (untruncated `2|sin 2| ≈ 1.819`); radicand `≥ (r − s)² ≥ 0` | metric; zero distance forces `r = s`, `z = w` | none |
| `AngleSphere`, its instance, `exists_equiv_euclideanCone_angleSphere` | `n = 0, 1, 2`; chordal sphere | `n = 0`: sphere empty, both sides a point; `n = 1`: two points at angle `π`, cone `= ℝ`; chordal antipodes give `2 sin 1 ≈ 1.683 ≠ 2` | true for every `n` | none |
| `properSpace_euclideanCone_iff` (3.2) | `Z = ∅`, `Z = ℕ` discrete | point, proper, `∅` compact; unit sphere closed, bounded, not compact | true for every metric structure with `dist = coneDist` | none |
| `iteratedBrackets`, `IsBracketGenerating` (5.1) | Heisenberg; `∂_x, x^k∂_y`; `dim M = 0` | `[X₁, X₂] = (1/2 + 1/2)∂_z`; `k` brackets give `k!·∂_y`; span of `∅` in the zero space is `⊤` | left-nested brackets span the same spaces | none |
| `SubRiemannianStructure`, `horizontalFields`, `IsAdmissible`, `ccEDist` (5.2–5.3) | constant curve; rank `0`; Cantor curve; `(t, t²)` for `(u₁, x²u₂)` | admissible with control `0`, so `ccEDist x x = 0`; only constants, distance `∞` off the diagonal; excluded by the Lipschitz clause; control `2/t` unbounded, excluded | as README 5.2–5.3 | none |
| `ccEDist_pos` | line with two origins; rank `0`; model with boundary | `d(0₁, 0₂) ≤ 2δ`, so `T2Space` is needed and present; `∞ > 0`; the chart estimate needs only local compactness, which finite dimension gives | true with `T2Space`, finite dimension and finite rank | none |
| `rashevskii_chow` | two disjoint planes; flat function `e^(−1/x)` on `x > 0`; `dim M = 0` | `∞` between planes (`ConnectedSpace` present); `d((−1, 0), (−1, δ)) ≥ 2` (bracket generation present); a connected `0`-manifold is a point | true with the stated hypotheses | none |

## The pass: README targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Checks (spheres; compact case; diameters) | sphere of radius `R`, chordal `ρ`-ball; `f(1) = 1 − ε/2` on `[0,1] → [0, 1 + ε]`; `[0,1] ∪ {i}` | height difference `≤ ρ²/(2R)`; distortion `ε/2`, no `x` within `ε` of `1 + ε`; Gromov–Hausdorff distance `≥ (i − 1)/2` | hold | none |
| 1.1 API (Dong–Song form) | `Y` a length space | point of `B(q, 1/ε)` moved inward `≤ 4δ`, preimage at distance `< 1/ε`, total `≤ 6δ` | holds | none |
| 1.2 equivalences | (b) ⇒ (a); (c) ⇒ (b) with a non-correspondence | distortion `≤ 2ε`, preimage at distance `< R − ε`; four coupling inequalities hold | hold | C01, C03 |
| 1.6 and its API | `[0,1] ∪ {n}` with `Leb + δ_n`; `Leb/i + (1 − 1/i)δ₀` | integral of `1` over all of `X_n` is `2`, over the ball `1`; limit `δ₀` on `[0,1]` | hold; the source's item is misprinted (Source issues) | none |
| 2.2 Checks 3, 4, 6 | `{0} ∪ {2^(−2^j)}`, `t_j = 2^(−2^j)/(1 + 1/j)`; `[0,1]`, `x_n = √t_n` | point at `1 + 1/j`, next larger at `2^(2^(j−1))(1 + 1/j) → ∞`, smaller `≤ 2^(1 − 2^j)`; `[−1/√t_n, …]` gives `(ℝ, 0)` | hold | none |
| 2.3 | `ℝⁿ`; `[0, ∞)` at `0` | `t^n·Leb/(ω_n t^n) = Leb/ω_n`; `m(B̄(0, t)) = t`, unit ball mass `1` | hold | none |
| 2.4 Checks | `ℤ`; `[0, ∞)` at `5`; `{0} ∪ {4^k}` | `(ℝ, 0)`; `5/t_n → 0`; `4^ℤ` and `2·4^ℤ` | hold | none |
| 3.2 length criterion and smooth comparison | chordal sphere; two circles at distance `π` | chord `< angle`; cone distance `2`, Riemannian distance `∞` | hold | none |
| 3.4 | circle of length `2π`, `N = 2`; dilation `δ_c` | `2π/2 = π` (Ketterer's exponent read as `N`: `2π/3`); `μ(δ_c A) = c^N μ(A)`, push-forward `c^(−N) μ` | hold | none |
| 3.5 Checks | `C_β`, `β < 1` and `β > 1`; `ℝⁿ/Γ`; half-plane; tripod | diameter `2ε sin(πβ/2) < 2ε`; six points at spacing `2πβ/6 > π/3`, pairwise `> ε`; quotient diameter `< π` for `Γ ≠ 1`; antipode of `x + εν` outside; three points pairwise `2ε` | hold | none |
| 4.1–4.3 Checks | triangle `3, 4, 5`; `1, 1, 3`; ray with edges `2^(−n)`; edge of lengths `1`, `L` | `(9 + 16 − 25)/2 = 0`; determinant `1 − 49/4 < 0`; distance to `v_n` `≥ 2^(−m−1)`; constants `L`, `1/L` | hold | none |
| 5.1 API | `[aX, bY]` | `ab[X, Y] + aX(b)Y − bY(a)X` | holds | none |
| 5.3 and 5.4 Checks | Heisenberg; `e^(−1/x²)` | circle of area `|c|` has length `2√(π|c|)`; `|z| ≤ L²/2`; `φ(a) = √δ`, cost `2a + δ/√δ = 2a + √δ → 0` | hold | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GromovHausdorffProkhorov 1.4 | yes, on main | yes: the coupling formula for a correspondence of distortion `≤ 2η`, carriers in `Type` | 1.2 proves the form it needs for relations in any universe (C03) |
| 2.1 | GromovHausdorffProkhorov 3.7 | yes | yes: scaling of compact classes | comparison only |
| 1.6 Check, scope | OptimalTransport §15.6 | yes | yes: Gromov–Prokhorov distance and measured convergence on supports | comparison only |
| scope | GromovHausdorffProkhorov 6.3 | yes | yes: measured convergence on the support quotient | comparison only |
| scope | OptimalTransport 3.9 | yes | yes: `TauCeti.MetricMeasureSpace` | pinned declaration exists |
| scope | OptimalTransport 14.5, Layer 14 | yes | yes: heat-flow stability under pointed measured Gromov convergence; curvature-dimension | not consumed |
| scope | TopologicalDataAnalysis 5.4 | yes | yes: correspondences, distortion, the distortion formula | pinned declarations exist |
| 2.2 | HopfRinow Layer 0 (completed) | yes | yes: piecewise `C¹` comparison, restriction to open submanifolds | used by the Riemannian Check only |
| 5.3 | HopfRinow Layer 0 (completed) | yes | yes: piecewise `C¹` comparison of the Riemannian distance | used by the first Check only |
| scope | Completed/HopfRinow Layer 4 | yes | yes: length and geodesic spaces in `TauCeti/Topology/MetricSpace/Length.lean` | pinned |
| scope | GeometricTopology §11.1 | yes | yes: the realization with the weak topology | pinned |
| scope | DifferentialGeometry Layer 4 | yes | yes: distributions and involutivity | pinned |
| scope | CATZeroSpaces | yes, on main | named only as not treated here | no dependency |

Dependency check, as run: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE
line. All suppliers are roadmaps on main or completed.

## Verified sound

- Declarations read: 27 of 27. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder,
  no hypothesis containing its conclusion; every definition has a real body. One-tactic probe: no
  declaration is padding (the three instances and the definitions are needed to state the
  theorems; no theorem restates a definition or a library lemma).
- Headline theorems of the summary: uniqueness of proper limits and of the tangent cone, the ball
  criterion, the capped distance (triangle inequality and convergence), the cone metric, properness
  and the isometry with `ℝⁿ`, positivity of the Carnot–Carathéodory distance and Rashevskii–Chow
  are stated; the finite piecewise Riemannian complexes are named in the module docstring as not
  statable, with the missing carrier. All 27 Lean names appear in the README.
- Targets read: 22 sections (1.1–1.6, 2.1–2.4, 3.1–3.5, 4.1–4.3, 5.1–5.4), with every Check
  (about 60) recomputed; none false, vacuous or a restatement.
- Pinned declarations opened: the 32 of Tau Ceti that the contracts name and 19 of Mathlib (those
  beyond the basic notions the Lean file itself uses), each found in the file the contracts name,
  with the namespace given. No pinned declaration states a target of
  this roadmap (searched by object: pointed limits, tangent and Euclidean cones of metric spaces,
  rescaled metric spaces, sub-Riemannian structures, bracket generation).
- Ownership: searched the roadmaps on main and the open heads for pointed Gromov–Hausdorff
  convergence, tangent and asymptotic cones of metric spaces, Euclidean cones, piecewise Riemannian
  metrics, Carnot–Carathéodory distances and Rashevskii–Chow. The only hits (RiemannianGeometry,
  GeometricCurrents, RicciFlow, ContinuumRandomTrees, OptimalTransport, Modality) use the words for
  other objects or name the notion as outside their scope. No second owner.
- Locators verified against the texts: about 65, in `gms-convergence` (Definition 3.24, (2.1),
  (3.1a,b), Remarks 3.25 and 3.27, Proposition 3.28), `sun-zhang-collapsing` (Theorem 1.2, §2.1,
  Definition 2.1, Lemmas 2.2 and 2.3, §2.2, Example 3.12), `dong-song-pmt` (§2.3, Theorem 1.3),
  `mohsen-tangent-groupoid` (introduction, Theorem A, §8, (32)), `bps-noncollapsed` ((1.3),
  Theorems 1.1 and 1.4, §3.2, Lemma 12.16), `dss-ricci-pinched` ((1.3), Theorem 1.3, §1),
  `szekelyhidi-kerd` (Theorems 4 and 36, (3)), `ketterer-cones` (introduction, Definition 5.1,
  Remark 5.2), `bgm-degrees` (Theorem B, §3.3, Proposition 3.5), `abb-subriemannian` (Definitions
  3.1–3.4, (3.4), Remark 3.6, Definition 3.8, Exercise 3.9, Definitions 3.11 and 3.14, Lemma 3.12,
  §3.1.3, Definition 3.30, Theorem 3.31, (3.25), Lemmas 3.32, 3.33, 3.36, Remark 3.35, §3.2.2,
  Exercise 3.38, Definition 3.69, Proposition 3.72), `cvz-torelli` (Theorem 1.13),
  `li-wang-shrinkers` (Theorem 1.3, Definition 3.7), `lnn-dp-convergence` (Definition 2.2),
  `lafont-ruffoni` (§2.1.4).
- Policy: no pull-request number, process narrative or machine path in the README, the Lean file
  or `sources.toml`; every target has a locator or is marked as proved here.

Source independence: 15 passages compared with 8 sources (the definitions of 1.1, 1.5, 1.6, 2.2,
2.4, 3.1, 3.3, 5.2, 5.3, the statements of 5.4 and of the API of 1.1, 1.6, 3.2, 5.1, and the
docstrings of `IsCappedAdmissible` and `SubRiemannianStructure.IsAdmissible`), none shared beyond
formulas and lists of hypotheses; largest share `abb-subriemannian`, 28 of about 116 source
mentions; contents compared with `abb-subriemannian` Chapter 3: independent (only Layer 5 draws on
it; 5.1–5.4 regroup the material of its §3.1, §3.1.1, §3.1.3, §3.2, §3.2.2 and §3.6, and their
order is forced by the needs lines 5.2 ← 5.1, 5.3 ← 5.2, 5.4 ← 5.1–5.3). The texts of
`bbi-metric-geometry` and `bridson-haefliger` could not be read.

Research link: The definitions are those in which Bruè–Pigati–Semola (2026), Sun–Zhang (2024),
Dong–Song (2025), Deruelle–Schulze–Simon (2025), Székelyhidi (2025) and Mohsen (2024) state their
theorems on tangent cones, asymptotic cones and pointed limits, and Berdnikov–Guth–Manin (2024)
theirs on simplexwise metrics; rests on the README's summary and consumers section and on those
texts.

## Not verifiable

- `bbi-metric-geometry` (Chapter 3, Theorem 3.6.17, Definition 8.1.1) and `bridson-haefliger`
  (Theorem I.7.50): the texts are not available. The three locators were checked only through the
  papers that cite them (Ketterer, Remark 5.2; Gigli–Mondino–Savaré, §3.5; Lafont–Ruffoni, §2.1.4).
- Elaboration: I ran no Lean. The comparison of signatures uses the elaborated types recorded for
  this head, as supplied with this review; a change to the file needs a new check.
- The module docstring's claim that the pins have no Riemannian metric on the closed simplices of a
  realization and no simplexwise `C¹` paths: I found none by searching the realization files, which
  is not a proof of absence.
- Publication data of the references (journal volumes and years of Bruè–Pigati–Semola and Li–Wang):
  only the arXiv versions were read.

## Source issues

- **Misprint** in gms-convergence at Proposition 3.28, item (B4): the source says the integral of the test function composed with the map is taken over the whole approximating space; it should be over the ball of radius `R_n` about the base point, where alone the map is controlled; affects a stated result.

## For the human reviewers

- Scope: the roadmap is a dictionary; its own theorems are textbook facts (uniqueness of proper
  pointed limits, the cone metric, Rashevskii–Chow), and the 2023–2026 papers are cited for their
  use of the vocabulary, not proved (README lines 9–11).
- Licence: `abb-subriemannian` was read as the authors' draft of 6 February 2019 from an author's
  page; the README cites that draft's numbering, which was not compared with the 2020 printed book.
- Not tested: `bbi-metric-geometry` and `bridson-haefliger` are uncertified; five README mentions
  of the first and three of the second rest on citing papers only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b615c727dfbe80548c29a0b9228982b48a598f51", "job": "RT-LengthSpacesAndPointedLimitsDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
