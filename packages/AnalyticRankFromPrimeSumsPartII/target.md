Verdict: part-ii
Name: AnalyticRankFromPrimeSumsPartII
Base: AnalyticRankFromPrimeSums
Owner: none

# Analytic rank from prime sums, Part II: a pair of primes and the short tests, exponential laws, from cell tests to radial scores, the Euler product over a cofinite set with its continuation and estimate at s = 1, the kernel facts from the count of primes, and the tests

Filed as board issue #46011. The filed text (`packages/AnalyticRankFromPrimeSumsPartII/filed.md`) is the
specification; the design reads all of it. This brief records the verdict and binds the design to the
conventions C1–C8 and the general statements G1–G4 below. The report
(`reports/TARGET-AnalyticRankFromPrimeSumsPartII.md`) records the searches and the check of every filed
locator against the formal library.

## Scope

**The family.** AnalyticRankFromPrimeSums has two parts. Part I (AnalyticRankFromPrimeSums, board target
#45719, triaged `design`; its design job #47314 is open and blocked, and it has no merge-order line yet)
owns tent sums over prime powers, the kernel facts and radial scores, clipped covariances, rails, the cell
tests and thinning. This Part II starts where Part I stops: Part I proves no cell test and none of the
headlines (H1)–(H3), and its brief (`packages/AnalyticRankFromPrimeSums/target.md`, Boundaries) assigns
filed Part II §§1–8 to this roadmap. Part II continues Part I in the same direction, so the verdict is
`part-ii`, not a new roadmap.

**What this part owns** (filed §§1–8, in five layers; ids by C1):

1. **Layer 1, the pair of primes and the short tests (filed §§1–2; 1.1, 1.2).** Rare resonances: the primes
   whose Frobenius angle satisfies log p/2 = A·θ_p + b·m form a set of convergent reciprocal sum (1.1(b));
   a pair of large primes p, q with 2m·log p, 2n·log q within ε and cos(2mθ_p) near −1, cos(2nθ_q) near 1
   (1.1(c)); gaps for cell bounds, small facts, cancelling the echo and polarisation, which make θ^χ
   mixed-polynomial (1.2(a)–(d)). The torus case 1.1(a) of uniform approximation is cited from the
   addition to LocallyCompactAbelianGroups §3.3 that the filing asks for (Suppliers).
2. **Layer 2, exponential laws and from cell tests to radial scores (filed §§3–4; 2.3, 2.4).** Integrals
   against exponential laws and the distance formula (2.3(a)); scores of a law and the two law tests
   (2.3(b)); approximating a cut, the scalar and angular parts, LargeBounds ⇒ radial scores (2.3(c)–(f));
   the hot palette and (H2) (2.4(a)–(c)).
3. **Layer 3, Laplace transforms, the Euler product over a cofinite set and the continued function
   (filed §§5–6; 3.5, 3.6).** Tables over prime powers with their series and the lo/hi splitting; the
   transform of a tent sum (3.5(a)–(b)); the Euler product over a cofinite S as bad_S·exp(ℓ_a) (3.5(c));
   the pitch, primitives, the continuation and (H3) (3.6(a)–(d)).
4. **Layer 4, kernel facts (filed §7; 4.7).** Θ_S and the cumulative mass cmass_S under the count P, the
   bounds (KF1)–(KF2), the cleared identity under the hypothesis (Ξ), (KF3) and (H1) (4.7(a)–(f)).
5. **Layer 5, the tests (filed §8; 5.8).** The statement Tests (5.8(a), a definition), Frobenius angles of
   an environment (5.8(b)), and the closing implication (5.8(c), G-target H4 below).

The filed order is one the dependencies allow: §2 needs §1(c); §3(f) needs §3(b)–(e); §4 needs §§2–3; §6
and §7 need §5; §8 needs §§4, 6, 7. Layers 1–2 (towards (H2)) and Layers 3–4 (towards (H3), (H1)) are
independent of each other, and the design may keep the filed order or put Layers 3–4 first; the layer
names are mathematical and stay.

**Boundaries.** Not planned here, cited instead: everything Part I owns (Notation of the filing); tent
sums of Dirichlet series, the tent kernel, the transform of a tent sum and holomorphy from polynomial
growth (ZerosOfEllipticLFunctions 3.1–3.3, C3); the exponential and asymmetric Laplace laws
(StandardDistributions §§1.5, 10.14, C4); the count P(1/2) and the radial bound with the joint statements
(RankAndOrderOfVanishing 4.1, 5.1, 5.3); environments, angles, flips and the existence statement
(EllipticCurveEnvironments 4.13–4.14); local factors, niceness and the environment of a curve
(EllipticCurveEnvironmentsPartIII 4.15–4.17); the completed zeta function of ℚ (PressureLawsAndTaggedPackets
3.4, 3.6, comparison only, C6). Not in this roadmap at all, as filed: a proof of Tests; a proof of P; the
construction of the Lean's ξ and ρ; the content of item [36] of the manuscript's bibliography.

**Conventions binding the design.**

- **C1. Ids.** Section k.n has k the layer and n the filed § number; clause letters are the filed ones.
  So filed §1(a)–(c) are 1.1(a)–(c), §2(a)–(d) are 1.2(a)–(d), §3(a)–(f) are 2.3(a)–(f), §4(a)–(c) are
  2.4(a)–(c), §5(a)–(c) are 3.5(a)–(c), §6(a)–(d) are 3.6(a)–(d), §7(a)–(f) are 4.7(a)–(f), §8(a)–(b) are
  5.8(a)–(b). The headlines are (H1) 4.7(f), (H2) 2.4(c), (H3) 3.6(d) and Tests 5.8(a), the filed
  locators read in this numbering. New clauses take the next free letter of their section (G1–G4, H4).
  This is the convention of the family's other parts in the elliptic programme (minor id = filed §), and
  it keeps the Part I filing's locators "Part II §4(c), §6(d), §7(f), §8(a)" readable.
- **C2. Part I ids.** Cite Part I at the ids its brief fixes (filed §n(x) → n.k, k the position of the
  letter): the filing's Part I §§1(a), 1(b), 1(d), 1(f), 2(e), 2(f), 3(c), 3(f), 3(g), 4(d), 4(e) are Part I
  1.1, 1.2, 1.4, 1.6, 2.5, 2.6, 3.3, 3.6, 3.7, 4.4, 4.5. Part I has no pull request yet: until it has one,
  these citations take the bare form the package stage requires for board-only suppliers.
- **C3. Tent sums are imported (Part I G5).** k_S[f] = T_ω[a_f] with a_f(p^e) = log p·p^(−e/2)·f(p, e) for
  p ∈ S, e ≤ 2, and 0 elsewhere; the tent moment tm is the tent kernel K_ω of ZerosOfEllipticLFunctions 3.1,
  τ = K_ω(1/2), ω² = K_ω(0). So, in 3.5(a): the transform of a translated tent, the evaluations of tm, its
  positivity on ℝ and its nonvanishing on Re s > 0 (zeros only on the imaginary axis) are citations of 3.1;
  the transform of a tent sum in 3.5(b) is ZerosOfEllipticLFunctions 3.2 (one-sided form: a(1) = 0 and
  ω ≤ log 2 hold) read through the identity; holomorphy of L f on Re s > 0 for f continuous and polynomially
  bounded is Tau Ceti `TauCeti.differentiableOn_of_hasLaplace_re_gt` with ZerosOfEllipticLFunctions 3.3,
  which also gives the holomorphy of L K_S,θ/tm on Re s > 0 used in 3.6(a)–(c). Only the prime-power facts
  are proved here: tables, lo/hi, the convergence of the hi-series on Re s > −1/10, the Euler product over
  S. The filing's own term-by-term route stays as the Lean's route. If ZerosOfEllipticLFunctions is not
  merged when the design is written, keep the identity as a Check, as Part I's brief does.
- **C4. Exponential laws are imported.** Exp_t is Mathlib's `ProbabilityTheory.expMeasure (1/t)`
  (StandardDistributions §1.5), not a new definition; the mgf and memorylessness are §1.5's
  (`TauCeti.Probability.mgf_id_expMeasure`, `TauCeti.Probability.map_sub_cond_expMeasure`), the law of a
  difference is §10.14's (`TauCeti.Probability.asymmetricLaplaceMeasure_eq_map`). The distance formula
  (the fold at 0) is this roadmap's statement.
- **C5. Series are Mathlib's.** A_a and ℓ_a are Mathlib `LSeries` of the coefficient functions the filing
  gives, at s + 1/2, with `LSeries_hasDerivAt` for ℓ_a′ = −A_a.
- **C6. The pair (Ξ).** 4.7(f) keeps the abstract hypothesis (Ξ) as filed. Its route to (H1) takes the
  Mathlib pair ρ = 1, ξ = `DirichletCharacter.LFunctionTrivChar₁` at level 1, which needs only Mathlib and
  `TauCeti.riemannZeta_lt_zero` (filed "On (Ξ)", checked in the report). The Lean's pair (ξ_ℚ of
  PressureLawsAndTaggedPackets 3.4 with the closed form of 3.6(a) and no real zero 3.6(e)) is a comparison.
