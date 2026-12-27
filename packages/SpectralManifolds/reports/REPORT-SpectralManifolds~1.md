Triage (claude) of REPORT-SpectralManifolds~1 at cd0b60f
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the third API bullet of §1.6 (Layer 1) of
`TauCetiRoadmap/SpectralManifolds/README.md`: "The fixed algebra `{a : J π(a*) J⁻¹ = π(a)}` is a
star subalgebra, central under the order-zero condition." The README is unchanged between the
revision the reporter read (`c7070109f2de`) and main (`cd0b60f`). In §1.5 a real structure is an
antiunitary `J` with `J (Dom D) = Dom D` and the sign equations of the KO table only; the order-zero
condition is introduced separately in §1.6 and is not part of the real structure. As punctuated, the
qualifier "under the order-zero condition" attaches to "central", so the bullet asserts that the
fixed set is a star subalgebra for every real structure. `Suggested.lean` does not pin this item.

**The unconditional assertion is false (checked by hand).** Write `b° = J π(b*) J⁻¹` and
`F = {a : a° = π(a)}`.

- `b ↦ b°` is complex-linear, unital, star-preserving and reverses products (`(bc)° = c° b°`), as
  §1.6 itself records. Hence `F` is a complex subspace containing `1` and closed under the star:
  `(a*)° = J π(a) J⁻¹ = (J π(a*) J⁻¹)* = π(a)* = π(a*)` for `a ∈ F`.
- For `a, b ∈ F`: `(ab)° = b° a° = π(b) π(a) = π(ba)`. With `π` faithful (Convention 1),
  `ab ∈ F` if and only if `ab = ba`. So `F` is closed under products exactly when its elements
  commute pairwise; in general it is only closed under the Jordan product `ab + ba`.
- Counterexample satisfying every hypothesis of §§1.4–1.5: `𝒜 = M₂(ℂ)` in its defining
  representation on `H = ℂ²`, `D = 0`, `J` coordinatewise complex conjugation. `J` is antiunitary,
  `J² = 1` and `JD = −DJ` hold (both sides zero), which are the signs `(ε, ε′) = (+1, −1)` of
  KO-dimension 1 on an odd triple; the triple is finite-dimensional, so compact resolvent and
  bounded commutators are automatic. (With `D` any real symmetric matrix, `JD = DJ` and the same
  `J` is a real structure of KO-dimension 7.) Here `J π(a*) J⁻¹` is the transpose `aᵀ`, so `F` is
  the set of symmetric matrices. `E₁₁` and `E₁₂ + E₂₁` are symmetric and their product `E₁₂` is
  not. So `F` is not a subalgebra. Order zero fails in this example, as it must: `[π(a), b°] =
  [a, bᵀ]` is not identically zero.

**What is true (checked by hand).** Under the order-zero condition, for `a ∈ F` and any `b`,
`π(a) = a°` commutes with `π(b)`, so by faithfulness `a` is central in `𝒜`. Then the elements of
`F` commute pairwise, and by the product computation above `F` is closed under multiplication. So
under order zero `F` is a unital star subalgebra of the centre of `𝒜`. The second sentence of the
bullet (in a commutative geometric real refinement the fixed algebra is required to equal `𝒜`) is
a requirement, not a claim, and is unaffected; for commutative `𝒜` the set `F` is a star
subalgebra without any further hypothesis, since all elements commute.

**From the reporter (data, not relied on for the verdict).** The description of
TauCetiProject/TauCeti pull request 71421 gives the same counterexample (transpose, `E₁₁` and
`E₁₂ + E₂₁`, KO-dimension one, `D = 0`) and names `exists_mul_notMem_fixedSubmodule` and
`mul_mem_fixedSubmodule_iff` in files newer than the pinned Tau Ceti (the pin has no fixed-algebra
declaration for spectral triples; I searched it). I did not elaborate those declarations; their
described statements agree with the hand computation above (failure in every matrix size at least
two; product fixed iff the represented actions commute). The reporter's reading that the bullet is
false "if the order-zero qualifier applies only to centrality" is the natural reading of the
sentence; under the other reading the bullet is true but ambiguous, and the correction is the same.

## Correction

Layer 1, §1.6, third API bullet of `TauCetiRoadmap/SpectralManifolds/README.md` (the bullet
beginning "The fixed algebra"). Restate it so that the order-zero hypothesis governs the
multiplicative closure as well as centrality:

- The fixed set `{a : J π(a*) J⁻¹ = π(a)}` of a real structure is a complex subspace containing
  `1` and closed under the star. The product of two fixed elements `a, b` is fixed if and only if
  `π(a)` and `π(b)` commute (equivalently `ab = ba`, `π` being faithful); without that the fixed
  set need not be a subalgebra.
- Under the order-zero condition every fixed element is central in `𝒜`, and the fixed set is a
  unital star subalgebra of the centre: the fixed algebra. It is likewise a star subalgebra
  whenever `𝒜` is commutative.
- Keep the last sentence as it is: in a commutative geometric real refinement the fixed algebra is
  required to equal `𝒜`, not merely to lie in its centre.

A matching check can be added to the **Checks** of §1.6: for `M_n(ℂ)`, `n ≥ 2`, on `ℂⁿ` with
`D = 0` and `J` coordinatewise conjugation (KO-dimension 1), `b° = bᵀ`, the fixed set is the
symmetric matrices, and `E₁₁ (E₁₂ + E₂₁) = E₁₂` is not fixed; order zero fails there.

No other item changes: the later uses of the fixed algebra (the commutative real refinements) are
in the commutative case, where the set is a subalgebra, and `Suggested.lean` has no statement about
it.
