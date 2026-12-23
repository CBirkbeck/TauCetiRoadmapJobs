Triage (claude) of REPORT-PDE~4 at b1a9f54
Verdict: confirmed

## Evidence

**The statement in place.** `TauCetiRoadmap/PDE/README.md`, Layer 8, §8.3 "Wave Strichartz
estimates (X1.3)", the first bullet after the main paragraph (the anchor is unchanged on main,
lines 3401–3402). The section's own hypotheses, stated just above it, define the region: for
`d ≥ 2`, `q, r ≥ 2` (with `∞` allowed, `1/∞ = 0`), `1/q + (d−1)/(2r) ≤ (d−1)/4`, excluding
`(q, r, d) = (2, ∞, 3)`. The bullet is unqualified in `d`, so it asserts that for every `d ≥ 2`
the image of this set in the `(1/q, 1/r)` plane is a closed triangle with one vertex removed.

**Checked by hand.** Put `x = 1/q`, `y = 1/r`. The constraints are `0 ≤ x ≤ 1/2`, `0 ≤ y ≤ 1/2`
and `x + (d−1)y/2 ≤ (d−1)/4`, i.e. `x ≤ ((d−1)/2)(1/2 − y)`. The boundary line passes through
`(0, 1/2)` (the energy pair) and meets `y = 0` at `x = (d−1)/4`.

- `d = 2`: the line meets `y = 0` at `x = 1/4 < 1/2`, so `x ≤ 1/2` is not active and the region
  is the closed triangle with vertices `(0, 0)`, `(1/4, 0)`, `(0, 1/2)`. Nothing is excluded: the
  only exclusion of the section is in `d = 3`, and `(1/2, 0)` is not in this triangle anyway.
  "Minus the one excluded vertex" is false here.
- `d = 3`: the line is `x + y = 1/2`, the region is the triangle with vertices `(0, 0)`,
  `(1/2, 0)`, `(0, 1/2)`, and the excluded pair `(2, ∞)` is its vertex `(1/2, 0)`. The bullet is
  right in this dimension only.
- `d ≥ 4`: `(d−1)/4 > 1/2`, so the line leaves the square through the side `x = 1/2`, at
  `y = 1/2 − 1/(d−1) = (d−3)/(2(d−1))`, which lies in `(0, 1/2)`. The region is the closed
  quadrilateral with the four distinct vertices `(0, 0)`, `(1/2, 0)`, `(1/2, (d−3)/(2(d−1)))`,
  `(0, 1/2)`. It is not a triangle, and no point is removed: `(1/2, 0)` satisfies
  `1/2 ≤ (d−1)/4` strictly and the section excludes nothing for `d ≠ 3`. The third vertex is the
  reciprocal of the endpoint `(2, 2(d−1)/(d−3))` that the same section names; for `d = 4` it is
  `(1/2, 1/6)`, i.e. `(2, 6)`, in agreement with the section's own check
  "`d = 4`, `(2, 6)`: `1/2 + 3/12 = 3/4`".

So the bullet is false for `d = 2` (no excluded vertex) and for every `d ≥ 4` (a quadrilateral,
nothing excluded), and contradicts the section's own hypotheses and Checks, which are correct.
The defining inequality, the exclusion and the estimates of §8.3 are not affected; only the
geometric description is wrong. `Suggested.lean` pins nothing about this region. The neighbouring
bullet of §8.2 (the Schrödinger pairs form a segment, closed except at `(2, ∞)` in `d = 2`) is
correct as written and is not part of this report.

**Taken from the reporter, as data.** The declarations are newer than the pinned Tau Ceti; I read
their statements in the linked commit (`21418e28` of `TauCetiProject/TauCeti`, file
`TauCeti/Analysis/PDE/Strichartz/ExponentPairs.lean`). `TauCeti.strichartzAdmissiblePairs σ` is
the set of `(q, r)` with `2 ≤ q, r`, `1/q + σ/r ≤ σ/2`, minus `(2, ∞)` when `σ = 1`; with
`σ = (d−1)/2` this is §8.3's predicate. `image_strichartzAdmissiblePairs_of_lt_one`, `_one` and
`_of_one_lt` state that its image under `(q, r) ↦ (1/q, 1/r)` is the convex hull of
`{0, (σ/2, 0), (0, 1/2)}` for `0 ≤ σ < 1`, the convex hull of `{0, (1/2, 0), (0, 1/2)}` minus
`(1/2, 0)` for `σ = 1`, and the convex hull of `{0, (1/2, 0), (1/2, 1/2 − 1/(2σ)), (0, 1/2)}` for
`σ > 1`. These agree with the three cases computed above (`σ = 1/2, 1, ≥ 3/2`). I did not
elaborate the proofs; the verdict rests on the hand computation.

## Correction

One item changes: `TauCetiRoadmap/PDE/README.md`, Layer 8, §8.3 (X1.3), the first bullet after
the main paragraph ("The wave-admissible region is …"). It should say:

- In the `(1/q, 1/r)` plane the wave-admissible region is the part of the square
  `[0, 1/2] × [0, 1/2]` on or below the line `1/q + (d−1)/(2r) = (d−1)/4`, which passes through
  the energy point `(0, 1/2)`. For `d = 2` it is the closed triangle with vertices `(0, 0)`,
  `(1/4, 0)`, `(0, 1/2)`, with nothing excluded; for `d = 3` it is the triangle with vertices
  `(0, 0)`, `(1/2, 0)`, `(0, 1/2)` minus its vertex `(1/2, 0)`, the excluded pair `(2, ∞)`; for
  `d ≥ 4` it is the closed quadrilateral with vertices `(0, 0)`, `(1/2, 0)`,
  `(1/2, (d−3)/(2(d−1)))`, `(0, 1/2)`, with nothing excluded, whose third vertex is the endpoint
  `(2, 2(d−1)/(d−3))`.

Nothing else in §8.3 changes: the admissibility inequality, the `d = 3` exclusion, the estimates
and the Checks stay as they are.
