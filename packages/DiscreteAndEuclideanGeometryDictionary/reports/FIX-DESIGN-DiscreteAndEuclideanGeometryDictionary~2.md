# FIX-DESIGN-DiscreteAndEuclideanGeometryDictionary~2: repair report

This round answers the review `REV-DESIGN-DiscreteAndEuclideanGeometryDictionary` of the design
(five findings, one small correction, one format note). The review's headings number its findings
F01–F05, and its text also calls them R01–R05. The ids below are the heading ids, so the review's
"corrected: R03" and "corrected: R04" are written `corrected: F03` and `corrected: F04` here. Files
edited: `packages/DiscreteAndEuclideanGeometryDictionary/design/README.md` and
`packages/DiscreteAndEuclideanGeometryDictionary/design/plan.json`. `sources.toml` is unchanged.

## F01 (P1) — applied

Old → new: §4.2 van Hove sequences, "compact sets A_k with vol(∂^r A_k)/vol(A_k) → 0", now need
positive volume. The *Balls* bullet ("Balls B_{R_k}(0) … the two definitions agree") now uses
closed balls B̄_{R_k}(0), R_k > 0, with shell ratio (1 + r/R)^d − (1 − r/R)^d → 0. They agree
with the real-radius autocorrelation by a pair-sum sandwich.

The sandwich is B_R(0) ⊆ B̄_R(0) ⊆ B_{R+δ}(0) for φ ≥ 0. The two balls of radius R have the same
volume, vol(B_{R+δ})/vol(B_R) → 1, and φ = φ⁺ − φ⁻. This is the review's R − δ / R + δ argument
with its lower ball tightened to B_R(0). Two Checks are added:
- [−k, k]: ∂^r has length 4r for k > r and the ratio is 2r/k, while the empty sequence is excluded.
- A negative control, ℤ² plus ⌈R_k^{3/2}⌉ points on each circle of radius R_k = 2^{2^k}. It shows
  that along a single sequence of radii, the open and closed balls can disagree, so the comparison
  needs the autocorrelation over all real R.

Plan: 4.2 statement, `isVanHove_ball`, the tests `intervals_vanHove` and `closed_open_balls_differ`,
and the prerequisite `mathlib:Metric.closedBall`. Pattern: no other section of the README calls an
open ball compact or normalises by a window volume.

## F02 (P2) — applied

Old → new: §4.3 "γ_R(B_1(z)) is bounded uniformly in R and z" becomes "uniformly in R ≥ 1 and
z ∈ ℝᵈ", with the reason: at most M partners per point, and O(R^d) unit balls cover B_R(0) for
R ≥ 1. New Check: for ℤ and 0 < R < 1, γ_R(B_1(0)) = 1/(2R).

Here M = sup_x #(Λ ∩ B_1(x)), and "γ(B_R(0)) = O(R^d)" now says "as R → ∞". The Check gives the
values 1, 2, 4 at R = 1/2, 1/4, 1/8, and (2⌈R⌉ − 1)/(2R) ≤ 3/2 for R ≥ 1. Plan: the API statement
of `hasTemperateGrowth_of_translationBounded` and the test `small_radius_int`.
Pattern: no other statement claims a bound uniform in all R > 0. The uniform density of §4.1 is
uniform in the centre x as R → ∞, which is correct.

## F03 (P2) — applied

Old → new: the §4.5 Check "A union of m distinct cosets … μ({0}) = (m/covol(L))², so it is
stealthy" becomes "m ≥ 1 distinct cosets … μ({0}) = (m/covol(L))² > 0, so it is stealthy". It adds
that m = 0 gives the empty set, μ = 0, not stealthy.

The m = 0 case agrees with the finite-set Check. Plan: the test `cosets_stealthy`. Filed Check 2 of
"Stealthy hyperuniform point set" ("Finite unions of translates of one lattice are stealthy") is
`corrected: F03`. Pattern: §2.2 also speaks of finite unions of cosets, but there the empty union is
periodic, which is true (∅ + H = ∅), so nothing changes.

