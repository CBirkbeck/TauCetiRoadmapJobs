### F.0.A3 Specialization maps and finite locally constant sheaves

**Specialization maps of stalks.** Let `X` be a scheme, `s` a geometric point of `X` and `t` a
geometric point of the strict localisation `X^sh_s = Spec O^sh_(X,s)`, the spectrum of the strict
henselisation of the local ring at the image of `s`, read as a geometric point of `X` through
`X^sh_s → X` (Stacks, Section 59.75, Tag 0GJ2). `X^sh_s` is the limit of the affine étale
neighbourhoods `(V, v)` of `s` (Tau Ceti `TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit`),
so every such neighbourhood carries a lift of `t`, the image of `t` under the projection
`X^sh_s → V`. For an étale sheaf of sets `F` on `X`, define the specialization map
`sp : F_s → F_t` as the map sending the germ at `v` of a section `σ ∈ F(V)` to the germ of `σ` at that
lift of `t`, stalks being those of §F.0.1. Prove that it is well defined and natural in `F`, that it
is the identity of the value of a constant sheaf, and that for a sheaf of `Λ`-modules it is
`Λ`-linear. A geometric point `t` of `X` whose image specializes to the image of `s` lifts to
`X^sh_s` (Stacks, Remark 59.75.3, Tag 0GJ5), so specialization maps exist between the stalks at every
such pair of geometric points.

**Finite locally constant sheaves through specialization maps.** Let `X` be a scheme every
quasi-compact open of which has finitely many irreducible components (for instance a locally
noetherian scheme, or a scheme whose underlying space is noetherian). Prove:

- an étale sheaf of sets `F` on `X` is finite locally constant (locally constant in the sense of
  §F.0.1, with finite values) if and only if all its stalks are finite and all its specialization
  maps are bijective (Stacks, Lemma 59.75.5, Tag 0GJ7);
- for a noetherian ring `Λ`, an étale sheaf of `Λ`-modules on `X` is locally constant of finite type
  (§F.0.1) if and only if all its stalks are finitely generated `Λ`-modules and all its
  specialization maps are bijective (Stacks, Lemma 59.75.6, Tag 0GKC).

*Proof sketch.* On an étale neighbourhood where `F` is constant, its specialization maps are
identities of its value, so a locally constant sheaf has bijective specialization maps. Conversely,
let `s` be a geometric point. As `F_s` is finite, finitely many sections `σ_1, …, σ_n` of `F` over an
affine étale neighbourhood `(V, v)` of `s` map bijectively onto `F_s`; they define a map from the
constant sheaf on `{1, …, n}` to `F|V` that is bijective on the stalk at `v`. The set of points of `V`
at whose geometric points this map is bijective contains the image of `v` and is stable under
specialization and generization, because both sheaves have bijective specialization maps and every
specialization of points lifts to the strict localisation (Remark 59.75.3). `V` has finitely many
irreducible components; after removing those that do not pass through the image of `v`, this set is
all of `V`, and a map of sheaves that is bijective on every stalk is an isomorphism (Mathlib
`AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`), so `F|V` is constant. For sheaves of
`Λ`-modules, a finite presentation of `F_s`, which exists because `Λ` is noetherian, replaces the
finitely many sections. *Needs:* §F.0.1 (geometric points, stalks and locally constant sheaves);
Tau Ceti `TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit`; Mathlib
`AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`.

**Checks.**

- For `j : 𝔾_m → 𝔸¹` over a field and `Λ = ℤ/2`, `j_!Λ` has finite stalks, but the specialization
  map from the stalk at a geometric point over the origin to the stalk at a geometric generic point
  is `0 → ℤ/2`, not bijective: `j_!Λ` is not locally constant, as the Checks of §F.0.1 record.
- On `X = Spec k`, `k` a field, the strict localisation at a geometric point `s` is `Spec k^sep`; its
  geometric points all lie over its one point, every specialization map is a bijection, and every
  sheaf of sets with finite stalks is finite locally constant: it is a finite discrete
  `Gal(k^sep/k)`-set, trivialised over a finite separable extension.
- The constant sheaf on an infinite set has bijective specialization maps and infinite stalks; it is
  locally constant but not finite locally constant, so the finiteness of the stalks is part of the
  first criterion, not a consequence of it.
