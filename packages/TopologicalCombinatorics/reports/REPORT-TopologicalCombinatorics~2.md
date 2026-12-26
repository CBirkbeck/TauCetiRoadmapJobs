Triage (claude) of REPORT-TopologicalCombinatorics~2 at b6a30ae
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/TopologicalCombinatorics/README.md`, Layer 1, §1.1,
third bullet of the basic theory: "the cells form a triangulation of the scaled simplex: their
union is the simplex and two of them meet in a common face". The README is identical at the commit
the reporter read (`44bc51bc5f2e`) and at main (only `PROGRESS.md` and `STATUS.md` of the folder
differ). No restriction on `N` is stated: the Conventions take `n N : ℕ`, and the last check of
§1.1 treats `N = 0` as an admitted case ("For `N = 0` and any `n` the grid is `{0}`"). So the
sentence is asserted for every `n` and `N`.

**Checked by hand against the definitions pinned in
`TauCetiRoadmap/TopologicalCombinatorics/Suggested.lean`** (`simplexGrid`, `kuhnVertex`,
`kuhnCells`):

- For `N = 0` the scaled simplex (nonnegative coordinates, coordinate sum `0`) is the single point
  `0`, and `simplexGrid n 0 = {0}`.
- For `n ≥ 1`, `kuhnCells n 0 = ∅`: a cell must have base point `0`, and for any permutation `σ`
  its vertex `1` is `e_j − e_(j+1)` with `j = σ 0`, which has a coordinate `−1` and is not in the
  grid. This agrees with the count `Nⁿ = 0` stated in the fourth bullet.
- Hence for `N = 0`, `n ≥ 1` the union of the cells is empty while the simplex is a point: "their
  union is the simplex" is false there.
- The failure is confined to that case. For `n = 0` (any `N`, including `0`) there is one cell,
  whose single vertex is the single point `(N)` of the simplex. For `N ≥ 1` the covering holds by
  the argument the bullet itself gives: in the partial-sum coordinates a point of the order
  simplex `0 ≤ z₀ ≤ ⋯ ≤ z_(n−1) ≤ N` lies in a Freudenthal simplex with integer base `b`,
  `bⱼ ≤ zⱼ ≤ bⱼ + 1`, and the base can be chosen (taking `bⱼ = N − 1` where `zⱼ = N`) so that all
  its vertices stay in `0 ≤ z₀ ≤ ⋯ ≤ z_(n−1) ≤ N`; this choice needs `N − 1 ≥ 0`.
- The second clause (two cells meet in a common face) is a statement about pairs of cells and
  holds for every `N`, vacuously when there are no cells. The first clause of the bullet
  (different pairs give different vertex sets) is likewise unaffected.

**Taken from the reporter, read as data.** `space_kuhnComplex` is not in the pinned Tau Ceti (the
pin has only `TauCeti/Combinatorics/TopologicalCombinatorics/Basic.lean`). I read its statement in
the merged commit `67096be` of `TauCetiProject/TauCeti`,
`TauCeti/Combinatorics/TopologicalCombinatorics/Triangulation.lean`:
`space_kuhnComplex (hN : 0 < N) : (kuhnComplex 𝕜 n N).space = {x | (∀ i, 0 ≤ x i) ∧ ∑ i, x i = N}`,
where `kuhnComplex 𝕜 n N` is the geometric simplicial complex built from the simplices of
`kuhnCells n N`, with no hypothesis on `N` (its construction uses the pairwise-intersection lemma
`convexHull_inter_convexHull_kuhnSimplex_subset`, also without hypothesis). This matches the
analysis above: the covering carries `0 < N`, the face-to-face property does not. I did not
re-elaborate it; the verdict rests on the hand computation, not on the name.

**Relation to the earlier report.** The triage of `REPORT-TopologicalCombinatorics~1` (fourth
bullet, boundary correspondence at `n = 1`, `N = 0`) already noted this clause as an adjacent
imprecision; the README has not been changed since, so both corrections are still due.

**Effect on the rest of the layer.** None on the headline theorems. §1.2 and §1.3 work under a
Sperner labelling, which exists only for `N ≥ 1` (last check of §1.1), so
`odd_card_fullyLabelledCells` and `exists_close_bijective_labels` in
`TauCetiRoadmap/TopologicalCombinatorics/Suggested.lean` are unaffected.

## Correction

Layer 1, §1.1 of `TauCetiRoadmap/TopologicalCombinatorics/README.md`, third bullet of the basic
theory: restate the triangulation claim with the scale hypothesis on the covering clause only, for
instance:

> Different pairs `(v, σ)` give different vertex sets, and any two cells meet in a common face
> (possibly empty). For `N ≥ 1` the cells form a triangulation of the scaled simplex: their union
> is the simplex. (For `N = 0` and `n ≥ 1` there are no cells, while the simplex is the point `0`;
> for `n = 0` the one cell is the simplex, for every `N`.)

The explanation that follows in the bullet (the order simplex cut into Freudenthal simplices) is
kept, read for `N ≥ 1`.

In the same section, the last check can record that `kuhnCells n 0` is empty for `n ≥ 1` and has
one element for `n = 0`, so that the `N = 0` case is stated once for the count, the covering and
the boundary correspondence of the fourth bullet (the latter is the subject of
`REPORT-TopologicalCombinatorics~1`).

No statement of `TauCetiRoadmap/TopologicalCombinatorics/Suggested.lean` changes.
