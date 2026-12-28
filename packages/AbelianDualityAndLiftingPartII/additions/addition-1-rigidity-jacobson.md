### A1.10 Rigidity along the Jacobson radical and lifting of group laws

Prove relativeRigidityJacobson. Throughout, `R` is a Noetherian ring, `I` an ideal contained in the
Jacobson radical of `R`, and a subscript `0` denotes reduction modulo `I`. Two remarks are used
throughout. (J) A closed subset of a proper `R`-scheme that misses the fibre over `V(I)` is empty:
its image in `Spec R` is closed and contains no closed point, every maximal ideal containing `I`.
(I) A morphism `u : W → W′` of proper `R`-schemes with `W` flat over `R` and `u₀` an isomorphism is
an isomorphism: the points where the fibre of `u` has positive dimension form a closed set with
closed image, empty by (J), so `u` is finite; the cokernel of `O_(W′) → u_*O_W` vanishes over
`V(I)` by Nakayama, hence everywhere by (J); its kernel `𝒥` has `𝒥/I𝒥 = 0` because `u_*O_W` is flat
over `R` and `u₀` is an isomorphism, so `𝒥 = 0` likewise. Flatness of `W` is needed: over
`R = k[ε]/(ε²)` the closed immersion `Spec k → Spec R` is an isomorphism modulo `ε` and is not one.

(1) Let `T` be proper over `R`, `P → T` proper and flat, `Q → T` smooth and separated, with `P₀ → T₀`
an abelian scheme and `Q₀ → T₀` a group scheme. Two `T`-morphisms `f, g : P → Q` that agree on `P₀`
and along one section `e` of `P → T` are equal. In particular, for abelian schemes `A`, `B` over
`Spec R`, restriction `Hom_R(A, B) → Hom_(R/I)(A₀, B₀)` is injective, which extends A1.2(4) from
nilpotent ideals to ideals in the Jacobson radical of a Noetherian ring. The proof shows `f = g`
modulo `Iⁿ` by induction on `n`: two lifts of `f₀` over `Iⁿ/Iⁿ⁺¹` differ by a homomorphism
`f₀^*Ω_(Q₀/T₀) → π^*M` with `M = IⁿO_T/Iⁿ⁺¹O_T` (SchemeAndStackFoundations §4.1; `P` is flat over
`T`); `Ω_(Q₀/T₀)` is the pullback of the invariant differentials `ω` of `Q₀` (SchemeAndStackFoundations
§3.8), so the difference is a map `π^*ω → π^*M`, determined by its pullback along `e` because
`π_*π^* = id` on quasi-coherent modules (A0.3, applied to square-zero thickenings of the base); that
pullback is `0`. The ideal of the equaliser of `f` and `g`, a closed subscheme as `Q` is separated,
therefore lies in every `IⁿO_P`, vanishes at the points over `V(I)` by Krull's intersection theorem,
and is `0` by (J). `Suggested.lean` states the case of homomorphisms as
`AbelianScheme.eq_of_restrict_jacobson`.

(2) Let `X` be smooth and proper over `R` with `X₀` an abelian scheme over `R/I`. (a) If a morphism
`m : X ×_R X → X` restricts to the group law of `X₀`, then `m` is a commutative group law with a
unit section, every fibre of `X` is geometrically connected, and `X` with `m` is an abelian scheme,
its group law being the one determined by its unit section (A1.2(2)). (b) Such an `m` exists when
`R` is Artinian local with maximal ideal `I`, and when `(R, I)` is a henselian pair and `X` is
projective over `R`.

