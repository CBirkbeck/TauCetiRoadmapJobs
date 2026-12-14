# FIX-DESIGN-LengthSpacesAndPointedLimitsDictionary~2

This round repairs the design (`packages/LengthSpacesAndPointedLimitsDictionary/design/README.md`,
`design/plan.json`, `sources.toml`) against the review REV-DESIGN-LengthSpacesAndPointedLimitsDictionary.
That review has three findings (F01–F03), three small corrections (C01–C03) and three format notes
(N01–N03). Since there is one review, plain ids are used. In its adversarial table the review calls
the findings R01–R03; these are F01–F03. All nine items are verified and applied; none is disputed.

## F01 (P1) — applied

4.3, first bullet: "`d_g` is a metric … compact … geodesic space" → `d_g` is an extended metric
(same bound, same topology, compact); it is finite exactly within connected components, each a
compact geodesic metric space; for connected `K` it is a metric and geodesic. New Check: two
isolated vertices. The Summary headline and plan 4.3 follow.

Verified: two isolated vertices `a, b` (every singleton is a face of Mathlib's
`AbstractSimplicialComplex`) have `d_g(a, b) = ∞` (4.2, Checks). `TauCeti.IsGeodesicSpace` is a
class on `[PseudoMetricSpace X]` (`TauCeti/Topology/MetricSpace/Length.lean`, line 392), and
`TauCeti.isGeodesicSpace_of_properSpace` takes `[MetricSpace X] [IsLengthSpace X] [ProperSpace X]`
(`Length/Proper.lean`, lines 43 and 82). `TauCeti.IsLengthSpace` is a class on
`[PseudoEMetricSpace X]` (line 147), so the length-space claim of 4.2 stays true for extended
distances. Route for the components: a finite-distance class of an extended metric is open and
closed, so almost minimizing curves stay inside it. The restriction is then finite
(`EMetricSpace.toMetricSpace`, `Topology/MetricSpace/Basic.lean`, line 90), compact and length, hence
geodesic. The bi-Lipschitz bullet now says `C > 0` and that both sides are infinite for the same
pairs.

Pattern: the Summary's "complete geodesic metric" on every finite complex was the only other
occurrence. The Conventions "Values" item now says where the extended distances are finite.

## F02 (P2) — applied

Conventions "Spheres" and 3.1, second API bullet: "the angle metric is the intrinsic metric of the
chordal sphere" → "for `n ≥ 2` …, an arc of a great circle having length the angle". For `n = 1`,
`S⁰` with the angle metric is the two-point space of diameter `π`, whose intrinsic distance is `∞`.
Plan 3.1 `AngleSphere` follows.

Verified: `TauCeti.intrinsicEDist x y = ⨅ γ : Path x y, eVariationOn γ univ`
(`TauCeti/Topology/MetricSpace/Intrinsic/Basic.lean`, line 67). For `S⁰ = {±1}` there is no path,
so the infimum is `∞`, while the angle is `π`.

Pattern, the same degenerate `n` in three other places:
- the 1.1 Check on spheres now says "for `n ≥ 1`, with the intrinsic metric", because the two points
  of `S⁰` of radius `R` are at intrinsic distance `∞`;
- the 3.1 Check and the Conventions now say "for `n ≥ 1` the cone over the chordal sphere is not
  `ℝⁿ`", because for `n = 0` both cones are a point;
- the 3.4 Check now says `n ≥ 1`, as `N = n > 0` requires.

## F03 (P2) — applied

The review's first repair is adopted. A new section, 5.4 "The Rashevskii–Chow theorem" (ABB,
Theorem 3.31), has hypotheses, a route and three Checks. On a sub-Riemannian manifold that is
Hausdorff, boundaryless and finite-dimensional, `d_CC` is finite and induces the manifold topology,
so Layers 1–2 apply. The Heisenberg conditional in 5.3 moves to 5.4 as a stated Check.

Route inputs, each checked at the pin:
- ABB, Lemma 3.33, Remark 3.35, Lemma 3.36 and Steps 1–3 of §3.2.1 (`abb-subriemannian` lines
  3136–3341);
