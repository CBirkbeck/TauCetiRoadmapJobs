Triage (claude) of REPORT-AlgebraicTopology~2 at 198132f
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/AlgebraicTopology/README.md`, Layer 6, §6.3, the
paragraph "At n=0, q=p, but the native generator's selected pole need not be q" (README lines
2789–2811) defines p₀ as the inverse image under `diskBoundaryHomeomorph 1` of "the
Classical.arbitrary point used by reducedSingularHomologySphereIso_zero" on the unit sphere of
`EuclideanSpace ℝ (ULift (Fin 1))`, calls this "the actual choice in the definition of
reducedSingularHomologyTopCatSphereIso 0", asks for the dichotomy p₀=q or p₀=−q with the
coefficient computed in each case, and ends by speaking of "the native arbitrary-pole generator".
Layer 4, §4.4 (README lines 782–790) repeats the premise twice: the native comparison unit is to
be stated "rather than asserting a fixed numerical sign for `Classical.arbitrary` poles", and
"ε_0=1 exactly when its transported native `Classical.arbitrary` zero-sphere pole is p". The
README has been unchanged in these passages since the reporter's `8115e76f126a` (the same text is
on main at `198132f`).

What I checked in the pinned Tau Ceti (pin `9843f4f` of `lake-manifest.json`), file
`TauCeti/AlgebraicTopology/Singular/Sphere.lean`:

- `reducedSingularHomologySphereIso_zero (b : OrthonormalBasis (Fin 1) ℝ E)` states, by `rfl`,
  that `reducedSingularHomologySphereIso R b` is `reducedSingularHomologySphereZeroIso R _ ⟨b 0, _⟩`.
  The pole is the basis vector `b 0`, an argument of the statement.
- `reducedSingularHomologyTopCatSphereIso n` is the map of `diskBoundaryHomeomorph (n + 1)`
  followed by `reducedSingularHomologySphereIso R` at
  `(EuclideanSpace.basisFun (ULift (Fin (n + 1))) ℝ).reindex Equiv.ulift`; its docstring says
  "The generator involves no choices".
- `Classical.arbitrary` does not occur in this file, nor in
  `TauCeti/AlgebraicTopology/Singular/Coefficients/Sphere.lean`. The only nonconstructive point in
  the file is the `obtain ⟨p⟩` inside the proof of the vanishing theorem
  `isZero_reducedSingularHomologyFunctor_sphere_of_ne`, which is a proposition and feeds no
  generator.
- `diskBoundaryHomeomorph` (`TauCeti/AlgebraicTopology/Disk.lean`) is `Homeomorph.ulift` followed
  by the reindexing isometry `piLpCongrLeft` along `Equiv.ulift.symm`; it keeps coordinates
  (`coe_diskBoundaryHomeomorph_apply`).

So the anchor is false already at the roadmap's own pin: there is no arbitrary point, the pole
is determined, and the "exhaustive dichotomy" is not open. Worked by hand at the pin: `b 0` is
the first standard vector e₀, its inverse image under `diskBoundaryHomeomorph 1` is the positive
first-coordinate pole, so p₀ = q; by `reducedSingularHomologySphereIso_inv_ι` the class is
[−q]−[q]; with the roadmap's s₀=[q]−[−q] this gives σ₀=−1 and, by §4.4's rule, ε₀=+1.

What I read in the linked change (Tau Ceti commit `8f6f9c20b642`, newer than the pin; statements
and definitions read, not built), same file:

- the degree-zero case of the recursion is now `reducedSingularHomologySphereZeroIso R _ (-⟨b 0, _⟩)`,
  and `reducedSingularHomologySphereIso_zero` states exactly that; the step to degree n+1 carries
  `(-1 : ℤˣ) ^ n •`;
- `reducedSingularHomologySphereIso_inv_ι` now gives `[b 0] − [−b 0]`;
  `reducedSingularHomologySphereZeroIso` and its law `[−p]−[p]` are unchanged;
- `reducedSingularHomologyTopCatSphereIso` has the same definition text; docstring: obtained from
  `[e₀] − [−e₀]`, "involves no choices".

Worked by hand at that commit: p₀ = −q, class [−p₀]−[p₀] = [q]−[−q] = s₀, so σ₀=+1 and ε₀=−1.
The roadmap's formula ι₀(g̃₀)=[−p₀]−[p₀], its two case values of σ₀ and σ₀=−ε₀ are true in both
states; only the premise that the pole is arbitrary, and hence the form of the obligation, is wrong.
This agrees with the reporter's account of §6.3 and §4.4.

The second point of the account that concerns this roadmap (the Hurewicz sign, README lines
3319–3322 in §8.3 and 6001–6002 in the supplier contracts). At the pin,
`TauCeti/AlgebraicTopology/Homotopy/Hurewicz/One/Comparison.lean` has
`HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁` with a minus sign, so the README is right
against its pin. At commit `8f6f9c20b642` that name is gone; the file has
`HomotopyGroup.hurewiczHom_hom_one_eq_hurewicz₁` and
`HomotopyGroup.hurewiczHom_hom_one_eq_hurewiczHomologyAddEquiv`, both without the sign. This part
is a stale description that becomes false when the pin moves past that commit; it is not the
anchor, and I record it for the same correction.

Taken from the reporter and not checked: that the commit compiles; the list of other definitions
whose values change (disk and cube pair generators, local orientations); the statements about
TangentialBordism, DeRhamCohomologyAndDuality and DGFloer, which are other roadmaps' reports.
`TauCetiRoadmap/AlgebraicTopology/Suggested.lean` names none of these declarations and is not
affected.

## Correction

All in `TauCetiRoadmap/AlgebraicTopology/README.md`. No item is deleted; each is restated. Items 1
and 2 are needed at the present pin; the numerical values in them and item 3 depend on which side
of Tau Ceti commit `8f6f9c20b642` the pin is, so they should be made together with (or after) a
pin that contains it.

1. Layer 6, §6.3, the n=0 paragraph. Replace the definition of p₀ through a
   "Classical.arbitrary point" by: the native generator is choice-free.
   `reducedSingularHomologyTopCatSphereIso 0` is `diskBoundaryHomeomorph 1` followed by
   `reducedSingularHomologySphereIso` at the standard basis b of
   `EuclideanSpace ℝ (ULift (Fin 1))`, and `reducedSingularHomologySphereIso_zero` identifies it
   with `reducedSingularHomologySphereZeroIso` at a pole fixed by b. Let p₀ be the inverse image
   of that pole under `diskBoundaryHomeomorph 1`. With the corrected library the pole is `−b 0`,
   so p₀=−q, the native class is ι₀(g̃₀)=[−p₀]−[p₀]=[q]−[−q]=s₀, and σ₀=+1 (at the present pin
   the pole is `b 0`, p₀=q, σ₀=−1). The obligation becomes: prove this identification of p₀ from
   `coe_diskBoundaryHomeomorph_apply` and the basis, then the single resulting value of σ₀,
   instead of an open dichotomy with two cases. The verification of both local images and of
   augmentation zero in ordinary H₀, and the relation σ₀=−ε₀, stay. In the closing sentence,
   "the native arbitrary-pole generator" becomes "the native basis-determined generator"; the
   instruction not to replace the native API by a new pole-parameterized generator stays.

2. Layer 4, §4.4, the native comparison (README lines 781–790). Replace "rather than asserting a
   fixed numerical sign for `Classical.arbitrary` poles" by: the unit ε_n is computed from the
   native recursion, which is determined by the standard basis (zero-sphere pole, then
   suspension at the last basis vector, with the factor (−1)^n at the step to degree n+1 once
   the pin contains the corrected recursion). Replace "ε_0=1 exactly when its transported native
   `Classical.arbitrary` zero-sphere pole is p" by the determined value: the transported native
   pole is −p, so ε₀=−1 (at the present pin it is p and ε₀=+1). The sentences that follow, on the
   disk coefficient ε_n for n≥1 and −ε₀ for n=0 and on "the native reduced pair boundary", rest
   on the old disk-pair generator, whose value the linked change also multiplies by a sign; they
   must be recomputed against the new pin when this item is restated. The same holds for the
   units a_n and σ_n of §6.3 for n≥1, which the roadmap already defines through the native
   recursion and not by a number; only any numerical value later attached to them needs the
   recheck.

3. Layer 8, §8.3 (README lines 3319–3322) and the supplier contract for the degree-one Hurewicz
   isomorphism (README lines 6001–6002). Once the pin contains the linked commit: the native
   cubical Hurewicz map in degree one equals the loop class, with no sign; cite
   `HomotopyGroup.hurewiczHom_hom_one_eq_hurewicz₁` (and, for path-connected spaces,
   `HomotopyGroup.hurewiczHom_hom_one_eq_hurewiczHomologyAddEquiv`) in place of
   `HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁`, and restate "is the negative of that
   loop class" and "is minus that class" as equality. The degree-one sign pinned on the
   counterclockwise loop of S¹ in §8.3 is then to be recomputed from the new generator.
