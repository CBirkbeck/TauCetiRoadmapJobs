### A2.11 The duality locus

Prove dualityLocus. Let `A, B` be abelian schemes over a scheme `S` and `P` a line bundle on `A ×_S B`
whose restrictions to `A ×_S 0` and to `0 ×_S B` are trivial, for instance one whose class is
biadditive; rigidify it along both zero sections, the two trivialisations agreeing at `(0, 0)`. The
classifying morphism `c_P : B → A^∨`, `b ↦ P|_(A × b)`, is a homomorphism. The set of `s ∈ S` at which
`(c_P)_s : B_s → (A_s)^∨` is an isomorphism is open and closed, and `c_P` is an isomorphism over it. The
proof: through its rigidification along `0 ×_S B`, `P` is a point over `B` of the rigidified Picard
sheaf of `A` (A0.3 (2)) sending `0` to `0`; the fibres of `B` are connected, so it lies fibrewise in the
identity component and defines `c_P : B → A^∨` (A2.2); `c_P` preserves the zero sections, hence is a
homomorphism (A1.2 (1)); its formation commutes with base change (A2.2), so A1.10 applies to it. *Needs:*
A0.3, A1.2, A1.10, A2.2.

**Checks.**

- For `B = A^∨` and the Poincaré bundle, `c_P` is the identity and the locus is `S`.
- For `P` trivial and `A` of positive relative dimension, `c_P = 0` and the locus is empty.
- For an elliptic curve `E` over `ℤ_(p)`, `B = E` and `P` the pullback of the Poincaré bundle along
  `1 × (λ ∘ [p])`, `λ` the positive self-duality, `c_P = λ ∘ [p]`, of degree `p²` on both fibres, so the
  locus is empty, while `P` itself has biadditive class.