- 5.1, API (ABB, Lemma 3.32);
- Tau Ceti `ODE.exists_contDiffOn_localFlow` (`TauCeti/Analysis/ODE/LocalFlow.lean`, line 42): a
  flow jointly `C^(n+1)` on an open set around `(a, 0)`;
- Mathlib `ContDiffAt.toOpenPartialHomeomorph`
  (`Analysis/Calculus/InverseFunctionTheorem/ContDiff.lean`, line 34).

Ownership: `roadmaps grep` for Rashevskii, Chow's theorem, Carnot–Carathéodory, sub-Riemannian,
bracket-generating and Hörmander's condition found no owner, on main or at the open heads. The only
hit is a sub-Riemannian reference title in GeometricMeasureTheory. Nor does any board package own
it. Scope therefore moves the theorem from "Not treated here" to "owns".

The pass found a related defect: positivity in 5.3 needs a Hausdorff `M`. On the line with two
origins with `∂_x`, `d_CC(0₁, 0₂) ≤ 2δ` for every `δ`. 5.3 now says "On a Hausdorff `M`", with this
as a negative-control Check. The same hypothesis is in 5.4 and in the Summary.

Also changed: the consumers sentence for Mohsen now names 5.4, the Layer 5 Dependencies and
Examples are updated, and plan 5.3 (hypotheses, `T2Space`, a new test) and a new plan target 5.4
follow.

## C01 (small correction) — applied

Scope and the HopfRinow contract: "`TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSpace`,
`TauCeti.intrinsicEDist` (Completed/HopfRinow Layer 4)" → Layer 4 delivers `TauCeti.IsLengthSpace`
and `TauCeti.IsGeodesicSpace`, and `TauCeti.intrinsicEDist` is cited as a Tau Ceti declaration only.
Plan supplier text follows.

Verified: Completed/HopfRinow on main, Layer 4 "Metric length-space API" (line 510) names
`Length.lean` only and never the intrinsic distance.

## C02 (small correction) — applied

Scope: "`TauCeti.MetricMeasureSpace` (OptimalTransport 14.1)" → "(OptimalTransport 3.9)".

Verified: OptimalTransport on main, §3.9 "The measured-metric carrier" (line 1036) builds the carrier
with a reference measure finite on bounded sets. §14.1 works with a full-support reference measure.

## C03 (small correction) — applied

The review's second option is adopted. The 1.2 route (c) ⇒ (b) now applies the formula of
GromovHausdorffProkhorov 1.4 to `C` itself, with `η = ε/2`, and verifies its four inequalities for
any nonempty relation of distortion at most `2η`, in any universe. The domain-and-range detour and
its gluing are gone, so `TauCeti.IsMetricCoupling.of_isometry` leaves the Needs line and the
contracts.

Verified: GromovHausdorffProkhorov on main, §1.4 (lines 235–236), states its correspondence
statements for carriers in `Type`. The fields of `TauCeti.IsMetricCoupling` are four inequalities
(`MetricCoupling.lean`, lines 88–96), over `X Y : Type*`. The mixed inequality, with `(a, b)` and
`(a″, b″)` in `C`: `d(x, x″) ≤ d(x, a) + d(b, b″) + 2η + d(a″, x″) ≤ (d(x, a) + η + d(b, y)) +
(d(x″, a″) + η + d(b″, y))`, and the infimum over the pairs gives `φ(x, y) + φ(x″, y)`. This choice
keeps 1.2 general. `TauCeti.IsMetricCoupling.comp` stays, because 1.5 uses it. The GromovHausdorffProkhorov
contract, the scope line and plan 1.2 follow.

## N01 (format note) — applied

Three Needs lines now name what only a Check uses:
- 1.4: "for the first Check only, the example of 2.2";
- 2.2: "for the second Check only, the cones of 3.2";
- 5.1: "for the Checks only, Tau Ceti `TauCeti.IsContMDiffDistribution`,
  `TauCeti.IsInvolutiveDistribution`".

The Layer 1 and Layer 2 Dependencies say the same. Plan prerequisites are unchanged, so that no
`target:` edge points forward.

## N02 (format note) — applied

