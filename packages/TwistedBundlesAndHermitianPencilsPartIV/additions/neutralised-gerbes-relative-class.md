### F.2 Gerbes neutralised along a closed subscheme

**Classification of neutralised gerbes.** Let `A` be an abelian sheaf on the small étale site of a
scheme `X` and `i : Z → X` a closed immersion with open complement `j`. Prove: the `A`-gerbes on `X`
with a neutralisation of their inverse image on `Z` (banded by `i⁻¹A`), up to equivalences carrying
neutralisations to isomorphic ones, are classified by `H²(X, j_!j^*A)`, compatibly with the forgetful
map to `H²(X, A)`, with the exact sequence
`H¹(X, A) → H¹(Z, i⁻¹A) → H²(X, j_!j^*A) → H²(X, A) → H²(Z, i⁻¹A)` and with pullback. For closed
subschemes `Z ⊆ Z′` of `X` with `Z → Z′` a universal homeomorphism, restriction from `Z′` to `Z` is an
equivalence on neutralisations of such a gerbe, so a neutralisation along `Z` extends along `Z′`,
uniquely up to unique isomorphism. Route (outline): a neutralised gerbe is a pair of an `A`-gerbe `𝒢`
and a global object of `i⁻¹𝒢`; as in the class construction of AlgebraicModuliForArithmeticGeometry
§4.20, embed `A` into an injective `I`, neutralise the extended gerbe, and read the pair as a torsor
under `I/A` on `X` together with a lift over `Z`, that is a class of the cone of `A → i_*i⁻¹A`, which
the open–closed sequence `0 → j_!j^*A → A → i_*i⁻¹A → 0` (§0.7) identifies with `H²(X, j_!j^*A)`; the
five-term sequence is the long exact sequence of that short exact sequence, with `i_*` exact
(SchemeAndStackFoundations §2.11). The extension clause is topological invariance of the étale site
(§F.0.4), the bands on `Z` and `Z′` being the inverse images of `A`. No torsion hypothesis is needed.
*Needs:* §§0.7 and F.0.4; AlgebraicModuliForArithmeticGeometry §4.20; SchemeAndStackFoundations
§2.11.

**Checks.**

- For `Z = ∅` it is the classification of AlgebraicModuliForArithmeticGeometry §4.20.
- For `Z = X`, `H²(X, j_!j^*A) = 0`, and every gerbe with a global neutralisation is trivial with it.
- For `A = 𝔾_m` the band on `Z` is `i⁻¹𝔾_m`, which is not the sheaf `𝔾_m` of `Z`: at a closed point
  `z` of a curve `X` with `Z = {z}`, its stalk is the group of units of the strict henselisation of
  `O_(X,z)`, not that of its residue field.
