Triage (claude) of REPORT-PositiveScalarCurvature~2 at c59372d
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/PositiveScalarCurvature/README.md`, Layer 2, section 2.1
(lines 325–332 at `c59372d`; the section reads the same as the reporter's `6bce0bbcad6b` anchor), says
that for a closed Riemannian manifold (F,g) the isometry group `F ≃ᵢ F` "is a compact Lie group, of
dimension at most n(n+1)/2 for n=dim F". No connectedness hypothesis is in force: the Conventions ask
for nonemptiness/connectedness only in Layer 5, and 2.1 itself treats disconnected F on purpose (the
Route paragraph, lines 339–342: "for possibly disconnected F choose one frame in each component"; the
third item of the statement list: "an isometry permutes components"; the Checks on three isolated
points and on two round spheres). So the bound is asserted for every closed F, connected or not.

**Counterexample, checked by hand.** Let F be the disjoint union of two unit round 2-spheres, n=2. With
the Riemannian distance (infinite between components, the carrier being an extended metric space as in
`TauCetiRoadmap/PositiveScalarCurvature/Suggested.lean`), an isometry permutes the two components and
restricts to an isometry on each, and conversely any pair of elements of O(3), composed or not with the
swap, is an isometry. So the group is (O(3) × O(3)) ⋊ C₂, the wreath product the roadmap's own third
Check names. Its identity component is SO(3) × SO(3), of dimension 6, while n(n+1)/2 = 3. The stated
bound fails. More generally k copies of the round Sⁿ give dimension k·n(n+1)/2.

**The correct general bound, proved by hand.** Let F be closed of dimension n with k components
(k finite by compactness). The action of the isometry group on the finite set of components is a
continuous homomorphism to a finite group, so its kernel K is an open subgroup, of the same dimension.
Restriction to the components embeds K injectively and continuously into the product of the isometry
groups of the k components, and each of those has dimension at most n(n+1)/2 by the connected case
(an isometry of a connected manifold is determined by the image of one orthonormal frame, which is a
point of the orthonormal frame bundle, of dimension n + n(n−1)/2). Hence the dimension is at most
k·n(n+1)/2, with equality on k round n-spheres of one radius. The degenerate cases agree: n=0 gives a
finite group and bound 0 (the three-point Check); empty F gives k=0 and the trivial group.

**Extent of the defect.** The false clause is in the prose of 2.1 only. The statement list of 2.1
records `compact_isometryEquiv_lieGroup` with an unspecified d and no bound, and the pinned
`compact_isometryEquiv_lieGroup` in `TauCetiRoadmap/PositiveScalarCurvature/Suggested.lean` asserts
only `∃ d`, a Lie group structure, compactness and smooth evaluation; both are true as written and
need no change. The first Check ("the round S² has O(3) with d=3=2·3/2, the maximal dimension") is
right for connected F. Nothing later in the roadmap that I found uses the dimension bound (2.2 uses
the group as a structure group only).

**From the reporter (read as data).** The linked commit `53ff8ee` of Tau Ceti (pull request 22424)
adds `TauCeti/Geometry/Manifold/Riemannian/Isometry/Dimension.lean`, newer than the pin. I read the
statements there: `IsometryEquiv.finrank_le_card_connectedComponents_mul` bounds the dimension of any
model space of a charted-space structure on `M ≃ᵢ M` by
`Nat.card (ConnectedComponents M) * (finrank ℝ E * (finrank ℝ E + 1) / 2)`;
`IsometryEquiv.finrank_le_of_preconnectedSpace` gives `finrank ℝ E * (finrank ℝ E + 1) / 2` under
`PreconnectedSpace M`; `exists_le_card_connectedComponents_mul_lieGroup` and
`exists_le_lieGroup_of_preconnectedSpace` package these with the Lie group structure. These agree
with the hand argument. The verdict rests on the counterexample and proof above, not on these names.

## Correction

Layer 2, section 2.1 of `TauCetiRoadmap/PositiveScalarCurvature/README.md`:

- Opening paragraph: replace the unqualified bound by the bound with the component count. The
  isometry group of a closed Riemannian manifold F of dimension n with k connected components is a
  compact Lie group of dimension at most k·n(n+1)/2, hence at most n(n+1)/2 when F is connected, which
  is the setting of the cited theorem of Kobayashi (Ch. II §1); it acts smoothly on F.
- Statement list: the item `compact_isometryEquiv_lieGroup` stays as it is. Since the list currently
  carries no dimension bound at all, add an item for it: the d of that item satisfies
  d ≤ k·n(n+1)/2, and d ≤ n(n+1)/2 for connected F.
- Checks: in the item on two round spheres of equal radius, record d = 6 = 2·3 for two 2-spheres,
  which exceeds 2·3/2 = 3 and attains the bound with k = 2; in the first item, qualify "the maximal
  dimension" as maximal among connected surfaces.

`TauCetiRoadmap/PositiveScalarCurvature/Suggested.lean` needs no change: its statement has no
dimension bound.
