### F1.19 weak completeness relative to a subring

**Weak completeness relative to a subring at an integer.** (*relative-weak-completeness*) Let `A` be
a commutative ring, `C ⊆ A` a subring and `p ∈ ℕ`. A sequence `(x_n)_(n ≥ 0)` in `A` has *linear
growth over `C`* if there is a finite set `s ⊆ A` such that every `x_n` is a `C`-linear combination
of products of at most `n + 1` elements of `s`. An element `a ∈ A` is a *sum* of `(x_n)` if
`a ≡ x_0 + p x_1 + ⋯ + p^(n−1) x_(n−1)` modulo `pⁿA` for every `n`. The ring `A` is *weakly complete
over `C` at `p`* if `⋂_n pⁿA = 0` and every sequence of linear growth over `C` has a sum. The *weak
completion* `W` of `A` over `C` at `p` is the subring of `∏_n A/pⁿA` of the families of reductions of
the partial sums of the sequences of linear growth over `C`. When `C` is the image of `ℤ` one says
*weakly complete at `p`* and writes `A†` for the weak completion. A ring is *dagger-finite at `p`*
if it is a quotient of `B†` for some ring `B` of finite type over `ℤ`. Prove:

- (a) For every `A`, `C` and `p ∈ ℕ`: `W/pⁿW ≅ A/pⁿA` for every `n`; `W` is weakly complete over the
  image of `C`; every ring homomorphism `f` from `A` to a ring weakly complete over `f(C)` at `p`
  extends to exactly one ring homomorphism from `W`; `p` is a nonzerodivisor of `W` if it is one of
  `A`. If `A` is weakly complete over `C` at `p`, then `1 − pa` is a unit for every `a ∈ A`, so `p`
  lies in the Jacobson radical of `A`; and if moreover `f : A → B` is an integral ring homomorphism
  with `⋂_n pⁿB = 0`, then `B` is weakly complete over `f(C)` at `p`.
- (b) For `p` prime and `B` of finite type over `ℤ`, `B†` is the weak completion `(B ⊗ ℤ_p)†` of
  *weak-completion* over the complete discrete valuation ring `ℤ_p`; it is Noetherian, the `p`-adic
  completion of `B` is faithfully flat over it, and each of its quotients is weakly complete at `p`;
  if `R` is dagger-finite at `p` and `R′` is of finite type over `R`, then `R′†` is dagger-finite at
  `p`.
- (c) Let `p ∈ ℕ`, `R` weakly complete at `p` with `p` a nonzerodivisor of `R`, and `k = R/pR`. If `k`
  is a domain, so is `R`. If moreover `R` is Noetherian and every finite flat `k`-module is free,
  every finite flat `R`-module is free.

