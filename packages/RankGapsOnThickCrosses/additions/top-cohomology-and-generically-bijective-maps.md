### 2.29 Top cohomology, Euler characteristics under injections and generically bijective maps

Prove:

- (a) *topCohomology_rightExact*: on a noetherian topological space of dimension at most `e`,
  `H^e(X, −)` is right exact on abelian sheaves, and a morphism of abelian sheaves whose cokernel is
  supported on a closed subset of dimension less than `e` is surjective on `H^e`.
- (b) *eulerChar_sub_of_finiteSupport*: on `X` proper over a field `k` with `dim X ≤ 1`, an injective
  morphism `A → B` of coherent modules whose cokernel has finite support satisfies
  `χ(B) − χ(A) = dim_k H⁰(B/A) ≥ 0`.
- (c) *generically_bijective_cohomology*: let `X` be irreducible and proper over a field, `A`, `B`
  coherent, `r ≥ 0` and `φ : A → B^{⊕r}` bijective at the generic point. Then the cokernel of `φ` is
  supported on a proper closed subset, so `r·h^e(B) ≤ h^e(A)` for `e = dim X`. If `X` is integral
  and `A` is a vector bundle, `φ` is injective, so `h⁰(A) ≤ r·h⁰(B)`, and `χ(A) ≤ r·χ(B)` when
  `dim X ≤ 1`.

Route: (a) splits a morphism into an epimorphism onto its image and a monomorphism, and uses
`H^{e+1} = 0` and the vanishing of `H^e` of a sheaf supported in dimension less than `e`
(`noetherianSpace_vanishing`, §2.5). (b) is additivity of `χ` with `χ(B/A) = h⁰(B/A)`, a sheaf of
finite support having no higher cohomology. (c) applies (a) and (b): a proper closed subset of an
irreducible space of dimension `e` has dimension less than `e`, and the kernel of `φ` is torsion,
hence zero in a vector bundle on an integral scheme.

*Needs:* §§2.5 and 2.6; Tau Ceti `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`.

**Checks.**
- On `ℙ¹`, a section of `O(2)` gives `O(−2) → O`, bijective at the generic point with cokernel of
  length `2`: `h¹(O(−2)) = 1 ≥ h¹(O) = 0`, so top cohomology grows from `B` to `A` and the reverse
  inequality `1 ≤ 0` fails; `χ(O) − χ(O(−2)) = 1 − (−1) = 2 = h⁰` of the cokernel.
- On `ℙ¹`, `O → O(1)` given by a linear form and `r = 1` gives `h⁰(O) = 1 ≤ h⁰(O(1)) = 2`.
