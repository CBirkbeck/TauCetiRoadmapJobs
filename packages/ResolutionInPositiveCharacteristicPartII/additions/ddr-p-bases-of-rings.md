### 0.27 p-bases of rings

Let `R` be a commutative ring in which `p = 0`, and `x = (x_i)` a family in `R`. The family is
*p-independent*, *p-spanning* or a *p-basis* when the map `(c_e) ↦ Σ_e c_e^p·x^e`, on finitely
supported families indexed by the exponents `e` of finite support with `0 ≤ e_i < p`, is injective,
surjective or bijective, and the *Cartier coefficients* `c_e(r)` of a p-basis invert it, as in the
section *p-bases of local rings and regularity over a perfect field* of this layer, which proves that a
ring with a p-basis is formally smooth over every perfect ring of characteristic `p` of which it is an
algebra, that the members of a p-basis of a local ring lying in its maximal ideal are part of a
regular system of parameters, and that a local algebra essentially of finite type over a perfect field
`k` is regular when a finite p-spanning family has at most `trdeg_k R` members, which is then a p-basis.
For a field and a finite family these are the p-bases of §0.23, Tau Ceti's `TauCeti.IsPBasis`. Prove:

- (a) *Localisation and independence.* A ring with a p-independent family is reduced. p-independent
  families, p-spanning families and p-bases pass to every localisation `S⁻¹R`, and each of the three
  properties holds in `R` exactly when it holds in the localisation at every maximal ideal. A p-basis
  is a `p^r`-basis for every `r ≥ 1`: the monomials with exponents below `p^r` and coefficients
  `p^r`-th powers expand every element uniquely. A p-independent family is algebraically independent
  over every perfect subfield of `R`. If the Frobenius of `R` is finite and `x` p-spans `S⁻¹R`, then
  one `m ∈ S` has `m^p·r` in the image of `(c_e) ↦ Σ_e c_e^p·x^e` for every `r ∈ R`.
- (b) *Differentials.* For a p-basis `x`, here and in (c) and (d): the differentials `dx_i` form a
  basis of `Ω_(R/𝔽_p)`; a derivation of `R` into an `R`-module is determined by its values on the
  `x_i`, which may be prescribed freely; and for a finite p-basis, a family `y` with as many members
  is a p-basis exactly when the matrix `(∂_j y_i)`, for the derivations `∂_j` dual to `x`, is
  invertible.
- (c) *Frobenius-twisted maps.* For a ring map `f : R → S` and elements `y_i ∈ S` with
  `y_i^p = f(x_i)`, there is exactly one ring map `g : R → S` with `g(r^p) = f(r)` for every `r ∈ R`
  and `g(x_i) = y_i`.
- (d) *Lifting.* Let `σ : S → T` be a surjective ring map, with `p = 0` in `S`, whose kernel `I`
  satisfies `a^p = 0` for every `a ∈ I`, or is nilpotent, or for which `S` is `I`-adically complete and
  separated. For a ring map `f : R → T` and any `y_i ∈ S` with `σ(y_i) = f(x_i)`, there is exactly one
  ring map `g : R → S` with `σ∘g = f` and `g(x_i) = y_i`. In particular a ring map `f : R → B` and
  power series `y_i ∈ B[[T_1, …, T_s]]` with constant terms `f(x_i)` determine exactly one ring map
  `R → B[[T_1, …, T_s]]` with constant term `f` taking each `x_i` to `y_i`, and it agrees with `f` on
  every perfect subring of `R`.
- (e) *Relative formal smoothness.* For a map `k → R` of `𝔽_p`-algebras: if the image of a family of
  `k` p-spans `R`, then `R` is formally unramified over `k`; if `R` has a p-basis of which the image
  family of a p-spanning family of `k` is a subfamily, then `R` is formally smooth over `k`; and if the
  image family of a p-spanning family of `k` is itself a p-basis of `R`, then `R` is formally étale
  over `k`.
