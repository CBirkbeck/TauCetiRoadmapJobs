### 2.26 Layers of modules flat along a multiple divisor

*Restriction.* Let `s` be a section of a line bundle `A` on a scheme `X`, with zero scheme
`i : Z → X`, and `M` a quasi-coherent module on `X` on whose stalks `s`, read in a local
trivialisation of `A`, is a nonzerodivisor. Prove that `0 → M ⊗ A⁻¹ → M → i_*i^*M → 0`, the first map
multiplication by `s`, is exact.

*Layers.* Let `D` be an effective Cartier divisor on `X` with local equation `x`, `n ≥ 1`, `nD` the
closed subscheme with ideal `O(−nD)`, and `M` a quasi-coherent module on `nD` such that for all
`a + b = n` the kernel of `x^b` on `M` is `x^a·M`; this condition does not depend on the local equation,
and vector bundles on `nD` satisfy it. Prove that multiplication by `x^j` induces isomorphisms
`M|_D ⊗ O(−jD) ≅ x^jM/x^(j+1)M` for `j < n`, so that `M` is filtered by the `x^jM` with layers the
direct images of the `M|_D ⊗ O(−jD)`, and conversely that these isomorphisms for all `j < n` give the
condition.

Route: both statements are local. *Restriction* is the exactness of `0 → M → M → M/sM → 0` for an
element acting regularly, `M/sM` being `i_*i^*M`. *Layers*: multiplication by `x^j` maps `M/xM` onto
`x^jM/x^(j+1)M`; if `x^j·v ∈ x^(j+1)M`, say `x^j·v = x^(j+1)·w`, then `v − x·w` lies in the kernel of
`x^j`, which is `x^(n−j)M ⊆ xM`, so the map is injective. Conversely, if `x^b·v = 0` and `v ∈ x^cM`
with `c < n − b`, write `v = x^c·u`; injectivity of `x^(b+c)` on `M/xM` gives `u ∈ xM`, so `v ∈ x^(c+1)M`,
and induction on `c` gives `v ∈ x^(n−b)M`. Kernels and cokernels of quasi-coherent modules are
quasi-coherent (§0.4).

*Needs:* §0.4.

**Checks.**
- On `ℙ²` with `D` a line and `n = 2`, `O_(2D)` has the layers `O_D` and `O_D(−1)`; the direct image of
  `O_D` to `2D` fails the condition, `x` killing it while `x·O_D = 0`.
- For `s = 0` and `M ≠ 0`, `s` is no nonzerodivisor, and multiplication by `0` is not injective.
- For `n = 1` the condition says nothing beyond `M` being a module on `D`, and the filtration has the
  one layer `M`.
