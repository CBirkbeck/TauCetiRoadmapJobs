### 9D.10 Inner twists over an arbitrary field

Let F be a field, `F^sep` a separable closure and `Γ = Gal(F^sep/F)` with its profinite
topology, and let G be a connected reductive group over F with adjoint group `G_ad = G/Z(G)`
(§9D.4). An **inner twist** of G is a pair `(G′, ψ)` of a connected reductive F-group `G′` and an
isomorphism `ψ : G_(F^sep) → G′_(F^sep)` such that, for every `σ ∈ Γ`, `ψ⁻¹ ∘ σ(ψ)` is the
conjugation by an element `c_ψ(σ)` of `G_ad(F^sep)`; two inner twists `(G′, ψ)` and `(G″, ψ′)`
are **equivalent** when some F-isomorphism `f : G′ → G″` makes `ψ′⁻¹ ∘ f ∘ ψ` the conjugation by
an element of `G_ad(F^sep)`. Inner automorphisms are conjugations by points of `G_ad`, not of G:
in characteristic p the image of `G(F^sep)` in `G_ad(F^sep)` can be a proper subgroup. Since
`G_ad` acts faithfully on G by conjugation, `c_ψ(σ)` is determined by ψ and σ.

Prove the following.

- `σ ↦ c_ψ(σ)` is a continuous 1-cocycle of Γ in the discrete group `G_ad(F^sep)`, because ψ is
  defined over a finite separable extension of F; its class `[ψ]` depends only on the equivalence
  class of `(G′, ψ)`.
- `(G′, ψ) ↦ [ψ]` is a bijection from the equivalence classes of inner twists of G onto
  `H¹(F, G_ad)`, the set of classes of `G_ad`-torsors over F (SchemeAndStackFoundations §1.15).
  A torsor under the smooth group `G_ad` has a point over a finite separable extension; the
  torsors trivialized by a finite Galois extension `F′/F` are classified by
  `H¹(Gal(F′/F), G_ad(F′))`, because `F′ ⊗_F F′` is a product of copies of `F′` indexed by
  `Gal(F′/F)`, and the colimit over `F′` is the continuous cohomology `H¹(Γ, G_ad(F^sep))`. The
  inverse sends a torsor P to the inner form `P ×^(G_ad) G` for the conjugation action
  (SchemeAndStackFoundations §1.16), with ψ given by a point of P over `F^sep`.
- Composition and inverses: for inner twists `ψ : G → G′` and `η : G′ → G″` the composite
  `η ∘ ψ` is an inner twist of G with `c_(η∘ψ)(σ) = ψ⁻¹(c_η(σ)) · c_ψ(σ)`, where `ψ⁻¹(c_η(σ))`
  is the transport of `c_η(σ) ∈ G′_ad(F^sep)` to `G_ad(F^sep)`, and `ψ⁻¹` is an inner twist of
  `G′`. Being inner forms of one another is an equivalence relation on connected reductive
  F-groups, and composition respects the equivalence of inner twists.
- The quasi-split inner form: there is an inner twist `ψ : G*_(F^sep) → G_(F^sep)` with `G*`
  quasi-split, that is, with a Borel subgroup defined over F; and for any two such,
  `ψ₁ : G*₁ → G` and `ψ₂ : G*₂ → G`, there is an F-isomorphism `f : G*₁ → G*₂` for which
  `f⁻¹ ∘ ψ₂⁻¹ ∘ ψ₁` is inner.

Route for the quasi-split inner form. Over `F^sep` the group G is split (§9D.5), so G is a form
of the split group `G₀` of its root datum (§9D.3), with a class in `H¹(F, Aut(G₀))` (§9D.8). The
pinned automorphisms split `Aut(G₀) → Out(G₀)` (§9D.8); twisting `G₀` by the image of the class
of G under `H¹(F, Out(G₀)) → H¹(F, Aut(G₀))` along this splitting gives a form `G*` whose Galois
action preserves the pinning, so that the pinned Borel subgroup descends and `G*` is
quasi-split. The classes of G and `G*` have the same image in `H¹(F, Out(G₀))`, and the twisting
bijection (SchemeAndStackFoundations §1.16) identifies the fibre of `H¹(F, Aut(G*)) →
H¹(F, Out(G*))` through the class of G with classes coming from `H¹(F, G*_ad)`: G is an inner
twist of `G*`. For uniqueness, a quasi-split group `G*` has a pinning over F, obtained from a
Borel pair `(B, T)` over F (Layer 7) by choosing a root vector for one simple root of each
Γ-orbit over the field of definition of that root and transporting it by Γ. Read through a
pinned isomorphism with `G₀` over `F^sep`, the Galois action on `G*` then preserves the pinning,
so `G*` is the twist of `G₀` by the pinned splitting of its class in `H¹(F, Out(G₀))`; inner forms
share that class, so two quasi-split inner forms of G are F-isomorphic. The F-pinning also makes
`Aut(G*)(F) → Out(G*)(F)` surjective, so the fibre of `H¹(F, G*_ad) → H¹(F, Aut(G*))` over the
base point, the image of `Out(G*)(F)` under the connecting map, is the base point; an inner twist
between two quasi-split groups therefore has the trivial class.

Include as tests `GL₂` over a nonarchimedean local field of any characteristic, whose inner
twists are classified by `H¹(F, PGL₂) = ℤ/2` (the split group and the unit group of the quaternion
division algebra); a torus, which has only the trivial inner twist because its adjoint group is
trivial; the unitary group of a separable quadratic extension, an outer and not an inner form of
`GL_n` for every `n ≥ 1`; and `SL_p` over a separably closed field F of characteristic p with
`F ≠ F^p`, where conjugation by `diag(t, 1, …, 1)` with `t ∉ F^p` is an inner automorphism, given
by a point of `PGL_p(F)`, that is not the conjugation by any point of `SL_p(F)`.

*Needs:* §§9D.3–9D.5 and 9D.8; Layer 7 for Borel pairs over a field; SchemeAndStackFoundations
§§1.13–1.16 for group spaces, torsors, contracted products, twisting and the classification of
forms by nonabelian H¹; ModularCurves §0.5 for descent along a finite Galois extension.
