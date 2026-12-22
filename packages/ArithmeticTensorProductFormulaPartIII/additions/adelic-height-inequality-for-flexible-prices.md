### 11.4 The adelic height inequality

Let K be a number field, X a set of sites and H a flexible price for the trivial absolute value of K on X. Tensors are placed in X, and ‖·‖_w and arch are as in the Conventions. For a nonzero integral tensor T, H has the *adelic height inequality* at T if the following holds for every finite set s of places of K containing all infinite places, all reals a_v (v ∈ s) and every δ > 0. Suppose that for infinitely many n every v ∈ s has a tensor Z_v over K with H(Z_v) ≤ n(H(T) − δ) and ‖T^⊗n − Z_v‖_v ≤ 2^(n·a_v), where ‖·‖_v is ‖·‖_w at an infinite place w and the largest |·|_v of an entry at a finite place v. Then Σ_(v∈s) n_v·a_v ≥ 0. Z_v may depend on n. H has the adelic height inequality if it has it at every nonzero integral T.

It implies both predicates of 11.1 at T:

- *The height inequality.* Given a finite set s₀ of finite places, rates a_v (v ∈ s₀) and δ > 0 as in 11.1, put s = s₀ together with the infinite places, and at an infinite place w take Z_w = 0 and a_w = log₂‖T‖_w, which is allowed because ‖T^⊗n‖_w = ‖T‖_w^n. The conclusion Σ_(v∈s) n_v·a_v ≥ 0 is Σ_(v∈s₀) n_v·a_v + arch(T) ≥ 0.
- *The archimedean obstruction at every rate.* If it failed at (α, γ), every power would be T^⊗n = E + Z with ‖E‖_w ≤ 2^(−αn) at every infinite w and H(Z) ≤ n(H(T) − γ). Take s the infinite places, Z_w = Z for every w, a_w = −α and δ = γ. The conclusion would give −α·Σ_w n_w = −α ≥ 0, since the weights of the infinite places sum to 1; but α > 0.

So the adelic height inequality is stronger than the conjunction of the two predicates of 11.1: it allows approximations at the infinite places and at finite places together, with a separate rate at each. Lean: `AdelicHeightInequality`, with β_v = n_v·a_v and the bound at an infinite place w read as ‖·‖_w^(n_w) ≤ 2^(n·β_w) (Conventions, "Formal statements").

*Needs:* 2.1, 8.3, 11.1.

**Checks.**

- *Z_v = 0 is consistent.* For a_v = log₂‖T‖_v at every v ∈ s, Z_v = 0 works for every n. The conclusion Σ_(v∈s) n_v·log₂‖T‖_v ≥ 0 holds, since ‖T‖_v ≥ |T_x|_v for a nonzero entry T_x and Σ_(v∈s) n_v·log₂|T_x|_v ≥ 0 for a nonzero algebraic integer (2.1).
- *The added infinite rate.* Over ℚ, T = (1, 1) on two sites has ‖T‖_∞ = √2, so the rate a_∞ = log₂ √2 = 1/2 added at the infinite place is arch(T).
