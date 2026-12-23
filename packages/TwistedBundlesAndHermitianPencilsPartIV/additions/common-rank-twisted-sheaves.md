### 7.16 Twisted sheaves of a common rank on gerbes with torsion classes

Prove: let `X` be a scheme with an ample invertible sheaf and `𝒢_1, …, 𝒢_m` be `𝔾_m`-gerbes on the small
étale site of `X` with torsion classes `α_i` (AlgebraicModuliForArithmeticGeometry §4.3), and call a
twisted sheaf on `𝒢_i` a locally free module of weight one in the sense of the twisted modules on
`𝔾_m`-banded gerbes of HeightsRationalPointsAndObstructions Layer 2. (a) The `r ≥ 1` for which `𝒢_i`
carries a twisted sheaf of constant rank `r` form a nonempty set `R_i` closed under positive multiples.
(b) Some `r` lies in every `R_i`. (c) For such a twisted sheaf `E` of rank `r`, `End(E)` descends to an
Azumaya algebra of degree `r` whose class under the map from the Brauer group of Azumaya algebras to
`H²(X, 𝔾_m)` of SchemeAndStackFoundations §2.22 is `α_i` or `−α_i`, the sign being that of the convention
of AlgebraicModuliForArithmeticGeometry §4.20 for the class of the gerbe of local splittings. Route: by
§7.10 an Azumaya algebra `B` or its opposite has a gerbe of local splittings of class `α_i`, which is
equivalent to `𝒢_i` (AlgebraicModuliForArithmeticGeometry §4.3); its tautological module, locally free
of weight one, pulls back to a twisted sheaf on `𝒢_i` of rank the degree of `B`, which is constant on
finitely many open and closed pieces, `X` being quasi-compact; copies on the pieces give constant rank
and (a), a product of ranks gives (b), and (c) is the endomorphism algebra of a locally free module of
weight one and constant positive rank, which descends to an Azumaya algebra of that degree.
*Needs:* §7.10; HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on
`𝔾_m`-banded gerbes); AlgebraicModuliForArithmeticGeometry §§4.3 and 4.20; SchemeAndStackFoundations
§2.22.

**Checks.**
- On `X = Spec ℝ` with the gerbe of the quaternions, `R = {2, 4, 6, …}`; on a neutral gerbe,
  `R = {1, 2, …}`.
- For `m = 0`, (b) holds with `r = 1`.
- Torsion is needed: on a scheme with an ample invertible sheaf, a `𝔾_m`-gerbe whose class is not torsion
  carries no twisted sheaf of positive constant rank `r`, since the class of the Azumaya algebra `End(E)`
  would be killed by `r`.
