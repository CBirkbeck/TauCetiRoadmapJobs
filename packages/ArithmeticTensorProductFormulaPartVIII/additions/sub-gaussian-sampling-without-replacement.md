### 5.3 Sampling without replacement in sub-Gaussian and permutation form

**Target** (`mgf_sum_sub_le_sampleWithoutReplacement`, `exists_perm_forall_mul_sum_sub_le`).

- (1) Let `κ` be finite and nonempty, `x : κ → [a, b]` a population with mean `μ = (∑ₖ xₖ)/|κ|`, and let `ι` embed in `κ`. Under sampling without replacement the sample sum `Y = ∑ᵢ yᵢ` satisfies `E exp(t(Y - |ι|μ)) ≤ exp(t²|ι|(b - a)²/8)` for every real `t`.
- (2) Let `I` be finite and nonempty, `K` finite, and for each `k ∈ K` let `x_k : I → [a, b]` have mean `μ_k = (∑ᵢ x_k(i))/|I|` and let `z_k ⊆ I`. For every real `t` and every real `v` with `|K| ≤ eᵛ`, some permutation `σ` of `I` has `t(∑_{i ∈ z_k} x_k(σ(i)) - |z_k|μ_k) ≤ v + t²|I|(b - a)²/8` for every `k`.

(Proved here.)

**Route.** (1) Apply 5.1 to the convex `f(y) = exp(t(y - |ι|μ))`: the left side is at most the same mean under sampling with replacement. With replacement, the law at the Dirac population is the product of `|ι|` copies of the empirical measure of `x` (`sampleWithReplacement_eq_samplePopulation_uniformOn`, `pi_empiricalMeasureOfFintype_eq_map_uniformOn`), so the coordinates are independent (`iIndepFun_pi`) with values in `[a, b]` and mean `μ`. The moment generating function of the centred sum is the product of those of the centred coordinates (`iIndepFun.mgf_sum`), and Hoeffding's lemma (`hasSubgaussianMGF_of_mem_Icc`) bounds each factor by `exp(t²(b - a)²/8)`. (2) Under a uniform permutation `σ` of `I`, the values `x_k(σ(i))` for `i ∈ z_k`, read along an enumeration of `z_k`, are a sample of size `|z_k|` without replacement from `x_k` (`TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`, after an enumeration of `I`). By (1) the mean over `σ` of `exp(t(∑_{i ∈ z_k} x_k(σ(i)) - |z_k|μ_k))` is at most `exp(t²|z_k|(b - a)²/8) ≤ exp(t²|I|(b - a)²/8)`. So the mean over `σ` of the sum over `k` of these exponentials is at most `|K| exp(t²|I|(b - a)²/8) ≤ exp(v + t²|I|(b - a)²/8)`, and some `σ` has the sum, hence each term, at most this bound; take logarithms.

*Needs:* 5.1; Tau Ceti `sampleWithReplacement_eq_samplePopulation_uniformOn`, `pi_empiricalMeasureOfFintype_eq_map_uniformOn`, `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`; Mathlib `hasSubgaussianMGF_of_mem_Icc`, `iIndepFun.mgf_sum`, `iIndepFun_pi`, `Equiv.Perm`.

**Checks.**

- Population `(1, 0)` and one draw: `Y - μ = ±1/2` with probability `1/2` each, so the left side of (1) is `cosh(t/2) ≤ exp(t²/8)`, the two agreeing to second order at `t = 0`; at `t = 1`, `1.1276 ≤ 1.1331`.
- For `ι` of the size of `κ` the sample sum is the constant `|κ|μ` and the left side of (1) is `1`: the bound holds, but it does not see the finite-population correction.
- Some permutation, not every one, in (2): for `I = {0, 1}`, one `k` with `x_k` the indicator of `{0}`, `z_k = {0}`, `a = 0`, `b = 1`, `v = 0` and `t = 1`, the identity gives `1 · (1 - 1/2) = 1/2 > 1/4 = v + t²|I|/8`, while the transposition gives `-1/2 ≤ 1/4`.
