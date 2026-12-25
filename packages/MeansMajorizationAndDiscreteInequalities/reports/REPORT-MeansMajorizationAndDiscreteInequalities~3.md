Triage (claude) of REPORT-MeansMajorizationAndDiscreteInequalities~3 at 8a9057b
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/README.md`,
Layer 4, section 4.2, prose target "T-transforms": for `x, y : ι → ℝ` on a finite type `ι`,
`Majorizes x y` holds exactly when `x` is obtained from `y` by at most `card ι − 1` T-transforms,
a T-transform being, in the README's own parenthesis, a convex combination of the identity and a
transposition. No order hypothesis on `x` and `y` is stated, here or in the Conventions, and
`Majorizes` (4.1, and the structure in
`TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/Suggested.lean`) is defined for unsorted
vectors on an arbitrary `Fintype`. The target has no pin in `Suggested.lean`. The roadmap folder
has no commit between the commit the reporter read (`9ab64bb3c4d4`) and main (`8a9057b`), so the
anchor reads the same at both.

The direction "obtained by T-transforms implies majorized" is true. The direction "majorized
implies at most `card ι − 1` T-transforms" is false as written. Checked myself, for
`x = (1, 7, 7, 1)` and `y = (3, 2, 0, 11)` on four indices:

- `x ≺ y`: the totals are both `16`; the decreasing rearrangements `(7, 7, 1, 1)` and
  `(11, 3, 2, 0)` have prefix sums `7, 14, 15` and `11, 14, 16`.
- A T-transform on the pair `{i, j}` fixes the other coordinates, preserves `z i + z j`, and puts
  the new `z i` between the old `z i` and `z j`. So a product of T-transforms preserves the sum
  over each connected component of the graph formed by the pairs used.
- No proper nonempty set of indices has the same sum in `x` and in `y`: singletons `1, 7, 7, 1`
  against `3, 2, 0, 11`; pairs `{0,1}`: `8, 5`; `{0,2}`: `8, 3`; `{0,3}`: `2, 14`; `{1,2}`:
  `14, 2`; `{1,3}`: `8, 13`; `{2,3}`: `8, 11`; triples are complements of singletons. Hence the
  pairs used must connect all four indices: fewer than three steps are impossible, and three steps
  must use the three edges of a spanning tree, each once.
- For a spanning tree, the amount moved across each edge is forced (it is the difference of the
  sums of `y` and `x` over one side of the tree with that edge removed). I enumerated the
  16 spanning trees in all 6 orders (96 cases) in exact rational arithmetic and tested, at each
  step, whether the forced new value lies between the two current values. None of the 96 passes.
  So no product of at most `3 = card ι − 1` T-transforms carries `y` to `x`.

The failure is not special to this pair: the count `card ι − 1` is the count for vectors that are
similarly ordered (for instance both decreasing), where each step makes one more coordinate agree;
for unsorted vectors the rearrangement costs further transpositions, and transpositions are
T-transforms in the README's sense, so they count.

The pinned Tau Ceti does not rescue the wording. Its `TauCeti.IsTTransform x y`
(`TauCeti/Analysis/Convex/Majorization.lean`) is a relation between vectors: a Robin Hood transfer
followed by an arbitrary permutation of the coordinates. With that notion the count `card ι − 1`
would hold, but the README defines the T-transform as a convex combination of the identity and a
transposition, which is the matrix notion, and that is what the target says.

The sources. The README cites Marshall–Olkin–Arnold, 2.B.1, p. 32, and 2.B.1.a, p. 33. I did not
have the book's text in this job and did not check the locators; from memory, the proof of 2.B.1
first disposes of permutations (a transposition is a T-transform) and then works with decreasingly
ordered vectors, so the count of 2.B.1.a is the count of that sorted step. This recollection is
not what the verdict rests on; the hand check above is.

Taken from the reporter, read as data: the diff of the linked Tau Ceti pull request 69370 states
`TauCeti.majorizes_iff_exists_list_isTTransform_of_monovary` (count `card ι − 1` under
`Monovary x y`), `TauCeti.majorizes_iff_exists_perm_list_isTTransform` (count `card ι − 1` after a
rearrangement of `y`), `TauCeti.majorizes_iff_exists_list_isTTransform` (count
`2 * (card ι − 1)`, no hypothesis), with `Matrix.IsTTransform T` meaning
`T ∈ segment R 1 (Matrix.swap R i j)` for some `i, j`, and the example
`not_exists_list_isTTransform_one_seven_seven_one` for the pair above. These declarations are newer
than the pin; I read their statements in the diff and did not elaborate them. They agree with the
hand check. The sufficiency of `2 * (card ι − 1)` follows on paper from the sorted case and from
writing a permutation as a product of at most `card ι − 1` transpositions; I did not check whether
that bound is sharp, and the pull request does not claim it is.

Other uses in the roadmap are unaffected: section 5.1 (proof route and *Needs*) uses only that a
majorized pair is joined by finitely many T-transforms, which remains true.

## Correction

Layer 4, section 4.2, `TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/README.md`, the
prose target "T-transforms". The item stays; its statement is restated as follows, with a
T-transform still a convex combination of the identity and a transposition matrix:

- For similarly ordered `x, y : ι → ℝ` (`Monovary x y`, for instance both antitone on `Fin n`),
  `Majorizes x y` holds exactly when `x` is obtained from `y` by at most `card ι − 1` successive
  T-transforms.
- For arbitrary `x, y`, `Majorizes x y` holds exactly when `x` is obtained from some rearrangement
  `y ∘ σ` of `y` by at most `card ι − 1` successive T-transforms; equivalently, since a
  permutation is a product of at most `card ι − 1` transpositions and a transposition is a
  T-transform, exactly when `x` is obtained from `y` itself by at most `2 * (card ι − 1)`
  T-transforms.
- A remark that the count `card ι − 1` fails without the order hypothesis, with the example
  `(1, 7, 7, 1) ≺ (3, 2, 0, 11)`, which is not reached in three T-transforms.

The citation of Marshall–Olkin–Arnold, 2.B.1 and 2.B.1.a, stays, with the remark that the count
there is for decreasingly ordered vectors (to be confirmed at the locator by whoever makes the
edit). No other item changes: 5.1 needs only finitely many T-transforms, and `Suggested.lean` has
no pin for this target. The sentence on this target in
`TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/STATUS.md` ("at most `card ι − 1`
T-transforms") repeats the uncorrected count and should follow the README when it is next
regenerated.
