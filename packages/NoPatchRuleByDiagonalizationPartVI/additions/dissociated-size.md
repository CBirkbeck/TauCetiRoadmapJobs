### 5.6 The size of a dissociated set

Let `Δ` be a finite subset of a commutative group that is `MulDissociated` (distinct finite subsets
of `Δ` have distinct products), and `F` a finite set containing the product of every subset of
`Δ`. Prove `2 ^ #Δ ≤ #F`. In particular a dissociated subset `Δ` of a finite commutative group `A`
has `2 ^ #Δ ≤ #A`, and in additive notation (`AddDissociated`) a dissociated subset `Δ` of a finite
abelian group `G` has `2 ^ #Δ ≤ #G`. This complements 5.2, which treats dissociated sets of
characters.

The proof: `Δ` being dissociated, the map sending a subset of `Δ` to its product is injective, with
values in `F`, and `Δ` has `2 ^ #Δ` subsets.

*Needs:* Mathlib `MulDissociated`, `AddDissociated`.

**Checks.**

- In `ℤ/4`, written additively, `{1, 2}` is dissociated, its subset sums `0, 1, 2, 3` being
  distinct, and `2 ^ 2 = 4 = #(ℤ/4)`: the bound is attained.
- `{1, 3}` in `ℤ/4` is not dissociated: `1 + 3 = 0` is also the sum of the empty set.
- In `ℤ/8` the largest dissociated subsets have three elements, `{1, 2, 4}` among them, and
  `2 ^ 3 = 8`.
- The empty set is dissociated, and `2 ^ 0 = 1 ≤ #F`, as `F` contains the empty product.