## F04 (P2) — applied

Old → new: §1.4 *Agreement* "this is the regular n-gon with c = 0, φ = 0 and r = ρ", for any real
w, becomes "for n ≥ 2 and w > 0, with k read modulo n, … r = ρ, which is positive because
cos(π/(2n)) > 0. For w = 0 every vertex is 0".

Plan: the API statement of `regularPolygon_reuleaux`. The filed "Regular polygon" is
`corrected: F04`. Pattern: §1.4's other bullets already assume r > 0, and the Layer 1 Examples
line, which names the Reuleaux families, makes no claim about w.

## F05 (P2) — applied

Old → new: §6.3 built the row matroid itself (`IndepMatroid.ofFinite`, a rank route through
MatroidOptimization §3.1 and `TauCeti.exists_matroid_eRk_eq_iff`). Now it is the linear matroid of
GradedPosetsAndGeometricLattices §2.4 (K = ℝ, V = κ → ℝ, v = the rows), cited on the Needs line,
with rank the submatrix rank via `Matrix.finrank_span_range_row`.

Before, GradedPosetsAndGeometricLattices appeared only in an agreement bullet. This takes the
review's first option and cites the general owner.
- **Why GradedPosetsAndGeometricLattices.** It is a new roadmap folder in another author's open
  pull request (#6060), a kind of supplier the brief allows. Its §2.4 states existence, uniqueness
  and the rank formula for a finite family over any division ring.
- **No other owner.** The #6060 head of TuttePolynomialAndArrangements leaves "the existence of the
  linear matroid of a family of vectors" to GradedPosetsAndGeometricLattices. Mathlib and Tau Ceti
  have no linear matroid at the pins (searched `LinearIndependent` under both `Combinatorics/Matroid`
  trees).
- **What 6.3 keeps.** Only the specialisation, with its rank comparison, its operations bullet and
  its three Checks. It no longer constructs a matroid.

Follow-on edits:
- The 6.3 agreement bullet is folded into the definition.
- The Layer 6 Dependencies sentence, the Summary sentence on cited roadmaps and the Scope paragraph
  follow the change.
- MatroidOptimization (§3.1) and `TauCeti.exists_matroid_eRk_eq_iff` leave the supplier contracts.
  A `### From TauCetiRoadmap.GradedPosetsAndGeometricLattices` entry is added for §2.4.
- Plan: 6.3 kind `definition`, new statement and prerequisites, and the `rowMatroid_eRk` statement.
  The supplier MatroidOptimization becomes GradedPosetsAndGeometricLattices §2.4. The gap
  `row-matroid` is removed: what it asked for is now a cited supplier section.

Pattern: §1.6 (convex polygons) was checked for the same duplication. CombinatorialConvexPolytopes
(#4859 head) defines a convex polytope in its Conventions. It uses the angular order of the
vertices only inside the proof route of its §2.4, with no target stating the simple boundary
polygon. So §1.6 does not plan a second copy of a target there, and it stays a section of its own.

## C01 (small correction) — applied

Old → new: in §1.1, "*Base angles.* … (Mathlib `EuclideanGeometry.angle_eq_angle_of_dist_eq`)"
becomes "This is Mathlib `EuclideanGeometry.angle_eq_angle_of_dist_eq` applied to
dist(t_i, t_j) = dist(t_i, t_k), a theorem that needs no nondegeneracy, so nothing beyond the
application is proved here". In the plan, the API entry `TauCeti.DiscreteEuclidean.IsIsoscelesAt.angle_eq`
now names the Mathlib theorem, with role "base angles (Mathlib, applied)".

## N01 (format note) — applied

Old → new: the Scope sentence "Two sections belong with other roadmaps and are planned here, each
with a gap entry …" becomes "1.6 … belongs with CombinatorialConvexPolytopes (Conventions and §2.4)
and is stated here in a section of its own. The linear matroid … is stated by
GradedPosetsAndGeometricLattices (§2.4); 6.3 specialises it". §1.6's "is planned here" likewise.

## Checks

Dependency check (the brief's command), after the edits:

```text
candidate: DiscreteAndEuclideanGeometryDictionary is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 68 roadmaps, 248 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The counts rose from 66 roadmaps and 234 edges, because the new supplier
GradedPosetsAndGeometricLattices and its own suppliers now enter the graph.

Section check (the brief's command), after the edits:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at b831d87)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The worker's design checks, run locally on the edited files:
- `validate_plan`: `[]`.
- `design_summary`: "design of DiscreteAndEuclideanGeometryDictionary: 7 layers, 37 targets, 121
  tests, 1 gap (1 for suppliers)".
- README scans (residue, LaTeX, pull-request numbers, private paths, layer ids, target ids): all
  empty.
- Citation-sign check (`depgraph.sign_problems`): `[]`.

There is no `Suggested.lean` at the design stage, so nothing was elaborated.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2 van Hove windows | A_k = [−k, k], (k, r) = (10, 1), (100, 3); A_k = ∅ | ratios 4/20 = 1/5 = 2r/k, 12/200 = 3/50 = 2r/k; ∅: 0/0 and normalisation 1/0 | positive volume needed | added |
| 4.2 closed balls are van Hove | (d, R, r) = (1, 10, 1), (2, 10, 1), (3, 100, 1) | shell ratio (1 + r/R)^d − (1 − r/R)^d = 0.2, 0.4, 0.06, → 0 | holds for R > r | bullet restated |
| 4.2 closed vs open balls | sandwich B_R ⊆ B̄_R ⊆ B_{R+δ}, φ ≥ 0 | vol B̄_R = vol B_R; vol B_{R+δ}/vol B_R = (1 + δ/R)^d → 1 | holds under real-R limit | hypothesis stated |
| 4.2 negative control | ℤ² ∪ circles, N = ⌈R^{3/2}⌉ points, R = 10³, 10⁴, 10⁵ | pairs at chord < 1 over πR²: 0.1107, 0.0987, 0.1017 against 1/π² = 0.1013; lower bound R²/π − N holds each time; R_{k−1}² = R_k for k = 1…5 | fixed-sequence agreement fails | Check added |
| 4.3 bound for R ≥ 1 | ℤ, z = 0, R = 1/2, 1/4, 1/8, 1, 1.01, 3/2, 2, 10 | γ_R(B_1(0)) = 1, 2, 4, 1/2, 150/101, 1, 3/4, 19/20 | unbounded as R → 0; ≤ 3/2 for R ≥ 1 | R ≥ 1 added, Check added |
| 4.5 coset Check | m = 0, 1, 2 with L = 2ℤ; m = 3 with covol 1 | μ({0}) = 0, 1/4, 1, 9; amplitude²/4 for 2ℤ ∪ (2ℤ + 1) at k = 0, 1/2, 1, 3/2: 1, 0, 1, 0 | m = 0 not stealthy | m ≥ 1 added |
| 1.4 Reuleaux agreement | (n, w) = (3, 1), (5, 1), (2, 1), (4, 0), (3, −1) | ρ = 0.57735, 0.52573, 0.70711, 0, −0.57735; maximal vertex distance 1, 1, 1.41421, 0, 1; w = 0 all vertices 0; w < 0 is radius −ρ with phase π | w > 0 needed for r = ρ > 0 | restricted |
| 6.3 row matroid as linear matroid | rows (1,0), (0,1), (1,1); zero row; M vs 2M | independent sets ∅, three singletons, three pairs (7), rank 2 < 3; zero row rank 0; same independent sets for 2M | agrees with GradedPosetsAndGeometricLattices §2.4 Check `U_(2,3)` | definition re-sourced |
| 6.3 rank comparison | `Matrix.finrank_span_range_row` at the pin (`[Field R] [Finite m] [Finite n]`) | finrank of span of the rows in A = rank of that submatrix; κ is finite in 6.3 and V × Fin d is finite in 6.4 | hypotheses met | cited |
| 1.1 base angles | (0,0), (2,0), (1,3) | both base cosines 0.316228 = 1/√10; the pinned theorem has only `dist p₁ p₂ = dist p₁ p₃` | application | reworded |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3 | GradedPosetsAndGeometricLattices §2.4 | yes, at the head of the open pull request that adds it (b831d87) | yes | linear matroid of `v : ι → V` on a finite type over a division ring: ground set `univ`, independent sets linearly independent, existence and uniqueness, rank = `finrank` of the span; K = ℝ, V = κ → ℝ |

The other citations of the changed sections are unchanged: §4.2 cites SpatialPointProcessFoundations
§1.2 and §4.3 cites ThetaSeries §1.1.

## For the maintainer

- **New supplier.** GradedPosetsAndGeometricLattices §2.4 is a supplier now (6.3). The roadmap is
  in the open pull request #6060 and is not in the merge order, so it must merge before this
  roadmap. The dependency check does not mention it (0 problems), and the section check reads it at
  that head.
- **Suppliers dropped.** MatroidOptimization and `TauCeti.exists_matroid_eRk_eq_iff` are no longer
  cited.
- **Plan.** The `row-matroid` gap is gone, so the design summary reads 121 tests and 1 gap (the
  convex polygon, 1.6, supplied by this roadmap).
- **Ids.** No section id was renumbered or removed. No roadmap cites this design yet.
- **Review sections with no action.** The review's "Source issues" item (AKKV25, Definition 2.8(1))
  is already the third Check of §4.4. Its "For the human reviewers" section asks for no change.
- **Ownership against open pull requests** was checked with `roadmaps grep` over all 417 open heads
  and main.

## Filed text

| Filed section | Where | Mark | Note |
|---|---|---|---|
| Isosceles triangle | 1.1 | same | Only an API bullet changed (C01); the filed statement and Checks stand as in the design. |
| Regular polygon | 1.4 | corrected: F04 | Filed: "BodiesOfConstantWidth's `regularReuleauxVertex n w` is the case c = 0, φ = 0, r = w/(2cos(π/(2n)))". Now: for n ≥ 2 and w > 0 (k modulo n), with r > 0; w = 0 gives the zero family. |
| Autocorrelation measure | 4.2 | reworded | The filed "van Hove sets" is now stated with positive volume, and the ball comparison uses closed balls under the real-radius limit (F01). The filed statement is otherwise unchanged. |
| Diffraction measure | 4.3 | reworded | As in the design. F02 changes only the design-added translation-bounded API bullet (R ≥ 1). |
| Stealthy hyperuniform point set | 4.5 | corrected: F03 | Filed Check 2: "Finite unions of translates of one lattice are stealthy". Now: unions of m ≥ 1 distinct cosets; the empty union is not stealthy. |
| Generic rigidity matroid | 6.4 | same | The filed need "Mathlib matroids (row matroid of a matrix)" is not in Mathlib at the pin. It is met by 6.3, now the case of GradedPosetsAndGeometricLattices §2.4 (F05). |

## Beyond the filed text

- Two Checks in §4.2 (the van Hove intervals with the excluded empty sequence, and the closed/open
  ball negative control) and one in §4.3 (ℤ at small radii).
- The closed-ball comparison argument in §4.2 and the counting argument in §4.3.
- The citation of GradedPosetsAndGeometricLattices §2.4 in §6.3.

## Doubts about the filed text

None new. The two filed statements corrected this round (the Reuleaux agreement of "Regular
polygon", and Check 2 of "Stealthy hyperuniform point set") are findings settled above.
