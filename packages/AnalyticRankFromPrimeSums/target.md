Verdict: design
Name: AnalyticRankFromPrimeSums
Base: none
Owner: none

## Scope

AnalyticRankFromPrimeSums is Part I of a two-part roadmap. Part II, AnalyticRankFromPrimeSumsPartII, is the
open target #46011 on the board. The roadmap restates, exactly as the source collection's Lean has them, the
analytic side of the collection's route to the rank inequality for elliptic curves over ℚ. Its sources are the
26 files of the folder `RankCircuits/Window` of the formal library (OAI26lib) and Chapter 2 of the manuscript
(OAI26BSD, M1 of the filed text).

Part I has no single headline. It owns the objects and lemmas that Part II's three headlines (H1)–(H3) and its
statement Tests are built from, together with several self-contained theorems of general interest. No
section of the tree, no open roadmap pull request and no board package states any of them. The searches are
listed in the report.

1. **Tent sums over prime powers** of a set S of primes (filed §1(a)–(b)). These are the prime-power index
   q = (p, e) with e ∈ {1, 2}, its shift and weight, the patch, the tent sum k_S[f] at width ω = 1/10, the
   patch mass, the tent moment τ, the scalar kernel Z_S and the angular kernel K_S,θ. Built on them are
   polynomial boundedness, the one-sided Laplace transform, the kernel facts (KF1)–(KF3) and radial scores
   of order r.
2. **Generic lemmas used later** (filed §1(c)–(h)). These are integral lemmas on probability spaces,
   polynomial growth at +∞, random pairs in a finite product, palettes (styles, wrap, the law u_P × β),
   spaced and separated positions, and the collapse lemma. The collapse lemma reduces a quadratic
   inequality in positive masses to cliques of a relation.
3. **Clips and Gaussian pairs** (filed §2). The clip_a(x) = (|a + x| − |a − x|)/2 comes with its
   identities, including the wave identity. Then come the Gaussian law γ = N(0, 2) with its splitting and
   product-tail bounds, and the Gaussian pair G_θ (correlation cos θ). The heated pair H(θ, t, u) follows,
   then the clipped covariance Cv(θ, a, b) with its gain, regression, tail and heat identity. Last are the
   mixed kernels M_S,θ with mixed bounds and the transfer of a heat average to the angular kernel.
4. **Rails, tests and means** (filed §3). A rail is a measure on ℝ × ℝ² that is invariant under
   (x, v) ↦ (x + d, rot_θ v) and has position–velocity marginal Lebesgue × γ. The layer covers rails,
   their strips, and the Gaussian law of a strip when θ/π is irrational. It has Frobenius angles in the
   angle-only sense, with their irrationality, and shift means and twin means with random assignment. It
   gives exact averages on rails, and the collection's cell tests CT(S, θ, χ, r) with their pieces: tracks,
   payoffs, moments, charges, rewards, the cell, echo and sorted scores, LB, CB, CS and CL. The layer ends
   with the profiles and the means of rewards.
5. **Thinning** (filed §4). It covers sets in ℤ/pℤ free of small weighted averages and the hashing of
   real positions by patterns. It also covers sparsification of pair sums from spaced to separated
   configurations at the cost of a factor X, the lift from separated layouts to all probability laws, and
   the means of the tested scores (LB ⇒ SB).

**Boundaries.** Part II owns the following: the pair of primes, the short tests turned into mixed-polynomial
bounds, exponential laws and their tests, the hot palette, and the passage from cell tests to radial
scores (H2). It also owns the Laplace transforms of tent sums with the Euler product over a cofinite set,
the continuation with its estimate at s = 1 (H3), the kernel facts from the effective count of primes
(H1), and the statement Tests (filed Part II §§1–8). Part I proves no cell test and none of (H1)–(H3).
Manuscript §2.5 takes its estimates from item [36] of its bibliography, and that part is not stated.
What other roadmaps own is cited by section and not planned again: tent sums of Dirichlet series and the
tent kernel; Behrend's construction modulo an integer; the rationality criterion for Frobenius angles; the
scalar factor of the moment generating function of a Gaussian quadratic form. These are listed under
Suppliers.

**Statuses.** Keep the filed statuses (T1: written-out route, recomputed; T2: the Lean's steps named; T3:
statement only). Keep the rule that every statement is proved in the collection's Lean, "by the
repository's own account", and that nothing was built. Statements of the manuscript without a formal
counterpart stay introduced as such.

