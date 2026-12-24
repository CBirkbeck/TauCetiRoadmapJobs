### 1.4 Entropy of products of independent labels in groups

Let `G` and `G′` be groups, written multiplicatively, and `φ : G → G′` a homomorphism. The labels
of this section take finitely many values in a group; the entropy of such a label is that of the
same label into a finite set containing its values, which does not depend on the set, by
relabelling (1.1). The products below are taken pointwise, `(X·Z)(ω) = X(ω)·Z(ω)`.

- Prove `labelEntropy_add_labelEntropy_mul_le_of_indepFun_pair`: for measurable labels `X`, `Z`
  in `G` and `W` in `G′` with finitely many values, `X` independent of the pair `(Z, W)`,

  `H(X) + H(W·φ(Z)) ≤ H(X·Z) + H(W·φ(X)⁻¹)`.

  In particular, for labels `X`, `Y`, `Z` in `G` with `Y` independent of `(X, Z)`,
  `H(Y) + H(X·Z⁻¹) ≤ H(X·Y⁻¹) + H(Y·Z⁻¹)`: Ruzsa's triangle inequality in entropy form (T. Tao,
  *Sumset and inverse sumset theory for Shannon entropy*, arXiv:0906.4387v5, Theorem 1.10,
  inequality (16), p. 5, there for independent labels in an abelian group), the counterpart for
  labels of AlmostPeriodicityAndBohrSets §3.1. For abelian groups written additively the
  inequality reads `H(X) + H(φ(Z) + W) ≤ H(X + Z) + H(W − φ(X))`.
- Prove `labelEntropy_mul_mul_add_labelEntropy_le_of_indepFun`: for independent measurable labels
  `B` in `G′` and `Y`, `X` in `G` with finitely many values,

  `H(B·φ(Y)·φ(X)) + H(Y) ≤ H(B·φ(Y)) + H(Y·X)`,

  the submodularity of the entropy of products of independent labels.

Route: for the first statement, let `X` be independent of a pair `P = (P₁, P₂)`. The chain rule
gives `H(X·P₁, P₂) = H(P₂) + H(X·P₁ | P₂)`, conditioning on more reduces entropy (1.1), so
`H(X·P₁ | P₂) ≥ H(X·P₁ | (P₁, P₂))`, and by conditional entropy as an average (1.1) the last term is
`H(X)`: under the conditional measure given `P = (b₁, b₂)` the label `X·P₁` is the relabelling
`X·b₁` of `X`, which has the law of `X` by independence. Apply this to `P = (Z, W·φ(Z))`, a function
of `(Z, W)`, and relabel the pair `(X·Z, W·φ(Z))` by the bijection `(u, v) ↦ (u, v·φ(u)⁻¹)` of
`G × G′`, which sends it to `(X·Z, W·φ(X)⁻¹)` since `φ(X·Z)⁻¹ = φ(Z)⁻¹·φ(X)⁻¹`; subadditivity
`H(U, V) ≤ H(U) + H(V)` gives the claim. The triangle form is the case `φ = id` with `Y`, `Z⁻¹`,
`X` in the places of `X`, `Z`, `W`. For the second statement put `V = Y·X` and `S = B·φ(V)`. Given
`X = x`, the labels `S` and `V` are the relabellings `B·φ(Y)·φ(x)` and `Y·x` of `B·φ(Y)` and of `Y`,
which are independent of `X`, so `H(S | X) = H(B·φ(Y))` and `H(V | X) = H(Y)`; by the chain rule
the claim is `H(X | V) ≤ H(X | S)`. Now `H(X | S) ≥ H(X | (S, B, V)) = H(X | (B, V)) = H(X | V)`,
because `S` is a function of `(B, V)` and `B` is independent of `(X, V)`.

**Checks.**
- Independence is needed in the first statement: in `ℤ/2` with `φ = id`, for `X = Z` a fair bit
  and `W = 0`, the left side is `H(X) + H(Z) = 2 log 2` and the right side `H(0) + H(X) = log 2`.
- Independence is needed in the second statement: in `ℤ/2` with `φ = id`, for `B = Y` and `Y`, `X`
  independent fair bits, the left side is `H(X) + H(Y) = 2 log 2` and the right side
  `H(0) + H(Y + X) = log 2`.
- Equality in the first statement: for `X`, `Z`, `W` independent and uniform on a finite group `G`
  with `G′ = G` and `φ = id`, each of the four labels is uniform on `G`, and both sides are
  `2 log |G|`.

*Needs:* 1.1 (relabelling, conditioning on more reduces entropy, conditional entropy as an average);
ProbabilisticAndMetricNumberTheory §5.1a (the chain rule) and §5.2 (nonnegativity of mutual
information); Mathlib `ProbabilityTheory.IndepFun`, `ProbabilityTheory.cond`.
