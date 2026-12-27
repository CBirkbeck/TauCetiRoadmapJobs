### 4a.4 Normalized differents of finite separable extensions

Keep the setting of this layer and fix a separable closure of `K`. For finite extensions
`F ⊆ F′` of `K` inside it, with integer rings `O_F ⊆ O_F′` the integral closures of `A` and
normalized valuations `v_F`, `v_F′`, write `e(F′/F)` for the ramification index, `d(F′/F)` for
the different exponent, the `v_F′`-valuation of Mathlib's `differentIdeal O_F O_F′`, as in
§3a.1, and define the *normalized different*

    ν(F′/F) = d(F′/F)/e(F′/K),

normalized by the ramification index over `K`, not over `F`. So `ν(F/K) = d(F/K)/e(F/K)` is the
normalized different `d/e` of §4a.3, and when `K` is a nonarchimedean local field it is Tau
Ceti's `TauCeti.localRootDiscrExp K F` (`TauCeti.localRootDiscrExp_eq_differentExponent_div_ramificationIndex`).
Prove:

- (i) *Towers.* `ν(F″/F) = ν(F″/F′) + ν(F′/F)` for `F ⊆ F′ ⊆ F″`.
- (ii) *Unramified steps.* `ν(F′/F) ≥ 0`, with equality exactly when `F′/F` is unramified. For
  every finite unramified extension `E` of `K`, the compositum `F·E` is unramified over `F`, so
  `e(F·E/K) = e(F/K)` and `ν(F·E/K) = ν(F/K)`.
- (iii) *Totally ramified steps.* If `F′/F` is totally ramified of degree `r`, then
  `(r − 1)/e(F′/K) ≤ ν(F′/F) ≤ (r − 1)/e(F′/K) + v_K(r) ≤ 1 + v_K(r)`, with `v_K(r) = ∞` when
  `r = 0` in `K`. If moreover `F/K` is unramified and `r ≥ 2`, then
  `ν(F′/K) = ν(F′/F) ≥ 1 − 1/r ≥ 1/2`; so `ν(F′/K) ≥ 1/2` for every ramified `F′/K`, which is
  totally ramified over its maximal unramified subextension.
- (iv) *The subgroup formula.* Let `N/K` be finite Galois with group `G` and lower groups `G_i`
  (§3a.1), and let `F ⊆ N` have fixing subgroup `U`. Then
  `ν(F/K) = (1/#G_0)·Σ_(i ≥ 0) (#G_i − #(G_i ∩ U))`. Hence `ν(F₁F₂/K) ≤ ν(F₁/K) + ν(F₂/K)` for
  all finite extensions `F₁`, `F₂` of `K` inside the separable closure.
- (v) *The last break.* With `N`, `G`, `F` and `U` as in (iv), if `ν(F/K) > 0`, some `g ∈ G_0`
  does not fix `F` and satisfies `ν(F/K) ≤ 2·ν(F′/K)` for every `F′ ⊆ F` that `g` does not fix.
- (vi) *Displacements for two nested subgroups.* With `N` and `G` as in (iv), let `U ≤ U′ ≤ G`
  have fixed fields `F ⊇ F′`, let `y` and `y′` generate `O_F` and `O_F′` as `A`-algebras (such
  generators exist by §3a.1, every residue extension being separable), and let `σ ∈ G ∖ U′`.
  Then `v_N(σy′ − y′) = Σ v_N(ρy − y)`, the sum over the left cosets `ρU` contained in `σU′`;
  neither subgroup need be normal. For `U = 1` this is Tau Ceti's
  `TauCeti.IsLocalRing.addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top`, which holds for an
  arbitrary finite group acting faithfully on a discrete valuation ring.

