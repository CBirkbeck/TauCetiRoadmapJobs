### 3.9 Negative twists and kernel bundles on curves

Degrees are those of §3.3. Prove *exists_no_sections_of_negative_twist*: let `Z` be proper over a
field `k`, integral of dimension `1`, and `E` a vector bundle on `Z`. There is `c ∈ ℤ` such that
`H⁰(Z, E ⊗ N) = 0` for every line bundle `N` on `Z` with `deg N ≤ c`.

For `Z` proper over a field `k` and a coherent module `M`, the *kernel bundle* `syz(M)` is the kernel
of the evaluation `H⁰(Z, M) ⊗_k O_Z → M`, which is onto exactly when `M` is globally generated.
Prove *syz_exact*: for a short exact sequence `0 → M′ → M → M″ → 0` of coherent modules with
`H¹(Z, M′) = 0`, the sequence `0 → syz M′ → syz M → syz M″` is exact, `syz M → syz M″` is onto at
every point where the evaluation of `M′` is onto, and bijective at every point where the evaluation
of `M′` is bijective; `M′` need not be globally generated. Prove *syz_vectorBundle*: for a globally
generated vector bundle `A` of rank `e` with `h⁰(A) = h`, `syz(A)` is a vector bundle of rank `h − e`
with determinant `(det A)^(−1)`, so that its dual has degree `deg A` when `Z` has dimension at most
`1`. Prove *syz_skyscraper*: for a `k`-point `z` of `Z` whose ideal is invertible, a line bundle `A`
and `r ≥ 1`, `syz(A/A(−rz))` is an iterated extension of `r` copies of `O(−z)`, in the sense that it
has a filtration of length `r` whose layers are all isomorphic to `O(−z)`.

Route.

- (Negative twists.) `Z` is projective (§3.1), so it has an ample line bundle `H` of positive degree
  `a`. By Serre vanishing (§2.6), `H¹` of `I_y ⊗ E^∨ ⊗ H^m` vanishes for `m` beyond a bound at each
  closed point `y`, `I_y` its ideal; with the global generation of a power of `H` and the
  quasi-compactness of `Z`, `E^∨ ⊗ H^m` is globally generated for some `m`. A surjection
  `O^s → E^∨ ⊗ H^m` dualises to an injection `E → (H^m)^⊕s`, so `E ⊗ N` embeds in
  `(H^m ⊗ N)^⊕s`. A line bundle with a nonzero section on the integral proper curve `Z` has degree
  `≥ 0`, the cokernel of the section having finite length; so `c = −m·a − 1` serves.
- (Exactness.) `H¹(M′) = 0` makes `H⁰(M) → H⁰(M″)` onto, so the evaluations form a map from the short
  exact sequence `0 → H⁰(M′) ⊗ O → H⁰(M) ⊗ O → H⁰(M″) ⊗ O → 0` to `0 → M′ → M → M″ → 0`. The
  snake lemma gives `0 → syz M′ → syz M → syz M″ → coker(ev_(M′)) → ⋯`, which contains all three
  clauses.
- (Vector bundles.) `syz(A)` is the kernel of a surjection `O^h → A` of vector bundles, hence a vector
  bundle of rank `h − e` with `det syz(A) ⊗ det A ≅ O`; on a curve `deg` is additive, `deg` of a
  dual is the negative and `deg` equals `deg det` (§3.3).
- (Skyscrapers.) Near `z`, with `u` a generator of the ideal of `z` and `A` trivialised,
  `H⁰(A/A(−rz)) = O_(Z,z)/(u^r)` has the basis `1, u, …, u^(r−1)`. The coefficient of `1` maps
  `syz(A/A(−rz))` onto `O(−z)` (the section `u·[1] − [u]` has coefficient `u`, and away from `z`
  the image is `O`), and its kernel consists of the combinations of `u, …, u^(r−1)` that vanish in
  `A/A(−rz)`, which is `syz(A(−z)/A(−rz))`, the case `r − 1` for the line bundle `A(−z)`. Induct,
  `syz(A/A(−z)) = O(−z)` being the case `r = 1`.

*Needs:* §2.6, §3.1, §3.3; Tau Ceti `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`; Mathlib
`SheafOfModules.GeneratingSections`.

**Checks.**
- On `ℙ¹` with `E = O ⊕ O(5)`, `H⁰(E ⊗ O(−6)) = 0` while `H⁰(E ⊗ O(−5)) ≠ 0`: the best `c` is `−6`.
- On `ℙ¹` with `A = O(1)`, `syz(A)` is the kernel of `O² → O(1)`, which is `O(−1)` (the Euler
  sequence): rank `h − e = 2 − 1 = 1`, determinant `O(−1) = (det A)^(−1)`, and its dual has degree
  `1 = deg A`.
- `syz(κ(z)) = O(−z)` for `r = 1`, the evaluation `O → κ(z)` being onto with kernel the ideal of `z`;
  for `r = 2` there is an exact sequence `0 → O(−z) → syz(A/A(−2z)) → O(−z) → 0`, so the determinant
  is `O(−2z)` and the degree is `−2`.
