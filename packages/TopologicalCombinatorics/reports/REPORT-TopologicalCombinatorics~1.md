Triage (claude) of REPORT-TopologicalCombinatorics~1 at e199baa
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/TopologicalCombinatorics/README.md`, Layer 1, §1.1,
fourth bullet of the basic theory (the text is unchanged between the commit the reporter read and
main): the faces of cells of `kuhnCells n N` whose `n` vertices all have last coordinate zero are,
after dropping that coordinate, exactly the cells of the subdivision of dimension `n − 1` with the
same `N`. No restriction on `N` is stated; the Conventions take `n N : ℕ`, and the last check of
§1.1 explicitly treats `N = 0` as an admitted case ("For `N = 0` and any `n` the grid is `{0}`").

**Checked by hand against the definitions pinned in
`TauCetiRoadmap/TopologicalCombinatorics/Suggested.lean`** (`simplexGrid`, `kuhnVertex`,
`kuhnCells`):

- `simplexGrid n 0` is the single point `0` for every `n`.
- `kuhnCells 0 0` has exactly one element: `Fin 0` has one permutation, the only vertex is the base
  point `(0)`, and it lies in the grid. So the subdivision of dimension `0` at `N = 0` has one
  cell, with vertex `(0)`.
- `kuhnCells 1 0` is empty: the only candidate is base point `(0, 0)` with the identity of
  `Fin 1`, and its vertex `1` is `(0, 0) + e₀ − e₁ = (1, −1)`, which is not in the grid. More
  generally `kuhnCells n 0 = ∅` for every `n ≥ 1`, since vertex `1` of any pair based at `0` has a
  coordinate `−1`.
- Hence at `n = 1`, `N = 0` the left side of the asserted correspondence (faces of cells of
  `kuhnCells 1 0` on `x₁ = 0`) is empty while the right side (cells of dimension `0` at `N = 0`)
  has one element. The sentence is false there.
- The failure is confined to that case: for `n ≥ 2` and `N = 0` both sides are empty, and for
  `N ≥ 1` the correspondence holds (for `n = 1`: the cells are the segments from `(a, N − a)` to
  `(a + 1, N − a − 1)`, `0 ≤ a < N`; the only vertex with `x₁ = 0` is `(N, 0)`, a face of the last
  segment, and it drops to `(N)`, the one cell of dimension `0`).

**Taken from the reporter, read as data.** The declaration is not in the pinned Tau Ceti; I read
its statement in the merged commit `abbacb0` of `TauCetiProject/TauCeti`
(`TauCeti/Combinatorics/TopologicalCombinatorics/Cells.lean`):
`exists_kuhnCellVertices_image_snoc_iff {n N : ℕ} {s : Finset (Fin (n + 2) → ℤ)} (hN : 0 < N)`
states that `s` is the image under `Fin.snoc · 0` of the vertex set of some cell of `kuhnCells n N`
if and only if `s` is obtained by erasing one vertex from the vertex set of some cell of
`kuhnCells (n + 1) N` and every point of `s` has last coordinate zero. This is the roadmap's
correspondence with the added hypothesis `0 < N`, in all dimensions. I did not re-elaborate it; the
verdict rests on the hand computation above, not on the name.

**Effect on the rest of the layer.** None on the headline theorems: §1.2 uses the correspondence
only under a Sperner labelling, which (as §1.1's last check says) exists only for `N ≥ 1`, so
`odd_card_fullyLabelledCells` and `exists_close_bijective_labels` in `Suggested.lean` are
unaffected and need no change.

**Adjacent imprecision of the same origin (not in the report).** The third bullet of §1.1 says the
cells form a triangulation of the scaled simplex with "their union is the simplex". At `N = 0`,
`n ≥ 1` the scaled simplex is the point `0` and there are no cells, so the union is empty; this
clause also needs `N ≥ 1` (or `n = 0`). The count `Nⁿ` in the fourth bullet is correct at `N = 0`
(`0⁰ = 1`, `0ⁿ = 0` for `n ≥ 1`).

## Correction

Layer 1, §1.1 of `TauCetiRoadmap/TopologicalCombinatorics/README.md`, fourth bullet of the basic
theory: restate the last sentence with the scale hypothesis, for instance:

> For `n ≥ 1` and `N ≥ 1`, the faces of cells whose `n` vertices all have last coordinate zero are,
> after dropping that coordinate, exactly the cells of the subdivision of dimension `n − 1` with
> the same `N`. (For `N = 0` and `n = 1` this fails: there is no cell of dimension `1`, but one
> cell of dimension `0`.)

In the same section, the third bullet's triangulation claim ("their union is the simplex") should
carry the same hypothesis `N ≥ 1` (for `N = 0` and `n ≥ 1` there are no cells, while the simplex is
a point), and the last check of §1.1 can record that `kuhnCells n 0` is empty for `n ≥ 1` and has
one element for `n = 0`.

Layer 1, §1.2 route: add that the induction step applies the boundary correspondence with
`N ≥ 1`, which the existence of a Sperner labelling guarantees. No statement changes;
`TauCetiRoadmap/TopologicalCombinatorics/Suggested.lean` is unchanged.
