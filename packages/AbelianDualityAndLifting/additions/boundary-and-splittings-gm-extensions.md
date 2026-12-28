### A7.10 The boundary map on `A[n]` and splittings of extensions by `𝔾_m`

Prove torsionExtensionBoundary. Let `A` be an abelian scheme over a scheme `S` and `n ≠ 0` an integer;
for `y ∈ A^∨(S)` write `E_y` for the extension of `A` by `𝔾_m` with class `y` (A7.2 with `T = 𝔾_m`,
`X = ℤ`, `c(1) = y`). (1) The push-out of `0 → A[n] → A → A → 0`, the second map `[n]`, along a
character `c : A[n] → 𝔾_m` is an extension of `A` by `𝔾_m`; its class `∂c` defines an isomorphism of
fppf sheaves `∂ : Hom(A[n], 𝔾_m) ≅ A^∨[n]`, inverse to the isomorphism `β : ker([n]^∨) ≅ A[n]^D` of A3.5
for `f = [n]`, with `[n]^∨ = [n]` on `A^∨`. (2) If the inclusion `A[n] → A` lifts to a homomorphism
`A[n] → E_y`, then `y = nz` for some `z ∈ A^∨(S)`. (3) For every character `c` of `A[n]`, `n·∂c = 0`,
`∂c = 0` only if `c = 0`, and `E_(∂c)` has a homomorphism `s : A → E_(∂c)` over `[n]` whose restriction
to `A[n]` is `c` followed by `𝔾_m → E_(∂c)`. The proof: `Hom(A, 𝔾_m) = 0` after every base change (by
A0.3 (1) a unit on `A_T` comes from `T`, and a homomorphism sends `0` to `1`), every extension of fppf
sheaves of `A` by `𝔾_m` is representable, its torsor being the frames of a line bundle, and A7.2
identifies the group of such extensions, `Ext¹(A, 𝔾_m)` in abelian sheaves on the big fppf site
(SchemeAndStackFoundations §§2.9 and 2.9a; Mathlib `CategoryTheory.Abelian.Ext`), with `A^∨(S)`. The
long exact sequence of `Hom(−, 𝔾_m)` on `0 → A[n] → A → A → 0` then reads
`0 → Hom(A[n], 𝔾_m) → A^∨(S) → A^∨(S) → Ext¹(A[n], 𝔾_m)`, the middle map `[n]` and the last the
restriction of extensions to `A[n]`, which gives (1) over every `S`-scheme and (2). The push-out is
`(𝔾_m × A)/{(c(h), −h) : h ∈ A[n]}`; its functions of weight one are the functions `F` on `A` with
`F(v + h) = c(h)·F(v)`, which by the convention of A7.2 are the sections of the line of `∂c`, and this is
`β^(−1)(c)` in the convention of A3.5. For (3), `s(a)` is the class of `(1, a)`, and `s(h)` for
`h ∈ A[n]` is the class of `(c(h), 0)`. *Needs:* A0.3, A3.2 (`[n]` is an isogeny), A3.5, A6.43
(additivity of the dual map, so `[n]^∨ = [n]`), A7.2; SchemeAndStackFoundations §§2.9 and 2.9a; Mathlib
`CategoryTheory.Abelian.Ext`.

**Checks.**

- For `n = ±1`, `A[n] = 0`, both sides of (1) are `0`, and (2) holds with `z = ±y`.
- For an elliptic curve `E` over an algebraically closed field of characteristic `≠ 2` and `n = 2`, the
  four characters of `E[2]` go to the four points of `E^∨[2]`.
- The sign: the push-out along `c^(−1)` has class `−∂c`, and for `c` of order `3`, `E_(∂c)` and
  `E_(−∂c)` are different extensions (the second Check of A7.2 for `X = ℤ`); `s` of (3) exists for
  `E_(∂c)` with restriction `c`, and for `E_(−∂c)` only with restriction `c^(−1)`.
