### G4m. Small fillings modulo p

Let M be a compact boundaryless Riemannian manifold, p as in G4e and 0 ≤ k < dim M. Prove that
there are ν > 0 and C, depending on M, k and p, such that every cycle T ∈ Z_k(M; ℤ/p) (G4h) with
F_M^p(T) < ν is ∂S for some S ∈ 𝐈_(k+1)(M; ℤ/p) with `M^p(S) ≤ C F_M^p(T)`; in particular
T ∈ B_k(M; ℤ/p). Hence B_k(M; ℤ/p) is open and closed in Z_k(M; ℤ/p) for the flat topology: a
cycle T with F_M^p(T − ∂U₀) < ν is ∂(U₀ + S) for the filling S of the cycle T − ∂U₀, and a cycle
in the closure of B_k(M; ℤ/p) lies within flat distance ν of one of its elements. This is the
mod-p form of G4a's small-cycle filling and class-closedness on compact regions.

Route: if F_M^p(T) = 0 then T = 0, F_M^p being a metric (G4h), and S = 0 serves. Otherwise, by
the definition of F_M^p (G4e, with G4c's flat norm), T is the class of A + ∂B for
integer-rectifiable A and B on M with M(A) + M(B) < 2F_M^p(T), and A is then a k-cycle modulo p,
since ∂A ≡ ∂T = 0. For k = 0 take ν ≤ 1/2: a 0-chain modulo p of mass less than 1 is 0, a point
mass mδ_x having mass modulo p dist(m, pℤ) (G4e), so S = B serves. For k ≥ 1 prove the isoperimetric inequality modulo p in a
Euclidean space ℝᴸ containing M isometrically: a k-cycle modulo p of mass modulo p at most 1 is
the boundary modulo p of an integral (k + 1)-current modulo p of mass modulo p at most
`C(L, k) M^p(A)^((k+1)/k)`, supported within distance `C(L, k) M^p(A)^(1/k)` of spt^p A (G4g),
by the deformation theorem for flat chains modulo p, with M^p in place of M, proved as a step of
this section by running G4a's deformation theorem with the masses modulo p of G4e. The
nearest-point retraction of a tubular neighbourhood of M then carries the filling into M, multiplying its mass
by at most the (k + 1)-st power of its Lipschitz constant, and `M^p(A)^((k+1)/k) ≤ M^p(A)` once
M^p(A) ≤ 1. For p = 2 and k = dim M − 1 this is Almgren's isoperimetric lemma (*The homotopy
groups of the integral cycle groups*, Topology 1 (1962), Theorem 2.4), in the form Marques–Neves
use it (*Existence of infinitely many minimal hypersurfaces in positive Ricci curvature*,
Section 3.1).

*Needs:* G4a, G4c, G4e, G4f, G4g, G4h.

Checks:
- For k = 0 the constant is C = 2: T is the class of ∂B with M(B) < 2F_M^p(T).
- On M = S¹ with k = 0 and p = 2, let x and y be at arc distance d < 1. Then F_M²(δ_x + δ_y) = d:
  the shorter arc gives ≤, and in a decomposition of mass less than 1 the 0-dimensional part
  vanishes, so the 1-dimensional part has odd multiplicity on one of the two arcs. The class
  bounds two arcs modulo 2, of lengths d and 2π − d, which differ by [[S¹]] as G4l says; only the
  shorter one satisfies the bound once (C + 1)d < 2π.
- On the flat torus M = ℝ²/ℤ² with k = 1 and p = 2, the class of the closed geodesic
  γ = (ℝ/ℤ) × {0} is a cycle with F_M²([[γ]]) = 1 that is not a boundary. The projection
  π(x, y) = x onto the circle ℝ/ℤ is 1-Lipschitz and π_♯ of a 2-current is 0 there, so a
  decomposition [[γ]] ≡ A + ∂B gives π_♯A ≡ [[ℝ/ℤ]] modulo 2, hence M(A) ≥ M²(π_♯A) = 1, and
  [[γ]] ≡ ∂S would give [[ℝ/ℤ]] ≡ ∂π_♯S = 0. So on this torus the theorem holds only with ν ≤ 1:
  the smallness of F_M^p(T) cannot be dropped.