**Section ids.** Part II's filing cites Part I §§1(a), 1(b), 1(d), 1(f), 2(e), 2(f), 3(c), 3(f), 3(g), 4(d)
and 4(e). CalibrationOfShiftedHeight cites §§2(a), 2(b), 3(a), 3(f), and QuadraticDistanceLattices cites §2(a).
So the design should use ids k.n with n the position of the filed letter:

| filed | id |
|---|---|
| §1(a)–(h) | 1.1–1.8 |
| §2(a)–(f) | 2.1–2.6 |
| §3(a)–(h) | 3.1–3.8 |
| §4(a)–(e) | 4.1–4.5 |

The general forms below go in as clauses of the section they generalise, so that no id moves. The four
filed layers follow the dependencies: §2 needs §1, §3 needs §§1–2, and §4 needs §§1 and 3. The design may
rename or regroup the layers by their mathematics. For example, palettes (1.6) are used only by Layer 3,
and spacing and collapse (1.7, 1.8) only by Layer 4. If it regroups, it must publish the filed-to-id map in
the README.

**Stale family citations in the filing.** The filing cites the board filings of its siblings, not their
READMEs. Translate them as follows:

- "ZerosOfEllipticLFunctions §4" and "§4(a)" mean the filing of board issue #40269. In the README at the
  open pull request #7622 these are Layer 3:
  - 3.1 has the tents τ_h, the tent sums T_h[a](d) = Σ_n a(n)·τ_h(d − log n) and the tent kernel
    K_h(z) = (2 sinh(hz/2)/z)², together with finiteness, continuity and linearity in a;
  - 3.2 has the Laplace transform.
- "ZerosOfEllipticLFunctions §7" (the angular kernel with radial scores, cell tests named) has no
  counterpart in #7622. That README puts the rank side out of scope, so the README must not cite it;
  prose may describe it.
- "RankAndOrderOfVanishing §5" (the effective count of primes) is RankAndOrderOfVanishing 4.1 at the open
  pull request #7620, the statement P(σ).
- "RankAndOrderOfVanishing §6" is 5.1 (the radial bound Rad(E)) and 5.3 (the arithmetic joint statement)
  there. #7620 does not name the cell tests.

**Locators.** Cite the formal library by folder, file and declaration name, as the sibling roadmaps do.
The filed Source lines give line numbers of the Lean files (for example `W/Kernel.lean:106`); those numbers
must not appear in the README. The declaration names they point to were checked at commit 25d68c0 (report).

## Final targets

Notation is the filed text's: 𝒫 is the set of primes and S ⊆ 𝒫; ω = 1/10; T(x) = max(ω − |x|, 0); γ is
Mathlib's `gaussianReal 0 2`; θ : 𝒫 → ℝ is an angle family, with θ_(p,e) = e·θ_p.

**Generality decisions** (each general form is a final target beside the filed one, which stays a final
target as filed):

- **G1. (KF1) holds for every S.** For every S ⊆ 𝒫 and every real d,
  mass_S(d) ≤ (log 4)(e^(3/2) + e)·e^(d/2).
  - Route. The terms with e = 1 have e^(d−1) ≤ p ≤ e^(d+1). There p^(−1/2) ≤ e^((1−d)/2), and their
    log p sum to at most θ(e^(d+1)) ≤ (log 4)e^(d+1) by Chebyshev's bound (Mathlib
    `Chebyshev.theta_le_log4_mul_x`).
  - The terms with e = 2 occur only when d ≥ 2 log 2 − 1 > 0. There p^(−1) ≤ e^((1−d)/2), and
    θ(e^((d+1)/2)) ≤ (log 4)e^((d+1)/2), so they total at most (log 4)·e ≤ (log 4)·e·e^(d/2).
  - So the hypothesis "the kernel facts for S (only (KF1) is used)" of filed §2(e) (from eventual bounds)
    and §2(f) (the transfer theorem) can be dropped. Both hold for every S ⊆ 𝒫.
  - Part II's §7(d), which derives (KF1) from the count of primes for cofinite S, then becomes a
    citation of 1.2. Part II's design should be told.
