Triage (claude) of REPORT-DeRhamCohomologyAndDuality~1 at 449b063
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/DeRhamCohomologyAndDuality/README.md` describes the
behaviour of a Tau Ceti declaration; it is not a target. In five places it says that Tau Ceti's
chart generator `TauCeti.localOrientationOfManifoldOrientation` is, in dimension `1`, the class of
a decreasing path, the negative of AlgebraicTopology 6.3's point generator:

1. Conventions, the item on local generators (its last sentence).
2. §4.1, the paragraph defining `o_h` ("It is not Tau Ceti's chart generator ... the negative of
   this one").
3. §4.1, last Check (the anchor): on `ℝ` with the standard orientation the generator at `0` is the
   class of the path from `1` to `−1`, because the zero-sphere generator of `b₀ = 1` is
   `[−1] − [1]`; a homological orientation built from it would give `1 = −1` and `2π = −2π`.
4. The list of consumed Tau Ceti declarations ("For §4.1's negative-control Check only"): the
   zero-sphere class is `[−b₀] − [b₀]`, and the generator is the class of a decreasing path, "as
   Tau Ceti records for the interval (`TauCeti.singularHomologyCubeBoundaryPairIso_one_inv`)".
5. The paragraph on what Tau Ceti lacks, and the same sentence in the header comment of
   `TauCetiRoadmap/DeRhamCohomologyAndDuality/Suggested.lean` (lines 36–37).

The text between the reporter's commit `8115e76f126a` and main `449b063` differs in 3 lines of the
two files; all five passages are on main as listed.

**At the pin the statement is true.** The pinned Tau Ceti is `9843f4f` (11 December 2026). I read
there, in `TauCeti/AlgebraicTopology/Singular/Sphere.lean`, the docstrings of
`reducedSingularHomologySphereIso` and `reducedSingularHomologySphereIso_inv_ι`: the generator of
the zero-sphere `{b 0, −b 0}` is `[−b 0] − [b 0]`. With the connecting map
`[γ] ↦ [γ(1)] − [γ(0)]` this is the path from `b 0` to `−b 0`, as the roadmap's Check computes.
So the roadmap was right about the library it pins.

**After the reported change it is false.** Commit `8f6f9c20b642` of `TauCetiProject/TauCeti`
(pull request 73884, title "give the generator of an oriented vector space the textbook sign",
committed 29 December 2026) is not an ancestor of the pin. I read its diff myself, as data:

- `TauCeti/AlgebraicTopology/Singular/Sphere.lean`: the zero-sphere isomorphism is now taken at
  the point `−b 0`, and `reducedSingularHomologySphereIso_inv_ι` states the class
  `[b 0] − [−b 0]` (old: `[−b 0] − [b 0]`); the step out of degree `n + 1` carries the sign
  `(−1)^n`.
- `TauCeti/AlgebraicTopology/Singular/IntervalGenerator.lean`:
  `singularHomologyCubeBoundaryPairIso_one_inv` now reads
  `(singularHomologyCubeBoundaryPairIso R 1).inv = cubeRelClass R` (old: `−cubeRelClass R`); the
  connecting map sends the generator to `[1] − [0]`.
- `TauCeti/AlgebraicTopology/Singular/LocalHomology/Orientation/Real.lean`:
  `coe_realLocalOrientation_eq_pathPairHom` now says that the local orientation of the positive
  orientation of `ℝ` at `x` is the class of a path crossing `x` from left to right (old: from right
  to left).
- `TauCeti/Examples/AlgebraicTopology/Singular/Cubical/CubeGenerator.lean`: new theorem
  `coe_realLocalOrientation_zero_eq_increasingPath`, the local orientation of `ℝ` at `0` is the
  class of `t ↦ 2t − 1`.

By hand, with the new zero-sphere class: `b₀ = 1` gives `[1] − [−1] = [γ(1)] − [γ(0)]` for a path
from `−1` to `1`. This is the roadmap's own description of AlgebraicTopology 6.3's point generator
at `0`. So in dimension `1` the two generators now agree and the negative control of §4.1 has no
subject: a homological orientation built from the chart generator represents `[ℝ]_K` by
`t ↦ 4t − 2`, and the formula reads `1 = 1` and `2π = 2π`.

**What I take from the reporter and did not check.** That the sign is corrected in every dimension
`m ≥ 1` (the pull request says the old generator was `(−1)^(m(m+1)/2)` times the class of a
positively oriented simplex and the new one is that class). The diff of `Sphere.lean` is
consistent with it (factor `−1` in degree `0`, `(−1)^n` at each suspension step), but I verified
only dimension `1`, which is all the roadmap's five passages speak of. The parts of the account
about TangentialBordism, AlgebraicTopology and DGFloer concern other roadmaps and are not triaged
here.

**Timing.** The five passages are true of the pin and false of Tau Ceti's main. The correction
belongs with the move of the pin past `8f6f9c20b642`; made before it, the README would describe a
library that `lake-manifest.json` does not pin. No target, hypothesis or pinned statement of
`Suggested.lean` depends on the old sign: the affected text of `Suggested.lean` is a comment, and
§4.1 builds `o_h` from AlgebraicTopology 6.3, not from the chart generator.

**Two adjacent points for the person who corrects it** (leads, not part of the verdict):

- The list of consumed declarations places `TauCeti.localOrientationOfManifoldOrientation` in
  `LocalHomology/Orientation/Chart.lean`. At the pin it is defined in
  `TauCeti/AlgebraicTopology/Singular/LocalHomology/Orientation/Smooth.lean`; `Chart.lean` holds
  `TauCeti.reducedSingularHomologySphereIsoOfOrientation`.
- The paragraph on what Tau Ceti lacks says that from a `TauCeti.Manifold.Orientation` Tau Ceti
  has "only the local orientation at a single point". The pinned `Smooth.lean` already has
  `TauCeti.Manifold.Orientation.toHomologicalOrientation`, the homological orientation whose value
  at every point is that chart generator. With the old sign it was not the `o_h` of §4.1; with the
  new sign it is a candidate for it, and the relation to AlgebraicTopology 6.3 (which owns the
  comparison) should be stated rather than left out.

## Correction

Once the pin contains `8f6f9c20b642`, restate the five passages; no target changes and none is
deleted.

- **Conventions (README.md), local-generator item.** Last sentence: Tau Ceti's chart generator
  `TauCeti.localOrientationOfManifoldOrientation` is, in dimension `1`, the class of the increasing
  path in an oriented chart, the same class as AlgebraicTopology 6.3's point generator (witness in
  §4.1).
- **§4.1 (README.md), definition of `o_h`.** Replace "It is not Tau Ceti's chart generator ...,
  which in dimension `1` is the class of a decreasing path, the negative of this one" by: in
  dimension `1` it coincides with Tau Ceti's chart generator
  `TauCeti.localOrientationOfManifoldOrientation`, also the class of an increasing path (Check
  below). `o_h` remains AlgebraicTopology 6.3's.
- **§4.1 (README.md), last Check.** Restate it as an agreement check: on `ℝ` with the standard
  orientation, `TauCeti.localOrientationOfManifoldOrientation` at `0` is the class of the path
  from `−1` to `1`: the orthonormal basis of the positive orientation is `b₀ = 1`, the zero-sphere
  generator is `[1] − [−1]`, and the connecting map sends the class of a path `γ` to
  `[γ(1)] − [γ(0)]`. This is AlgebraicTopology 6.3's point generator at `0`. The sign that would be
  wrong is the opposite one: a homological orientation with the decreasing path as generator has
  `[ℝ]_K` represented by `t ↦ 2 − 4t`, and the formula would read `1 = −1` on the `ψ dx` above and
  `2π = −2π` on the counterclockwise `S¹`. (This keeps the negative control, now against a
  hypothetical convention and not against Tau Ceti.)
- **Consumed declarations (README.md).** "For §4.1's Check only": the zero-sphere class for
  `m = 1` is `[b₀] − [−b₀]` (`TauCeti.reducedSingularHomologySphereIso_inv_ι`); in dimension `1`
  the generator is the class of an increasing path in an oriented chart, as Tau Ceti records for
  the interval (`TauCeti.singularHomologyCubeBoundaryPairIso_one_inv`, the generator is the class
  of `t ↦ t`), equal to AlgebraicTopology 6.3's point generator. Drop "the negative of"; the word
  "negative-control" in the lead-in follows the restated Check.
- **What Tau Ceti lacks (README.md) and the header comment of Suggested.lean (lines 36–37).**
  Replace "which in dimension `1` is the class of a decreasing path in an oriented chart, the
  negative of AlgebraicTopology 6.3's point generator" by "which in dimension `1` is the class of
  an increasing path in an oriented chart, as is AlgebraicTopology 6.3's point generator".