- (f) *Fields.* Let `K` be a field of characteristic `p`. For every finite extension `L/K`,
  `[L : L^p] = [K : K^p]`, and for every algebraic extension `L/K`, `[L : L^p] ≤ [K : K^p]`. A separable
  algebraic extension carries p-bases to p-bases. An extension `L/K` is separable (geometrically
  reduced) exactly when a p-basis of `K` stays p-independent in `L`. For `K ⊇ k`, the p-rank, the
  cardinality of a p-basis, satisfies `p-rank(K) ≤ p-rank(k) + trdeg(K/k)`, with equality when `K/k`
  is finitely generated. For `K` finitely generated over a perfect `k`, a finite family is a p-basis of
  `K` exactly when it is a separating transcendence basis of `K/k`.
- (g) *Local rings over a perfect field.* Let `R` be a local ring essentially of finite type over a
  perfect field `k`, with residue field `κ`.
  - By clause (c) of the section *p-bases of local rings and regularity over a perfect field*, the
    `k`-derivations of `R` into `κ` form a space of dimension `embdim R + trdeg_k κ`, which is at least
    `trdeg_k R = dim R + trdeg_k κ` as `embdim R ≥ dim R`, with equality exactly when `R` is regular.
  - `R` is regular exactly when it has a finite p-basis, exactly when some p-spanning family has at
    most `trdeg_k R` members; such a family is a p-basis.
  - For regular `R`: a finite family is a p-basis exactly when every assignment of values in `κ` to
    its members is the restriction of exactly one `k`-derivation of `R` into `κ`; members of the
    maximal ideal that are part of a regular system of parameters extend to a p-basis by members of any
    p-spanning family; and every p-spanning family contains a p-basis.

Route: (a) The coordinate `e = 0` makes Frobenius injective. For `S⁻¹R`, `r/s = (r·s^(p−1))/s^p`, and
a relation in `S⁻¹R`, multiplied by `t^p` for the `t ∈ S` that clears it, is one in `R`; the map is
linear over `R` acting on the target through Frobenius, and the localisation at a maximal ideal `𝔪`
of the target so viewed is `R_𝔪`, which gives the local test. For `p^r`-bases, iterate the expansion.
Over a perfect subfield `k`, a nonzero polynomial of least degree vanishing at `x` is `Σ_e Q_e^p·X^e`
with every `Q_e` of smaller degree, and p-independence forces `Q_e(x) = 0`. For the last clause,
expand finitely many generators of `R` over `R^p` in `S⁻¹R` and clear the denominators. (b) Define
`D(Σ_e c_e^p·x^e) = Σ_e c_e^p·D(x^e)` with the Leibniz rule on `x^e`, and check the product rule on the
unique expansions; at a maximal ideal, where `R` is finite free over `R^p` on the `x^e`, `dy` a basis
makes `R/R^p[y]` unramified and purely inseparable, so `y` p-spans by Nakayama, and `p^n` spanning
monomials of a free module of rank `p^n` are a basis. (c) Put `g(Σ_e c_e^p·x^e) = Σ_e f(c_e)·y^e`;
exponents that reach `p` in a product pass `x_i^p` into the coefficients, where `f(x_i) = y_i^p`.
(d) When `a^p = 0` on `I`, put `g(Σ_e c_e^p·x^e) = Σ_e ĉ_e^p·y^e` with `ĉ_e` any lift of `f(c_e)`, the
`p`-th power not depending on the lift, and conclude as in (c). A nilpotent `I` is reached by
finitely many square-zero steps, and in the complete case `g` is the limit of the maps to `S/I^n`. For
power series take `S = B[[T]]` and `σ` the constant term; for `c = d^(p^m)` in a perfect subring,
`g(c) − f(c)` lies in `(T)^(p^m)` for every `m`. (e) The image of `k` and `R^p` generate `R`, so
`Ω_(R/k) = 0`. For formal smoothness, lift along a square-zero `S → T` by (d), choosing the lift of
each member of the image of the p-spanning family of `k` to be its image in `S`: then the lift agrees
with `k → S` on the p-spanned `k`. Étale is smooth and unramified. (f) `[L : K^p]` is
`[L : L^p]·[L^p : K^p] = [L : L^p]·[L : K]` through Frobenius, and also `[L : K]·[K : K^p]`. A finite
p-independent family of an algebraic `L` is p-independent in a finite subextension. A separable
algebraic `L` is `L^p·K`, so a p-basis of `K` spans `L` over `L^p`. Separability of `L/K` is the linear
disjointness of `L` and `K^(1/p)` over `K`, that is, under Frobenius, of `L^p` and `K` over `K^p`. A
p-basis of `k` and a transcendence basis `T` give a p-basis of `k(T)`, and `K` is algebraic over
`k(T)`, finite when `K/k` is finitely generated. Over a perfect `k` the p-rank of `K` is then
`trdeg(K/k)`; a p-basis is algebraically independent by (a), hence a transcendence basis, and `K` is
separable over `k(x)` by the criterion above; conversely a separating transcendence basis is a
p-basis of `k(x)`, carried to `K`. (g) The first clause and the regularity criterion are those of the
section *p-bases of local rings and regularity over a perfect field*, with `trdeg_k R = dim R +
trdeg_k κ` and `embdim R ≥ dim R`. A finite p-basis gives, by (b), derivations into `κ` determined by,
and freely prescribed on, its members, all `k`-linear as they kill `k = k^p`; so their space has its
size, and with formal smoothness over `k`, hence regularity, that size is `trdeg_k R`. For regular `R`,
a regular system of parameters and units whose residues are a separating transcendence basis of `κ`
over `k` have differentials forming a basis of `Ω_(R/k) ⊗ κ`, by the exact sequence
`0 → 𝔪/𝔪² → Ω_(R/k) ⊗ κ → Ω_(κ/k) → 0`; their differentials generate `Ω_(R/k)` by Nakayama, so they
p-span `R` as in (b), with `trdeg_k R` members. A family on which the `k`-derivations into `κ` are
determined by their values, which may be prescribed freely, has `trdeg_k R` members whose differentials
are a basis of `Ω_(R/k) ⊗ κ`, and the same argument applies; partial parameters have independent
differentials there, and are completed by members of a p-spanning family, whose differentials span it.