- **G2. The heat identity in closed form.** The filing marks this "not in the Lean" in §2(c)–(d); promote
  it to a target (T2, route by characteristic functions). Let θ, a, b, t be real and u > 0 with
  u² = 1 + t², and let θ′ ∈ [0, π] be defined by cos θ′ = cos θ/u (defined because u ≥ 1). Then
  H(θ, t, u) = G_θ′, and
  ∫ Cv(θ, a, u·b + t·x) dγ(x) = u·Cv(θ′, a, b) = ∫ Cv(θ, u·a + t·x, b) dγ(x).
- **G3. Frobenius angles at every prime.** Let p be prime and a an integer with a² ≤ 4p, and let
  θ ∈ [0, π] satisfy 2√p·cos θ = a. Then θ/π is rational exactly when p | a. This is CurvesOverFiniteFields
  §1.7 (rank zero ⇔ supersingular) for the symmetric Weil polynomial x² − a·x + p. Four facts make this
  work:
  - a² = 4p is impossible, so there is no real root;
  - by convention 10 there the one angle is θ/π, and angle rank zero means θ/π ∈ ℚ;
  - by conventions 9 and 13 there, the supersingular condition in genus 1 at q = p is a = 0 or
    2v_p(a) ≥ 1, that is p | a;
  - convention 13 also warns that this is not a = 0 at p = 2, 3.

  There is also an elementary route from Mathlib, the Lean's own.
  - If θ/π ∈ ℚ, then 2cos θ is an algebraic integer (`Real.isIntegral_two_mul_cos_rat_mul_pi`). So
    (2cos θ)² = a²/p is a rational integer, and p | a.
  - Conversely, p | a with a² < 4p leaves a = 0 (θ = π/2) or p ∈ {2, 3} with a = ±p, angles π/4, 3π/4,
    π/6, 5π/6.
  - The design may use this route and cite §1.7 as a comparison.
  - The filed form is a consequence: for p > 4 and θ ≠ π/2, θ/π is irrational, because |a| < p forces
    a = 0.
  - At p = 2 and p = 3 the rational angles π/4, 3π/4 and π/6, 5π/6 are exactly the cases p | a, a ≠ 0.
    The design should state the general form and keep p > 4 inside the definition of a Frobenius angle
    (3.3), as the Lean does.
- **G4. Weighted averages of any bounded total weight.** State 4.1 with a + b ≤ ℓ for every natural
  ℓ ≥ 2, with ℓ = 8 the instance that 4.2–4.3 use. The route is unchanged: take ℓ for the bound in
  `TauCeti.exists_large_modular_behrend_set`, and note that ℓⁿ ≤ W holds for X large.
- **G5. Tent sums are imported, not re-planned.** For f bounded on indices, put
  a_f(p^e) = (log p)·p^(−e/2)·f(p, e) for p ∈ S and e ∈ {1, 2}, and a_f = 0 elsewhere. Then
  k_S[f] = T_ω[a_f], the tent sum of ZerosOfEllipticLFunctions 3.1, because T vanishes off |x| < ω and the
  patch contains every such index.
  - Further, τ = K_ω(1/2) = 16 sinh²(ω/4), the tent kernel of 3.1.
  - So finiteness, continuity and linearity of k_S[f], and continuity of Z_S and K_S,θ, are cited from 3.1.
    Only the prime-power facts are proved here: ω < s(q), the patch description, the shift to a nearby
    patch, the bounds by mass_S and the Lipschitz bound.
  - If ZerosOfEllipticLFunctions is not yet merged when the design is written, define k_S[f] directly and
    state the identity as a Check.

**Targets.** Each has its filed locator and its OAI26lib file and declaration.

1. **(1.1–1.2) Tent sums, kernel facts, radial scores.** These are definitions with T1 facts.
   - The tent sum k_S[f](d), mass_S(d), τ, Z_S(d) = k_S[1](d) − τ(e^(d/2) + e^(−d/2)) and
     K_S,θ(d) = k_S[q ↦ 2cos θ_q](d).
   - f is polynomially bounded if |f(x)| ≤ C(1 + x)^n on x ≥ 0 for some C > 0 and n.
   - L f(σ) = ∫_(0,∞) e^(−σx) f(x) dx. For f continuous and polynomially bounded and σ > 0, this is
     the value of `TauCeti.HasLaplace` at σ.
   - The kernel facts are:
     - (KF1) mass_S ≤ C·e^(d/2) for all d;
     - (KF2) Z_S is polynomially bounded;
     - (KF3) |L Z_S(σ)| ≤ C as σ → 0+.
   - Radial scores of order r ∈ ℕ: K_S,θ is polynomially bounded, and for every real c < r,
     σ·L K_S,θ(σ) ≤ −ω²c as σ → 0+.
   - Also G1 and G5.
   - (OAI26lib `Window/Kernel.lean`: `kernel`, `tentMoment`, `Z`, `K`, `polyBound`, `lap`, `KernelFacts`,
     `RadialScores`, `kernel_eq_sum`, `kernel_eq_near`.)
