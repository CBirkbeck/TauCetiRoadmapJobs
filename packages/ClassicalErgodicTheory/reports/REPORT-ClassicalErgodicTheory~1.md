Triage (claude) of REPORT-ClassicalErgodicTheory~1 at 7614413
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/ClassicalErgodicTheory/README.md`, Layer 3, §3.5 item 2
(point realization). The theorem: for a standard Borel `X`, σ-finite `μ`, and a jointly measurable
family `T : ℝ → X → X` of measure-preserving maps with `T 0 = id` a.e. and, for each `s, t`,
`T (s + t) = T s ∘ T t` a.e., there is a conull flow `Φ` with `Φ t = T t` a.e. for every `t`. The
anchor is the route given for it: on the conull set of `x` where the flow law holds for almost every
`(s, t)`, set `Φ t x` to be the a.e.-constant value of `u ↦ T (t - u) (T u x)`, and let `X₀` be the
points where that value exists for every `t` "and invariant". The item ends with "Prove uniqueness of
`Φ` up to null sets." The text of §3.5 is identical at `9c0ef69` (what the reporter read) and at
main `7614413` (no difference in the file between the two commits). The pinned statement
`exists_conullFlow_realization` in `TauCetiRoadmap/ClassicalErgodicTheory/Suggested.lean` states
only the theorem, not the route, and is not affected.

**The route fails; counterexample checked by hand.** `X = ℝ \ {0}` (an open subset of `ℝ`, so
standard Borel) with Lebesgue measure; `T t x = x + t` when `x + t ≠ 0`, and `T (-x) x = 1`.

- Hypotheses of item 2. The exceptional set `{(t, x) : t = -x}` is closed, so `T` is jointly
  measurable. For fixed `t`, `T t` differs from translation by `t` at the single point `x = -t`, so
  it preserves `μ`. `T 0 x = x` for every `x` (the exception would need `x = 0`). For fixed `s, t`,
  `T (s + t) x = T s (T t x)` for all `x` outside the finite set `{-t, -s - t}`.
- The Fubini set of the route is all of `X`: for fixed `x`, the flow law holds off the lines
  `t = -x` and `s + t = -x` in the `(s, t)` plane.
- The route's `Φ` is `T`, everywhere. Fix `x, t`. For `u ≠ -x`, `T u x = x + u`, and
  `T (t - u) (x + u)` is exceptional exactly when `t - u = -(x + u)`, that is `t = -x`,
  independently of `u`. So if `t ≠ -x` the value is `x + t = T t x` for all `u ≠ -x`, and if
  `t = -x` the value is `1 = T (-x) x` for all `u ≠ -x`. The a.e.-constant value therefore exists
  for every `t` and every `x`, and equals `T t x`.
- The group law fails at every point: for any `x ∈ X`, `Φ 1 (Φ (-x) x) = T 1 1 = 2`, while
  `Φ (1 + (-x)) x = T (1 - x) x = 1` (not exceptional, since `1 - x ≠ -x`).

So whatever reading is given to "and invariant", no nonempty subset of `X` carries `Φ` as a flow,
and the `X₀` of the route cannot be conull. The construction averages over the inner time `u` only,
so it repairs nothing when the defect of `T` sits on a set of `(t, x)` that is null in the product
but meets every orbit; a realization must in general change `T t x` on a null set of `x` for each
`t` in a way that this formula does not produce. The theorem itself is not in doubt (Mackey, *Point
realizations of transformation groups*, Illinois J. Math. 6 (1962), already in the roadmap's
sources); only the stated route is wrong. Kind `false-statement` is accurate for the route sentence.

**The uniqueness clause (same item; the reporter's second point, filed in the linked pull request
under its own anchor).** Checked by hand: let `σ` exchange `0` and `1` on `ℝ` and
`Ψ t = σ ∘ (· + t) ∘ σ`. This is a measurable flow on all of `ℝ`, and for each `t`,
`Ψ t x = x + t` unless `x ∈ {0, 1}` or `x + t ∈ {0, 1}`, so `Ψ t` equals translation a.e. But for
`x ∉ {0, 1}`, `Ψ (-x) x = σ 0 = 1 ≠ 0`; `Ψ t 0 = σ (1 + t) = 1 + t ≠ t` for `t ∉ {-1, 0}`; and
`Ψ t 1 = σ t = t ≠ 1 + t` for `t ∉ {0, 1}`. So both translation and `Ψ` realize the same family,
and they differ at some time at every point: there is no conull set on which two realizations agree
for all times. "Uniqueness up to null sets" is therefore true only in a weaker form (for each `t`,
a.e. agreement, which is immediate from `Φ t = T t` a.e.; equivalently agreement for a.e. `(t, x)`)
or in the form of an intertwining equivalence. As written the clause is imprecise and its natural
strong reading is false. The same imprecision is in the first check of §3.5, which speaks of "its
realization" as if it were a single flow.

**Declarations.** None of the named declarations is in the pinned Tau Ceti (no `ConullFlow`
realization or uniqueness file at the pin). I read them, as data, in the merged commit `468cf83` of
`TauCetiProject/TauCeti` linked by the report:

- `TauCeti.exists_conullFlow_realization` (`TauCeti/Dynamics/Ergodic/ConullFlow/Realization.lean`):
  for `[StandardBorelSpace X]`, `Measurable (uncurry T)`, `∀ t, MeasurePreserving (T t) μ μ`,
  `∀ s t, T (s + t) =ᵐ[μ] T s ∘ T t`, concludes `∃ Φ : ConullFlow μ, ∀ t, Φ.timeMap t =ᵐ[μ] T t`.
  This is the roadmap's theorem (it implies the pinned statement), without the hypothesis
  `T 0 = id` a.e., which it derives. That derivation is right: `T 0 (T 0 x) = T 0 x` a.e., so `T 0`
  fixes almost every point for the image measure `(T 0)_* μ = μ`. The hypothesis in the roadmap is
  redundant, not wrong.
- `TauCeti.ConullFlow.exists_measurableEquiv_of_forall_ae_eq`
  (`TauCeti/Dynamics/Ergodic/ConullFlow/Uniqueness.lean`): from `∀ t, Φ.timeMap t =ᵐ[μ] Ψ.timeMap t`
  it gives measurable conull sets `s ⊆ Φ.carrier`, `s' ⊆ Ψ.carrier`, invariant under `Φ` and `Ψ`
  respectively, and `θ : s ≃ᵐ s'` fixing almost every point with `θ (Φ t x) = Ψ t (θ x)`.