- **C7. (KF1) is Part I's (Part I G1).** Part I's brief proves (KF1) for every S ⊆ 𝒫 by Chebyshev's bound:
  mass_S(d) ≤ (log 4)(e^(3/2) + e)·e^(d/2). So 4.7(d) is a citation of Part I 1.2 (G1), the filed route a
  comparison, and the content of (H1) is (KF2) and (KF3).
- **C8. Stale family citations.** The filing cites its siblings' board filings. Translate:

| filed | id in the sibling as it now stands |
| --- | --- |
| ZerosOfEllipticLFunctions §1(a), §1(c) | 1.1 and 1.3 (b(p^j) = 2cos(jθ_p) at good p); the Euler product on Re s > 3/2 is RankAndOrderOfVanishing 2.1, the logarithmic derivative ZerosOfEllipticLFunctions 1.2 (#7622) |
| ZerosOfEllipticLFunctions §4, §4(a) | 3.1 (tents, tent kernel K_h) and 3.2 (the transform) |
| ZerosOfEllipticLFunctions §4(b) | 3.3 (holomorphy from subexponential growth); 4.2 for the elliptic use |
| ZerosOfEllipticLFunctions §7 | no counterpart at #7622 (rank side out of scope): prose only |
| RankAndOrderOfVanishing, Notation | Conventions, "Euler products and L-functions" (#7620) |
| RankAndOrderOfVanishing §5 | 4.1, the statement P(1/2) in its logarithmic form |
| RankAndOrderOfVanishing §6(a) | 5.1 (Rad(E), whose clauses are the filed item (iii)) and 5.3 (the arithmetic joint statement) |
| RankAndOrderOfVanishing §6(b) | 5.1(a) (Rad(E) gives RB(E) and ZF(E)) |
| PressureLawsAndTaggedPackets §11(a), §11(b) | 3.4 (ξ_K entire) and 3.6(a), (e) (closed form at ℚ, no real zero) (#7656) |
| EllipticCurveEnvironments §13(c), §14(a), §14(d) | 4.13(c), 4.14(a), 4.14(d) (#9292); matching is 4.14(b) |
| EllipticCurveEnvironmentsPartIII §§15, 16, 16(a), 16(b), 17(c) | 4.15(c), 4.16, 4.16(a), 4.16(b), 4.17(c) (accepted board design) |
| EllipticCurveEnvironmentsPartV §3(d) | 3.3(d) (board target, triaged; its G3 = 3.3(e)) |

**Statuses.** Keep the filed statuses and the rule that every statement is proved in the collection's Lean
"by the repository's own account" with nothing built; manuscript statements without a formal counterpart
stay introduced by "the manuscript states".

**Locators.** Cite the formal library by folder, file and declaration name. The filed `File.lean:N` line
numbers were all checked (report) and must not appear in the README.

## Final targets

Notation is the filing's and Part I's: 𝒫 the primes; S ⊆ 𝒫 is cofinite if 𝒫 ∖ S is finite and *small* if
Σ_(p∈S) 1/p < ∞; a Frobenius angle at p is Part I 3.3's (p > 4, θ ∈ [0, π], 2√p·cos θ ∈ ℤ); k_S[f],
mass_S, τ, Z_S, K_S,θ, polynomially bounded, L f, (KF1)–(KF3) and radial scores are Part I 1.1–1.2;
mixed-polynomial is Part I 2.5; CS, CL, CB, LB, CT, θ^χ are Part I 3.6; SB, LawB are Part I 4.4–4.5.

**Headlines and the definition, as filed.**

1. **(H1), 4.7(f)(4).** Assume P: some C > 0 has |W(x) − e^x| ≤ C·e^(x/2)(1 + x)² for all x ≥ 0, with
   W(x) = Σ_(log p ≤ x) log p (RankAndOrderOfVanishing 4.1 at σ = 1/2). Then (KF1)–(KF3) hold for every
   cofinite S. T1 given P. With the pieces: 4.7(c) |cmass_S(x) − 2e^(x/2)| ≤ C(1 + max(x, 0))³;
   4.7(e) |Z_S(x)| ≤ (16A + τ)(1 + x)³ for x ≥ 0; 4.7(f)(2) the cleared identity den·L Z_S = rhs_S on
   Re s > 0 for cofinite S with Z_S polynomially bounded, given (Ξ); 4.7(f)(3) (KF3) from it.
   (OAI26lib `Analytic/HW/Scalar.lean`, `kernelFacts`, `cleared`, `lap_bounded`; `Analytic/HW/Mass.lean`,
   `mass_est`, `z_poly`.)
2. **(H2), 2.4(c).** Let S be cofinite, θ_p a Frobenius angle at every p ∈ S, the kernel facts hold for S,
   and CT(S, θ, χ, r). Then θ^χ has radial scores of order r on S. T1. (`Window/End/Large.lean`,
   `CellTests.radial`.)
3. **(H3), 3.6(d).** Let S be cofinite, θ have radial scores of order r on S, and E over ℚ be nice at every
   p ∈ S with angle θ_p (EllipticCurveEnvironmentsPartIII 4.16(b)). Then some R : ℂ → ℂ has the Euler
   product of E (RankAndOrderOfVanishing, Conventions), is complex differentiable and nonzero at every s with
   Re s > 1, and for every real c < r, c < x·Re(R′(1 + x)/R(1 + x)) for all small x > 0. T1.
   (`Analytic/HW/Continue.lean`, `continued_scores`.)
4. **Tests, 5.8(a).** The definition as filed: for every environment e (EllipticCurveEnvironments 4.13(c)),
   every r ∈ ℕ with r = 0 or (r = r_e and e untwisted, 4.14(a)), and every cofinite S₀, some cofinite
   S ⊆ S₀ has CT(S, θ(e), fl(e), r). Definition, no status. (`Analytic/HW.lean`, `Tests`.)

**H4, the closing implication, 5.8(c) (numbered here; the filing leaves it unnumbered).** Assume P, the
existence statement of EllipticCurveEnvironments 4.14(d) and Tests. Then every elliptic curve E over ℚ
satisfies RB(E), ZF(E) and Rad(E) of RankAndOrderOfVanishing 5.1; that is, the existence statement and
Tests imply the arithmetic joint statement of RankAndOrderOfVanishing 5.3. T1, with the filed route: G3
below reduces Rad(E) to one continuation per r ≤ rk(E); EllipticCurveEnvironmentsPartIII 4.17(c) gives the
environment; 5.8(b) the Frobenius angles on S₀ = {p > 4 outside the exceptional set}; Tests the cofinite S;
(H1), (H2), (H3); and RankAndOrderOfVanishing 5.1(a) for RB and ZF. (`Analytic/HW.lean`,
`arithmetic_of_window`.) Why numbered: RankAndOrderOfVanishing names this file only as a locator of 5.3
and states no implication from cell tests (it cannot: it precedes this roadmap), and no other roadmap owns
it; it is the roadmap's end and is proved in the Lean. EllipticCurveEnvironmentsPartV 3.3(d) proves the
existence statement (with no hypothesis in its G3, 3.3(e)); that roadmap has no merge-order line, so the
existence statement stays a hypothesis here, as in the Lean, and Part V is named in prose.

**General forms** (each a final target beside the filed one, which stays as filed):

- **G1. The pair of primes for every set of divergent reciprocal sum, 1.1(d) and 1.2(e).** Let S ⊆ 𝒫 with
  Σ_(p∈S) 1/p = ∞ and θ_p a Frobenius angle at every p ∈ S. Then the conclusion of 1.1(c) holds, and so
  does 1.2(a) (gaps) for such S. Route: the filed route uses cofiniteness only to find p, q ∈ S ∖ V with
  log > T₀ for a small V (a finite union of the small sets of 1.1(b), over the k ∈ F with k₂ odd); if S is
  not small, S ∖ V is not small, hence unbounded. The Lean's filter `abundant` (`Window/Echo/Sparse.lean`)
  is exactly "complement small". Sets of primes of positive Dirichlet density are examples.
- **G2. Continuation from a polynomially bounded angular kernel, 3.6(e).** Let S be cofinite, E nice at
  every p ∈ S with angle θ_p, and K_S,θ polynomially bounded. Then the conclusion of 3.6(c) holds: some R
  with the Euler product of E, differentiable and nonzero on Re s > 1, with
  R′(1 + s)/R(1 + s) = bad_S′(1 + s)/bad_S(1 + s) − ϖ(s) for Re s > 0. Route: as filed; the Lean's
  `continued_pitch` (`Analytic/HW/Continue.lean`) reads only the polynomial bound `poly_K` of the radial
  scores. Compare ZerosOfEllipticLFunctions 4.2, which reaches the zero-free half-plane from an integrable
  tent sum through a completion of L(E, s); G2 needs no completion.
- **G3. Uniqueness of continuations and the reduction of Rad(E), 3.6(f).** Two continuations for E (Euler
  product of E, differentiable on Re s > 1) agree on Re s > 1; the estimate of order r passes from one to
  the other; hence Rad(E) holds exactly when for every r ∈ ℕ with r ≤ rk(E) some continuation without
  zeros on Re s > 1 has the estimate of order r. T1: HasProd is unique on Re s > 3/2, and Mathlib
  `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq` on the connected half-plane. RankAndOrderOfVanishing
  does not state this reduction (searched); the Lean has it (`Analytic/HW/Radial.lean`, `Continued.eq`,
  `Estimate.transfer`, `radial_iff_separate`).
- **G4. The kernel facts outright, 4.7(g).** RankAndOrderOfVanishing 4.1(c) states P(1/2) as a consequence
  of the Riemann hypothesis, which GeneralizedRiemannHypothesisFromWindowBounds §5.2 (on main) records as a
  theorem of a formal development. With it, (KF1)–(KF3) hold for every cofinite S with no hypothesis, and
  H4 needs only the existence statement and Tests. Its status is the status of RankAndOrderOfVanishing
  4.1(c); the filed form "given P" stays the headline, matching the Lean.

**The other filed items** are the API these need and stay as filed with their statuses: 1.1(b), 1.2(a)–(d),
2.3(a)–(f), 2.4(a)–(b), 3.5(a)–(c), 3.6(a)–(c), 4.7(a)–(f), 5.8(b), read through C3–C7 where those make an
item a citation.

**Suggested.lean.** Statable at the pins with simple definitions (Frobenius angle, small sets, tent sums
over prime powers as finite sums, radial scores, Laplace integrals, P via `Chebyshev.theta` or the sum over
primes, Euler products via `HasProd` of Mathlib's `WeierstrassCurve.localPolynomial` at ℚ_p, niceness):
1.1(b)–(d), the distance formula of 2.3(a), 3.5(c), (H3) with G2, (H1). Not simply statable: (H2) and H4
and Tests (they need Part I's cell tests and the environments of EllipticCurveEnvironments, both large);
the README keeps them in prose with their Lean locators. The torus case 1.1(a) belongs to the
LocallyCompactAbelianGroups addition, not to this file.

## Suppliers

**Merge order.** After its base (Part I, no line yet) and after EllipticCurveEnvironmentsPartIII (ORDER
639), the latest supplier with a line; RankAndOrderOfVanishing (61), PressureLawsAndTaggedPackets (62),
EllipticCurveEnvironments (93) and ZerosOfEllipticLFunctions (619) come earlier.

**Base.** AnalyticRankFromPrimeSums (Part I), at the ids of C2: 1.1–1.2 (tent sums, kernel facts, radial
scores, with G1 and G5 of its brief), 1.4 (polynomial growth), 1.6 (palettes), 2.5–2.6 (mixed kernels, from
eventual bounds, transfer), 3.3 (Frobenius angles with relations), 3.6–3.7 (cell tests, Lipschitz bounds),
4.4–4.5 (lift to laws, LB ⇒ SB).

**Addition asked by the filing: LocallyCompactAbelianGroups §3.3 (Compact monothetic groups, on main).**
Searched by object (report): §3.3 states only density of ⟨a⟩ ⇔ injectivity of χ ↦ χ(a), Kronecker's theorem
and monothetic criteria; §1.2 the bi-annihilator theorem; nothing on main, in an open pull request, in the
board packages, in Tau Ceti or in Mathlib states the uniform form. So the whole statement is the addition,
written in §3.3's notation, with two clauses:

- (i) *The torus.* For a finite set d and ε > 0 there is a finite F ⊆ ℤ^d such that for all x, y in
  (ℝ/ℤ)^d (sup metric; Mathlib `UnitAddTorus d`, characters `UnitAddTorus.mFourier n`): if χ_n(y) = 1 for every n ∈ F
  with χ_n(x) = 1, then dist(k·x, y) < ε for some k ∈ ℤ. Route: the filed three steps (characters, then
  continuous functions through Mathlib `UnitAddTorus.span_mFourier_closure_eq_top`, then a finite cover). This is filed
  1.1(a), which this roadmap cites.
- (ii) *Compact groups.* For a compact Hausdorff commutative group K and a neighbourhood U of 1 there is a
  finite set F of continuous characters such that for all a, b ∈ K: if χ(b) = 1 for every χ ∈ F with
  χ(a) = 1, then a^k·b⁻¹ ∈ U for some k ∈ ℤ, and for arbitrarily large k ∈ ℕ. Route as filed: a Bohr
  neighbourhood {z : |χ_j(z) − 1| < δ for all j} inside U (point separation and the neighbourhood base of
  VonNeumannAlgebras Layer 11, V11.DoubleDualEmbedding: compact sets of the discrete dual are finite),
  reduction to (i) through h = (h_1, …, h_m) : K → (ℝ/ℤ)^m, and Mathlib `mapClusterPt_self_zpow_atTop_pow`
  for large natural k.
- What it adds to §§1.2, 3.3: F depends on K and U only, not on a or b; for one a, the closure of ⟨a⟩ is
  the coannihilator of the characters trivial at a (§1.2), and Kronecker's theorem is the case where that
  closure is K. Comparison: DiophantineApproximationAndTranscendence §0.4 and Tau Ceti
  `TauCeti.kronecker_approximation`, `TauCeti.kronecker_approximation_nat`.
- LocallyCompactAbelianGroups is changed by open pull requests #6810 and #7210; neither touches §§1.1,
  1.2 or 3.3.

**Roadmaps on main, cited.**
- LocallyCompactAbelianGroups §1.1 (characters of a torus), §1.2 (bi-annihilator), §3.3 (with the
  addition). Comparison only for 1.1(c).
- VonNeumannAlgebras Layer 11, V11.DoubleDualEmbedding (route of the addition).
- StandardDistributions §§1.5, 10.14 (C4); unchanged at the heads of #5447, #6810, #7877, #9330.
- DiophantineApproximationAndTranscendence §0.4: comparison only.
- GeneralizedRiemannHypothesisFromWindowBounds §5.2 (nested under RiemannHypothesisForDirichletLFunctions):
  only through RankAndOrderOfVanishing 4.1(c), for G4.

**Open roadmap pull requests, cited** (C8 for the filed ids):
- RankAndOrderOfVanishing (#7620): Conventions (Euler product of E, L-functions), 4.1 (P(σ), with (c)),
  5.1 (RB, ZF, Rad; 5.1(a)), 5.3 (arithmetic joint statement, H4).
- ZerosOfEllipticLFunctions (#7622): 3.1–3.3 (C3); 1.1, 1.3 and 4.2 comparison only.
- EllipticCurveEnvironments (#9292): 4.13(c) (environments), 4.14(a) (angles, flips, untwisted), 4.14(b)
  (matching), 4.14(d) (existence statement, hypothesis of H4).
- PressureLawsAndTaggedPackets (#7656): 3.4, 3.6(a), (e): comparison only (C6).

**Board design, accepted (ORDER 639, no content pull request):** EllipticCurveEnvironmentsPartIII 4.15(c)
(local factor L_p = 1/lp_E(p)(p^(−s)), lp_E(p) = RankAndOrderOfVanishing's P_p(E, T)), 4.16(a) (L_p analytic
and nonzero on Re s ≥ 1, so bad_S is), 4.16(b) (nice at p with angle θ), 4.17(c) (the environment of a
curve). Bare form until it has a pull request.

**Board target, comparison only:** EllipticCurveEnvironmentsPartV 3.3(d)–(e) (proof of the existence
statement), named in prose under H4.

**Tau Ceti (pinned), checked:** `TauCeti.kronecker_approximation`, `TauCeti.kronecker_approximation_nat`
(NumberTheory/DiophantineApproximation/Kronecker.lean); `TauCeti.HasLaplace`,
`TauCeti.differentiableOn_of_hasLaplace_re_gt` (Analysis/LaplaceTransform/Basic.lean);
`TauCeti.Contour.isExactOn_of_starConvex` (Analysis/Contour/Primitive.lean, which also has
`exists_differentiableOn_eqOn_exp_comp_of_isExactOn`, a holomorphic logarithm from a primitive, worth
citing in 3.6(c)); `TauCeti.riemannZeta_lt_zero` (NumberTheory/LSeries/RiemannZeta/Basic.lean);
`TauCeti.Probability.mgf_id_expMeasure`, `TauCeti.Probability.map_sub_cond_expMeasure`
(Probability/Distributions/Exponential/Basic.lean); `TauCeti.Probability.asymmetricLaplaceMeasure_eq_map`
(Probability/Distributions/AsymmetricLaplace/Basic.lean).

**Mathlib (pinned), checked:** `UnitAddTorus`, `UnitAddTorus.mFourier`, `UnitAddTorus.span_mFourier_closure_eq_top`;
`mapClusterPt_self_zpow_atTop_pow`; `Nat.Primes.not_summable_one_div`; `exists_hasDerivAt_eq_zero`;
`ProbabilityTheory.expMeasure`; `LSeries`, `LSeries_hasDerivAt`; `HasProd`; `logDeriv`;
`Complex.hasSum_taylorSeries_neg_log`; `DifferentiableOn.isExactOn_ball`;
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`; `riemannZeta`, `DirichletCharacter.LFunctionTrivChar₁`
(an abbreviation), `DirichletCharacter.LFunction_modOne_eq`, `DirichletCharacter.differentiable_LFunctionTrivChar₁`,
`riemannZeta_ne_zero_of_one_le_re`, `ArithmeticFunction.LSeries_vonMangoldt_eq_deriv_riemannZeta_div`,
`tsum_eq_tsum_primes_of_support_subset_prime_powers` (the additive form of
`tprod_eq_tprod_primes_of_mulSupport_subset_prime_powers`); `Chebyshev.theta`.

## Consumers

- No board target or design cites this part (issue search on the name). CalibrationOfShiftedHeight
  (#46787) and QuadraticDistanceLattices (design #47316) cite Part I only.
- In prose, earlier in the merge order: RankAndOrderOfVanishing 5.3 (the arithmetic joint statement, which
  H4 derives from Tests and the existence statement) and its Layer 6 (the rank equality from the joint
  statements); EllipticCurveEnvironments 4.14 (its remark that the collection's proof of 5.3 takes the
  existence statement as a hypothesis is H4); ZerosOfEllipticLFunctions (its rank side, out of its scope).
- Part I's Scope describes (H1)–(H3) as this part's.

## Sources

- **OAI26BSD (M1).** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition; repository openai/math, commit 25d68c0;
  Apache-2.0, author-page, certified (same key as Part I, RankAndOrderOfVanishing, ZerosOfEllipticLFunctions).
  Printed pages equal page positions: the sentence on supersingular primes and Definition 2.5 (p. 15),
  Theorem 2.8 (p. 17), §2.5 with (2.9) (p. 20), the proof of Theorem 1.2 (p. 21). Bibliography items [15]
  (Elkies, Invent. Math. 89 (1987)) and [36] (the companion preprint) are named as printed (pp. 894, 895)
  and not consulted; both serve manuscript comparisons only, so no text is requested.
- **OAI26lib.** The formal library at the same commit, folder `lean/OAI/NumberTheory/RankCircuits`: the 21
  files the filing restates and the 9 it opens for definitions; cited by path and declaration. Apache-2.0,
  author-page, certified (the manifest's fetched file is `Analytic/HW.lean`). Machine-written, unrefereed,
  consulted as text.
- No book or paper is needed: the addition's route and the general forms are written here from Mathlib and
  the tree.
- Both entries are in `packages/AnalyticRankFromPrimeSumsPartII/sources.toml` (`sources check`: 0
  problems). No text is missing; no `needs-references.toml` was written.

## Risks

- **Base not yet designed.** Part I's design job is blocked and Part I has no merge-order line. Part II's
  design cites Part I at the ids of C2 in bare form and must follow any renumbering Part I's design makes;
  Part I's brief already fixes the map.
- **Suppliers still in pull requests or on the board.** RankAndOrderOfVanishing, ZerosOfEllipticLFunctions,
  EllipticCurveEnvironments (open pull requests, accepted for the merge order), EllipticCurveEnvironmentsPartIII
  (accepted board design). C8 gives their current ids; a renumbering upstream moves them.
- **The LocallyCompactAbelianGroups addition** is a supplier change to a roadmap on main; it needs only
  Mathlib and VonNeumannAlgebras Layer 11, which that roadmap already cites.
- **Unrefereed machine-written source.** Statuses are the repository's account. The triage recomputed the
  routes and constants of 1.1(b)–(c), 2.3(a), (c), (f), 3.5(b)–(c), 3.6(d), 4.7(a)–(f) and the Mathlib
  path of (Ξ) (report) and found no error; the design rechecks every constant it states.
- **G4's status.** It inherits RankAndOrderOfVanishing 4.1(c), which rests on a roadmap that records the
  Riemann hypothesis as a theorem of a formal development; keep the filed "given P" forms as the headlines.
- **Scope question.** Cell tests, LargeBounds, hot palettes and Tests are route-specific objects of one
  development, stated because they carry (H2) and H4; a maintainer ruled such objects in scope for the
  family (Part I's brief).
- **Homonyms to flag in the README's conventions:** P (the count of primes; the filing renames Part I's
  palette Q); θ (angle families; Chebyshev's θ is written W); L f (Laplace transform) beside L-functions
  and the local factors L_p; "small" (convergent reciprocal sum) beside the small sections of other
  roadmaps; "cut", "profiles", "score", "pitch", "table", "hot", "nice", "environment" and "Tests" as the
  collection's own names; τ (Part I's tent moment) beside ZerosOfEllipticLFunctions' τ_h.
