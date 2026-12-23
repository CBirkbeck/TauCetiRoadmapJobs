### P1.35 kernels of Frobenius twists of `θ` beyond perfectoid rings

**For `p`-root-closed `𝒪_C`-algebras the twisted maps `θ_j` have kernels `(ξ_j)`, and distinct
`ξ_j` generate distinct primes of `A_inf`.** (*frobenius-twisted-theta-kernels*) Let `C` be a
complete algebraically closed nonarchimedean field of residue characteristic `p`, normalised by
`|p| = p^{−1}`, `A_inf(C) = W(𝒪_{C♭})` with its Witt Frobenius `φ`, an automorphism (P1.16),
`p♭ ∈ 𝒪_{C♭}` with `(p♭)♯ = p`, `ξ = p − [p♭]` and `ξ_j = φ^{−j}(ξ) = p − [(p♭)^{p^{−j}}]` for
`j ∈ ℤ`. Let `R ≠ 0` be a `p`-torsion free, `p`-adically complete `𝒪_C`-algebra that is `p`-root
closed in `R[1/p]`: `u ∈ R[1/p]` and `u^p ∈ R` imply `u ∈ R`. Examples are `𝒪_C` and the closed
unit ball of a nonzero complete ultrametric normed commutative `C`-algebra `A` with `‖1‖ ≤ 1` and
`‖a^n‖ = ‖a‖^n` for `n ≥ 1`. Let `R♭` be the tilt of `R` (Mathlib `PreTilt`, P1.8), `θ : W(R♭) → R`
Mathlib's `WittVector.fontaineTheta` (P1.17) and `θ_j = θ∘φ^j`; through `𝒪_{C♭} → R♭`, `W(R♭)` is
an `A_inf(C)`-algebra. Then:
(a) `ker θ_j = ξ_j·W(R♭)`, whether or not `θ_j` is surjective, and `ξ_j` is a nonzerodivisor of
`W(R♭)`;
(b) an element `t ∈ A_inf(C)` with `θ_j(t) = 0` generates `ker θ_j` on `W(R♭)` exactly when
`|θ_j([t_0])| = |p|`, where `t_0 ∈ 𝒪_{C♭}` is the first Teichmüller digit of `t`;
(c) in `A_inf(C)`, for `i ≠ j` the ideals `(ξ_i)` and `(ξ_j)` are distinct primes; a product of
powers of distinct `ξ_j` divides `x` exactly when each of the powers does; and
`A_inf(C)/(ξ_i, ξ_j) ≅ 𝒪_{C♭}/((p♭)^{p^{−max(i,j)}})`.
For `R = 𝒪_C` and `j = 0`, the first two assertions of (a) are P1.18 (*fontaine-theta-and-primitive-kernel*,
*distinguished-element-criterion*).
Route of (a) and (b): applying `φ^j` reduces to `j = 0`. The element `p♭` is a nonzerodivisor of
`R♭`: if `p♭a = 0`, a lift `r ∈ R` of the component `a_{n+1}` of `a ∈ lim_{x↦x^p} R/p` has
`p^{1/p^{n+1}}r ∈ pR`, so `r ∈ p^{1−1/p^{n+1}}R` as `R` has no `p`-torsion, `r^p ∈ pR`, and
`a_n = a_{n+1}^p = 0`. Moreover `a♯ ∈ pR` implies `a ∈ p♭·R♭`: the elements `(a^{1/p^n})♯/((p♭)^{1/p^n})♯` of `R[1/p]`
have `p^n`th powers in `R`, so lie in `R` by root closure, and their reductions modulo `p` form the
quotient `a/p♭`. If `θ(x) = 0`, then `x_0♯ ∈ pR`, so `x_0 = p♭u` and `x + [u]ξ = p·x′` with
`θ(x′) = 0`, `R` having no `p`-torsion; repeating and using `p`-adic completeness of `W(R♭)` gives
`x ∈ ξ·W(R♭)`. If `ξw = 0`, then `p♭w_0 = 0`, so `w_0 = 0`, `w = p·w′` with `ξw′ = 0`, and `w = 0`
by separation. For `t`, P1.18 for `𝒪_C` gives `t = ξs` with `s ∈ A_inf(C)`, and
`|θ([t_0])| = |p|·|s_0♯|`; by (a), `t` generates exactly when `s` is a unit of `W(R♭)`, that is,
when its first digit is a unit of `R♭`; this holds if `|s_0♯| = 1`, and fails if `|s_0♯| < 1`,
since then a power of `s_0` is a multiple of `p♭` and `p` would be a unit of `R ≠ 0`.
Route of (c): `θ_i` identifies `A_inf(C)/(ξ_i)` with the domain `𝒪_C`, and
`θ_i(ξ_j) = p − ((p♭)^{p^{i−j}})♯ ≠ 0` for `i ≠ j`, its absolute value being `p^{−min(1, p^{i−j})}`;
so `(ξ_i)` is prime and does not contain `ξ_j`, and the divisibility follows by cancelling in the
domain `A_inf(C)`. For `i > j`, `ξ_j − ξ_i = [p♭]^{p^{−i}}·(1 − [p♭]^{p^{−j} − p^{−i}})` is a unit
times `[p♭]^{p^{−i}}`, the exponent `p^{−j} − p^{−i}` being positive, so `(ξ_i, ξ_j)` contains
`[p♭]^{p^{−i}}` and hence `p`, and the quotient is `𝒪_{C♭}/((p♭)^{p^{−i}})`. *Needs:* P1.8; P1.16;
P1.17; P1.18; *distinguished-element-criterion*; Mathlib `PreTilt`, `WittVector.fontaineTheta`,
`WittVector.frobeniusEquiv`, `WittVector.teichmuller`.

**Checks.**

- The criterion of (b) at `j = 0`: `t = ξ` has `t_0 = −p♭` (for `p` odd; for `p = 2` the first
  coordinate is `p♭` and the sign is immaterial), so `|θ([t_0])| = |p|` and `ξ` generates; `t = pξ`
  lies in the kernel with `t_0 = 0`, so `|θ([t_0])| = 0` and `pξ` does not generate; `t = [p♭]ξ`
  has `|θ([t_0])| = |p|²` and does not generate.
- (c) at `i = 1`, `j = 0`: `A_inf(C)/(ξ_1, ξ) ≅ 𝒪_{C♭}/((p♭)^{1/p})`, of the size predicted by
  `max(i, j) = 1`; the variant with `min(i, j)` would give `𝒪_{C♭}/(p♭)`, which is wrong since
  `ξ − ξ_1 = [p♭]^{1/p} − [p♭]` is a unit times `[p♭]^{1/p}`.
- Beyond perfectoid rings: `R = 𝒪_C⟨T⟩`, the closed unit ball of the Tate algebra `C⟨T⟩` with the
  Gauss norm, is `p`-root closed, and `θ` is not surjective onto it, since `T` modulo `p` has no
  `p`th root in `R/p`; (a) still gives `ker θ = (ξ)` on `W(R♭)`.
