Triage (claude) of REPORT-TangentialBordism~1 at 449b063
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/TangentialBordism/README.md`, §2.2 "Model transport and
structures (B1.1)", compares AlgebraicTopology 6.3's point generator with
`TauCeti.localOrientationOfManifoldOrientation` by a sign u_m and states the value in dimension one:
u₁=−1, because on ℝ at 0 the Tau Ceti generator has connecting-map image [−1]−[1] while the segment
[−1,1] has [1]−[−1]. The same assertion is made in two more places of the same file: the last
bullet of the **Checks** of §2.2 ("the zero-sphere generator [−b₀]−[b₀] with b₀=1 … so u₁=−1"), and
the section "From Tau Ceti" ("which in degree zero is [−b₀]−[b₀]; so … the generator at 0 has
connecting-map image [−1]−[1] and is minus the class of the increasing segment from −1 to 1").
`TauCetiRoadmap/TangentialBordism/Suggested.lean` names neither declaration, so no pinned
statement is involved.

**At the roadmap's pin the passage is accurate.** The pin of `lake-manifest.json` is Tau Ceti
`9843f4f` (11 December 2026). I read there, in
`TauCeti/AlgebraicTopology/Singular/Sphere.lean`:

- `reducedSingularHomologySphereIsoAux` in degree 0 is `reducedSingularHomologySphereZeroIso` at the
  point `b 0`, and `reducedSingularHomologySphereZeroIso_inv_ι` gives the class `[-p] - [p]`;
- hence `reducedSingularHomologySphereIso_inv_ι`: the generator is `[-b 0] - [b 0]`;

and in `TauCeti/AlgebraicTopology/Singular/LocalHomology/Orientation/Real.lean`,
`coe_localOrientationOfOrientedChart_refl_eq_neg_pathPairHom`: the identity-chart generator of the
positive orientation of ℝ is minus the class of an increasing path. So u₁=−1 is correct for
`9843f4f`.

**At Tau Ceti main it is false.** The merge commit `8f6f9c2` of TauCeti pull request 73884 (29
December 2026, "give the generator of an oriented vector space the textbook sign") is not an
ancestor of the pin. I read both files at that commit myself:

- `reducedSingularHomologySphereIsoAux` in degree 0 is now `reducedSingularHomologySphereZeroIso` at
  `-b 0` (the statement of `reducedSingularHomologySphereZeroIso_inv_ι` is unchanged, `[-p] - [p]`),
  so `reducedSingularHomologySphereIso_inv_ι` now states the generator `[b 0] - [-b 0]`; in degree
  n+1 the isomorphism is now `(-1)^n` times the suspension isomorphism followed by the equator's.
- `Real.lean` now has `TauCeti.realLocalOrientation` and
  `coe_realLocalOrientation_eq_pathPairHom`: for `γ 0 < x < γ 1` the identity-chart generator of the
  positive orientation of ℝ **equals** the class of γ. The old
  `coe_localOrientationOfOrientedChart_refl_eq_neg_pathPairHom` is gone;
  `coe_realLocalOrientation_eq_neg_pathPairHom` is the statement for decreasing paths.
- The diff of `Orientation/Chart.lean` between the pin and `8f6f9c2` only touches one proof step:
  `localOrientationOfManifoldOrientation` is still built from the chart, the connecting map, radial
  projection and the sphere generator, so its sign changes with the sphere generator.

By hand in dimension one: the connecting map sends an increasing path through 0 to [γ1]−[γ0],
radial projection gives [1]−[−1], and for b₀=1 the new generator is [b₀]−[−b₀]=[1]−[−1]. So the
Tau Ceti generator at 0 has connecting-map image [1]−[−1], the same as the segment [−1,1] of
AlgebraicTopology 6.3 as the roadmap describes it, and u₁=+1.

**Why confirmed and not rejected.** The passage says "the pin", and for the pin it is right; but
the value u₁=−1 and the three descriptions of the generator are statements a Tau Ceti worker has to
realise against the library as it now is, where they fail (the reporter did so and proved the
opposite sign). The roadmap's target itself (prove that the two generators differ by a sign u_m
depending only on m, and compute it for every m≥1) is unaffected.

**Taken from the reporter, not verified.** That u_m=1 for every m≥1. I checked only m=1. The new
docstring of `reducedSingularHomologySphereIso` says the generator is the boundary of a positively
oriented simplex around the origin, which makes u_m=1 plausible, but it depends on the comparison
units of AlgebraicTopology 6.3, which I did not recompute; the roadmap does not state u_m for m≥2
and need not. The reporter's items on `DeRhamCohomologyAndDuality`, `AlgebraicTopology` and
`DGFloer` are outside this job and were not examined.

## Correction

Only `TauCetiRoadmap/TangentialBordism/README.md` changes; no target is deleted and
`Suggested.lean` is untouched. The three passages describe the library after TauCeti `8f6f9c2`, so
the correction is right once the roadmap's Tau Ceti pin is at or after that commit; it should be
made with that pin advance (or worded as "from TauCeti pull request 73884 on" if made before).

1. §2.2 (B1.1), the sentence beginning "In dimension one u₁=−1": state instead that in dimension
   one u₁=+1: on ℝ at 0 the Tau Ceti generator has connecting-map image [1]−[−1], which is also the
   image of AlgebraicTopology 6.3's segment [−1,1]. The following sentence ("So u_m times the
   pinned generators is AlgebraicTopology 6.3's point generator, and cycles and witnesses are
   oriented by the latter") and the instruction to compute u_m for every m≥1 stay as they are. If
   the author wishes to record the general value, u_m=1 for all m≥1 is what the reporter states;
   it needs its own check against AlgebraicTopology 6.3's comparison units, which after the same
   pull request are also due for revision in that roadmap.
2. §2.2 **Checks**, last bullet: restate as: on ℝ with its increasing orientation, Tau Ceti's
   oriented-chart generator at 0 has reduced connecting-map image [1]−[−1] (the zero-sphere
   generator [b₀]−[−b₀] with b₀=1), equal to that of AlgebraicTopology 6.3's segment [−1,1], so
   u₁=+1; taking u₁=−1 would reverse the fundamental class of every oriented 1-manifold and give
   the positive interval the boundary [0]−[1], against the outward-first rule.
3. Section "From Tau Ceti", the description of `TauCeti.reducedSingularHomologySphereIso`: in degree
   zero the generator is [b₀]−[−b₀] (in degree n+1 it is (−1)^n times the suspension isomorphism at
   the last basis vector followed by the equator's isomorphism); so on ℝ with its increasing
   orientation the generator at 0 has connecting-map image [1]−[−1] and is the class of the
   increasing segment from −1 to 1 (`TauCeti.coe_realLocalOrientation_eq_pathPairHom`).
