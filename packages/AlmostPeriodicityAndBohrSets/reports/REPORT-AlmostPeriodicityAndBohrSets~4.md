Triage (claude) of REPORT-AlmostPeriodicityAndBohrSets~4 at 17c6c1f
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md`, Conventions,
*Fourier coefficients*, last bullet: dissociation is Mathlib's `MulDissociated` in the group
`AddChar G Circle`, "and spans are `Finset.mulSpan`: products of the elements raised to exponents in
`{-1, 0, 1}`". The convention is used three times in the same README:

- §5.3 (Chang's lemma) states `largeSpec (A.indicator 1) η ⊆ Δ.mulSpan`, proves step 2 with
  `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated`, and lists `Finset.mulSpan` and
  that lemma under *Needs*;
- §6.2 (Chang's lemma relative to a Bohr set) states `δ ∈ Δ.mulSpan`;
- the closing list of Mathlib inputs names `Finset.mulSpan` and
  `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated`.

Layer 5 fixes `G` as "a compact Hausdorff abelian group", not a finite one, and Layer 6 continues in
that generality. The README has a single commit, so the text is the same at the commit the reporter
read and on main. `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/Suggested.lean` contains neither
`mulSpan` nor `MulDissociated`, so no pinned statement is affected.

**Checked myself.**

- Pinned Mathlib, `Mathlib/Combinatorics/Additive/Dissociation.lean`. `MulDissociated` is declared
  under `variable {α β : Type*} [CommGroup α] [CommGroup β]` only. `Finset.mulSpan`,
  `Finset.mem_mulSpan` and `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated` are
  declared in `namespace Finset` under `variable [DecidableEq α] [Fintype α]`, and the definition
  uses the hypothesis: `mulSpan s` is the image of `Fintype.piFinset fun _a ↦ ({-1, 0, 1} : Finset ℤ)`,
  a finset of functions on the whole type `α`. So `Δ.mulSpan` for `Δ : Finset (AddChar G Circle)`
  elaborates only with an instance `Fintype (AddChar G Circle)`.
- The only such instance in pinned Mathlib is `AddChar.instFintype`
  (`Mathlib/Analysis/Fourier/FiniteAbelian/Orthogonality.lean`), which assumes `[Finite G]`. No
  instance can exist in the generality of Layer 5: for `G` the circle group the characters
  `z ↦ z ^ n`, `n : ℤ`, are pairwise distinct, so `AddChar G Circle` is infinite. (More generally the
  continuous characters of an infinite compact Hausdorff abelian group separate points, so there are
  infinitely many.) Hence the statements of §5.3 and §6.2 as written do not typecheck for infinite
  `G`, which is the case the layers are written for; they are well-formed only for finite `G`.
- The mathematics is not at fault, only the choice of declaration. The membership condition
  `∃ ε : α → ℤ, (∀ a, ε a = -1 ∨ ε a = 0 ∨ ε a = 1) ∧ ∏ a ∈ s, a ^ ε a = ψ` (the right-hand side of
  `Finset.mem_mulSpan`) makes sense in every commutative group. The spanning step also holds there,
  by the usual argument, which I checked by hand: if the dissociated finite subsets of a set `S` have
  bounded size, take one, `t`, of largest size. For `a ∈ S \ t`, the set `insert a t` is not
  dissociated, so two distinct subsets `u ≠ v` of it have equal products. `a` lies in exactly one of
  them (in both or in neither, removing `a` gives two distinct subsets of `t` with equal products,
  against dissociation of `t`); say `a ∈ u`. Then `a = (∏ v) / ∏ (u \ {a})`, a product of elements of
  `t` with exponents in `{-1, 0, 1}`. No finiteness of the ambient group is used.

**Taken from the reporter (read as data).** The merged commit linked in the job adds
`TauCeti/Combinatorics/Additive/DissociatedSpan.lean`, newer than the pin. Its statement, read in the
commit's patch: under `{α : Type*} [CommGroup α] {s : Set α} {d : ℕ}`,
`TauCeti.exists_mulDissociated_forall_eq_prod_zpow` assumes every finite `t` with `↑t ⊆ s` and
`MulDissociated ↑t` has `#t ≤ d`, and concludes that there is a finite `t` with `↑t ⊆ s`,
`MulDissociated ↑t`, and every `a ∈ s` equal to `∏ b ∈ t, b ^ ε b` for some `ε : α → ℤ` with values
in `{-1, 0, 1}`. That is the statement proved by hand above; it has no `Fintype` hypothesis and takes
`s` as a set, so it applies to the large spectrum directly. I did not compile it. The same pull
request carries a second report marker anchored in §5.3; it is not this job and is not judged here
beyond the shared cause.

## Correction

All in `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md`; `Suggested.lean` is unchanged.

- **Conventions, *Fourier coefficients*, last bullet.** Keep `MulDissociated` in `AddChar G Circle`.
  Replace the definition of spans: a character `ψ` is in the span of a finite set `Δ` of characters
  when `ψ = ∏ φ ∈ Δ, φ ^ ε φ` for some `ε : AddChar G Circle → ℤ` with every value in `{-1, 0, 1}`.
  Say that this is the membership condition of Mathlib's `Finset.mem_mulSpan`, and that
  `Finset.mulSpan` itself is available only when the ambient group is a `Fintype`, which
  `AddChar G Circle` is only for finite `G`; for finite `G` the two agree.
- **Layer 5, §5.3 (Chang's lemma).** Restate the conclusion as: there is a finite
  `Δ ⊆ largeSpec (A.indicator 1) η` with `#Δ ≤ C η⁻² log (e/α)` such that every
  `ψ ∈ largeSpec (A.indicator 1) η` is in the span of `Δ` in the sense of the Conventions (and the
  same for the general `L²` form). Step 2 of the proof: a dissociated subset of the large spectrum of
  largest size spans it, in any commutative group; cite Tau Ceti's
  `TauCeti.exists_mulDissociated_forall_eq_prod_zpow` and keep Mathlib's
  `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated` only as the finite-group pattern of
  the argument. In *Needs*, replace `Finset.mulSpan` and that lemma accordingly.
- **Layer 6, §6.2.** Replace `δ ∈ Δ.mulSpan` by "`δ` in the span of `Δ`" in the sense of the
  Conventions, i.e. `δ = ∏ φ ∈ Δ, φ ^ ε φ` with `ε` valued in `{-1, 0, 1}`.
- **Closing list of Mathlib inputs.** Keep `MulDissociated`; mark `Finset.mulSpan` and
  `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated` as the finite-group forms (pattern
  only), and name `Finset.mem_mulSpan` as the source of the membership condition.
