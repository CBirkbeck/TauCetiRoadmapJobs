### 7.4 The Clark–Ocone formula for a Brownian motion in ℝ^d

- Target in prose: let d ≥ 1, B = (B¹, …, B^d) a Brownian motion in ℝ^d on [0, T] started at 0
  (StochasticCalculus §6.4), (𝓕_t) its natural filtration, and W the isonormal process on
  H = L²([0, T]; ℝ^d) given by W(h) = Σ_j ∫₀^T h^j(t) dB^j_t. First, every square-integrable
  ℝ^d-valued process u adapted to (𝓕_t) is in the domain of δ, δ(u) = Σ_(j=1)^d ∫₀^T u^j_t dB^j_t,
  and E[δ(u)δ(v)] = E⟪u, v⟫ for two such processes. Second, for F ∈ 𝔻¹,² measurable for the
  Brownian σ-algebra, F = E F + Σ_(j=1)^d ∫₀^T E[D^(j)_t F | 𝓕_t] dB^j_t, where D^(j)_t F is the
  j-th coordinate of D_t F. At d = 1 the two statements are §7.2 and §7.3.

*Proof route.* First statement: for u = G·1_((a,b])·e_j with G a smooth cylinder functional of
Wiener integrals of functions supported in [0, a], the gradient formula of §4.2 puts DG in [0, a],
so the product rule of §5.2 gives δ(u) = G(B^j_b − B^j_a), the Itô integral of u; the trace term
of the Skorokhod isometry of §5.3 vanishes on sums of such processes, these sums are dense in the
square-integrable adapted processes, each B^j is a Brownian motion for the joint filtration
(StochasticCalculus §6.4: vector increments are independent of the coordinate paths up to the
earlier time), and the closedness of δ (§5.1) with the Itô isometry of each coordinate
(StochasticCalculus §§3.2 and 3.3) gives the general case. §7.2 does not give it coordinate by
coordinate: for d ≥ 2 the first coordinate of u_t = B²_(t/2)·e₁ is adapted to (𝓕_t) but not to
the filtration of B¹. Second statement: put u_t = E[D_t F | 𝓕_t] and X = F − E F − δ(u); then
E X = 0, and E[Xδ(v)] = E⟪DF, v⟫ − E⟪u, v⟫ = 0 for every square-integrable adapted v, by the
duality of §5.1 and the first statement. For deterministic h ∈ H the Doléans exponential
𝓔_t = exp(W(h·1_[0,t]) − ½∫₀^t ‖h(s)‖² ds) satisfies 𝓔_T = 1 + Σ_j ∫₀^T 𝓔_t h^j(t) dB^j_t
with a square-integrable adapted integrand (StochasticCalculus §5.4), so X is orthogonal to every
exp(W(h)), and X = 0 because these exponentials are total (§1.2). No martingale representation for
the d-dimensional motion is used.

*Needs:* §§1.2, 4.2 and 5.1–5.3; StochasticCalculus §§3.2, 3.3, 5.4 and 6.4.

**Checks.**

- F = ‖B_T‖²: D^(j)_t F = 2B^j_T, E[D^(j)_t F | 𝓕_t] = 2B^j_t and E F = dT, so the formula is Itô's
  ‖B_T‖² = dT + 2Σ_j ∫₀^T B^j_t dB^j_t; without the conditional expectation the integrand 2B^j_T
  would not be adapted.
- For d = 2 and u_t = B²_(t/2)·e₁ on [0, T], E δ(u)² = ∫₀^T E(B²_(t/2))² dt = ∫₀^T t/2 dt = T²/4
  = E‖u‖²_H, as the first statement requires.