2. **(1.8) Collapse.**
   - Let R be a relation on labels and D real. Let F be a function on pairs with F(i, i) = −D for all i,
     and F(i, j) = F(j, i) = −D whenever R(i, j) fails.
   - Suppose Σ_((i,j) ∈ s^≠) m_i m_j F(i, j) ≤ D·Σ_(i ∈ s) m_i² for every finite s whose distinct
     elements are pairwise R-related and every m > 0. Then the same holds for every finite s and m > 0.
   - T1. Compare GraphSpectra §3.5 (Motzkin–Straus).
   - (`Window/Thin/Collapse.lean`: `collapse`.)
3. **(2.4) The clipped covariance.** Put Cv(θ, a, b) = ∫ clip_a(z₁)·clip_b(z₂) dG_θ(z), where G_θ is the
   image of γ × γ under (x, z) ↦ (x, cos θ·x + sin θ·z). Put g(a) = ½∫ x·clip_a(x) dγ(x). Then:
   - |g(a) − 1| ≤ 64e^(−a²/16) for a ≥ 0;
   - ∫ z₂·clip_a(z₁) dG_θ = 2cos θ·g(a);
   - |Cv(θ, a, b) − 2cos θ·g(b)| ≤ 128e^(−a²/16) for a ≥ 0 and every b;
   - for u > 0 with u² = 1 + t², ∫ Cv(θ, a, ub + tx) dγ(x) = ∫ Cv(θ, ua + tx, b) dγ(x).
   - All T1, with G2 beside them.
   - Compare M1 Definition 2.9 (p. 17), which correlates bounded odd functions.
   - (`Window/Heat/Cov.lean`: `gain_sub_one`, `clip_regression`, `clipCov_tail`, `clipCov_heat`.)
4. **(2.5–2.6) Mixed kernels and transfer.**
   - Put M_S,θ(d, a, b) = k_S[q ↦ Cv(θ_q, a, b)](d) and ρ_X(x) = 3X⁴ + X³·clip_X(x).
   - Suppose θ is mixed-polynomial on S: there are C > 0 and n with |K_S,θ(d)| ≤ C(1 + d)^n and
     |M_S,θ(d, a, b)| ≤ C(1 + d)^n for all d ≥ 0 and all a, b.
   - Then for every ε > 0, eventually in X, for all d ∈ [0, X^13], a ≥ 2X⁴ and z ≥ 1:
     |∫ M_S,θ(d, a, z·ρ_X(x)) dγ(x) − K_S,θ(d)| ≤ ε.
   - Also: if eventually in d, |M_S,θ(d, a, b)| ≤ C(1 + d)^n for a, b ∈ [0, d], then θ is
     mixed-polynomial on S.
   - Filed with the kernel facts as a hypothesis. By G1, the general form holds for every S ⊆ 𝒫 without
     it. T1.
   - (`Window/Heat/Transfer.lean`: `transfer`; `Window/Heat/Mixed.lean`: `mixedPoly_of_eventually`.)
5. **(3.2) The Gaussian law on a strip.**
   - Let μ be a rail at step d and angle θ with θ/π irrational, and s ⊆ ℝ measurable of finite volume.
   - Then μ restricted to positions in s equals (Lebesgue on s) × γ × γ.
   - T1. Compare M1 Lemma 2.10 (p. 17).
   - (`Window/Rail/Gaussian.lean`: `Rail.strip_gaussian`, with `AddCircle.denseRange_nsmul_coe_iff` of Tau
     Ceti.)
