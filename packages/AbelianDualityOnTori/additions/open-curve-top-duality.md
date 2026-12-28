### R02.4.9 Top-degree duality on an open curve over a finite field

**Top-degree duality on an open curve over a finite field.** Let `U` be a smooth, geometrically
connected, affine curve over a finite field `𝔽_q`, `k̄` an algebraic closure of `𝔽_q`,
`U_k̄ = U ×_(𝔽_q) k̄`, and `φ` a Frobenius of `k̄` over `𝔽_q` (the arithmetic one or its inverse) acting
on the cohomology of `U_k̄` by transport of structure. Let `ℓ ≥ 1` be an integer prime to `q`, `μ_ℓ` the
étale sheaf of `ℓ`-th roots of unity on `U`, and `F` a sheaf of `ℤ/ℓ`-modules on `U_ét` that is locally
constant with finite values (EtaleCohomologyFoundations §F.0.1) and whose stalks are free over `ℤ/ℓ`
(automatic when `ℓ` is prime). Write `Hⁱ_c` for the compact-support cohomology of
EtaleCohomologyFoundations §F.2.5. Prove:

- `Hⁱ_c(U, F)` is finite for every `i` and `0` for `i > 3`;
- `H³_c(U, μ_ℓ)` has `ℓ` elements;
- the map `Hom(F, μ_ℓ) → Hom(H³_c(U, F), H³_c(U, μ_ℓ))` given by functoriality is bijective, naturally
  in `F`;
- `H³_c(U, F)` is the group of coinvariants of `φ` on `H²_c(U_k̄, F)`, naturally in `F` (the
  coinvariants of an automorphism and of its inverse are the same quotient);
- `H²(U_k̄, F) = 0`.

(Milne, *Arithmetic Duality Theorems*, II, Theorem 3.1 and Corollary 3.3, p. 177, where compact
support is defined as the fibre over the henselian local fields.)

*Proof sketch.* `Hⁱ_c(U, F) = Hⁱ(Spec 𝔽_q, Ra_!F)` for `a : U → Spec 𝔽_q`, and through the
field-extension exchange of EtaleCohomologyFoundations §F.2.5 the geometric stalk of `H^b(Ra_!F)` is
`H^b_c(U_k̄, F)`. Sheaves on `Spec 𝔽_q` are discrete `Gal(k̄/𝔽_q)`-modules (SchemeAndStackFoundations
§2.15, `etale_galois_comparison`), so the hypercohomology spectral sequence
`E₂^(a,b) = H^a(Gal(k̄/𝔽_q), H^b_c(U_k̄, F)) ⇒ H^(a+b)_c(U, F)` applies. It has two columns:
`Gal(k̄/𝔽_q)` is `Ẑ`, the arithmetic Frobenius going to the generator (Tau Ceti
`TauCeti.FiniteField.galoisGroupEquivZHat`); for a discrete torsion module `H⁰` is the invariants and
`H¹` the coinvariants (Tau Ceti `TauCeti.zHat.h1AddEquivCoinvariants`); and `H^a = 0` for `a ≥ 2`,
the coefficients being killed by `ℓ`, hence finite direct sums of their primary parts, and `Ẑ`
having cohomological dimension one (Tau Ceti `TauCeti.zHat.cohomologicalDimension_eq_one`; in degree
`2` for every discrete torsion module, `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion`).
So `0 → H^(i−1)_c(U_k̄, F)_φ → Hⁱ_c(U, F) → Hⁱ_c(U_k̄, F)^φ → 0` is exact. `Hⁱ_c(U_k̄, F)` is finite
(EtaleCohomologyFoundations §F.3, through `RΓ_c(U_k̄, F) = RΓ(X_k̄, j_!F)` on the smooth
compactification) and `0` for `i > 2` (EtaleCohomologyFoundations §F.3.0); whence finiteness,
vanishing above `3` and `H³_c(U, F) = H²_c(U_k̄, F)_φ`. Curve duality (EtaleCohomologyFoundations
§0.11, in dimension `1` with `Λ = ℤ/ℓ`, `F` being locally free over `Λ` and so of finite Tor amplitude)
makes `H²_c(U_k̄, F)` dual to `H⁰(U_k̄, Hom(F, μ_ℓ)) = Hom(F_k̄, μ_ℓ)`, the pairing being cup product
followed by the trace `H²_c(U_k̄, μ_ℓ) ≅ ℤ/ℓ` (`U_k̄` is connected); on `H⁰` classes the pairing is
functoriality followed by the trace. Curve duality is stated over the base `Spec 𝔽_q` with base
change, so the duality and the trace commute with `φ`, which acts trivially on `ℤ/ℓ`. The dual of the
coinvariants is the invariants of the dual, and `Hom(F_k̄, μ_ℓ)^φ = Hom(F, μ_ℓ)`: sections without
supports descend, the degree-`0` edge of the Hochschild–Serre spectral sequence of the profinite Galois
covering `U_k̄ → U` (SchemeAndStackFoundations §2.15, `hochschildSerre_galois_covering`) for the sheaf
`Hom(F, μ_ℓ)` giving `H⁰(U, Hom(F, μ_ℓ)) = H⁰(U_k̄, Hom(F, μ_ℓ))^(Gal(k̄/𝔽_q))`, and the invariants of
`Gal(k̄/𝔽_q)` on a discrete module being those of `φ`, whose powers are dense. This gives the duality,
and for `F = μ_ℓ`, `H³_c(U, μ_ℓ) = (ℤ/ℓ)_φ = ℤ/ℓ`. Finally `H²(U_k̄, F) = 0` by the affine Artin
vanishing of EtaleCohomologyFoundations §F.3 (`affineArtinVanishing`), `U_k̄` being affine of dimension
one.
*Needs:* EtaleCohomologyFoundations §§0.11, F.0.1, F.2.5, F.3 and F.3.0; SchemeAndStackFoundations
§2.15; Tau Ceti `TauCeti.FiniteField.galoisGroupEquivZHat`, `TauCeti.zHat.h1AddEquivCoinvariants`,
`TauCeti.zHat.cohomologicalDimension_eq_one` and
`TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion`.

