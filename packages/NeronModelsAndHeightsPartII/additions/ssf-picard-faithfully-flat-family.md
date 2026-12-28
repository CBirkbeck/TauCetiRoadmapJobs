### 3.9 Picard groups of faithfully flat families

Let `f : X → Y` be a faithfully flat morphism of locally Noetherian schemes that is quasi-compact or
open, with `Y` normal and the fibre `X_y` integral for every point `y ∈ Y` of codimension one. Prove that
every invertible `O_X`-module whose restriction to the fibre `X_η` over each generic point `η` of `Y`
is trivial is isomorphic to `f^*N` for an invertible `O_Y`-module `N` (EGA IV₄, Corollaire 21.4.13,
p. 361; the divisorial form is Proposition 21.4.9, p. 358, with Corollaire 21.4.11, p. 360). In
particular, for `S` Noetherian, regular and integral with generic point `η`, and `π : X → S` smooth,
separated and of finite type with geometrically integral fibres, the kernel of the restriction
`Pic(X) → Pic(X_η)` is `π^* Pic(S)`: `π` is faithfully flat (smooth, with nonempty fibres) and
quasi-compact, `S` is normal, and a class pulled back from `S` is trivial on `X_η` because
`Pic(Spec κ(η)) = 0`.

Route. An invertible module trivial on the generic fibres has a regular meromorphic section whose
divisor `D′` vanishes at every point over a generic point of `Y`. At a point `y` of codimension one,
`O_(Y,y)` is a discrete valuation ring (`Y` normal), the integral fibre `X_y` has one generic point `x`,
and `O_(X,x)` is a discrete valuation ring in which a uniformiser of `O_(Y,y)` stays a uniformiser; so
the germ of `D′` along `X_y` is a multiple of the pull-back of the divisor of `y`. The divisors of
this local form glue to a divisor `D` on `Y` with `f^*D = D′`, by faithful flatness and the
quasi-compact or open hypothesis (Proposition 21.4.9). Over a discrete valuation ring, Tau Ceti's
`AlgebraicGeometry.Scheme.Hom.pullback_genericFiberι_eq_one_iff` describes the classes trivial on the
generic fibre of a Noetherian, locally factorial, integral scheme through the components of its special
fibre; under the hypotheses here that fibre is integral and is the pull-back of the closed point.
*Needs:* §3.4; Tau Ceti `LineBundleClass`,
`AlgebraicGeometry.Scheme.Hom.pullback_genericFiberι_eq_one_iff`.

**Checks.**

- For the identity of a normal `Y`, the generic fibres are the generic points, every invertible module
  is trivial there, and the statement is `N = L`.
- (non-example) For a regular model `X` of a curve over a discrete valuation ring whose special fibre
  has two components `C₁`, `C₂`, the class `O(C₁)` is trivial on the generic fibre and is not pulled
  back from `Pic(Spec R) = 0`, since its degree on `C₂` is `C₁·C₂ > 0`: integral fibres in codimension
  one are needed.
- For `S = ℙ¹_k` and `X = S × 𝔾_a`, the class `π^*O(1)` restricts to `0` on `X_η` and is not trivial
  on `X`, its pull-back along the zero section being `O(1)`: the kernel is `π^* Pic(S)`, not zero.