6. **(3.3) Frobenius angles.**
   - A Frobenius angle at a prime p > 4 is θ ∈ [0, π] with 2√p·cos θ ∈ ℤ.
   - If θ ≠ π/2 then θ/π is irrational.
   - If j + k·θ/π = 0 with integers j, k, then k is even.
   - For E over ℚ with good reduction at p > 4, `WeierstrassCurve.frobeniusAngle E p` is one
     (`cos_frobeniusAngle`).
   - Also G3. T1.
   - (`Window/Echo/Angle.lean`: `TraceAngle`, `TraceAngle.irrational`, `TraceAngle.even_of_relation`.)
7. **(3.4–3.5) Shift means and averages on rails.** The random-assignment bound for twin means. Then:
   - Let μ be a rail at step d and angle θ, with θ a Frobenius angle at p.
   - Let F : ℝ² → ℝ be measurable and bounded with F(u, v) + F(v, −u) = 2c, let φ ∈ {θ, 2θ}, and let a, b
     be real.
   - Then (b − a)₊·∫ F dG_φ is a shift mean of t ↦ ∫ F(v₁, cos φ·v₁ + sin φ·v₂) over the strip of μ
     over (t + a, t + b].
   - T1.
   - (`Window/Cell/Mean.lean`: `ShiftMean`, `TwinMean`, `TwinMean.random`; `Window/Rail/Average.lean`:
     `Rail.avg`.)
8. **(3.6) The cell tests.**
   - CT(S, θ, χ, r) is the conjunction of CS(S, θ, clear), CS(S, θ, χ) and CL(S, θ, χ, r), with LB, CB, CS
     and CL exactly as filed. These are definitions, and they are the hypothesis of Part II's (H2) and the
     content of its statement Tests.
   - Compare M1 Definitions 2.5–2.7, (2.4)–(2.5) and Theorem 2.8 (pp. 15–17), with the differences listed
     in the filing.
   - (`Window/Cell/Tests.lean`: `LayoutBound`, `CellBound`, `CellShort`, `CellLong`, `CellTests`.)
9. **(3.8, 4.5) Means of the tested scores.**
   - Take tracks for (S, θ) with θ_p a Frobenius angle at every p ∈ S. Then cavg(i, y − x) is a twin
     mean, for the law of the palette, of the cell score at (x, y, i).
   - eavg(ζ, g, i, |x − y|) is a twin mean of the sorted score.
   - LB(S, θ, χ, spin, P, X, U, D, c, ζ, g) implies SB(U, D, F) for
     F(σ, σ′, d) = eavg(ζ, g, mark(σ, σ′), d) + ω²c − 1/(4X).
   - T1. Compare M1 Proposition 2.16 (p. 19).
   - (`Window/Cell/Reward.lean`: `mean_reward`; `Window/Cell/Average.lean`: `mean_cellScore`,
     `mean_sortedScore`, `LayoutBound.sep`.)
10. **(4.1) Sets free of small weighted averages modulo a prime.**
    - For all naturals A and K, eventually in X there are:
      - a prime p > X^A;
      - a set s ⊆ ℤ/pℤ in which a·x + b·y = (a + b)·z with x, y, z ∈ s and integers a, b > 0,
        a + b ≤ 8, forces x = y;
      - a real L ≥ 0 with L^K ≤ X and p² ≤ #(s^≠)·L.
    - Also G4. T1.
    - (`Window/Thin/Behrend.lean`: `Thin.behrend`.)
11. **(4.3) Sparsification.**
    - Fix a natural A. Eventually in X the following holds, for every finite t, positions x with
      x_i ∈ [0, X^A] spaced on t, every function F on pairs and every D ≥ 0.
    - If Σ_((i,j) ∈ s^≠) F(i, j) ≤ D for every s ⊆ t on which x is separated, then
      Σ_((i,j) ∈ t^≠) F(i, j) ≤ X·D.
    - T1.
    - (`Window/Thin/Sparsify.lean`: `Thin.sparsify`.)
12. **(4.4) From separated layouts to laws.**
    - Fix a natural A. Eventually in X, for every D ≥ 0 and every F : {0, 1}² × ℝ → ℝ, SB(X^A, D, F)
      implies LawB(F^(X^A, X·D)).
    - Here LawB asks ∫ F(σ, σ′, |x − x′|) d(ν × ν) ≤ 0 for every probability ν on {0, 1} × ℝ for which
      the integrand is integrable.
    - T1.
    - (`Window/Thin/Lift.lean`: `Thin.lift_law`.)

