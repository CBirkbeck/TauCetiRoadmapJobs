### 8.7 Soft maxima at large width and countable families

- (a) *Large width.* Let q be a probability vector on a finite set I, and for i ∈ I and w > 0 let c_i(w) be real numbers with c_i(w) → c_i as w → ∞. Then w·log₂ Σ_i q_i·2^(c_i(w)/w) → Σ_i q_i·c_i as w → ∞.
- (b) *Countable families.* Let w > 0, and let (c_i)_(i∈I) be a nonempty countable family of real numbers with Σ_i 2^(c_i/w) = v < ∞. Then v > 0, and the supremum of soft_w((c_i)_(i∈F)) over the finite sets F ⊆ I is w·log₂ v. For I = ∅ the only finite subfamily is empty, and the supremum is −∞.

Routes: (a) put y_i = c_i(w)/w, which tends to 0. By convexity of t ↦ 2^t (Mathlib `convexOn_exp` at t·ln 2, with Jensen's inequality `ConvexOn.map_sum_le`), Σ_i q_i·2^(y_i) ≥ 2^(Σ_i q_i·y_i), so the left side is at least Σ_i q_i·c_i(w), which tends to Σ_i q_i·c_i. Since ln z ≤ z − 1 (Mathlib `Real.log_le_sub_one_of_pos`) and Σ_i q_i = 1, the left side is at most (w/ln 2)·Σ_i q_i·(2^(y_i) − 1). By |e^t − 1 − t| ≤ t² for |t| ≤ 1 (Mathlib `Real.abs_exp_sub_one_sub_id_le`) at t = y_i·ln 2, (w/ln 2)·(2^(y_i) − 1) = c_i(w) + O(c_i(w)²/w), which tends to c_i. (b) By 8.1, soft_w of a nonempty finite subfamily is w·log₂ of its partial sum, and the empty subfamily gives −∞. The partial sums of a summable family of positive terms have least upper bound v (Mathlib `isLUB_hasSum`), v ≥ 2^(c_i/w) > 0 for every i ∈ I, and log₂ is increasing and continuous on (0, ∞). No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/HeckeWeil, files T/Volume/Gibbs.lean and Prism/Ghz.lean) has both statements in natural logarithms, as context only.

*Needs:* 8.1; Mathlib `convexOn_exp`, `ConvexOn.map_sum_le`, `Real.log_le_sub_one_of_pos`, `Real.abs_exp_sub_one_sub_id_le`, `isLUB_hasSum`.

**Checks.**

- *Large width.* For q = (1/2, 1/2) and constant c = (0, 2), the left side of (a) is ≈ 1.003466 at w = 100 and ≈ 1.000347 at w = 1000, tending to 1 = Σ_i q_i·c_i. Without the weights q, w·log₂(1 + 2^(2/w)) ≥ w, which tends to ∞.
- *Countable.* For c_i = −i (i ≥ 0) and w = 1, v = 2 and w·log₂ v = 1. The subfamily {0, …, 9} gives log₂(2 − 2^(−9)) ≈ 0.998590.
- *The empty family.* For I = ∅ and w = 1, v = 0 and the supremum is soft₁ of the empty family, −∞. The expression w·log₂ v is undefined there, and Mathlib's convention log₂ 0 = 0 would give 0; this is why I is nonempty.
