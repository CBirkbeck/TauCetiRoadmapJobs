### 2.26 Universe invariance of sheaf cohomology

Let `C` be a site whose topology has a dense subsite that is essentially `u`-small, as the affine
étale schemes are in the small étale site of a scheme (Mathlib `AlgebraicGeometry.Scheme.AffineEtale`),
so that its categories of abelian sheaves with values in the universes `u` and `u + 1` are Grothendieck
abelian (Mathlib `CategoryTheory.IsGrothendieckAbelian`) and carry Mathlib's sheaf cohomology
`CategoryTheory.Sheaf.H`. For a sheaf `G` of abelian groups on `C` with values in universe `u`, let
`G↑` be its lift to universe `u + 1`, the image of `G` under Mathlib's `CategoryTheory.sheafCompose`
with `AddCommGrpCat.uliftFunctor`. Prove *H_ulift_iso*: the lift induces isomorphisms
`Hⁱ(C, G) ≅ Hⁱ(C, G↑)` for every `i ≥ 0`, natural in `G`, compatible with the connecting maps of
short exact sequences of sheaves, and compatible with the pullback `CategoryTheory.Sheaf.H.pullback` of
§2.1 along a morphism of sites whose sites both satisfy the hypothesis. In particular, for a scheme `X`, the
étale cohomology of a sheaf of abelian groups on the small étale site of `X` does not depend on the
universe in which its values are taken.

Route: the lift is exact and fully faithful and commutes with sheafification (for the small étale
site, Tau Ceti `AlgebraicGeometry.Scheme.preservesSheafification_smallEtaleTopology_addCommGrpCat_uliftFunctor`)
and with constant sheaves; every covering is refined by one drawn from the dense subsite and indexed
in universe `u`; the lift of an injective sheaf has vanishing higher Čech cohomology on those
coverings, hence is acyclic by the Čech-to-cohomology spectral sequence of §2.2; so both sides are
universal `δ`-functors of `G` that agree in degree zero, and the isomorphism is the map that the lift
induces on `Ext` groups. The compatibility with pullback follows from the same universality, both
pullbacks being determined in degree zero by restriction of sections.

*Needs:* §2.1, §2.2, §2.5; Mathlib `CategoryTheory.Sheaf.H`, `CategoryTheory.sheafCompose`,
`AddCommGrpCat.uliftFunctor`, `CategoryTheory.IsGrothendieckAbelian`; Tau Ceti
`CategoryTheory.Sheaf.H.pullback`,
`AlgebraicGeometry.Scheme.preservesSheafification_smallEtaleTopology_addCommGrpCat_uliftFunctor`.

**Checks.**
- In degree zero the isomorphism identifies the global sections of `G↑` with the lifts of the
  global sections of `G`; a comparison that forgot the lift, the zero map say, fails already for
  the constant sheaf `ℤ` on a point.
- On the small étale site of a separably closed field, where taking global sections is exact, both
  sides vanish in every positive degree.
