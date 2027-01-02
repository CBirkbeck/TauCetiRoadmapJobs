Triage (claude) of REPORT-AlmostPeriodicityAndBohrSets~5 at 17c6c1f
Verdict: confirmed

## Evidence

**What the roadmap asserts.** In `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md`:

- Conventions, *Fourier coefficients*: dissociation is Mathlib's `MulDissociated` in the group
  `AddChar G Circle`, "and spans are `Finset.mulSpan`".
- Layer 5 header: `G` is any compact Hausdorff abelian group. The scope section repeats that
  Layers 5.1–5.4 hold for all compact Hausdorff groups.
- §5.3 (the anchor): Chang's lemma concludes `largeSpec (A.indicator 1) η ⊆ Δ.mulSpan`. Step 2 of
  its proof and its *Needs* line cite Mathlib's
  `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated`.
- §6.2: the conclusion has `δ ∈ Δ.mulSpan`, for a second-countable compact abelian `G`.
- The list of Mathlib declarations used names `Finset.mulSpan` and the same lemma.

The README has a single commit, so the text the reporter read is the text on main.
`TauCetiRoadmap/AlmostPeriodicityAndBohrSets/Suggested.lean` does not mention `mulSpan`, so only
the README is affected.

**Checked myself, in the pinned Mathlib** (`Mathlib/Combinatorics/Additive/Dissociation.lean`):

- `Finset.mulSpan` and every lemma about it sit under
  `variable [DecidableEq α] [Fintype α]`. The definition is
  `(Fintype.piFinset fun _ ↦ {-1, 0, 1}).image fun ε ↦ ∏ a ∈ s, a ^ ε a`, so `Fintype α` is used
  in the definition itself and cannot be dropped.
- `exists_subset_mulSpan_card_le_of_forall_mulDissociated` is in the same section. It also takes
  the spanned set as a `Finset α`, not a `Set α`.
- The only `Fintype (AddChar G R)` instance in the pinned Mathlib and Tau Ceti is
  `AddChar.instFintype [Finite G]` (`Mathlib/Analysis/Fourier/FiniteAbelian/Orthogonality.lean`).
- For an infinite compact abelian group no such instance can exist. For the circle group the
  continuous characters `x ↦ n x`, `n ∈ ℤ`, are pairwise distinct elements of `AddChar G Circle`,
  so the type is infinite.

So `Δ.mulSpan` for `Δ : Finset (AddChar G Circle)` elaborates only for finite `G`. Read in the
README's own Lean terms, §5.3 and §6.2 are stated only for finite groups, and step 2 of §5.3 cites
a lemma that does not apply in the layer's generality. The mathematics intended is clear and true:
`Finset.mem_mulSpan` says membership is "there is `ε : α → ℤ` with values in `{-1, 0, 1}` and
`∏ a ∈ s, a ^ ε a = a`", and that condition makes sense in any commutative group. The defect is
the choice of Lean object (kind `wrong-definition`), not a false theorem.

A second, smaller imprecision in the same sentence: `largeSpec f η` is a `Set` by the Conventions,
so `Δ ⊆ largeSpec …` and `largeSpec … ⊆ Δ.mulSpan` mix `Finset` and `Set` and need coercions. A
pointwise statement avoids this.

**Taken from the reporter, read as data.** The merged commit `1773d7a` of Tau Ceti (newer than the
pin; the three names are not in the pinned Tau Ceti) adds
`TauCeti/Combinatorics/Additive/DissociatedSpan.lean` and `TauCeti/Analysis/Fourier/Chang.lean`. I
read the statements in the patch:

- `TauCeti.exists_mulDissociated_forall_eq_prod_zpow`: for `s : Set α` in any `CommGroup α`, if
  every dissociated finite subset of `s` has at most `d` elements, there is a dissociated finite
  `t ⊆ s` such that every `a ∈ s` equals `∏ b ∈ t, b ^ ε b` for some `ε` with values in
  `{-1, 0, 1}`. No `Fintype` hypothesis.
- `TauCeti.exists_mulDissociated_card_le_forall_eq_prod_zpow` (`f ∈ L²`, bound
  `64 log (e ‖f‖₂²/‖f‖₁²) η⁻²`), `…_of_nonneg`, and `…_indicator_one` (bound
  `4 log (1/α) η⁻²`): for a set `S` of characters with large coefficients, a dissociated finite
  `Δ ⊆ S` of the stated size such that every `ψ ∈ S` equals `∏ φ ∈ Δ, φ ^ ε φ` with `ε` valued in
  `{-1, 0, 1}`.

These match §5.3's bounds (`4 log (1/α) ≤ C log (e/α)`) and its general `L²` form, and confirm the
corrected form is the right one. The reporter's statement that §6.2 has the same defect is correct
(checked above) and is not treated by that commit.

## Correction

All changes are in `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md`. No item is deleted.

1. **Conventions, *Fourier coefficients*, last bullet.** Keep `MulDissociated` in
   `AddChar G Circle`. Replace "spans are `Finset.mulSpan`" by: a character `ψ` is *in the span*
   of a finite set `Δ` of characters when `ψ = ∏ φ ∈ Δ, φ ^ ε φ` for some
   `ε : AddChar G Circle → ℤ` with every value in `{-1, 0, 1}`. Add that this is the membership
   condition of Mathlib's `Finset.mulSpan` (`Finset.mem_mulSpan`), which is only defined when the
   ambient group is a `Fintype`, so it is used as a `Finset` only for finite `G`.

2. **Layer 5, §5.3, statement.** Restate the conclusion as: there is a finite dissociated
   `Δ ⊆ largeSpec (A.indicator 1) η` with `#Δ ≤ C η⁻² log (e/α)` such that every
   `ψ ∈ largeSpec (A.indicator 1) η` is in the span of `Δ` in the sense of the Conventions. The
   general `L²` form is unchanged apart from the same rewording.

3. **Layer 5, §5.3, proof step 2 and *Needs*.** Step 2 should say: a dissociated finite subset of
   the large spectrum of largest size spans it, by the span lemma for an arbitrary commutative
   group (now in Tau Ceti as `TauCeti.exists_mulDissociated_forall_eq_prod_zpow`). Mathlib's
   `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated` covers only a `Fintype` group
   and can be cited as the finite case. In *Needs*, replace `Finset.mulSpan` and that lemma by
   `MulDissociated` and the general span lemma.

4. **Layer 6, §6.2, third conclusion.** Replace "`δ ∈ Δ.mulSpan`" by "`δ` in the span of `Δ`" in
   the sense of the Conventions, that is `δ = ∏ φ ∈ Δ, φ ^ ε φ` with `ε` valued in `{-1, 0, 1}`.

5. **List of Mathlib declarations used (*Additive combinatorics*).** Keep `MulDissociated`. Mark
   `Finset.mulSpan` and `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated` as the
   finite-group pattern only, or drop them from the list of declarations the layers rely on.

`TauCetiRoadmap/AlmostPeriodicityAndBohrSets/Suggested.lean` needs no change.
