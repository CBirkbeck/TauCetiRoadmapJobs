### 2.3 Balanced splits by multiplicative weights

Let `𝒮` be a finite nonempty family of subsets of `{1, …, n}`, `0 < ε < 1`, and `c` a colouring
of `1, …, n` by `{0, 1}`. Define the potential (`splitPotential`)
`Φ j = Σ_{S ∈ 𝒮} Σ_{b ∈ {0,1}} Π_{i ∈ S, i ≤ j} (1 + ε (2 [c i = b] − 1))`: each pair `(S, b)`
carries a weight that an element of `S` multiplies by `1 + ε` when it takes the colour `b` and by
`1 − ε` when it takes the other. Prove (`balancedSplit_le`): if every `c j`, `1 ≤ j ≤ n`,
minimises `Φ j` given `c 1, …, c (j − 1)`, that is, `Φ j` does not decrease when `c j` alone is
changed, then `Φ n ≤ 2 |𝒮|` and
`#{i ∈ S : c i = b} ≤ (1/2 + ε) |S| + log (2 |𝒮|) / (2ε)` for every `S ∈ 𝒮` and `b ∈ {0, 1}`.

The proof: `Φ 0 = 2 |𝒮|`, and the two choices of `c j` give values of `Φ j` whose sum is
`2 Φ (j − 1)`, so the minimum is at most `Φ (j − 1)`. Every term being positive,
`w log (1 + ε) + (|S| − w) log (1 − ε) ≤ log (2 |𝒮|)` for `w = #{i ∈ S : c i = b}`; divide by
`log ((1 + ε)/(1 − ε)) ≥ 2ε` and use `(1/2 + ε) log (1 + ε) + (1/2 − ε) log (1 − ε) ≥ 0`, a function
of `ε` that vanishes at `0` and has the derivative `log ((1 + ε)/(1 − ε)) + ε/(1 − ε²) ≥ 0`.

**Checks.**

- `𝒮 = {{1, 2}}`, `ε = 1/2`: `Φ 1 = 2` under either colour of `1`. After `c 1 = 0`, the colour
  `c 2 = 1` gives `Φ 2 = 0.75 + 0.75 = 1.5` against `2.25 + 0.25 = 2.5` for `c 2 = 0`: a perfect
  split, with `#{i ∈ S : c i = b} = 1 ≤ 2 + log 2`.

*Needs:* Mathlib `Real.log`.
