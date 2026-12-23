### 0.8 The ghost map of Witt vectors of a tilt

Let `R` be a nonzero `p`-torsion-free `p`-adically complete ring, so that `p` is
not a unit of `R`. Let `R♭` be its tilt (Mathlib's `PreTilt`), `θ : W(R♭) → R`
Mathlib's `WittVector.fontaineTheta`, `φ` the Witt Frobenius of `W(R♭)`, an
automorphism since `R♭` is perfect, `δ` its `p`-derivation, so that
`φ(x) = x^p + p·δ(x)`, and `θ_j = θ∘φ^j` for every `j ∈ ℤ`. Prove that the ghost
map `x ↦ (θ_j(x))_(j∈ℤ)` is an injective ring map `W(R♭) → ∏_ℤ R`, that it
carries `φ` to the shift `(y_j)_j ↦ (y_(j+1))_j`, and that
`θ_j(x) − θ_(j−1)(x)^p = p·θ_(j−1)(δx)` for every `j`. Its image is the set of
the sequences `y` such that every iterate of the operator
`(Δy)_j = (y_j − y_(j−1)^p)/p`, computed in `∏_ℤ R[1/p]`, has all its entries in
`R`; on the image, `Δ` corresponds to `φ^(−1)∘δ`. The Teichmüller lift `[b]`
goes to the sequence `((b^(p^j))♯)_j`.

The relation is `θ_(j−1)` applied to `φ(x) − x^p = p·δ(x)`; it shows that `Δ` of
the image of `x` is the image of `φ^(−1)δ(x)`, so the image is stable under `Δ`.
Injectivity: if every `θ_j` kills `x`, the `n`th component of the first Witt
coordinate `x_0 ∈ R♭ = lim_(a↦a^p) R/p` is `θ_(−n)(x)` modulo `p`, hence zero, so
`x = p·x′`; as `R` has no `p`-torsion every `θ_j` kills `x′`, and `x` lies in
`⋂_n p^n·W(R♭) = 0`. Surjectivity: for `m ≥ 0` let `V_m` be the set of
sequences in `R[1/p]` whose `Δ`-iterates of order `< m` have their entries in
`R`. The formulas for `Δ` of a sum and of a product, as for `δ`, make each
`V_m` a ring stable under the shift `s`, `(sy)_j = y_(j−1)`, and
`Δ(pz) = z − p^(p−1)·s(z)^p` gives `p·V_m ⊆ V_(m+1)` for `m ≥ 1`. Let `y` lie in
every `V_m`. Then `y_j ≡ y_(j−1)^p` modulo `p`, so `a = (y_(−n) mod p)_(n≥0)` lies
in `R♭` and `θ_j([a]) ≡ y_j` modulo `p` for every `j`. Write
`y − (θ_j([a]))_j = pz`; then `pz` lies in every `V_m`, and since
`z = Δ(pz) + p^(p−1)·s(z)^p`, `z ∈ V_m` implies `z ∈ V_(m+1)` for `m ≥ 1`; so `z`
lies in every `V_m`. Repeating with `z`, `y` agrees modulo `p^N` with the image
of `Σ_(n<N) p^n[a_n]` for every `N`, and `y` is the image of `Σ_n p^n[a_n]` by
`p`-adic completeness of `W(R♭)` and separation of `R`.

**Checks.**

- At `p = 2`, for `R = ℤ_2`, the tilt is `𝔽_2` and `W(R♭) = ℤ_2`; every `θ_j` is
  the identity, and the image is the set of constant sequences in `ℤ_2`. The
  sequence equal to `1` before an index `j_0` and to `3` from `j_0` on has `Δ`
  equal to `0` before `j_0`, to `(3 − 1)/2 = 1` at `j_0` and to `(3 − 9)/2 = −3`
  after it, all in `ℤ_2`, while the next iterate has the entry
  `(1 − 0²)/2 = 1/2` at `j_0`: a description by `Δ` alone, without its
  iterates, would admit this sequence, which is not constant.
- The zero ring is excluded: there `p` is a unit and Mathlib's `θ` is not
  defined.

Prerequisites are the congruence of `θ(x)` modulo `p` with the first component of
`x_0`, and the `p`-adic completeness of Witt vectors of a perfect ring.

*Needs:* Mathlib `PreTilt`, `WittVector.frobeniusEquiv`,
`WittVector.fontaineTheta`, `WittVector.fontaineTheta_teichmuller`,
`WittVector.mk_fontaineTheta`,
`WittVector.isAdicCompleteIdealSpanP`.
