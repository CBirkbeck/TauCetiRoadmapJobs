### A2.12 Biextensions by the multiplicative group

Define Biextension X Y for commutative group schemes `X, Y` over a scheme `S`: a line bundle `L` on
`X ×_S Y` with isomorphisms `L_(x+x′, y) ≅ L_(x, y) ⊗ L_(x′, y)` and `L_(x, y+y′) ≅ L_(x, y) ⊗ L_(x, y′)`
of line bundles over the points `(x, x′, y)` of `X ×_S X ×_S Y` and `(x, y, y′)` of `X ×_S Y ×_S Y` (the
two partial composition laws), each associative and commutative, compatible with each other (the two
ways of decomposing `L_(x+x′, y+y′)` agree), and trivialised on the axes compatibly with the laws
(SGA 7 I, Exposé VII, for biextensions of sheaves of groups by a group). A morphism of biextensions
of `(X, Y)` is an isomorphism of line bundles respecting both laws. Biextensions pull back along pairs
of homomorphisms, commute with base change, and are exchanged by `X ×_S Y ≅ Y ×_S X`. For an `S`-point
`x` of `X`, the `𝔾_m`-torsor of frames of the restriction of `L` to `x × Y`, `𝔾_m` acting by scaling,
with the group law given by the second partial law, is a commutative extension `1 → 𝔾_m → E_x → Y → 0`,
the row extension at `x`.

Prove biextensionCalculus. (1) For abelian schemes `X, Y` over any `S`, a line bundle `L` on `X ×_S Y`
that is trivial on the axes and whose additivity bundles `(m × 1)^*L ⊗ p₁₃^*L^(−1) ⊗ p₂₃^*L^(−1)` on
`X ×_S X ×_S Y` and `(1 × m)^*L ⊗ p₁₂^*L^(−1) ⊗ p₁₃^*L^(−1)` on `X ×_S Y ×_S Y` are trivial carries
exactly one biextension structure with a given unit at the origin (a frame of `L` at `(0, 0)`, which the
trivialisations of the structure on the axes are to give there); the morphisms between two
biextensions of `(X, Y)` are the isomorphisms of their line bundles that respect the units at the
origin, and there is at most one; so for biextensions `B` of `(X, Y)` and `C` of `(X′, Y′)` with `X` and
`Y′` abelian schemes and homomorphisms `f : X → X′`, `g : Y′ → Y`, a morphism `(1 × g)^*B → (f × 1)^*C`
exists exactly when the classes agree, `(1 × g)^*[B] = (f × 1)^*[C]`. The Mumford bundle of A2.3 and
the Poincaré bundle of A2.2 are biextensions. (2) Row operations: a morphism `(1 × g)^*B ≅ (f × 1)^*C`
identifies the row extension of `C` at `f x`, an extension of `Y′`, with the pullback along `g` of the
row extension of `B` at `x`; the Baer sum of the row extensions at `x` and `x′` is the row extension at `x + x′`, through the
first law; the row extension at `0` is split by the unit of the first law, and when `Hom(Y, 𝔾_m) = 0`
this is its only splitting. (3) Lifting criterion: a point `y : T → Y` lifts to the row extension at
`x` exactly when the line bundle `L_(x, y)` on `T` is trivial. The proof of (1): a structure is a
trivialisation of each additivity bundle, normalised at the origin; units on `X ×_S X ×_S Y` and on
`X ×_S Y ×_S Y` come from `S` (A0.3 (1), for these abelian schemes), so such a trivialisation is unique,
and associativity, commutativity and compatibility hold, each being an identity between two
trivialisations of one line bundle that agree at the origin; an isomorphism of line bundles respecting
the units at the origin respects the laws for the same reason, and two such differ by a unit of
`X ×_S Y` equal to `1` at the origin, hence by `1`. The Mumford bundle satisfies the identities of A2.3,
and the additivity bundles of the Poincaré bundle are trivial by A2.2 and A2.3. (2) and (3) are the
definitions of extensions, Baer sums and splittings read through the laws, with the torsors of
SchemeAndStackFoundations §1.15; a second splitting at `0` differs from the first by a homomorphism
`Y → 𝔾_m`. *Needs:* A0.3, A1.1, A1.2, A2.2, A2.3; SchemeAndStackFoundations §1.15.

**Checks.**

- The trivial line bundle with the identity laws is a biextension of every `(X, Y)`, whose row
  extensions are all the split `𝔾_m × Y`.
- On `E × E`, `E` an elliptic curve with origin `0`, the Mumford bundle
  `m^*O(0) ⊗ p₁^*O(0)^(−1) ⊗ p₂^*O(0)^(−1)` is a biextension, the pullback of the Poincaré biextension
  along `1 × φ_(O(0))` (A2.3).
- Abelian schemes are needed in (1): for the constant groups `X = Y = ℤ` over `S`, every unit `u` of
  `Γ(S, O_S)` gives the automorphism `(m, n) ↦ u^(mn)` of the trivial biextension, equal to `1` at the
  origin, so morphisms are not unique when `S` has units other than `1`.
- The uniqueness of the splitting needs `Hom(Y, 𝔾_m) = 0`: for `Y = 𝔾_m` and the trivial biextension,
  the splittings of the row extension at `0` are `y ↦ (y^a, y)`, one for each `a ∈ ℤ`.
