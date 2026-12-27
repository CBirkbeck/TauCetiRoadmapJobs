Triage (claude) of REPORT-AdicSpacesPartIII~1 at 443073e
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/AdicSpacesPartIII/README.md`, layer R2.6
(separatedness, flattening, quasi-finite models and finiteness criteria), item
*henselian-quasi-finite-finite-part*. The anchor is present unchanged on main (`443073e`). The
item's hypotheses are: `A` henselian local, `f : X → Spec A` separated and locally quasi-finite,
closed fibre finite. Its conclusion is an open-and-closed decomposition `X = X_fin ⊔ X_miss` with
`X_fin → Spec A` finite and `X_miss` with empty closed fibre. Its *Needs:* line names Mathlib
`AlgebraicGeometry.LocallyQuasiFinite` as the meaning of "locally quasi-finite". Nothing in the
item, in the R2.6 paragraphs before it, or in the roadmap's conventions adds "locally of finite
type" to that notion; the preceding item (*quasi-finite-formal-model*) also equates "locally
quasi-finite" with the Mathlib class. `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean` has no
pinned statement of this item.

**What Mathlib's class says (read at the pin).** In
`Mathlib/AlgebraicGeometry/Morphisms/QuasiFinite.lean`, `LocallyQuasiFinite f` asks that
`f.appLE U V e` is `RingHom.QuasiFinite` for affine opens; its docstring says in terms that this
"does not require `f` to be quasi-compact nor locally of finite type". In
`Mathlib/RingTheory/QuasiFinite/Basic.lean`, `Algebra.QuasiFinite R S` has the single field
`Module.Finite P.ResidueField (P.Fiber S)` for every prime `P` of `R`, and its docstring records
that this differs from Stacks 00PL, which requires finite type. EGA's quasi-finite (the cited
EGA IV₄ 18.5.11) includes locally of finite type. So the item as written, read with the class it
names, is strictly weaker in hypothesis than its source.

**The counterexample, checked by hand.** `A = k⟦t⟧`, `K = Frac A`, `B = A ⊕ K·ε` with `ε² = 0`
(the square-zero extension of `A` by the `A`-module `K`).

- `A` is a complete discrete valuation ring, hence henselian local.
- `Spec B → Spec A` is affine, hence separated.
- Generic fibre: `B ⊗_A K = K ⊕ K·ε`, of dimension 2 over `K`.
- Closed fibre: `tB = tA ⊕ t·K·ε = tA ⊕ K·ε`, so `B/tB = k`, of dimension 1 over `k`.
  Both fibres are finite over the residue fields, so `Algebra.QuasiFinite A B` holds, and the
  morphism is `LocallyQuasiFinite` (for a morphism of affine schemes the class reduces to the
  ring-hom property, by the `HasRingHomProperty` instance in the same file). The closed fibre is
  one point.
- `K·ε` is an ideal with square zero and `B/K·ε = A`, so `Spec B → Spec A` (induced by the
  quotient) is a homeomorphism; `Spec B` is the spectrum of a local ring, hence connected. The only
  open-and-closed subset containing the closed point is `Spec B`, so `X_fin = Spec B` is forced.
- `B` is not a finite `A`-module: `B/A ≅ K` as `A`-modules, and `K` is not finitely generated over
  `A` (a finitely generated submodule of `K` lies in `t^{-n}A`).

So no decomposition as in the item exists: the statement with Mathlib's `LocallyQuasiFinite` is
false. `B` is not of finite type over `A` (a finite-type quasi-finite algebra with this spectrum
would be finite by the theorem itself), consistent with the missing hypothesis being "locally of
finite type".

**The corrected statement.** Read as data in the merged commit `da9d715` of
`TauCetiProject/TauCeti` (pull request 72034; the declaration is newer than the pin, which has no
`exists_isClopen_isFinite_of_henselianLocalRing`):

    theorem AlgebraicGeometry.Scheme.Hom.exists_isClopen_isFinite_of_henselianLocalRing
        (f : X ⟶ Spec A) [IsSeparated f] [LocallyOfFiniteType f]
        (hf : (f ⁻¹' {closedPoint A}).Finite) :
        ∃ U : X.Opens, IsClopen (U : Set X) ∧ IsFinite (U.ι ≫ f) ∧ f ⁻¹' {closedPoint A} ⊆ U

with `[HenselianLocalRing A]`. Its hypotheses are separated, locally of finite type, and
set-theoretically finite closed fibre; `LocallyQuasiFinite` is not assumed. I checked the
mathematics of dropping it: the closed fibre is locally of finite type over the residue field with
finitely many points; a finite-type algebra over a field with finitely many primes is Jacobson
with finitely many maximal ideals, so every prime is maximal and the algebra is artinian, hence
finite over the field. So `f` is quasi-finite at each point of the closed fibre, which is all
that the local step (Stacks 04GG, `Ideal.exists_isIdempotentElem_notMem_finite_away` in the same
commit, which assumes `Algebra.FiniteType` and `Algebra.QuasiFiniteAt`) uses. The conclusion
`U` clopen, finite over `A`, containing the closed fibre gives `X_fin = U` and `X_miss` its
complement, as the item asks. I did not elaborate the commit; I rely on its being merged for the
proof and on my own reading for the statement.

**Effect on other items.** The only consumer in the roadmap, *fibral-finiteness-scheme-lemma*
(R2.6), assumes `f` flat and locally of finite presentation, which is stable under base change to
the henselization and implies locally of finite type; it supplies the added hypothesis and needs
no change. The item's three checks remain valid under the corrected hypotheses (a finite
`A`-scheme, `Spec A ⊔ Spec A[1/t]`, and an infinite disjoint union of `Spec A` are all locally of
finite type).

From the reporter I take only the idea of the example and the pointer to the commit; the
computations and the readings of the Mathlib definitions above are my own.

## Correction

`TauCetiRoadmap/AdicSpacesPartIII/README.md`, layer R2.6, item
*henselian-quasi-finite-finite-part*: restate the hypotheses as

> Let `A` be a henselian local ring and `f : X → Spec A` separated and locally of finite type,
> with finite closed fibre.

keeping the conclusion (open-and-closed decomposition `X = X_fin ⊔ X_miss`, `X_fin → Spec A`
finite, `X_miss` with empty closed fibre) and the citations as they are. Add one sentence saying
that quasi-finiteness at the points of the closed fibre follows from these hypotheses, that none
is needed elsewhere, and that EGA's "quasi-finite" includes locally of finite type whereas
Mathlib's `AlgebraicGeometry.LocallyQuasiFinite` does not. In the *Needs:* line replace
`AlgebraicGeometry.LocallyQuasiFinite` by `AlgebraicGeometry.LocallyOfFiniteType`.

Add a check that excludes dropping finite type: over `A = k⟦t⟧` with fraction field `K`, the
square-zero extension `B = A ⊕ K·ε` gives `Spec B → Spec A` separated with finite fibres
(`LocallyQuasiFinite` in Mathlib's sense) and one-point closed fibre, `Spec B` is connected, and
`B` is not finite over `A`.

In the third existing check, "separated and locally quasi-finite" may read "separated and locally
of finite type" to match the restated hypotheses. No other item changes:
*fibral-finiteness-scheme-lemma* already assumes locally of finite presentation.