The route of (a): by (I), `(u, v) ↦ (m(u, v), v)` and `(u, v) ↦ (u, m(u, v))` are automorphisms of
`X ×_R X`, so there is `ε : X → X` with `m(u, ε(u)) = u` and `ε₀ = 0`. By (1) over `T = X`, applied to
`(u, v) ↦ (ε(u), v)` and `(u, v) ↦ (ε(v), v)`, which agree on the diagonal, `ε ∘ pr₁ = ε ∘ pr₂`. The
structure morphism `X → Spec R` is flat, quasi-compact and surjective (its image is open, closed and
contains `V(I)`), hence an effective epimorphism (Mathlib, the effective-epimorphism instance of
`AlgebraicGeometry/Sites/Fpqc.lean`), so `ε` factors through a section `x`, a right unit; a left
unit `x′` exists likewise and `x′ = m(x′, x) = x`. Associativity and commutativity follow from (1)
over `T = X ×_R X` and `T = X`, along the section given by `x`; inverses come from the first
automorphism. The function `s ↦ h⁰(X_s, O)` is upper semicontinuous (JacobianChallenge §C.2) and is
`1` over `V(I)`, so it is `1` everywhere by (J), and the smooth proper fibres are geometrically
connected. The route of (b), Artinian case, by induction on the length along `R → R′ = R/(ε)` with
`ε` killed by `I`: the law `m′` on `X′ = X ⊗ R′` is a group law by (a), and its unit lifts to
`x ∈ X(R)` by smoothness. The graph `Γ′ ⊆ X′ ×_(R′) X′ ×_(R′) X′` of `m′` has special fibre
`X_k ×_k X_k` with normal bundle the pullback of the tangent bundle of `X_k`, which is trivial.
SchemeAndStackFoundations §4.26(c), applied to `u ↦ (u, x, u)` and `u ↦ (x, u, u)` from `X ⊇ X′`,
whose obstruction is `0`, to `X³ ⊇ Γ′`, shows that `ob(Γ′)` restricts to `0` on both axes; the group
`H¹(X_k ×_k X_k, O)` is the sum of the pullbacks of `H¹(X_k, O)` along the two projections
(EllipticSurfacesAndUniruledness §0.4, with `H⁰(X_k, O) = k`), so restriction to the axes is
injective on it and `ob(Γ′) = 0`. A flat lift `Γ ⊆ X³` of `Γ′` maps isomorphically to `X ×_R X` by
(I): it is the graph of the required `m`. Henselian case: over an Artinian local `R`-algebra, a flat
deformation of the graph of the group law of a fibre of `X₀` is a graph by (I), of a group law by
(a), and it lifts along small extensions by the Artinian case; SchemeAndStackFoundations §4.27(b)
lifts the graph of the group law of `X₀` to a closed subscheme `Γ ⊆ X³` flat over `R`, which is a
graph by (I). Tau Ceti has the injectivity of restriction along a surjective base change, for a
source `A` over `S` with `Γ(V, O_S) → Γ(A_V, O_A)` bijective for every affine open `V ⊆ S`
(`TauCeti.AlgebraicGeometry.AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app`); the
reduction `Spec R/I → Spec R` has image `V(I)`, so it is surjective only when `I` lies in the
nilradical of `R` (`Spec 𝔽_p → Spec ℤ_p` misses the generic point), which is why (1) passes through
(J).
*Needs:* A0.3, A1.2; SchemeAndStackFoundations §§3.8, 4.1, 4.26 and 4.27; JacobianChallenge §C.2;
EllipticSurfacesAndUniruledness §0.4; Mathlib `HenselianRing`, `IsNoetherianRing`,
`Ideal.iInf_pow_eq_bot_of_isLocalRing`; Tau Ceti
`TauCeti.AlgebraicGeometry.AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app`.

**Checks.**
- `I = 0`: (1) is the identity statement and (2)(a) is the definition.
- The flatness hypothesis of (I) is needed, by the closed point of `Spec k[ε]/(ε²)` above.
- (2)(a) on a law with a shifted unit: on an elliptic curve over `k[ε]/(ε²)`, `m(u, v) = u + v + c`
  for a section `c` that vanishes modulo `ε` restricts to the group law of the special fibre; its unit
  is `−c`, and both composites of associativity are `u + v + w + 2c`, so `m` is a group law with unit
  section `−c`, isomorphic to the original by translation by `c`.