The route of (a): when `A` is weakly complete over `C`, the sequence `(aⁿ)` has linear growth over
`C` (take `s = {a}`), and its sum is inverse to `1 − pa`, since
`(1 − pa)(1 + pa + ⋯ + p^(n−1)a^(n−1)) = 1 − pⁿaⁿ` and `⋂ pⁿA = 0`. Sums and Cauchy products of
sequences of linear growth over `C` have linear growth over `C`, so `W` is a ring, mapping onto each
`A/pⁿA` with kernel `pⁿW` (shift the sequence). A sequence of linear growth in `W` over the image of
`C` is `Σ p^N z_N` with `(z_N)` of linear growth over `C` in `A`, so its sum lies in `W`. A ring
homomorphism `f` carries sequences of linear growth over `C` to sequences of linear growth over
`f(C)`, whose sums give the extension, unique because the target is separated. `p` is a
nonzerodivisor of the `p`-adic completion of `A` when it is one of `A`. For the integral clause,
reducing monomials by integral equations writes a sequence of linear growth over `f(C)` as
`Σ_i f(x^(i)_n)·g_i` with finitely many `g_i ∈ B` and sequences `x^(i)` of linear growth over `C`.
For `A` finitely generated over `C`, the weak completion is Tau Ceti's
`TauCeti.Dagger.weakCompletion` with `O = C` and `π = p`, a subring of the `p`-adic completion: a
family `Σ pʲ Pⱼ(x)` with `deg Pⱼ ≤ c(j + 1)` in a finite generating family `x` has linear growth
(take `s` the monomials of degree at most `c`), and conversely a `C`-combination of products of at
most `n + 1` elements of a finite `s` is a polynomial of degree at most `D(n + 1)` in `x`, `D` the
largest degree of an element of `s`; in that case the clauses on `W/pⁿW`, separatedness, uniqueness
of extensions, functoriality and units are
`TauCeti.Dagger.weakCompletion.quotientPowEquiv`, `TauCeti.Dagger.weakCompletion.isHausdorff`,
`TauCeti.Dagger.weakCompletion.algHom_ext`, `TauCeti.Dagger.weakCompletion.map` and
`TauCeti.Dagger.weakCompletion.isUnit_one_sub_algebraMap_mul`. The route of (b): writing each
coefficient in `ℤ_p` by its digits, `Σ pʲ y_j` with `y_j` of degree at most `c(j + 1)` over `ℤ_p`
becomes `Σ pⁿ x_n` with `x_n` the sum of the `(n − j)`-th digit parts of the `y_j`, of degree at most
`c(n + 1)` with integer coefficients; the converse is clear. Noetherianity and faithful flatness are
*weak-completion-presentation* (Tau Ceti `TauCeti.Dagger.weakCompletion.isNoetherianRing`, with
coefficients the unit ball `ℤ_p` of `ℚ_p`, and
`TauCeti.Dagger.weakCompletion.faithfullyFlat_piAdicCompletion`). Ideals of `B†` are closed (`B†` is
Noetherian with `p` in its Jacobson radical, `TauCeti.Dagger.weakCompletion.algebraMap_mem_jacobson`),
so its quotients are separated and sums lift to them. For `R` a quotient of `B†` and `R′` generated
over `R` by a finite set `X`, let `D` be the image of the extension `(B[X])† → R′†` of `B[X] → R′†`:
it is weakly complete, as a quotient of `(B[X])†`, and contains the images of `X` and of `R`, the two
extensions of `B → R′†` to `B†` agreeing by (a); the extension `R′† → D` of `R′ → D` is a section of
`D ⊆ R′†`, so `D = R′†`. The route of (c): if `xy = 0` with `x = pᵃx′` and `y = pᵇy′`, `x′, y′ ∉ pR`
(possible as `⋂ pⁿR = 0`), then `x′y′ = 0` because `p` is a nonzerodivisor, against `k` being a domain.
A finite flat `R`-module `M` is projective (Mathlib `Module.Flat.projective_of_finitePresentation`,
`R` being Noetherian); `M/pM` is free over `k`; a lifted basis gives `Rⁿ → M`, onto by Nakayama (`p`
is in the Jacobson radical by (a)), split, with finitely generated kernel `K` satisfying `K = pK`, so
`K = 0`.

*Needs:* §F1.5 (*weak-completion*, *weak-completion-presentation*,
*weak-completion-universal-property*, *integral-overconvergent-tate-algebra*); Tau Ceti
`TauCeti.Dagger.weakCompletion`, `TauCeti.Dagger.weakCompletion.quotientPowEquiv`,
`TauCeti.Dagger.weakCompletion.isHausdorff`, `TauCeti.Dagger.weakCompletion.algHom_ext`,
`TauCeti.Dagger.weakCompletion.map`, `TauCeti.Dagger.weakCompletion.isUnit_one_sub_algebraMap_mul`,
`TauCeti.Dagger.weakCompletion.algebraMap_mem_jacobson`, `TauCeti.Dagger.weakCompletion.isNoetherianRing`,
`TauCeti.Dagger.weakCompletion.faithfullyFlat_piAdicCompletion`; Mathlib
`Module.Flat.projective_of_finitePresentation`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`.

**Checks.**

- `ℤ_p` is weakly complete at `p`, and `ℤ† = ℤ_p`: every integer sequence has linear growth over the
  image of `ℤ` (take `s = {1}`).
- `ℤ` is not weakly complete at `p ≥ 3`, as `1 − p` is not a unit; at `p = 2`, `1 − 2·2 = −3` is not a
  unit, and the sequence `0, 1, 0, 1, …` has the `2`-adic sum `2/(1 − 4) = −2/3 ∉ ℤ`.
- `ℤ_(p)` is not weakly complete at `p`, although `1 − pa` is a unit for every `a`: the sequence with
  `x_n = 1` when `n` is a square and `0` otherwise has linear growth over the image of `ℤ`, and its
  `p`-adic sum `Σ_k p^(k²)` has non-periodic digits, so it is not rational.
- At `p = 0` every ring is weakly complete and `A† = A`; at `p = 1` only the zero ring is, since
  `⋂ 1ⁿA = A`.