**Checks.**

- For `U = 𝔾_m` over `𝔽_3`, `ℓ = 2` and `F = ℤ/2` constant: `H²_c(U_k̄, ℤ/2) = ℤ/2(−1)`, on which `φ`
  acts through `3^(±1) ≡ 1 (mod 2)`, so `H³_c(U, ℤ/2) ≅ ℤ/2`; and `Hom(ℤ/2, μ_2)` over `U` is
  `μ_2(𝔽_3) = {±1}`, of the same order, as the duality requires.
- For `U = 𝔾_m` over `𝔽_5`, `ℓ = 3` and `F = ℤ/3`: `φ` acts on `ℤ/3(−1)` through `5^(±1) ≡ 2 (mod 3)`, the
  coinvariants are `(ℤ/3)/(1 − 2)(ℤ/3) = 0`, and `μ_3(𝔽_5) = 1`: both sides of the duality are trivial.
  For `F = μ_3` the group `H²_c(U_k̄, μ_3)` is `ℤ/3` with trivial action and `H³_c(U, μ_3)` has three
  elements: the order `ℓ` of the second clause belongs to `μ_ℓ`, not to every sheaf locally isomorphic
  to it.
- Affineness is needed for the last clause: on the proper `ℙ¹_k̄`, `H²(ℙ¹_k̄, μ_ℓ) ≅ ℤ/ℓ ≠ 0`.
- For the trivial module `ℤ/2` of `Ẑ` the three groups `H⁰`, `H¹`, `H²` are `ℤ/2`, `ℤ/2` and `0`: the
  vanishing in degree `2` is what makes the spectral sequence two columns wide.
- Homomorphisms descend through sections without supports, not through the compact-support sequence:
  for `U = 𝔾_m` over `𝔽_q` and `F = μ_ℓ`, `H⁰(U_k̄, Hom(F, μ_ℓ))^φ = (ℤ/ℓ)^φ = ℤ/ℓ = Hom(F, μ_ℓ)`, while the
  compact-support term `H⁰_c(U_k̄, ℤ/ℓ)^φ` is `0`, `U_k̄` being affine.
