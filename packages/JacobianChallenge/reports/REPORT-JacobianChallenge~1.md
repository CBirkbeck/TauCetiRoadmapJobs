Triage (claude) of REPORT-JacobianChallenge~1 at 2859b66
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/JacobianChallenge/README.md`, Layer C, section C.4
("The Hilbert scheme of points of a curve"), README line 548. The hypotheses are stated in the
same paragraph: "For `X` proper and smooth of relative dimension one over `k` (no rational point
and no geometric connectedness assumed) and every `d : ℕ`", and the conclusion is that the
representing object `Hilbᵈ_{X/k}` "is smooth and proper of dimension `d`". The Conventions
section's standing curve is geometrically connected (hence nonempty), but C.4 explicitly drops
that convention, and nothing else in C.4 or in the Conventions requires `X` to be nonempty. The
README is byte-identical between the commit the reporter read (`0e0290e43b60`) and main
(`2859b66`): only `PROGRESS.md` and `STATUS.md` differ.

**The counterexample, checked by hand.** Take `X = ∅`.

- `∅ → Spec k` is smooth of relative dimension one in the pinned Mathlib: the class
  `SmoothOfRelativeDimension` (`Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean`, line 126) has
  the single field `∀ (x : X), ∃ U V …, IsStandardSmoothOfRelativeDimension n …`, which is
  vacuous on an empty scheme. It is proper because it is a closed immersion. So `X = ∅` meets
  the hypotheses of C.4 and of the pinned
  `isRepresentable_relativeEffectiveCartierDegreeSubfunctor`.
- For a `k`-scheme `T`, `X_T = ∅`, whose only closed subscheme is `∅`. That subscheme is finite
  locally free of degree `d` over `T` only when `d = 0` or `T = ∅`. Hence for `d ≥ 1` the
  functor has a `T`-point only for `T = ∅`, and is represented by the empty scheme:
  `Hilbᵈ_{∅/k} = ∅`.
- The empty scheme is smooth of relative dimension `d` (vacuous) and proper over `k`, but its
  Krull dimension is `⊥` (or `−∞`), not `d`. So "of dimension `d`" fails for `X = ∅`, `d ≥ 1`,
  and for no other reason: "smooth" and "proper" survive.

**The statement is true for nonempty `X`.** If `X ≠ ∅` it has a closed point `x` with
`κ(x)/k` finite; the divisor `d·[x_{k'}]` for a `k'`-point over `x` gives a point of `Hilbᵈ`
over a finite extension, so `Hilbᵈ ≠ ∅`. A nonempty scheme smooth of relative dimension `d`
over a field has every irreducible component of dimension `d`. No connectedness is needed:
for disconnected `X = ⊔ X_i`, `Hilbᵈ` is the disjoint union of the products `∏ Hilb^{d_i}_{X_i}`
over `Σ d_i = d`, each of dimension `d`. For `d = 0` the statement holds also for `X = ∅`
(`Hilb⁰ = Spec k`), consistent with the first check of C.4.

**The cited source.** Stacks 0B9I is, as the README itself says, stated for geometrically
irreducible `X`, which excludes the empty scheme; the README's widening to "no geometric
connectedness assumed" is what admits `X = ∅`.

**`Suggested.lean` is not affected.** The only C.4 pin,
`isRepresentable_relativeEffectiveCartierDegreeSubfunctor`
(`TauCetiRoadmap/JacobianChallenge/Suggested.lean`), asserts representability only, which holds
for `X = ∅`. The error is in the README prose alone.

**Taken from the reporter, read as data.** The merged commit `c1c96ab` of
`TauCetiProject/TauCeti` (pull request 17714) is newer than the pin; I read its patch. It states
`isProper_reprX_hilbertFunctor_of_isProper` with `[IsProper g] [SmoothOfRelativeDimension 1 g]`
and no nonemptiness, and `topologicalKrullDim_reprX_hilbertFunctor_of_isProper` with the extra
`[Nonempty C]`, concluding `topologicalKrullDim (hilbertFunctor g d).reprX.left = d`. This agrees
with the hand computation above; the verdict rests on that computation, not on the patch.

## Correction

One item changes: Layer C, section C.4 of `TauCetiRoadmap/JacobianChallenge/README.md`, the
sentence containing the anchor. The hypotheses of C.4 (proper, smooth of relative dimension one,
no rational point, no geometric connectedness) stay as they are, and so does the pin in
`TauCetiRoadmap/JacobianChallenge/Suggested.lean`.

The sentence should say: the representing object `Hilbᵈ_{X/k}`, the symmetric power `Symᵈ X`, is
proper over `k` and smooth of relative dimension `d` over `k`; when `X` is nonempty it is
nonempty (`Hilbᵈ → Spec k` is surjective) and therefore every irreducible component has
dimension `d`. For `X = ∅` and `d ≥ 1` it is the empty scheme. The rest of the sentence (the
`k'`-points and the citation of Stacks 0B9I for geometrically irreducible `X`) is unchanged.

A matching line may be added to the **Checks** of C.4: for `X = ∅`, `Hilb⁰ = Spec k` and
`Hilbᵈ = ∅` for `d ≥ 1`, so the dimension statement needs `X` nonempty while smoothness of
relative dimension `d` and properness do not.
