Triage (claude) of REPORT-SpecialFunctionsMotionGroupsBessel~1 at 12463c7
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/SpecialFunctionsMotionGroupsBessel/README.md` §1.1
(Layer 1, the circle models of `M(2)`), bullet **Equivalence classes of the `T_R`**
(`IsCircleRealization.nonempty_intertwiner_iff`): for `R, R' ≠ 0`, realizations of `T_R` and
`T_{R'}` are intertwined by a bounded operator with bounded inverse exactly when `R'² = R²`.
`TauCetiRoadmap/SpecialFunctionsMotionGroupsBessel/Suggested.lean` pins it under that name with
hypotheses `(hR : R ≠ 0) (hR' : R' ≠ 0)` and the conclusion
`(∃ A : L² ≃L[ℂ] L², ∀ g v, A (U g v) = U' g (A v)) ↔ R' ^ 2 = R ^ 2`. The roadmap folder is
unchanged between the commit the reporter read (`0d430d9398bb`) and main for this item: the same
text is at README line 180 and at the pin on main.

The pinned statement is true as written; it is not a false statement. Two things in it are
nevertheless wrong in the sense of the report, and I checked each myself.

1. The hypotheses `R ≠ 0`, `R' ≠ 0` are not needed. Checked by hand against the roadmap's
   definition `circleAction R g f ψ = e^{iR⟨a, e(ψ)⟩} f(ψ − rotAngle k)`:
   - `R = R' = 0`: both sides hold. Two realizations of `T_0` agree on every vector (the
     uniqueness stated in §1.1), so the identity intertwines, and `0² = 0²`.
   - exactly one of `R, R'` is `0`, say `R = 0 ≠ R'`: both sides fail. A realization of `T_0`
     is the identity on every translation `(a, 1)`, so an invertible intertwiner `A` gives
     `U'((a, 1)) = A U((a, 1)) A⁻¹ = 1`; but `U'((a, 1))` is multiplication by
     `e^{iR'⟨a, e(ψ)⟩}`, which for `a = t e(0)`, small `t ≠ 0`, differs from `1` on a set of
     positive measure. And `R'² ≠ 0 = R²`. The case `R' = 0 ≠ R` is symmetric (apply the same
     argument to `A⁻¹`).
   - The README's own route does not need the hypotheses either once the division is removed:
     the recurrences `R a_{n+1} = R' a_n` (at `n`) and `R a_n = R' a_{n+1}` (the lowering
     recurrence at `n + 1`) give `(R'² − R²) a_n = 0` for every `n` with no division by `R`; if
     `R'² ≠ R²` all `a_n` vanish, so `A = 0` on the dense span of the `e_n`, which an invertible
     `A` is not. Conversely `R' = R` is the identity (uniqueness) and `R' = −R` is the
     half-turn of `circleAction_neg`, for every `R` including `0`.
   So the general statement, for all complex `R, R'`, holds, and by the principle that a
   roadmap states the general result the restriction to `R, R' ≠ 0` is a needless hypothesis.
   (The restriction `R ≠ 0` on the neighbouring item `IsCircleRealization.irreducible` is
   necessary and is not affected: `T_0` is reducible.)

2. The name. The declaration does not exist in the pinned Tau Ceti (no `IsCircleRealization`
   under the pinned sources; pin `f98bd9c3`). It was added after the pin by the merged commit
   `0b3d7a8dd332` of `TauCetiProject/TauCeti` (pull request 18446), which I read as data: the
   new module `TauCeti/RepresentationTheory/MotionGroup/Intertwiner.lean` states

       theorem TauCeti.MotionGroup.IsCircleRealization.exists_continuousLinearEquiv_intertwines_iff
           (hU : IsCircleRealization R U) (hU' : IsCircleRealization R' U') :
           (∃ A : H ≃L[ℂ] H, ∀ g v, A (U g v) = U' g (A v)) ↔ R' ^ 2 = R ^ 2

   with `H = Lp ℂ 2 haarAddCircle` on `AddCircle (2 * π)` and no hypothesis on `R`, `R'`; the
   proof in the patch has no `sorry` and follows the README's route (diagonal intertwiner, the
   two recurrences, `(R'² − R²) a_n = 0`, half-turn). Its conclusion is literally that of the
   pin, with the two hypotheses dropped, so it implies the pin. No declaration named
   `nonempty_intertwiner_iff` is added by that commit. The roadmap's name therefore now names
   nothing in the library, while the target itself is proved under another name: the README
   name is stale. The statement is an `∃` over `≃L[ℂ]`, not a `Nonempty`, so the library's name
   also describes the pinned statement more accurately than the roadmap's.

Taken from the reporter and not independently re-elaborated: that the merged module compiles (I
read the patch; I did not build it, since it is newer than the pin). The mathematical content of
both points above is checked by hand and does not depend on it.

No other roadmap on main cites either name (searched every roadmap folder on main); the only
occurrences are in this roadmap's `README.md`, `Suggested.lean` and `STATUS.md`.

## Correction

Restate the item; nothing is deleted.

- Layer 1, §1.1, `TauCetiRoadmap/SpecialFunctionsMotionGroupsBessel/README.md`, bullet
  **Equivalence classes of the `T_R`**: name it
  `IsCircleRealization.exists_continuousLinearEquiv_intertwines_iff` and state it for all
  complex `R, R'`: realizations of `T_R` and `T_{R'}` are intertwined by a bounded operator
  with bounded inverse exactly when `R'² = R²`. The remark on real `R, R' > 0` and
  SpecialFunctionsGroupModels §2.6 at `n = 2` stays as it is.
- Same section, the paragraph "Route for the equivalence classes": replace the conclusion
  "`(R'/R)² = 1` when some `a_n ≠ 0`" by the division-free form: the two recurrences give
  `(R'² − R²) a_n = 0` for every `n`, so `R'² = R²` when the intertwiner is nonzero, in
  particular when it is invertible; `R' = R` is the identity by uniqueness of the realization
  and `R' = −R` is the half-turn, with no condition on `R`.
- Same file, the lean-SFVK paragraph, last sentence ("Not in lean-SFVK: ..."): use the new
  name.
- `TauCetiRoadmap/SpecialFunctionsMotionGroupsBessel/Suggested.lean`, §1.1: rename the pinned
  theorem to `IsCircleRealization.exists_continuousLinearEquiv_intertwines_iff`, drop
  `(hR : R ≠ 0) (hR' : R' ≠ 0)`, keep the conclusion unchanged, and drop "for `R, R' ≠ 0`" from
  its docstring.
- `TauCetiRoadmap/SpecialFunctionsMotionGroupsBessel/STATUS.md` mentions the old short name
  `nonempty_intertwiner_iff` in its Layer 1 line; if that file is not regenerated, the name
  there follows the same rename.
