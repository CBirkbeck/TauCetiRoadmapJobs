### 0.11 Change of structure group and exactness of associated coefficients

Prove `associatedCoefficient_changeGroup`. Keep the setting of 0.4: `S₀` is a scheme and `S` an
`S₀`-scheme. Let `f : G → G′` be a homomorphism of flat affine group schemes over `S₀`, `π : P → S`
a right `G`-torsor for the fpqc topology, and `P′ = P ×^G G′` the right `G′`-torsor obtained by
extension of structure group (SchemeAndStackFoundations §1.16, `pushforwardTorsor`), a scheme
affine over `S` by effective descent of affine morphisms (SchemeAndStackFoundations §1.1a), with
the `G`-equivariant map `ι : P → P′`, `t ↦ [t, 1]`. For a representation `ρ′ : G′ → GL(V′)` on a
finite locally free `O_{S₀}`-module, write `f^*V′` for `V′` with `G` acting through `ρ′ ∘ f`.
Construct the isomorphism of finite locally free `O_S`-modules

    c_f : P ×^G f^*V′ ≅ P′ ×^{G′} V′,   [t, v] ↦ [[t, 1], v],   with inverse [[t, g′], v] ↦ [t, ρ′(g′)v],

as the descent of the identity of `O_P ⊗ V′`: by `associatedCoefficient_pullback`, the pullback
along `π` of the source is `O_P ⊗ V′` with the descent datum of `ρ′ ∘ f`, and, for the projection
`π′ : P′ → S`, the pullback along `π = π′ ∘ ι` of the target is the pullback along `ι` of
`O_{P′} ⊗ V′`, which is `O_P ⊗ V′` with the datum of `ρ′` evaluated at `f(g)`, because
`ι(tg) = ι(t)·f(g)`. The two data agree, so the identity descends (SchemeAndStackFoundations §1.1).
Prove:

- `associatedCoefficient_changeGroup_natural`: for a `G′`-equivariant map `u : V′ → W′` of such
  representations, `c_f` intertwines `P ×^G f^*u` and `P′ ×^{G′} u` (`associatedCoefficient_map`);
- `associatedCoefficient_changeGroup_baseChange`: `c_f` commutes with base change along `S′ → S`
  (`associatedCoefficient_baseChange`);
- `associatedCoefficient_exact`: for representations `V₁`, `V₂`, `V₃` of `G` on finite locally free
  `O_{S₀}`-modules and equivariant maps forming a sequence `0 → V₁ → V₂ → V₃ → 0` that is exact as a
  sequence of `O_{S₀}`-modules, `0 → P ×^G V₁ → P ×^G V₂ → P ×^G V₃ → 0` is exact. In particular an
  equivariant inclusion `V₁ ⊆ V₂` with finite locally free cokernel gives a subbundle
  `P ×^G V₁ ⊆ P ×^G V₂`.

Route: each statement holds after pullback along the faithfully flat `π`, where every module is
`O_P ⊗ V` and every map is the identity of `O_P` tensored with the given map of modules
(`associatedCoefficient_pullback`). An exact sequence of finite locally free modules is locally
split, so it stays exact after `O_P ⊗ −`, and exactness and equality of morphisms descend along a
faithfully flat morphism (SchemeAndStackFoundations §1.1).

*Needs:* 0.4 (`associatedCoefficient`); SchemeAndStackFoundations §§1.1, 1.1a and 1.16 (fpqc
descent, effective descent of affine morphisms, contracted products and `pushforwardTorsor`).

**Checks.**

- (degenerate) For `f` the identity of `G`, `ι` identifies `P` with `P ×^G G`
  (SchemeAndStackFoundations §1.16, `contractedProduct_trivial`), and `c_f` is the identity of
  `P ×^G V′`.
- (computation) For a character `χ : G → 𝔾_m` and the weight-one representation of `𝔾_m`, `c_χ`
  identifies `P ×^G χ` with the line bundle of the `𝔾_m`-torsor `P ×^G 𝔾_m`. For the frame torsor
  of a rank-`n` vector bundle `W` and `χ = det`, both are `det W`, by
  `[η, c] ↦ c·η(e₁) ∧ ⋯ ∧ η(e_n)`, which is the line-frame Check of 0.4 after `c_χ`.
- (non-example) For `G = G′ = 𝔾_m`, `f` the identity, the trivial torsor and the weight-one
  `V′`, the formula `[[t, g′], v] ↦ [t, g′⁻¹v]` is not well defined: the representatives `(t, g′)`
  and `(t·2, g′/2)` of one point of `P′` give `[t, g′⁻¹v]` and `[t·2, 2g′⁻¹v] = [t, 4g′⁻¹v]`.
