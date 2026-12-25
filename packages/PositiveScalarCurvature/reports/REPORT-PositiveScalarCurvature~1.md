Triage (claude) of REPORT-PositiveScalarCurvature~1 at 2301c1f
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/PositiveScalarCurvature/README.md`, Layer 1, section 1.1
(lines 145–149; unchanged between `f3552d7376e1` and `2301c1f`), says without qualification that on a
noncompact M the metric cone is not open in the compact-exhaustion (K5a) section topology. The standing
hypotheses, from the Conventions (lines 83–90) and the opening of the paragraph, are: M
finite-dimensional, Hausdorff, second-countable, without boundary. Nothing in the Conventions or in 1.1
excludes dimension 0 (the only nonemptiness/connectedness hypothesis, line 93, is for Layer 5). The
last Checks bullet of 1.1 (lines 188–194) repeats the unqualified conclusion "the cone is not open in
K5a's topology on noncompact M".

**Counterexample, checked by hand.** Let M be a countably infinite discrete space with singleton charts
into the zero vector space. M is a smooth manifold of dimension 0, Hausdorff, second-countable,
boundaryless and noncompact, so it satisfies every hypothesis of 1.1. Each tangent space is zero, so
Sym²(T*M) has rank 0 and its space of smooth sections is the single point {0}. Positive definiteness
is the condition "0 < g(v,v) for every v ≠ 0", which is vacuous on a zero fibre; this is the pinned
definition (`ContMDiffRiemannianMetric.pos` in Mathlib's
`Mathlib/Geometry/Manifold/VectorBundle/Riemannian.lean`, on which `SmoothMetric` of
`TauCetiRoadmap/PositiveScalarCurvature/Suggested.lean` is an abbreviation). So the zero section is a
metric, the metric cone is the whole section space, and it is open in any topology. The roadmap's
parenthetical mechanism ("a section may turn negative definite far out") has no instance here because
no fibre has a nonzero vector.

**The statement is right in positive dimension.** If dim M ≥ 1 and M is noncompact, a basic
neighbourhood of a metric g in the compact-exhaustion topology constrains sections only on a compact
K ⊊ M; choosing x ∉ K and a compactly supported bump φ near x disjoint from K with φ(x)=1, the section
(1−2φ)g lies in the neighbourhood and is negative definite at x, where the fibre is nonzero. This is
the argument of the roadmap's own check on M=ℝ, which is correct as a check. So the defect is exactly
the missing positive-dimension hypothesis.

**From the reporter (read as data).** The linked pull request (TauCeti #67041, merged as `7094caa`)
adds `TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Noncompact.lean`. I read the statement of
`isOpen_positiveDefiniteSymmetricSections_frameTopology_iff` there: for a finite-rank real bundle with
model fibre F, covering frames and a nonempty cone, the cone is open in the frame topology iff
`CompactSpace B ∨ Subsingleton F`. This agrees with the hand computation: openness fails exactly when
the base is noncompact and the rank is positive. The declaration is newer than the pin; the verdict
rests on the counterexample above, not on it.

No instruction-like text was found in the report or the pull request.

## Correction

Layer 1, section 1.1 of `TauCetiRoadmap/PositiveScalarCurvature/README.md`:

- In the paragraph on the topology of metrics, restate the noncompact assertion with the dimension
  hypothesis: on a noncompact M of positive dimension the metric cone is not open in K5a's topology
  (indeed it has empty interior), since a section may turn negative definite outside any given compact
  set; on a manifold of dimension 0 the bundle Sym²(T*M) has rank 0, the zero section is the only
  section and is a metric, and the cone is the whole space, hence open. Equivalently: for M carrying a
  metric, the cone is open in that topology exactly when M is compact or dim M = 0. The sentence
  "openness of the cone is stated on closed M only" may stay as the roadmap's choice of what to state
  (optionally noting the trivial dimension-0 case).
- In the last Checks bullet of 1.1 (M=ℝ, g=dx²), restate the conclusion as "so the cone is not open in
  K5a's topology on noncompact M of positive dimension", and add the dimension-0 check: on a countably
  infinite discrete M the section space is a point, equal to the cone, which is open although M is
  noncompact.

No other item changes: the Conventions sentence that openness of the metric cone and of R⁺(M) is
stated on closed M only, the third result bullet of 1.1, and `Suggested.lean` assert openness only for
closed M and remain correct.