(Jean-Pierre Serre, [Local Fields](#source-serre-local-fields), I §6, Proposition 18; III §4;
III §6, Proposition 13; IV §1, Propositions 2 and 4.)

*Proof.*
- (i) The codifferent of `O_F″` over `O_F` is that of `O_F″` over `O_F′` times that of `O_F′`
  over `O_F`, from `Tr_(F″/F) = Tr_(F′/F) ∘ Tr_(F″/F′)` (Mathlib's
  `differentIdeal_eq_differentIdeal_mul_differentIdeal`), and `v_F″ = e(F″/F′)·v_F′` on `F′`; so
  `d(F″/F) = d(F″/F′) + e(F″/F′)·d(F′/F)`. Divide by `e(F″/K) = e(F″/F′)·e(F′/K)`.
- (ii) Choose `N ⊇ F′` finite Galois over `F`, with `G = Gal(N/F)`, lower groups `G_i` and
  `U = Gal(N/F′)`. Hilbert's formula of §3a.1 gives `d(N/F) = Σ_(i ≥ 0) (#G_i − 1)` and, the lower
  groups of `U` being the `G_i ∩ U` (§3a.1), `d(N/F′) = Σ_(i ≥ 0) (#(G_i ∩ U) − 1)`; by (i),
  `ν(F′/F) = ν(N/F) − ν(N/F′) = (1/e(N/K))·Σ_(i ≥ 0) (#G_i − #(G_i ∩ U))`. Every term is
  `≥ 0`, and the sum is `0` exactly when `G_0 ⊆ U` (then `G_i ⊆ G_0 ⊆ U` for every `i`), which is
  the criterion of §3a.1 for `F′/F` to be unramified. For `E` unramified over `K` and `N ⊇ F·E`
  finite Galois over `K`, with group `G` and lower groups `G_i`, the group of `N/E` contains `G_0`
  (§3a.1), so the inertia group `G_0 ∩ Gal(N/F)` of `N/F` lies in `Gal(N/F·E)`: `F·E` is
  unramified over `F`, so `e(F·E/F) = 1`, and (i) gives `ν(F·E/K) = ν(F·E/F) + ν(F/K) = ν(F/K)`.
- (iii) `O_F′ = O_F[π]` for a uniformizer `π` of `F′`, a root of an Eisenstein polynomial
  `f = X^r + Σ_(i < r) a_i X^i` over `O_F` (Serre, I §6, Proposition 18; Tau Ceti's
  `TauCeti.IsLocalRing.adjoin_eq_top_of_span_eval_eq_maximalIdeal`), with `v_F′(a_i) ≥ r`, and
  the different of `F′/F` is `(f′(π))` (Mathlib's `conductor_mul_differentIdeal` with
  `conductor_eq_top_of_adjoin_eq_top`). The terms `r·π^(r−1)` and `i·a_i·π^(i−1)` (`1 ≤ i < r`)
  have `v_F′`-valuations `(r − 1) + v_F′(r)` and at least `r + i − 1`, congruent to `i − 1`
  modulo `r` (`v_F′ = r·v_F` on `F`), so the nonzero terms have pairwise distinct valuations, and
  one of them is nonzero as `F′/F` is separable; `v_F′(f′(π))` is their minimum, at least
  `r − 1` and, when `r ≠ 0` in `K`, at most `r − 1 + v_F′(r) = r − 1 + e(F′/K)·v_K(r)`. Divide by
  `e(F′/K) ≥ r`. If `F/K` is unramified, then `e(F′/K) = r` and `ν(F′/K) = ν(F′/F)` by (i) and
  (ii). For `F′` inside a finite Galois `N/K` with groups `G`, `G_i` and `U = Gal(N/F′)`, the
  fixed field of `G_0·U` is unramified over `K` (§3a.1) and `F′` is totally ramified over it, of
  degree `#G_0/#(G_0 ∩ U)`. Over nonarchimedean local fields the two outer bounds are Tau Ceti's
  `TauCeti.ramificationIndex_sub_one_le_differentExponent` and
  `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation` divided by the
  ramification index.
- (iv) The formula of (ii) for `F ⊆ N` over the base `K`, where `e(N/K) = #G_0`, the residue
  field being perfect (§3a.1). `F₁F₂` is fixed by `U₁ ∩ U₂`, and `G_i ∖ (U₁ ∩ U₂)` is the union
  of `G_i ∖ U₁` and `G_i ∖ U₂`; take for `N` a Galois closure of `F₁F₂`. For a Galois extension
  of number fields, a prime `w` of the top field, `U` the subgroup fixing `F`, `G_i` the
  ramification groups of `w`, and `e` and `d` taken at the primes below `w`, the formula
  multiplied by `#G_0 = e(N/F)·e(F/K)`, that is `e(N/F)·d(F/K) = Σ_(i ≥ 0) (#G_i − #(G_i ∩ U))`,
  is Tau Ceti's
  `IsDedekindDomain.HeightOneSpectrum.ramificationIdx_mul_multiplicity_differentIdeal_fixedField`.
- (v) Let `j` be the largest index with `G_j ⊄ U`, which exists as `ν(F/K) > 0`, by (iv), and
  `G_i = 1` for large `i` (§3a.1); let `g ∈ G_j ∖ U`. The terms of (iv) vanish for `i > j`, so
  `ν(F/K) ≤ (1/#G_0)·Σ_(i ≤ j) #G_i`. For `F′ ⊆ F` with fixing group `U′ ⊇ U` and `g ∉ U′`,
  `g ∈ G_i ∖ U′` for every `i ≤ j`, so `G_i ∩ U′` is a proper subgroup of `G_i`,
  `#(G_i ∩ U′) ≤ #G_i/2`, and `ν(F′/K) ≥ (1/#G_0)·Σ_(i ≤ j) #G_i/2`.
- (vi) Let `O_N = A[x]` (§3a.1); then `v_N(τx − x)` is the lower index of `τ ≠ 1` (§3a.1).
  Tau Ceti's displacement formula for `U` and for `U′` gives
  `v_N(ρy − y) = Σ_(τ ∈ ρU) v_N(τx − x)` and `v_N(σy′ − y′) = Σ_(τ ∈ σU′) v_N(τx − x)`, and
  `σU′` is the disjoint union of the cosets `ρU` contained in it, none of which contains `1`.

*Needs:* 3a.1 (the lower groups of a subgroup, `#G_0 = e`, the unramified criterion, the
maximal unramified subextension, monogenicity for separable residue extensions, the lower index
at a generator and Hilbert's formula); Mathlib `differentIdeal`,
`differentIdeal_eq_differentIdeal_mul_differentIdeal`, `conductor_mul_differentIdeal` and
`conductor_eq_top_of_adjoin_eq_top`; Tau Ceti
`TauCeti.IsLocalRing.adjoin_eq_top_of_span_eval_eq_maximalIdeal`,
`TauCeti.IsDiscreteValuationRing.exists_adjoin_eq_top` and
`TauCeti.IsLocalRing.addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top`.

**Checks.**

- On `ℚ_2(ζ_8)/ℚ_2`, `G = (ℤ/8)^×`, `#G_0 = #G_1 = 4`, `G_2 = G_3 = {1, 5}`, `G_4 = 1` (§3a.1), so
  `ν(ℚ_2(ζ_8)/ℚ_2) = (3 + 3 + 1 + 1)/4 = 2` against the exponent `d = 8`. For `F = ℚ_2(√2)`,
  fixed by `U = {1, 7}`, (iv) gives `(2 + 2 + 1 + 1)/4 = 3/2`, which the Eisenstein polynomial
  `X² − 2` confirms (`f′(√2) = 2√2` has valuation `3` and `e = 2`); for `F = ℚ_2(i)`, fixed by
  `{1, 5}`, it gives `(2 + 2 + 0 + 0)/4 = 1`. Subadditivity reads `2 ≤ 3/2 + 1`.
- Normalizing by `e(F′/F)` instead of `e(F′/K)` breaks the tower law: for
  `ℚ_2 ⊆ ℚ_2(√2) ⊆ ℚ_2(ζ_8)` the exponents are `d(ℚ_2(ζ_8)/ℚ_2(√2)) = 2` and
  `d(ℚ_2(√2)/ℚ_2) = 3`, and `2/4 + 3/2 = 2` holds while `2/2 + 3/2 = 5/2` does not.
- *The last break.* For `F = ℚ_2(ζ_8)`, `j = 3` and `g = 5`, which fixes `i` and moves `√2` and
  `√−2`; (v) reads `2 ≤ 2·(3/2)` for `ℚ_2(√2)` and for `ℚ_2(√−2)`.
- *The element must lie in `G_0`.* For `F = N = ℚ_2(i, ζ_3)`, with `G = C_2 × C_2`, `G_0` the
  group of `N/ℚ_2(ζ_3)` and `ν(F/ℚ_2) = ν(ℚ_2(i)/ℚ_2) = 1` by (ii) (`e = 2` and `ν = 1` for both
  `ℚ_2(i)` and `F`), a Frobenius lift `φ` fixing `i` does not fix `F`, but `F′ = ℚ_2(ζ_3)` is not
  fixed by `φ` and has `ν(F′/ℚ_2) = 0`: the variant of (v) asserting the bound for every element
  of `G` that moves `F` fails at `φ`. The nontrivial element of `G_0` moves `i`, and the subfields
  it does not fix, `ℚ_2(i)`, `ℚ_2(√3)` and `F`, all have `ν = 1`.
- *Nested displacements.* `N = ℚ_2(ζ_8)`, `U = 1 ≤ U′ = {1, 7}`, `F′ = ℚ_2(√2)`, `y′ = √2`,
  `y = ζ_8` and `σ = 5`: `v_N(σ√2 − √2) = v_N(−2√2) = 4 + 2 = 6`, and the cosets in
  `σU′ = {5, 3}` give `v_N(ζ_8^5 − ζ_8) + v_N(ζ_8^3 − ζ_8) = v_N(−2) + v_N(i − 1) = 4 + 2`.
- *The relative bound.* For `F = ℚ_2(√2) ⊆ F′ = ℚ_2(ζ_8)`, `r = 2` and `e(F′/ℚ_2) = 4`: (iii)
  gives `1/4 ≤ ν(F′/F) = 2/4 ≤ 1/4 + 1`, and (i) gives `ν(F′/ℚ_2) = 3/2 + 1/2 = 2`.
