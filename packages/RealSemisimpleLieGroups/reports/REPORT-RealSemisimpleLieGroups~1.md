Triage (claude) of REPORT-RealSemisimpleLieGroups~1 at 6d302bd
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is in the first bullet of the **Checks** of §1.3 of
`TauCetiRoadmap/RealSemisimpleLieGroups/README.md` (unchanged on main at `6d302bd`). It states
`rank_ℝ 𝔰𝔬(p, q) = min(p, q)` with no restriction on `(p, q)`. Three things in the roadmap itself
fix the reading at `p = q = 1`:

- §0.4 names `𝔰𝔬(p, q)` as Mathlib's `LieAlgebra.Orthogonal.so'`, which is defined for all finite
  index types `p`, `q` (the skew-adjoint matrices for `diag(1, …, 1, −1, …, −1)`), so `𝔰𝔬(1, 1)` is
  an instance.
- §1.3 defines `realRank` on every real Lie algebra as a supremum over Cartan involutions and says
  that a non-semisimple algebra has none, "so the supremum is empty and `realRank 𝔤₀ = 0`";
  `Suggested.lean` pins this (`realRank` as `sSup` of a set indexed by `IsCartanInvolution θ`,
  where `IsCartanInvolution θ` requires `0 < −B(x, θ x)` for every `x ≠ 0`).
- The **Examples** paragraph of Layer 1 makes the real-rank table for `𝔰𝔬(p, q)` an acceptance
  criterion "in the cases `p + q ≤ 4`", which includes `(1, 1)`.

**Checked by hand.** `X ∈ 𝔰𝔬(1, 1)` means `Xᵀ J + J X = 0` with `J = diag(1, −1)`; this forces
`X = [[0, b], [b, 0]]`, so `𝔰𝔬(1, 1)` is one-dimensional and abelian. On a nonzero abelian Lie
algebra `ad = 0`, so the Killing form is `0` and `0 < −B(x, θ x)` fails for every `x ≠ 0` and every
`θ`: there is no Cartan involution in the sense of `Suggested.lean`, the set under the supremum is
empty, and `realRank 𝔰𝔬(1, 1) = sSup ∅ = 0`. The check gives `min(1, 1) = 1`. So the check is false
at `(1, 1)` under the roadmap's own definition. (§0.4's own Killing form `(p + q − 2) tr(XY)`
vanishes there, consistently.)

**The other cases, checked by hand.** `(1, 1)` is the only exception: for `p + q ≤ 2` the other
algebras are `𝔰𝔬(0, 0)`, `𝔰𝔬(1, 0)`, `𝔰𝔬(0, 1)` (zero), `𝔰𝔬(2, 0)`, `𝔰𝔬(0, 2)` (abelian), all with
real rank `0 = min(p, q)`; for `p + q ≥ 3` the algebra is semisimple (including `𝔰𝔬(2, 2) ≅
𝔰𝔩₂(ℝ) × 𝔰𝔩₂(ℝ)`, real rank `2`) and the standard value `min(p, q)` holds. The `𝔰𝔲(p, q)` half
of the same equality is not affected: `𝔰𝔲(1, 1) ≅ 𝔰𝔩₂(ℝ)` has real rank `1 = min(1, 1)`, and
`𝔰𝔲(1, 0) = 0`. The other entries of the bullet (`𝔰𝔩_n(ℝ)`, `𝔰𝔩_n(ℂ)`, `𝔰𝔭(2n, ℝ)`, `𝔰𝔭(n, 1)`)
have no such degenerate case.

**Declarations read.** Neither `realRank_so'` nor `realRank_so'_one_one` is in the pinned Tau Ceti;
the pinned `TauCeti/Algebra/Lie/CartanInvolution/RealRank.lean` has `LieAlgebra.realRank` as
`sSup (realRankSet L)` with the same set as `Suggested.lean`, and
`realRank_eq_zero_of_not_isSemisimple`. I read the two reported declarations in the merged commit
`a72b2de8a38c` of `TauCetiProject/TauCeti` (as data), in
`TauCeti/Algebra/Lie/Orthogonal/RealRank.lean`:

- `TauCeti.realRank_so'_one_one (hp : Fintype.card p = 1) (hq : Fintype.card q = 1) :
  realRank (so' p q ℝ) = 0`, proved from `isLieAbelian_so'` (abelian for `p + q ≤ 2`) and
  `realRank_eq_zero_of_isLieAbelian`;
- `TauCeti.realRank_so' (h : ¬(Fintype.card p = 1 ∧ Fintype.card q = 1)) :
  realRank (so' p q ℝ) = min (Fintype.card p) (Fintype.card q)`.

Their statements agree with the hand computation above; the verdict rests on that computation and
on the roadmap's definition, not on the names.

**Taken from the reporter.** Only the location of the error and the pointer to the commit. The
proposed hypothesis `(p, q) ≠ (1, 1)` is the right one: it is exactly the set of exceptions.

## Correction

Layer 1, §1.3, **Checks**, first bullet, in `TauCetiRoadmap/RealSemisimpleLieGroups/README.md`:
restate the orthogonal entry with its exception and separate it from the unitary one. In substance:

- `rank_ℝ 𝔰𝔲(p, q) = min(p, q)` for all `p`, `q`;
- `rank_ℝ 𝔰𝔬(p, q) = min(p, q)` for `(p, q) ≠ (1, 1)`;
- `𝔰𝔬(1, 1)` is one-dimensional and abelian, hence not semisimple and without a Cartan
  involution, so `realRank 𝔰𝔬(1, 1) = 0`, not `min(1, 1) = 1`. This is a useful negative control
  for the convention of §1.3 (it is the Lie algebra of the `O(1, 1)` already used as a negative
  control in Layer 2, where the reductive `𝔞 = 𝔭` is one-dimensional: the reductive count is `1`,
  the real rank of the algebra is `0`).

Layer 1, **Examples** paragraph, same file: the real-rank table for `𝔰𝔬(p, q)` is an acceptance
criterion "in the cases `p + q ≤ 4`", which includes `(1, 1)`. Restate it so that the `𝔰𝔬(p, q)`
row is read with the value `0` at `(1, 1)` (or for `(p, q) ≠ (1, 1)`), in agreement with the
corrected check.

No change to `TauCetiRoadmap/RealSemisimpleLieGroups/Suggested.lean`: it pins no real rank of
`𝔰𝔬(p, q)`, and its `realRank` is the definition under which the corrected statement holds. No
other layer is affected (the Layer 2 group examples `SO₀(2, 1)`, `SO(2, 3)`, `SO₀(n, 1)` with
`n ≥ 2` are all in the range `p + q ≥ 3`).