*Needs:* §0.23; the section *p-bases of local rings and regularity over a perfect field* of this
layer; Mathlib `KaehlerDifferential`, `Derivation`, `Algebra.FormallySmooth`,
`Algebra.FormallyUnramified`, `Algebra.FormallyEtale`, `IsRegularLocalRing`, `IsTranscendenceBasis`,
`PowerSeries`; Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPBasis.kaehlerBasis`,
`TauCeti.isPBasis_iff_linearIndependent_and_span_D`, `TauCeti.IsRegularLocalRing.of_formallySmooth`.

**Checks.**

- `𝔽_p[t]` has the p-basis `t`, and `t + t^p` is another (Jacobian `1`); `t^(p+1)` is not, its
  Jacobian `t^p` not being a unit, and indeed `t ∉ 𝔽_p[t^p, t^(p+1)]`.
- A nonreduced ring has no p-independent family: in `k[η]/(η²)`, `c ↦ c^p` kills `η`.
- Formal smoothness relative to `k` needs the base in the p-basis: `𝔽_p(s^(1/p))` has the p-basis
  `s^(1/p)` and is not formally smooth over `𝔽_p(s)`, whose p-basis `s` is a `p`-th power there.
- Over an imperfect `k = 𝔽_p(s)`, `K = k(t)` has p-rank `2 = 1 + 1`, and the separating transcendence
  basis `t` of `K/k` is not a p-basis: the perfectness hypothesis of (f) is needed.
- For `R = k[t², t³]` localised at the origin, over a perfect `k`, the derivations into `κ = k` form a
  space of dimension `2 > 1 = trdeg_k R`, so `R` is not regular and has no finite p-basis.