The other filed items are the API these need and stay as filed, with their statuses:
- 1.3–1.7;
- 2.1–2.3, 2.5 apart from target 4;
- 3.1, 3.7;
- 4.2.

**Suggested.lean.** Every target above except 8 and 9 can be stated at the pins with simple definitions.
Candidates are G1, the collapse lemma, the clipped-covariance heat identity with G2, the Gaussian law on a
strip, G3 with 3.3, 4.1 with G4, sparsification and the lift to laws. The definitions involved are
patches, masses, clips, `gaussianReal 0 2`, Gaussian pairs as image measures, rails as measures with two
map conditions, spacing, separation, SB and LawB. The cell tests (8) and the twin means of scores (9) need
large definitions (tracks, payoffs, strips under rails); the design decides whether to state them in Lean
or in the README only.

## Suppliers

No supplier addition is asked or needed. Merge order: this roadmap comes after ZerosOfEllipticLFunctions
(open pull request #7622, accepted) and after the suppliers on main. It comes before Part II and the
consumers below.

**Roadmaps on main, used in routes (Needs):**
- **OneSidedPrimeSumBoundsAndAdmissibleData §3.5.** This roadmap is nested under ShortGRH, and the README
  should name the parent once. §3.5 gives sets of integers in [0, o) free of every relation
  (α + α′)e₂ ≡ αe₁ + α′e₃ (mod o) with α, α′ > 0 and α + α′ ≤ L.
  - Its own statement is in the form (LH)ⁿ ≤ o with count Hⁿ/(nH²). The form used by 4.1's route is the
    library's `TauCeti.exists_large_modular_behrend_set`: for n ≠ 0, Lⁿ ≤ W and o ≤ W^(n+1), it gives a
    set with o ≤ #S·n·2ⁿ·W³.
  - Cite both.
- **StandardDistributions §5.3.** Its paragraph *Quadratic forms* gives the scalar factor (1 − 2tλ)^(−1/2)
  for 2tλ < 1, through `TauCeti.Probability.mgf_mul_sq_gaussianReal`, which StandardDistributions §4.1
  states. At w = 1/4 and t = 1 this gives ∫ e^(x²/8) dγ = √2 in 2.2.
  - Its paragraph *Affine maps* (`TauCeti.Probability.map_affine_multivariateGaussian`) is the general form
    behind the exchange symmetry in 2.3.
  - §§4.1 and 5.3 keep their ids at the heads of the four open pull requests that change
    StandardDistributions (#5447, #6810, #7877, #9330).
- **CurvesOverFiniteFields §1.7.** It gives `frobeniusAngles` and `angleRank_eq_zero_iff` (angle rank zero
  ⇔ supersingular for symmetric Weil polynomials over a prime power), for 3.3 and G3. If the design takes
  the elementary route of G3 through Mathlib's `Real.isIntegral_two_mul_cos_rat_mul_pi`, §1.7 becomes a
  comparison.

**Open roadmap pull request, used in routes (Needs):**
- **ZerosOfEllipticLFunctions 3.1** (#7622): tents, tent sums of Dirichlet series and the tent kernel, with
  finiteness, continuity and linearity in the coefficients (G5).
  - The filed "§4", "§4(a)" are this 3.1 (with 3.2 for the transform).
  - The filed "§7" has no counterpart: prose only.

**Comparison only (roadmaps on main):**
- GaussianTailsAndOrthantProbabilities §2.0: the representation of the bivariate normal law with
  correlation ρ, |ρ| < 1, as the image of two independent N(0, 1) under (x, z) ↦ (x, ρx + √(1 − ρ²)z).
- OrnsteinUhlenbeckSemigroup §1.1 (the composition law of the kernels) and §1.3 (reversibility).
- SidonSetsAndLinearEquations §4.2: Behrend's construction over the integers for one convex equation.
- GraphSpectra §3.5: Motzkin–Straus, `dotProduct_mulVec_adjMatrix_le_cliqueNum`.

**Not a supplier of Part I.** RankAndOrderOfVanishing (#7620) is named only in the Scope, for Part II. Its
4.1 is the count P(σ) of (H1), and its 5.1 is the radial bound Rad(E), whose clause for one r is the
conclusion of (H3).

**Tau Ceti (pinned):**
- `TauCeti.HasLaplace` (Analysis/LaplaceTransform/Basic.lean);
- `TauCeti.Probability.mgf_mul_sq_gaussianReal` (Probability/Distributions/Gaussian/ChiSquared.lean);
- `TauCeti.Probability.gaussianReal_map_linear_combination` and
  `TauCeti.Probability.map_affine_multivariateGaussian` (Probability/Distributions/Gaussian/Affine.lean);
- `AddCircle.denseRange_nsmul_coe_iff` (Dynamics/Rotation/Orbit.lean);
- `WeierstrassCurve.frobeniusAngle`, `frobeniusAngle_nonneg`, `frobeniusAngle_le_pi`, `cos_frobeniusAngle`
  (AlgebraicGeometry/EllipticCurve/FrobeniusAngle.lean);
- `TauCeti.exists_large_modular_behrend_set` (Combinatorics/Additive/ModularBehrend.lean).

Not named in the filing but relevant to 2.1: for a ≥ 0, clip_a(x) = max(−a, min(a, x)), the max–min form of
Tau Ceti's `TauCeti.abs_max_min_le`, `TauCeti.abs_max_min_le_abs` and
`TauCeti.max_neg_min_eq_self_of_abs_le` (Algebra/Order/Group/MinMax.lean). These give the clauses
|clip_a(x)| ≤ |a|, |clip_a(x)| ≤ |x| and clip_a(x) = x for |x| ≤ a when a ≥ 0. Cite them for those
clauses; the clauses for a < 0, the symmetry clip_a(x) = clip_x(a) and the wave identity are this
roadmap's own.

**Mathlib (pinned), checked:**
- integration and bounds: `MeasureTheory.integral_map`, `MeasureTheory.norm_integral_le_of_norm_le`,
  `MeasureTheory.Integrable.mono'`, `MeasureTheory.norm_integral_le_of_norm_le_const`;
- asymptotics: `Asymptotics.IsBigO.add`, `.mul`, `.pow`, `isLittleO_pow_exp_pos_mul_atTop`;
- independence and products: `ProbabilityTheory.iIndepFun_pi`, `indepFun_iff_map_prod_eq_prod_map_map`,
  `MeasureTheory.measurePreserving_eval`;
- Gaussian laws and characteristic functions: `gaussianReal`, `charFun_gaussianReal`,
  `Measure.ext_of_charFunDual`;
- density of multiples: `AddCircle.denseRange_zsmul_coe_iff`, `denseRange_zpow_iff_pow` and its additive
  form `denseRange_zsmul_iff_nsmul`;
- `Real.isIntegral_two_mul_cos_rat_mul_pi`;
- Behrend: `Behrend.sphere`, `Behrend.map`, `Behrend.exists_large_sphere`, `Behrend.map_injOn`;
- `Nat.exists_prime_lt_and_le_two_mul`, `Chebyshev.theta_le_log4_mul_x` (for G1), `ZMod`.

## Consumers

- **AnalyticRankFromPrimeSumsPartII** (board target #46011). It cites Part I §§1(a), 1(b), 1(d), 1(f),
  2(e), 2(f), 3(c), 3(f), 3(g), 4(d), 4(e), which become 1.1, 1.2, 1.4, 1.6, 2.5, 2.6, 3.3, 3.6, 3.7, 4.4 and
  4.5. Part II's triage should know:
  - G1 makes its §7(d) a citation.
  - Its §5(a) tent moment tm(s) = box(s)·box(−s) is ZerosOfEllipticLFunctions 3.1's K_ω, and its tent
    transform is 3.2.
  - It cites the same stale "ZerosOfEllipticLFunctions §4(a)/§4(b)/§7" and "RankAndOrderOfVanishing §6(a)"
    ids.
- **CalibrationOfShiftedHeight** (board target #46787). It cites "ARP I" for the notation (prime-power
  indices, shifts, weights, γ), clips (§2(a)), the symmetry of γ (§2(b)), rotations and strips of rails
  (§3(a)), and colourings, hues and tracks (§3(f)).
- **QuadraticDistanceLattices** (board target #45720). It takes the clip of §2(a) in its §9.
- Through Part II, the radial bound of RankAndOrderOfVanishing 5.1 and the arithmetic joint statement 5.3.
  Those roadmaps come earlier in the merge order, so they can name this one only in prose.

## Sources

- **OAI26BSD (M1).** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI
  Math Release preprint, December 19, 2026 edition. Repository openai/math, commit 25d68c0, folder
  `preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026`.
  Apache-2.0, licence class author-page, certified. Printed pages equal page positions. Chapter 2 (p. 13):
  - Definition 2.3, (2.1), Example 2.4 and Definition 2.5: p. 15;
  - Definitions 2.6–2.7 and (2.4)–(2.5): p. 16;
  - Theorem 2.8, Definition 2.9, Lemma 2.10 and Example 2.11: p. 17;
  - (2.6), Definition 2.12 and Lemma 2.13: p. 18;
  - §2.4, (2.7)–(2.8), Definition 2.14 and Proposition 2.16: p. 19;
  - §2.5: p. 20.

  This is the same key as in RankAndOrderOfVanishing.
- **OAI26lib.** The formal library in the same repository at commit 25d68c0, folder
  `lean/OAI/NumberTheory/RankCircuits/Window`: the 26 files the filing lists, cited by path and declaration.
  Apache-2.0, author-page, certified (the manifest's fetched file is `Window/Kernel.lean`). It is
  machine-written and unrefereed, consulted as text, and nothing was built. This is the same key as in
  RankAndOrderOfVanishing and ZerosOfEllipticLFunctions.
- No book or paper is needed. Behrend's construction and Motzkin–Straus are cited through their owners
  (OneSidedPrimeSumBoundsAndAdmissibleData §3.5, SidonSetsAndLinearEquations §4.2, GraphSpectra §3.5).
- Both entries are recorded in `packages/AnalyticRankFromPrimeSums/sources.toml`. No text is missing, and no
  `needs-references.toml` request was made.

## Risks

- **Unrefereed machine-written source.** Every status is the repository's account. The filing's T1 routes
  were recomputed by its author. The triage rechecked several of them and found no error (the list is in
  the report). The design should recheck every numerical constant it states.
- **Scope question.** The cell tests, tracks and payoffs are route-specific objects of one development,
  stated because they are the hypothesis of Part II's (H2). They are definitions, not shortcuts, but a
  reviewer may ask whether they belong in a general library. A maintainer ruled the same question in scope
  for ZerosOfEllipticLFunctions.
- **Dependence on an open pull request.** G5 imports ZerosOfEllipticLFunctions 3.1 (#7622, accepted, not
  merged). If it is renumbered or not merged, fall back to the direct definition with the identity as a
  Check.
- **Stale ids in three filings.** This filing, Part II's and CalibrationOfShiftedHeight's cite the board
  filings of their siblings. `roadmaps resolve` will flag the ZerosOfEllipticLFunctions §4/§7 and
  RankAndOrderOfVanishing §5/§6 citations; use the map in the Scope.
- **Homonyms to flag in the README's conventions:**
  - "rail": ClippedMotionOfFlags (#47030) uses it for a Cartesian factor strip;
  - "layout": CalibrationOfShiftedHeight's layouts of log-frequency intervals;
  - "clip": GaussianFamiliesOfFlags' clip(x, a, b) of a lattice;
  - "environment": EllipticCurveEnvironments 4.13, whose flipped primes give a colouring;
  - "jitter";
  - θ: angles versus Chebyshev's θ;
  - ω: width versus clique number in GraphSpectra;
  - τ: tent moment versus ZerosOfEllipticLFunctions' τ_h.
- **Constants.** ω = 1/10, N(0, 2), a + b ≤ 8, the pattern ranges, bank 10⁵X⁴ and jitter 1/(2⌈e^(100X)⌉)
  are the collection's. Keep them as definitions of its objects, and use the general forms G1–G5 where they
  cost nothing.
- **CurvesOverFiniteFields §1.7 is planned, not in the library.** The pinned Tau Ceti has no
  `angleRank_eq_zero_iff`, `frobeniusAngles` or `angleRank` (searched). G3 and the irrationality in 3.3 rest
  on the section, and the README cites it by section. §1.7 keeps its id and statement at the heads of the
  two open pull requests that change that roadmap (#4629, #6810). The Lean's own route, through Mathlib
  `Real.isIntegral_two_mul_cos_rat_mul_pi`, needs nothing planned. It can stand as the route of the filed
  form, with §1.7 for the general form G3.
- **Lean statement size.** Targets 8 and 9 need large definitions. Stating them in Suggested.lean may be
  impractical, and the README may keep them in prose with their Lean locators.