3.4: "the dilation by `c` multiplies it by `c^N`" → "the dilation `δ_c([r, z]) = [cr, z]` of 3.1
multiplies the mass of every Borel set by `c^N` …, so the push-forward of `μ` by `δ_c` is
`c^(−N) μ`". Plan 3.4 follows.

## N03 (format note) — applied

1.3, first Check: "Completeness cannot be dropped" → "Properness cannot be dropped, and already
completeness fails without it". Plan test `rationals_vs_reals` follows.

## Questions for the author (not findings)

Both questions are answered with one clause each:
- 3.5 now says the definition is "the roadmap's reading of a term that those passages use without
  defining it". Sun–Zhang uses "flat metric cone" in Theorem 1.2 without a definition
  (`sun-zhang-collapsing` line 90).
- The 1.6 API now says that item B4 of GMS, Proposition 3.28, as printed, integrates over all of
  `X_n`, and that the third Check refutes that form (`gms-convergence` lines 1236–1240).

## Adversarial pass (new or changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.3 lower bound `d_g ≥ c·‖x − y‖₂` | one edge of length `L`; two isolated vertices | `L ≥ c·√2` for `c ≤ L/√2`; `∞ ≥ c·√2` | holds for extended values | none |
| 4.3 finite exactly within components | two isolated vertices; a triangle; the empty complex | classes `{a}`, `{b}`, `d = ∞` across; one class, finite; no points | holds | new Check |
| 4.3 each component compact geodesic | one point; an edge of length `L` | trivial; segment `t ↦ t` of length `L = d_g(v₀, v₁)` | holds | none |
| 4.3 `d_g′ ≤ C·d_g` | edge lengths `1`, `L`; two isolated vertices | `C = L`; `∞ ≤ C·∞` with `C > 0` | holds | says `C > 0` |
| 3.1 angle = intrinsic, `n ≥ 2` | `n = 2`, `u = e₁`, `v = e₂`; `n = 1`; `n = 0` | angle `π/2`, chord `√2`, arc `π/2`; angle `π`, intrinsic `∞`; empty | true for `n ≥ 2` only | restricted |
| 3.1 chordal cone ≠ `ℝⁿ` | `n = 1`; `n = 0` | `[1, 1]` to `[1, −1]` is `√(2 − 2cos 2) ≈ 1.683 ≠ 2`; both cones `{o}` | needs `n ≥ 1` | restricted |
| 1.1 Check, spheres with the intrinsic metric | `n = 0`, radius `R` | chordal `2R`, intrinsic `∞` | needs `n ≥ 1` | restricted |
| 3.4 `μ(δ_c A) = c^N μ(A)` | circle of length `2π`, `N = 2`, `A` the unit ball, `c = 2` | `μ(A) = π`, `μ(δ_2 A) = 4π = 2²π`; `(δ_2)_* μ (A) = μ(B̄(o, 1/2)) = π/4` | holds | wording |
| 1.2 (c) ⇒ (b), direct coupling | `X = {0, 2}`, `Y = {c}`, `C = X × Y`, `η = 1`; `X = Y = ℝ`, `C = {(0, 0)}` | `φ = 1` on `C`, `d(0, 2) = 2 ≤ 1 + 1`; `φ(x, y) = |x| + η + |y|`, `|x − x′| ≤ |x| + |x′| + 2η` | holds, no universe used | route |
| 1.3 Check label | `ℚ` | not complete, hence not proper | holds | label |
| 5.3 positivity on Hausdorff `M` | line with two origins with `∂_x`; `ℝ` with `∂_x` | `d_CC(0₁, 0₂) ≤ 2δ → 0`; `d_CC(0, δ) = δ > 0` | false without T2 | hypothesis and Check |
| 5.4 finiteness and topology | `ℝⁿ` Riemannian; Heisenberg; a point (`n = 0`) | Euclidean distance; `d_CC(0, (0, 0, c)) ≤ 2√(π|c|)`; trivial | holds | new section |
| 5.4 connectedness | two disjoint planes with `∂_x, ∂_y` | `d_CC = ∞` across | needed | Check |
| 5.4 Heisenberg proper | circle lift of area `|c|`, `L = 2√(π|c|)` | `|z| = |c| ≤ L²/2 = 2π|c|`; `|(x, y)| ≤ L` | holds | Check |
| 5.4 Heisenberg dilations | `δ_λ(0, 0, c) = (0, 0, λ²c)` | upper bound `2√(π λ²|c|) = λ·2√(π|c|)` | ratio `λ` | Check |
| 5.4 not necessary | `∂_x`, `e^(−1/x²)∂_y`; `δ = e^(−8)`; `δ = e^(−200)` | `a = 1/2`, length `1 + e^(−4) ≈ 1.018`; `a = 0.1`, length `0.2 + e^(−100)` | tends to `0`; Lie at `x = 0` is `span ∂_x` | Check |
| 5.4 API: finite ⇒ metric, finer topology | ABB Exercise 3.38 | `(−1, δ) → (−1, 0)` in `ℝ²`, `d_CC ≥ 2` | finer, not equal | API |
| 5.4 trajectory length bound | `∂_x` on `ℝ`, `σ = 1` | `e^(s∂_x)(q) = q + s`, length `|s|` | holds | none |
| 5.4 "bracket generation needed for topology" (first draft) | `∂_x`, `e^(−1/x²)∂_y` | finite, continuous, not bracket-generating on `x = 0` | false | replaced by "need not" plus the example |

