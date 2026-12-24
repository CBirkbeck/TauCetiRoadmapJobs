### G4l. Constancy modulo p

With p as in G4e, let U ⊆ M be a connected open set, m = dim M ≥ 1, and T a locally integral
m-current modulo p in U (G4f) with ∂T = 0 modulo p in U: for a representative R of T,
`F_K^(p,loc)(∂R) = 0` for every compact K ⊆ U. Prove the **constancy theorem modulo p**. If U is
oriented, T is the class of c[[U]] for an integer c, unique modulo p. If U is not orientable, T
is the class of an integer-rectifiable current with carrier U, a measurable orientation of U and
constant multiplicity c, for an integer c with 2c ≡ 0 mod p, and this class does not depend on
the measurable orientation chosen: changing the orientation on a measurable set A ⊆ U changes the
current by 2c[[A]], which is congruent to 0. So on a nonorientable U every such T is 0 when p is
odd, T is 0 or the class [[U]] of multiplicity one when p = 2, and c ≡ 0 or c ≡ p/2 when p is
even. Conversely each of these classes has boundary 0 modulo p in U: c[[U]] has boundary 0 in U
when U is oriented, and on a nonorientable U an orientation that is smooth off a smooth
hypersurface Σ closed in U, reversing across Σ, gives the boundary ±2c[[Σ]] ≡ 0 mod p.

Route: in an oriented coordinate ball B ⋐ U a representative is R = θ[[B]] with θ integer valued
and locally integrable (G2). By G4e and G4c, for each ε > 0 there are integer-rectifiable A, B₁
and a locally integral flat chain A′ + ∂B′ with `∂R − p(A′ + ∂B′) = A + ∂B₁` and
‖A‖(K) + ‖B₁‖(K) < ε on a compact neighbourhood K of B. Then `R − B₁ − pB′ = φ[[B]]` has boundary
pA′ + A of locally finite mass, so φ is an integer-valued BV function on B whose jumps that are
not multiples of p have total Hᵐ⁻¹-measure at most ‖A‖(K) < ε, by G4e's comparison for the mass
modulo p of pA′ + A. Each residue set {φ ≡ r mod p} then has perimeter less than ε in B, so by
the relative isoperimetric inequality (for m = 1, because a set of perimeter less than 1 in an
interval is null or of full measure there) one residue fills B up to a set whose measure tends to 0
with ε; θ ≡ φ mod p off the support of the multiplicity of B₁, of measure less than ε. Hence θ is
almost everywhere constant modulo p on B. On a connected U these local constants agree in the
oriented case, and they change sign along a loop that reverses orientation, which forces
2c ≡ 0 mod p. For flat chains with coefficients this is the constancy theorem of De Pauw–Hardt
(*Some basic theorems on flat G chains*, J. Math. Anal. Appl. 418 (2014), Theorem 7.6), which
De Lellis–Hirsch–Marchese–Spolaor–Stuvard (*Fine structure of the singular set of
area-minimizing hypersurfaces modulo p*, Section 12.4) apply modulo p, with the loop argument on
nonorientable components.

*Needs:* G2, G4c, G4e, G4f; GeometricMeasureTheory §§3.1–3.3 (integer-valued BV functions, their
derivative measures, and the one-dimensional case used for m = 1) and GeometricMeasureTheory Layer 4
(the scalar coarea formula and the relative isoperimetric inequality).

Checks:
- Let M = U be the open Möbius band B ∖ ∂B of G4f, a nonorientable 2-manifold. The current T of
  G4f, read on M, is integration over M with the orientation induced by F, which reverses across
  the arc c, and its boundary in M is −2[[c]], since γ₁ and γ₂ lie in ∂B. For p = 2 this is
  congruent to 0, and the class of T is the class [[U]] of multiplicity one. For p = 3 it is not,
  and the theorem leaves only the class 0, since 2c ≡ 0 mod 3 forces c ≡ 0.
- For p = 4 on the same M, 2T has boundary −4[[c]] ≡ 0 mod 4 in M, and its class is not 0: its
  multiplicity 2 lies in (−2, 2], so 2T is its own reduced representative (G4e), of mass modulo 4
  twice the area of M. This is the case c = p/2.
