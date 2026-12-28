### 1.13 The Lie bundle of a smooth group scheme

Let `G` be a smooth group scheme over a scheme `S` with unit section `e`, commutative or not, and
`ω_G = e^*Ω¹_(G/S)` its invariant differentials (SchemeAndStackFoundations §3.8). Define the Lie
bundle `Lie(G/S) = Hom(ω_G, O_S)`, the dual of `ω_G`. Prove that `ω_G` and `Lie(G/S)` are finite
locally free, of rank at `s ∈ S` the relative dimension of `G` at `e(s)`; that their formation
commutes with every base change `S′ → S`; and that for `S` proper over a field `k` every
`Hⁱ(S, Lie(G/S))` is finite-dimensional over `k` and vanishes for `i > dim S`, so that the Euler
characteristic `χ(S, Lie(G/S)) = Σ_i (−1)^i dim_k Hⁱ(S, Lie(G/S))` is an integer. For the Néron model
`M` of 1.9, `ω_M` is the invariant-differential lattice of 1.11 and `Lie(M/S)` is its dual.

Route. `Ω¹_(G/S)` is finite locally free of rank the relative dimension because `G` is smooth: étale
coordinates (SchemeAndStackFoundations §0.8) and the base change of Kähler differentials along an
étale map (Mathlib `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`); so its pull-back `ω_G` is
finite locally free, and SchemeAndStackFoundations §3.8 gives `Ω¹_(G/S)` as the pull-back of `ω_G`
along the structure map. `Ω¹` commutes with base change (StableReduction §0.1), and so do the
pull-back of a finite locally free sheaf and its dual. Over an affine `S` and for `G = Spec H` affine,
Tau Ceti has this base change for the dual of the cotangent space of `H` at the unit when that space
is finite projective (`Derivation.cotangentDualBaseChangeEquiv`). The coherent cohomology of a proper
`k`-scheme is finite-dimensional (SchemeAndStackFoundations §2.6) and vanishes above its dimension
(SchemeAndStackFoundations §2.5). AbelianSchemesAndArithmeticModuli §A1.3 states the case of abelian
schemes, and 1.11 the case of Néron models with étale base change.
*Needs:* 1.11; SchemeAndStackFoundations §§0.8, 2.5, 2.6 and 3.8; StableReduction §0.1; Mathlib
`KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`; Tau Ceti
`Derivation.cotangentDualBaseChangeEquiv`.

**Checks.**

- `𝔾_(m,S)` has `ω = O_S·dt/t` and `Lie = O_S`, of rank one; a finite étale group has `Lie = 0`.
- The vector group whose points over `T → S` are the sections of the pull-back of a line bundle `L`
  has `ω = L^∨` and Lie bundle `L`; on `S = ℙ¹_k` with `L = O(1)`,
  `χ(S, Lie) = χ(O(1)) = 2`, while `χ(O(−1)) = 0`, so the dual cannot be dropped.
- (non-example) `μ_p` over `𝔽_p` is not smooth: `e^*Ω¹` has rank one while the relative dimension is
  zero, so the smoothness hypothesis is needed.
