Triage (claude) of REPORT-ModularCurves~1 at 8c4420f
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is in the spreading-out paragraph of §0.5 (Layer 0) of
`TauCetiRoadmap/ModularCurves/README.md`, unchanged at main: "prove that the agreement locus for
two finitely presented morphisms is representable and contains the original base after
enlargement". No hypothesis on the source or the target is stated in that sentence, in the
paragraph, or in the Conventions; the only qualifier is "finitely presented". The objects listed
just before it (polarised relative curve, section, group law, subgroup, level data) are examples of
what is spread out, not hypotheses of the sentence. `TauCetiRoadmap/ModularCurves/Suggested.lean`
has no pinned statement of it. Read as written, the item asks for: given `f : X ⟶ S` and
`a b : X ⟶ Y` over `S`, all of finite presentation, the functor
`T ↦ {t : T ⟶ S | a and b agree on X ×_S T}` is representable. That is false.

**Counterexample, checked by hand.** `S = Spec ℤ`, `X = Spec ℤ[1/2]` with `f` the open immersion
(flat, of finite presentation), `Y = S ⊔ S = Spec (ℤ × ℤ)` (finite étale over `S`, so affine,
separated and of finite presentation), `a` and `b` the composites of `f` with the two components.
For `t : T ⟶ S` the two maps `X ×_S T ⟶ Y` have disjoint images, so they agree iff `X ×_S T` is
empty, iff `2` is locally nilpotent on `T`. So the agreement functor `F` has `F(T)` a point when
`2` is locally nilpotent on `T` and empty otherwise.

- `F` is not represented by a closed subscheme `V(I)` of `Spec ℤ`: every `Spec ℤ/2ⁿ` would factor
  through it, so `I ⊆ (2ⁿ)` for all `n`, so `I = 0`, but the identity of `Spec ℤ` is not in `F`.
- `F` is not represented by any scheme (stronger than the report says). If `Z` represented it, `2`
  is locally nilpotent on `Z`; the point `Spec 𝔽₂ ⟶ Z` has an affine neighbourhood `Spec A` with
  `2ᵐ = 0` in `A`; the one-point scheme `Spec ℤ/2ᵐ⁺¹` lies in `F`, its map to `Z` has the same
  image point and so factors through `Spec A`, making `ℤ/2ᵐ⁺¹` an `A`-algebra with `2ᵐ = 0`, which
  is false.

So flatness, finite presentation and a separated (even finite étale) target do not suffice.

**What I read of the reporter's declarations.** The file
`TauCeti/AlgebraicGeometry/IdealSheaf/AgreementLocus.lean` is newer than the pin (the pinned Tau
Ceti has `IdealSheafData.weilRestriction` and `weilRestriction_le_ker_iff` only); I read it at the
merge commit `0496fd62` named in the issue, as data. Its statements are as the report says:

- `Scheme.IdealSheafData.agreementLocus f a b` is the Weil restriction along `f` of the kernel of
  the equaliser of `a` and `b`;
- `agreementLocus_le_ker_iff` (in the section with `[IsFinite f] [Flat f]
  [LocallyOfFinitePresentation f]`, and `a ≫ q = b ≫ q` for a separated `q : Y ⟶ Z`):
  `agreementLocus f a b ≤ t.ker ↔ pullback.snd t f ≫ a = pullback.snd t f ≫ b` for every
  `t : T ⟶ S`, with `comap_agreementLocus` for base change;
- `isWeilRestriction_agreementLocus` gives the same for `f` affine with projective sections over
  affine opens;
- `not_exists_forall_le_ker_iff_pullback_snd_SpecMap_localizationAway_of_isDomain`: for a nonzero
  nonunit `r` of a domain `R`, no ideal sheaf `J` on `Spec R` satisfies the representing property
  for `Spec R[1/r] ⟶ Spec R` and the two components of `Spec (R × R)`. This is the first bullet
  above, formalised.

I did not elaborate the file; the verdict rests on the hand argument, which the statements match.

**The second half of the anchor is sound on its own.** "Contains the original base after
enlargement" is the limit statement: if `a` and `b`, defined over a member `Dᵢ` of a cofiltered
limit with affine transition maps, agree over the limit, they agree over some `Dⱼ`. This needs no
representability and holds for a target locally of finite type; it is pinned Mathlib's
`Scheme.exists_hom_comp_eq_comp_of_locallyOfFiniteType`
(`Mathlib/AlgebraicGeometry/AffineTransitionLimit.lean`), and is already what the preceding clause
"morphisms and equalities descend to a common model" asks. The merged file also has
`IsLimit.exists_agreementLocus_le_ker_map` for the represented case.

**Consistency inside the roadmap.** `TauCetiRoadmap/ModularCurves/PROGRESS.md` already records the
result in the corrected form ("the agreement locus of two morphisms out of a finite locally free
scheme represents their equality … as §0.5 asks"), while the README sentence still carries the
unrestricted wording.

## Correction

One item changes: Layer 0, §0.5 "Effective descent and spreading out", the spreading-out paragraph
of `TauCetiRoadmap/ModularCurves/README.md`. The clause "prove that the agreement locus for two
finitely presented morphisms is representable and contains the original base after enlargement"
should be restated as two statements with their hypotheses:

1. *Representability.* Let `f : X ⟶ S` be finite locally free (more generally, affine with
   `f_* 𝒪_X` locally projective over `𝒪_S`), and let `a b : X ⟶ Y` be morphisms that agree after
   composition with a separated morphism `Y ⟶ Z` (for instance `S`-morphisms to a separated
   `S`-scheme). Then there is a closed subscheme of `S`, the agreement locus, through which
   `t : T ⟶ S` factors exactly when `a` and `b` agree on `X ×_S T`; its formation commutes with
   arbitrary base change. It is the Weil restriction along `f` of the equaliser of `a` and `b`
   (`IdealSheafData.weilRestriction`, `weilRestriction_le_ker_iff`, already cited in §0.6). This
   is the case the closed loci of §§0.6–0.8 and the level-structure layers use.
2. *Enlargement.* For a cofiltered limit `S = lim Sᵢ` with affine transition maps, two morphisms
   over some `Sᵢ` into a target locally of finite type which agree over `S` agree over some `Sⱼ`
   (Mathlib `Scheme.exists_hom_comp_eq_comp_of_locallyOfFiniteType`; the Stacks locator for the
   same statement is in the chapter on limits of schemes and was not checked here); in the
   situation of 1, `Sⱼ ⟶ Sᵢ` then factors through the agreement locus. No representability is
   needed for this.

The paragraph should also say that representability fails for a source that is merely flat of
finite presentation, with the check: for `Spec ℤ[1/2] ⟶ Spec ℤ` and the two components of
`Spec (ℤ × ℤ)`, the two maps agree over `T` exactly when `2` is locally nilpotent on `T`, and no
scheme represents this. The *Needs* line of §0.5 gains §0.6's `IdealSheafData.weilRestriction`
(or the item moves to §0.6, beside the closed loci, with §0.5 keeping only statement 2; either
keeps a single direction of supply since §0.6's Weil restriction does not use §0.5's spreading
out).

For a person to decide, not settled here: whether any later layer needs the agreement locus of two
morphisms out of a proper flat finitely presented source that is not finite (for example two
homomorphisms of elliptic curves). That case is true for a separated target but needs cohomology
and base change, and is not covered by statement 1; if it is wanted it should be a separate item
with those hypotheses, not the unrestricted sentence.