- `TauCeti.exists_conullFlow_ae_eq_translation_forall_exists_ne`
  (`TauCeti/Examples/Dynamics/Ergodic/ConullFlow.lean`): the swap example above, with carrier `univ`.

From the reporter I take only the two examples, both re-derived above, and the description of the
proof that was used (orbit coding). I did not elaborate the merged files; that they are merged and
are stated as quoted is what I read.

## Correction

All in `TauCetiRoadmap/ClassicalErgodicTheory/README.md`, Layer 3, §3.5. Nothing changes in
`TauCetiRoadmap/ClassicalErgodicTheory/Suggested.lean`: the pinned `exists_conullFlow_realization`
is correct and is implied by the merged theorem.

1. **§3.5 item 2, the route (the anchor).** Keep the theorem and its name; replace the sentence
   "Route: by Fubini, … defined for every `t` and invariant." by a route that is correct, for
   instance: encode each point by its orbit. Fix a bounded measurable injection `f : X → ℝ` and send
   `x` to the class, modulo equality almost everywhere in `u`, of the curve `u ↦ f (T u x)`; the
   classes form a standard Borel space `C` on which `ℝ` acts measurably by translation of the
   parameter. By Fubini the coding map `J : X → C` satisfies `J (T t x) = t +ᵥ J x` for almost
   every `x`, for each `t`, and is injective on a conull set (where `T (-u) (T u x) = x` for almost
   every `u`), so `J_* μ` is invariant under the action. The set of `c` whose translates lie in the
   image of that conull set for almost every time is invariant and conull for `J_* μ`, but it need
   not lie in the image of `J`; identify it with a conull measurable subset `X₀` of `X` by a
   measurable equivalence that agrees with `J⁻¹` almost everywhere (a modification on a null set),
   and transport the action to `X₀`. State explicitly that the realization may differ from `T t` on
   a null set depending on `t`, and that the pointwise formula "a.e.-constant value of
   `T (t - u) (T u x)` in `u`" does not define a flow (the family `T t x = x + t` on `ℝ \ {0}` with
   `T (-x) x = 1` is a counterexample and is worth recording as a check). The hypothesis `T 0 = id`
   a.e. may be kept or noted as a consequence of the other two.
2. **§3.5 item 2, the last sentence.** Replace "Prove uniqueness of `Φ` up to null sets." by the
   precise statement: if two conull flows `Φ`, `Ψ` on `(X, μ)` satisfy `Φ t = Ψ t` almost
   everywhere for every `t` (in particular, two realizations of the same `T`), then there are
   measurable conull sets `s`, `s'` inside their carriers, invariant under `Φ` and `Ψ`, and a
   measurable equivalence `s ≃ s'` that fixes almost every point and intertwines the two flows. Add
   that agreement at all times on a conull set is not available in general.
3. **§3.5 Checks, first bullet.** Replace "its realization is translation on all of `ℝ`" by
   "translation on all of `ℝ` is a realization of it", and add the check that conjugating
   translation by the exchange of `0` and `1` gives another realization which differs from
   translation at some time at every point.

Item 2 here is the subject of the second report tag in the linked pull request (anchor "Prove
uniqueness of `Φ` up to null sets."); if a separate job is opened for it, this correction answers it.
