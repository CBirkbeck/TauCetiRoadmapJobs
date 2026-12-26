### 3.5 Countable ordered groups in saturated divisible groups

Let `D` be a nontrivial divisible ordered abelian group that is `ℵ₁`-saturated as an
`orderedGroup`-structure (0.1, 3.1). By 0.4 the ultrapower of the ordered group `ℝ` along a
nonprincipal ultrafilter on `ℕ` is one; as an ordered group, Mathlib's `Hyperreal` is the ultrapower
along `hyperfilter ℕ`. Written additively, prove:

- (i) for countable subsets `L` and `U` of `D` with every element of `L` below every element of `U`,
  some element of `D` lies strictly between them;
- (ii) every countable ordered abelian group `G` has an injective order-preserving homomorphism into
  `D`, and every injective order-preserving homomorphism from a subgroup of `G` into `D` extends to
  one from `G`;
- (iii) if `D` is the additive group of an ordered field `F`, every countable ordered abelian group
  `G` has an injective order-preserving homomorphism `e : G → F` with all its values infinitesimal:
  `n·|e(g)| < 1` for every `g ∈ G` and every natural number `n`.

Route: (i) The partial type `{l < x : l ∈ L} ∪ {x < u : u ∈ U}` over the countable set `L ∪ U` is
finitely satisfiable, a nontrivial divisible ordered group being densely ordered without endpoints,
so it is realized by 0.1. (ii) An injective order-preserving homomorphism into the divisible
torsion-free `D` extends uniquely to the divisible hulls, which are countable ordered `ℚ`-vector
spaces, and the first assertion is the case of the trivial subgroup. Enumerate the divisible hull of `G`, and let
`H` be the divisible hull of what is already embedded, by `e`. For the next `g ∉ H`, (i) gives `d` with
`{e(h) : h ∈ H, h < g} < d < {e(h) : h ∈ H, h > g}`, and `h + q·g ↦ e(h) + q·d` (`q ∈ ℚ`) is
order-preserving: for `q > 0`, `h + q·g > 0` exactly when `g > −h/q`, exactly when `d > e(−h/q)`, and
`q < 0` is symmetric. The union of the countable chain of extensions is the extension to `G`.
(iii) For an injective order-preserving `e : G → F` given by the first assertion of (ii), the set of
the `b/|e(g)|`, for `b` a positive rational and `g ≠ 0`, is a countable set of positive elements, so
(i) gives `δ` with `0 < δ` below all of them, and `g ↦ δ·e(g)` is order-preserving with infinitesimal
values.

*Needs:* §§0.1, 0.4 and 3.1; Mathlib `RootableBy`, `Hyperreal`.

**Checks.**

- `ℝ` itself is a nontrivial divisible ordered group in which (i) fails: for `L = {0}` and
  `U = {1/n : n ≥ 1}` no real number lies between, so `ℝ` is not `ℵ₁`-saturated; in `Hyperreal` the
  germ of `(1/n)` does.
- `ℤ²` with the lexicographic order embeds into an ordered field `F` as in (iii) by
  `(a, b) ↦ a·δ + b·δ²` for a positive infinitesimal `δ`, while no injective order-preserving homomorphism
  sends it into `ℝ`, whose subgroups are archimedean.
- Countability is needed in (ii): `Hyperreal` has the cardinality `2^ℵ₀` of the real sequences, and
  an ordered group of larger cardinality, such as the ordered `ℚ`-vector space with a basis indexed by
  a set of cardinality `2^(2^ℵ₀)` well-ordered, under the lexicographic order, has no injective map
  into it.