## Cross-roadmap citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GromovHausdorffProkhorov 1.4 | yes, on main | the formula, for carriers in `Type` | verified here in any universe (C03) |
| Scope | OptimalTransport 3.9 | yes, on main | yes: the carrier, finite on bounded sets | C02 |
| Scope, contracts | Completed/HopfRinow Layer 4 | yes, on main | yes: length and geodesic spaces only | C01 |
| 2.2, 5.3 Checks | Completed/HopfRinow Layer 0 | yes, on main | unchanged | |

## Checks

- Dependency check: no output line names this roadmap UPWARD or CYCLE. Output:

      candidate: LengthSpacesAndPointedLimitsDictionary is not in the merge order yet; checked as if placed after DiffeomorphismGroupsOfThreeManifolds (the intake inserts it when its design is accepted)
      depcheck: 24 roadmaps, 100 edges, 0 problem(s)

- `roadmaps resolve` on the README found no cross-roadmap citation and no Lean name that resolves
  nowhere. The tool does not check names outside TauCetiRoadmap on this host. I opened each new name
  at the pin myself:
  - Tau Ceti `ODE.exists_contDiffOn_localFlow` (`TauCeti/Analysis/ODE/LocalFlow.lean`, namespace
    `ODE`);
  - Mathlib `ContDiffAt.toOpenPartialHomeomorph`, `EMetricSpace.toMetricSpace` and
    `connectedComponent` (`Topology/Connected/Basic.lean`, line 492).
- `plan.json` parses as JSON. It was edited by exact string replacement, which keeps its
  hand-compact layout. `sources.toml` parses as TOML.
- Elaboration: this is the design stage, so there is no `Suggested.lean`, no `#check` scratch file
  and no elaboration step.
- Ownership against open pull requests: the 26 roadmaps in `open-pull-requests.md` and all open heads
  were searched with `roadmaps grep` for the Rashevskii–Chow theorem and its vocabulary. Board
  packages were searched with grep.

## For the maintainer

- New target 5.4, the Rashevskii–Chow theorem, is owned here. Its proposed name in `plan.json` is
  `TauCeti.SubRiemannianStructure.rashevskiiChow`. It is no longer under "Not treated here". The
  ball-box theorem and the computation of sub-Riemannian tangent cones stay outside the roadmap.
- Statements changed in place:
  - 4.3 is now stated for extended distances, with connectedness for the metric and geodesic
    conclusions;
  - 5.3 positivity now assumes a Hausdorff manifold;
  - 3.1 identifies the angle metric with the intrinsic one only for `n ≥ 2`.
- No other roadmap cites this design, and no cited name of another roadmap changed.
- `sources.toml`: the ABB locator now adds Lemma 3.33, Remark 3.35 and Steps 1–3 of §3.2.1, and its
  `cited_for` adds 5.4. No new source was needed, so no `needs-references.toml` was written.
