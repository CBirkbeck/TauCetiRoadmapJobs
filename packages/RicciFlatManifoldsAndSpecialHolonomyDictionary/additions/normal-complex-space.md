### C-1.6 Normal complex spaces

A complex analytic space T in the sense of §C-1.1 (an object of `ComplexAnalyticSpace`) is
*normal at* a point x when its stalk `O_(T,x)` is an integral domain that is integrally closed in
its field of fractions (Mathlib `IsDomain` and `IsIntegrallyClosed`), and *normal* when it is
normal at every point. Prove:

- Normality is local and invariant: an open subspace of a normal space is normal, a space covered
  by normal open subspaces is normal, and isomorphic spaces are normal together, since open
  immersions and isomorphisms induce isomorphisms of stalks.
- A normal space is reduced, its stalks being domains.
- The complex analytic space of a complex manifold without boundary (Tau Ceti
  `TauCeti.ComplexAnalyticSpace.ofManifold`) is normal. Route: through a chart, its stalk at a
  point is the stalk of the holomorphic structure sheaf of ℂⁿ, which the stalk comparison of §C-1.1
  identifies with the ring of convergent germs; that ring is a factorial domain (ComplexKahlerGeometry
  K3, §3.4), and a factorial domain is integrally closed.

**Checks.**

- The node `xy = 0` in ℂ² is not normal at 0: in its stalk x and y are nonzero with `xy = 0`, so it
  is not a domain; at every other point it is a smooth curve, hence normal.
- The cusp `y² = x³` in ℂ² is not normal at 0, although its stalk is a domain (it embeds in ℂ{t} by
  `x ↦ t²`, `y ↦ t³`): the fraction `y/x`, which maps to t, satisfies `(y/x)² = x` and so is
  integral, but t is not a convergent series in t² and t³.
- The analytification of `Spec ℂ[ε]/(ε²)` is not normal: its stalk `ℂ[ε]/(ε²)` contains the nonzero
  nilpotent ε.

*Needs:* §C-1.1 (`ComplexAnalyticSpace`, open immersions and the stalk comparison with convergent
germs); ComplexKahlerGeometry K3 (§3.4: the convergent germ rings are factorial domains); Mathlib
`IsDomain`, `IsIntegrallyClosed`; Tau Ceti `TauCeti.ComplexAnalyticSpace.ofManifold`.
