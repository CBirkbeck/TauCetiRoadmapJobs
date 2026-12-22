Verdict: part-ii
Name: EllipticCurveEnvironmentsPartII
Base: EllipticCurveEnvironments
Owner: none

# Elliptic curve environments, Part II: the addition law and theta sections of a theta model, discs and good primes, quadratic functions, the metric at every place of ℂ with its existence over every theta model, and estimates on metrized theta models

Filed as board issue #42588. The filed text (`packages/EllipticCurveEnvironmentsPartII/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design to
the conventions C1–C9, the general target G1 and the additions A1–A2 below. The report
(`reports/TARGET-EllipticCurveEnvironmentsPartII.md`) records the searches, the checks of the filed
mathematics against the formal library and the manuscripts, and the consumer census.

## Scope

This is a Part II. The base, EllipticCurveEnvironments (Part I, board issue #41709, open design
DESIGN-EllipticCurveEnvironments with its triage file `packages/EllipticCurveEnvironments/target.md`),
stops at the definitions of theta data, theta sections S(d, z), theta models, places of ℂ and
metrized theta models (Part I §§1–11). It posits the metric datum of a metrized theta model
(Part I §11(c)) and never constructs it. This part continues in the same direction. It develops
the calculus of the theta model that Part I defines, and it ends with the construction of that
metric datum over every theta model (filed §13, the headline). It owns:

- **Layer 1, the addition law and theta sections** (filed §§1–6).
  - §1: the addition law of σ and the sections X = σ²x and Y = σ³y. It also gives the
    duplication σ(2u) = −2y([u])σ(u)⁴ and Y² = X³ + AXσ⁴ + Bσ⁶.
  - §2: zeta sums, mild functions with a defect, and residues.
  - §3: regular and elliptic functions on subsets of ℝ² and T².
  - §4: finite dimension and sampling, with dim S(d, z) = d.
  - §5: the pencil trick in the collection's normalisation.
  - §6: the Weierstrass basis m_(d,i) of S(d, 0).
- **Layer 2, discs and quadratic functions** (filed §§7–8), with the general target G1.
  - §7: the disc function ρ_w at every place of ℂ, with its ultrametric and chord estimates
    at the places over primes, and good primes.
  - §8: quadratic functions on abelian groups, and the doubling limit with a one-sided bound.
- **Layer 3, metrics at a place and their existence** (filed §§9–13).
  - §9: the predicate "metric at w with constant C".
  - §10: the metric at a place over a prime, built from the raw metric log(|σ|/ρ) by the
    one-sided doubling limit, with constant |Δ|².
  - §11: the transport of σ across automorphisms of ℂ, with its ratio and bicharacter, and
    the equivariance of the Fourier pairing χ_n.
  - §12: the archimedean metric from the gauge.
  - **§13, the headline.** Every theta model of Part I §10(c) underlies a metrized theta model
    of Part I §11(c), with no hypothesis.
- **Layer 4, estimates** (filed §§14–15).
  - §14: the estimates every metrized theta model satisfies at every place (slack s_w).
  - §15: weights W(d, z, x) and the factorisation of |f|_w/W for theta sections.
- **A closing subsection** (filed §16) on what the manuscripts M1 and M2 state for the same objects.

Boundaries:

- **Not here: Part I.** Theta data, σ, ψ_z, x, y, ζ, S(d, z), division and factorisation, the
  coordinates and slope m, theta models, places of ℂ, good primes and the structure of a metrized
  theta model are Part I §§1–11. They are cited by Part I's ids (Part I C1) and never restated.
- **Not here: the laws a base asks of its metric** (Part I §12: values on seed points, auxiliary
  and bad primes). §13 does not supply them. Nor is the existence statement of environments
  (Part I §14(d)) proved here.
- **Not here: Part III.** Part III takes over from here: the local parameter and the comparison of
  ρ_w with x/y (its §1(a)), torsion distances (its §1(g)), and the Cauchy estimates (its §§2–4).
  Nothing here uses Part III. Filed §16 mentions these sections only in prose (C4).
- **Not here: absolute values of integers at places, and loss_w.** They are
  LocalDifferentsThroughEmbeddings §10.
- **Not here: the general theories that this part specialises.**
  - Weierstrass's σ with its addition and duplication laws is Tau Ceti.
  - Theta spaces of a lattice and their dimension are the ShortGRH roadmaps and Tau Ceti.
  - Hermite's decomposition of elliptic functions is EllipticFunctionsLiouvilleTheory §3.1.
  - The formal group and the kernel of reduction are EllipticCurves §§1.10, 4.2.
  - Tate's limit, canonical point metrics and Néron functions are
    HeightsRationalPointsAndObstructions §§0.18, 0.23–0.24.
  - The base-point-free pencil trick belongs to CanonicalModelsAndGonality §3.7.

  The two general statements the filing asks for are written into their homes as additions A1–A2.
  Everything else is cited (C3).

Consolidation. Every open target and design on the board was compared by object (report). The
objects were theta sections on ℝ², X and Y, zeta sums, the disc function, the raw metric, the
doubling correction, metrics at a place, transport ratios, slack, weights, quadratic functions
with a one-sided doubling limit, and the pencil trick. No open target or design plans any of them.
The board targets that name them are consumers: Part III (#42589), EllipticCurveTorsorPoints
I, III, IV and V, and AmbientAbelianVarieties III, which uses §8(a) only. A target that cites this
part is not an overlap, so nothing is merged.

### Conventions (binding on the design)

- **C1, section ids.** Keep the filed numbering, with the filed § number as the minor id:
  - Layer 1: 1.1–1.6;
  - Layer 2: 2.7, 2.7a (G1), 2.8;
  - Layer 3: 3.9–3.13;
  - Layer 4: 4.14–4.15.
  - Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the
    section whose minor id is n.
  - Filed §16 is a closing subsection, not a `### k.n` target.
  - Consumers already cite filed letters (Consumers below), so no filed id or clause letter may
    move. An addition goes into a new suffixed id or a new last clause, never between filed
    clauses.
  - Part I is cited by its own ids (Part I C1: 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.14, with
    2.5a and 3.9e), written "Part I §n(x)" as filed.
- **C2, citations of the sources.**
  - M1 is OAI26BSD and M2 is OAI26TSF, cited by printed number and page (checked against the PDFs,
    report):
    - M1 §3.2 (p. 24); Definitions 3.4–3.6 and Theorem 3.7 with items (i)–(iv) (p. 25);
      §3.2.2 (p. 26), §3.2.3 (p. 27) and §3.2.4 (p. 28);
    - M2 §2.2 and Definition 2.7 (p. 20); Definition 2.9 (p. 22).
  - Never cite lines of build/main.tex, which the filing does.
  - The formal library is OAI26lib, cited by file path and declaration name, never by line.
    Every filed "File.lean:a–b" range becomes the declaration names the filing lists beside it.
    The headline is `Model.exists_geo` (EC/MetricExists.lean).
  - The manuscripts are a comparison only (§16), never a route input.
- **C3, citations of the suppliers.** Where a filed citation names a roadmap section for a fact that
  the pinned Tau Ceti or Mathlib states as a declaration, cite the declaration and keep the
  section as the plan's owner. Every declaration below was opened at the pin (report).
  - **§1.**
    - The lattice σ (ModularCurvesPartII §1.4a) is Tau Ceti `PeriodPair.weierstrassSigma`.
    - σ′/σ = ζ off the lattice (filed: SpecialFunctionsLame §5.1) is Tau Ceti
      `PeriodPair.logDeriv_weierstrassSigma`.
    - The addition law (filed: ThetaFunctionsAndUnitsOfCMLattices §6.1(c), with §1.2(d) the
      reduced form) is Tau Ceti `PeriodPair.weierstrassSigma_add_mul_weierstrassSigma_sub`.
    - The duplication law (TFUCM §1.2(e), §6.1(c)) is Tau Ceti `PeriodPair.weierstrassSigma_two_mul`.
    - The reduced forms are `PeriodPair.reducedSigma_add_mul_reducedSigma_sub` and
      `PeriodPair.reducedSigma_two_mul`.
    - The remark in TFUCM §1.2 that the pins lack `weierstrassSigma` is out of date for the
      current pin. The design cites the declarations.
  - **§2 (e)–(f), comparison.** EllipticFunctionsLiouvilleTheory §3.1 (Hermite's decomposition).
    That section's decomposition theorem is a planned name: it is not in the pinned Tau Ceti.
    Only the predicate `PeriodPair.IsEllipticFunction` is there. Cite the section, not a
    declaration.
  - **§4 (c), comparison.**
    - Through Part I 2.5a (S(d, z) as a theta space of sΛ_τ): Tau Ceti
      `ZLattice.finrank_thetaSpace_nsmul_appellHumbertData` (dim Th_m = m) and
      `TauCeti.AppellHumbertData.IsPositive.finrank_thetaSpace_add_ofAddChar` (twisting by a
      unitary character keeps the dimension).
    - Owners: ThetaFunctionsAndUnitsOfCMLattices §1.2(a) and
      AbelianSchemesWithThetaStructuresAndTheirCohomology §1.2(c).
    - The filed route (Part I §7 only) stays the route.
  - **§5.** Mathlib `LinearMap.finrank_range_add_finrank_ker`. Addition A1 is the general form.
  - **§6 (b), comparison — correct the filed Compare line.** The filing says Tau Ceti has the
    monomials only as a basis of the coordinate ring, "without pole orders". The pin has more:
    - Tau Ceti `WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff`:
      for every elliptic Weierstrass curve over every field, L(n·O) consists of the p + qy with
      2 deg p ≤ n and 2 deg q + 3 ≤ n;
    - `WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity`: ℓ(n·O) = n for n ≥ 1.
    - These are the general form of §6(b). §6(b) is their statement in the collection's
      normalisation (m_(d,i)/σ^d = x^(a(i))y^(b(i)) off 0).
    - ModularCurves §1.3 stays as the second comparison.
  - **§7, comparison.**
    - EllipticCurves §§1.10, 4.2.
    - For a complete discretely valued field, Tau Ceti `WeierstrassCurve.formalPointFiltration`
      and `WeierstrassCurve.mem_formalPointFiltration_iff_valuation_xCoord` describe the
      subgroups {ρ ≤ |π|^k} by the valuation of x. G1 is the statement for every radius and
      every nonarchimedean absolute value.
  - **§8 (a).**
    - Tau Ceti `TauCeti.QuadraticMap.ofParallelogram` with `map_zero_of_parallelogram`,
      `map_neg_of_parallelogram`, `map_nsmul_of_parallelogram`, `map_zsmul_of_parallelogram`,
      `map_add_add_add_map_of_parallelogram` (the triple identity) and
      `polar_add_left_of_parallelogram`. All have the hypothesis `IsSMulRegular N 2`, which ℝ
      satisfies.
    - Mathlib `QuadraticMap.polar`.
    - Only the two clauses on elements of finite order are this part's own.
  - **§8 (b).**
    - Mathlib `tendsto_atTop_ciInf`.
    - Tau Ceti `TauCeti.tateLimit` with `tendsto_tateLimit`, `abs_tateLimit_sub_le`,
      `tateLimit_comp` and `tateLimit_unique` (HRPO §0.18).
    - The elliptic two-sided case is Tau Ceti
      `WeierstrassCurve.Affine.Point.canonicalHeight_parallelogram_law`: an approximate
      parallelogram law with bounded two-sided error, for the naive height.
    - Addition A2 is the general one-sided form.
  - **§11 (d), comparison.** Through Part I 1.3 (χ_n = e_n): Tau Ceti
    `WeierstrassCurve.weilPairing_torsionGaloisAction`, the Galois equivariance of the Weil pairing.
  - **§14, comparison.** HRPO §0.24, the elliptic Néron function ν_v with
    ν(2P) = 4ν(P) − log|ψ₂(P)|_v, as filed. No identification is used.
  - **Other Mathlib names the routes use.** `dslope`, `AbsoluteValue`, `PadicComplex`,
    `Module.finrank`, `Real.log` and `Real.exp`; `IsNonarchimedean` and
    `WeierstrassCurve.Affine.Point` for G1.
- **C4, direction of supply.**
  - The suppliers are:
    - Part I, an open design. It must precede this roadmap in the merge order.
    - LocalDifferentsThroughEmbeddings Part I §10, an open target (#42586, claimed). It must
      also precede this roadmap. It cites only Part I §11(a) of this family, so there is no cycle.
    - The roadmaps on main named under Suppliers, Mathlib and Tau Ceti.
  - No Needs line names a consumer.
  - Filed §16 names Part III §§1(a), 1(g), 2–4. These names stay in the prose of the closing
    subsection; they are not Needs entries.
  - Comparisons stay in Compare lines, not Needs:
    - ThetaFunctionsAndUnitsOfCMLattices §1.2 and AbelianSchemesWithThetaStructuresAndTheirCohomology
      §1.2 (§4);
    - SpecialFunctionsTheta §1.5 (§4);
    - EllipticFunctionsLiouvilleTheory §3.1 (§2);
    - ModularCurves §1.3 (§6);
    - EllipticCurves §§1.10, 4.2 (§7);
    - HRPO §§0.21, 0.24 (§§8, 14).
  - The Needs of §1 keep ModularCurvesPartII §1.4a, SpecialFunctionsLame §5.1 and
    ThetaFunctionsAndUnitsOfCMLattices §6.1(c), as filed, because the route of §1(a) uses them.
    Each comes with the declarations of C3.
- **C5, the additions.** Searched by object (report). Neither is a route input: §§5 and 8(b) are
  proved here by the filed routes, which are self-contained.
  - **A1, to CanonicalModelsAndGonality §3.7: the base-point-free pencil trick.**
    - §3.7 names the trick as a target of that section (its Needs line) but states it nowhere.
    - Tau Ceti has only the pencil 1, z in the range deg(A − (z)₀) ≥ 2g − 1:
      `TauCeti.riemannRochSpace_add_poles_eq_sup` and `TauCeti.mem_riemannRochSpace_add_poles_iff`.
      Cite them as that special case.
    - The whole filed statement is the addition: exactness of
      0 → L(E − D + B) → L(E)² → L(D + E) for s, t ∈ L(D) not both zero, with B the base divisor,
      and the genus-one corollary.
  - **A2, to HeightsRationalPointsAndObstructions §0.18: Tate's limit under an approximate upper
    parallelogram inequality.**
    - §0.18 has the limit, the two-sided bound and uniqueness, for a general self-map. It does not
      say that the limit along doubling is quadratic, nor give the one-sided bounds.
    - §0.19 gets quadraticity for line bundles through the cube theorem, not from an inequality.
    - The whole filed statement is the addition: −B ≤ f(2x) − 4f(x) ≤ 3A/2, the limit is
      quadratic, and f − B/3 ≤ q ≤ f + A/2.
  - Both filed routes were checked line by line (report).
  - **Fallback.** If a home declines its addition, state it here in a suffixed section
    (1.5a or 2.8a) with its filed route, citing the home's section as owner. Never state it twice.
- **C6, names.** The Conventions record each homonym once and keep the symbols distinct inside a
  section. Most urgent:
  - **β.** The bicharacter β of §11(c) and Part I's Hamel projection β. Rename §11's; the Hamel
    β runs through every statement (C9).
  - **Weights.** The weights i of d in §6 and the weight W(d, z, x) of §15.
  - **s.** The scale s of theta data, the sections s, t of §5, a subset s ⊆ T² in §3, the
    slack s_w of §14, and the iterates s_n of §8.
  - **A, B.** A = −g₂/4 and B = −g₃/4, against the constants A (§12(c)) and B (§8(b)).
  - **c.** The doubling correction c(P), the chart coordinate c(z), and constants.
  - **D.** The metric D(P) of §10(e) and the derivative D_(d,z).
  - **q.** The frame bicharacter q, the quadratic part q_w of a metric, and q_g.
  - **N.** N_w, the integer N of §13, and N in the classical normalisation of §4.
  - **m.** The slope m(P, Q), the monomial sections m_(d,i), and integers m.
  - **ζ.** ζ on T², Tau Ceti's Weierstrass ζ, and ζ′ = x(P + Q) in the route of §7.
  - **"residue".** §2(c) uses it; residues of meromorphic functions are another thing.
  - **"exact".** An exact point (§9(b)), exact constants (A1), exact sequences.
  - **"elliptic on s".** §3(b) defines it; Tau Ceti's `IsEllipticFunction` and Mathlib's
    `WeierstrassCurve.IsElliptic` are other things. Name Lean declarations so that they do not
    collide.
  - **"disc".** The disc function ρ_w, the discriminant Δ, and the coordinate discs of
    ArcsAndDiscsOnAmbientAbelianVarieties.
  - **"place" here and "world".** LocalDifferentsThroughEmbeddings calls a place of ℂ a world.
- **C7, statuses, as filed.**
  - §§1–15 are T1. §9 is definitions, with (a) and (d) T1 by the routes given.
  - G1 (2.7a) is T1 by the filed route of §7(b)–(c). That route uses only the chord identities,
    which hold for Mathlib's points over any field.
  - §16 has no status.
- **C8, the acceptance test.**
  - Suggested.lean imports Part I's Suggested.lean, as several roadmaps on main do for their
    suppliers. From it come theta data, S(d, z), theta models, places and the metrized theta
    model. Suggested.lean also imports the Mathlib and Tau Ceti modules it uses.
  - It states the T1 headlines with `sorry`:
    - 1.1(a), (e), (f);
    - 1.4(c);
    - 1.5;
    - 1.6(b);
    - 2.7a;
    - 2.8(b);
    - 3.10(e);
    - 3.11(c);
    - 3.12(g);
    - **3.13, the headline:** for every theta model E there is a metrized theta model whose
      underlying model is E;
    - 4.15(d).
  - The definitions they need are plain: X, Y, ρ_w, "metric at w", quadratic functions, the raw
    metric and the weight. There is no sorry'd data and no `set_option`.
- **C9, choices.** Every statement is stated for every Hamel projection β (Part I G3).
  - The library's β is one instance.
  - No filed route uses more of β than its defining property. §9(a) uses that φ(l, ·) takes
    root-of-unity values, which Part I §3(b) gives for every β.
  - The library's proof of §13 picks the metrics by `choose`. The statement is an existence
    statement, so nothing is chosen in a definition.

## Final targets

Each target is as filed (whole statement in `filed.md`, filed §), at the library declarations
named (OAI26lib, files under lean/OAI/NumberTheory/RankCircuits/EC).

**Layer 1 (filed §§1–6; EC/Addition, Zeta, Regular, RR, Weierstrass).**

- **1.1.** The addition law, for [u], [v] ≠ 0:
  σ(u + v)σ(u − v) = σ(u)²σ(v)²(x([v]) − x([u])).
  - X and Y, with their values at 0 and parity.
  - The identity σ(u + v)σ(u − v) = σ(u)²X(v) − X(u)σ(v)² for all u, v.
  - X ∈ S(2, 0) and Y ∈ S(3, 0).
  - σ(2u) = −2y([u])σ(u)⁴, and ε(2u) at 2-torsion.
  - Y² = X³ + AXσ⁴ + Bσ⁶.
  - T1 (C3).
- **1.2.** The tail and the zeta expansion. Mild functions with defect; f_ζ and residues; Leibniz
  for D_(d,z); the sections of S(2, a + b) from two residues (e), and the decomposition (f). T1.
- **1.3.** Regularity on sets and its calculus. Elliptic functions on s ⊆ T². The criterion (c).
  The elliptic functions x, y, ζ-differences and m(·, p). T1.
- **1.4.** Sampling.
  - (a) S(d, z) is finite-dimensional.
  - (b) For n ∈ ℕ, with [z] ≠ 0 when n = 0, sampling at points satisfying any generic property is
    bijective.
  - (c) dim S(d, z) = d for d ≥ 0, with [z] ≠ 0 when d = 0.
  - (d) The interpolation basis.
  - T1.
- **1.5.** The pencil trick. Let s, t ∈ S(d, z) have no common zero, with 0 < d ≤ e, and
  [w] ≠ [z] when e = d. Then S(e, w)² → S(d + e, z + w), (a, b) ↦ sa + tb, is onto. T1. Its
  general form is A1.
- **1.6.** The Weierstrass basis.
  - (a) m_(d,i) ∈ S(d, 0), with its values.
  - (b) For every d ∈ ℕ, c ↦ Σ_i c_i m_(d,i) is a linear bijection from ℂ^(weights of d) onto
    S(d, 0).
  - T1. The general form is Tau Ceti's (C3).

**Layer 2 (filed §§7–8; EC/Disk, Good, Quadratic).**

- **2.7.** The disc function ρ_w at every place of a theta model.
  - (a) Laws at every place.
  - (b) The ultrametric law at places over primes, with ρ_w(nP) ≤ ρ_w(P).
  - (c) The slope, distance and discriminant clauses.
  - (d) x is onto ℂ; Δ ≠ 0; at a good prime p, p ∤ Δ, |Δ|_w = 1, and Δ ≠ 0 in every field of
    characteristic p.
  - T1.
- **2.7a (G1).** The ultrametric law over every nonarchimedean valued field. T1. Statement below.
- **2.8.**
  - (a) Quadratic functions on an abelian group, with their laws. f vanishes on elements of
    finite order, and f(x + t) = f(x) for t of finite order.
  - (b) The one-sided doubling limit. Let f(0) = 0, let the upper parallelogram inequality hold,
    and let 4f(x) − B ≤ f(2x). Let "safe" be preserved by doubling, with f(2x) = 4f(x) for safe x.
    Then some quadratic q has f − B ≤ q ≤ f and q = f on safe x.
  - T1. Its general form is A2.

**Layer 3 (filed §§9–13; EC/MetricAt, FiniteMetric, Ratio, ArchMetric, MetricExists).**

- **3.9.** |σ(z)|_w depends only on [z]. Points exact at w. Metrics (q, d) at w with constant C,
  monotone in C. Definitions; (a) and (d) T1.
- **3.10.** At a place over a prime:
  - (a)–(b) the chordal bounds;
  - (c) the doubling correction c(P), with |Δ| ≤ c(P) ≤ 1, and c(P) = 1 when ρ(P) < 1;
  - (d) the raw metric R, with exp(R(2P) − 4R(P)) = c(P) and the upper parallelogram inequality;
  - (e) a metric at w with constant |Δ|² exists.
  - T1.
- **3.11.** For an automorphism g of ℂ: matched pairs and the transport ratio r.
  - (b) Its laws.
  - (c) The bicharacter r(x + y)/(r(x)r(y)) and r(nx) = r(x)^(n²).
  - (d) g(χ_n(P, Q)) = χ_n(g·P, g·Q).
  - T1.
- **3.12.** The archimedean metric.
  - N_∞(P) = log|γ(P, P)| is quadratic, and δ_∞ is continuous.
  - δ_∞ ≍ |P|.
  - The chord identity, and the x-bound.
  - (f) the transported quadratic q_g.
  - (g) One constant C serves every automorphism g of ℂ.
  - T1.
- **3.13 (headline).** For every theta model E (Part I §10(c)) there is a metrized theta model
  (Part I §11(c)) whose underlying theta model is E. There is no hypothesis and no class argument;
  this is the library's `Model.exists_geo`. With Part I §10(b)–(c), every (a, b) ∈ ℤ² with
  4a³ + 27b² ≠ 0 has a metrized theta model. T1.

**Layer 4 (filed §§14–15; EC/Metric, Weight).**

- **4.14.** On a metrized theta model, at every place:
  - (a) N_w is quadratic, and the laws of δ_w;
  - (b) standard places and the slack s_w;
  - (c) δ against ρ and max(1, |x|);
  - (d) the chord identity of δ, and |ψ_z(u)|_w;
  - (e) the bounds for a, b, x, y and the slope;
  - (f) the bounds for X, Y and σ against exp(N_w).
  - T1.
- **4.15.** The polar of N_w and the weight W(d, z, x), with its laws.
  - (c) |ψ_z(x)|_w/W(1, z, x).
  - (d) Factorisation: for f ∈ S(d, z) there are c ≥ 0 and P_1, …, P_k, with k = max(d, 0),
    such that |f(x)|_w/W(d, z, x) = c·∏_i δ_w([x] − P_i). If f ≠ 0, then c > 0 and d ∈ ℕ.
  - T1.

### General statement beside the filed ones (principle 3)

- **G1, the ultrametric disc law on the points of a short Weierstrass curve over any
  nonarchimedean valued field.** New target 2.7a, T1, beside the filed §7, which stays as filed.
  - Statement. Let K be a field and |·| an absolute value on K that is nonarchimedean (Mathlib
    `AbsoluteValue` with `IsNonarchimedean`). Let a, b ∈ K with |a|, |b| ≤ 1, and let W be the
    short Weierstrass curve y² = x³ + ax + b over K, with Mathlib's point group
    `WeierstrassCurve.Affine.Point`. No condition on the discriminant is needed for the clauses
    below. Put ρ(0) = 0 and ρ(P) = max(1, |x(P)|)^(−1/2) for P ≠ 0. Then:
    - (i) ρ(P + Q) ≤ max(ρ(P), ρ(Q)) and ρ(nP) ≤ ρ(P). Hence, for 0 ≤ r < 1, the sets
      {P : ρ(P) ≤ r} and {P : ρ(P) < r} are subgroups.
    - (ii) The identities and bounds of filed §7(b) hold.
    - (iii) The clauses of filed §7(c) hold for P, Q with ρ(P) = ρ(Q) = 1, with
      Δ = −16(4a³ + 27b²).
  - Why. The filed route of §7(b)–(c) uses only the chord identities (Part I §9(b)) and
    |a|, |b| ≤ 1. On Mathlib's points over any field, these identities hold whenever P, Q and
    P + Q are nonzero. So the filed proof is already this proof.
  - The filed §7(b)–(c) is the instance K = ℂ with the absolute value |g(·)|_p of a place g over
    p, transported through Part I 3.9e (T² ≅ Mathlib's points).
  - Comparison. For complete discretely valued K, with |π| the absolute value of a uniformiser,
    the subgroup {ρ ≤ |π|^k} is the k-th level of the formal filtration (C3, §7). The filed §7
    remark becomes the statement that each ball of every radius r < 1 is a subgroup. That is
    clause (i), stated here once.
  - Consumers that work with Mathlib's point types (EllipticCurveTorsorPoints, after Part I G2)
    cite 2.7a.

The general forms of the other filed statements are not new targets. They are already stated
(§§1, 4, 6: C3) or written into their homes (§§5, 8(b): A1, A2).

## Suppliers

On the board, earlier in the merge order (both must precede this roadmap):

- **EllipticCurveEnvironments** (Part I; DESIGN-EllipticCurveEnvironments, #43078, available; its
  triage fixed the ids that this part cites):
  - §§1, 3 (T², the norm, lifts P̃, Hamel projections, φ, χ_n);
  - §4 (θ, L, ℘ in the normalisation);
  - §§5–7 (theta data, σ, ψ_z, ε, μ, lead, C_(d,z), local expressions, D_(d,z), S(d, z),
    regularity, the calculus, division, gluing, factorisation, "generically");
  - 2.5a (G1 there);
  - §8 (x, y, ζ, A, B, m and the chord law);
  - §9 with 3.9e (G2 there);
  - §10 (theta models and the action of Aut ℂ);
  - §11 (places of ℂ, good primes, metrized theta models).
- **LocalDifferentsThroughEmbeddings** Part I §10 (TARGET, #42586, claimed): worlds = places of
  ℂ and their absolute values, |n|⁻¹ ≤ |n|_w ≤ |n| for nonzero integers n, |n|_w = 1 at a place
  over p iff p ∤ n, and loss_w. Its own triage may renumber the section. Cite it by object as well
  as by id.

On main (read at the content checkout's main, d6212b7; every section was opened and its content
checked):

- **ModularCurvesPartII** §1.4a: `latticeSigma`, its zeros, oddness and quasi-periods
  (Tau Ceti `PeriodPair.weierstrassSigma`).
- **SpecialFunctionsLame** §5.1: σ′/σ = ζ off the lattice (Tau Ceti
  `PeriodPair.logDeriv_weierstrassSigma`).
- **ShortGRH/ThetaFunctionsAndUnitsOfCMLattices**:
  - §1.2(a), (d), (e): dimension, addition and duplication;
  - §6.1(c): the classical forms for σ_W.
- **ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology** §1.2(c): Frobenius' dimension
  formula. Comparison for §4.
- **EllipticFunctionsLiouvilleTheory** §3.1: Hermite's decomposition. Comparison for §2.
- **SpecialFunctionsTheta** §1.5: theta functions of order N with characteristics. Comparison
  for §4.
- **ModularCurves** §1.3: the pole sheaves and Weierstrass coordinates. Comparison for §6.
- **EllipticCurves** §§1.10, 4.2: the formal group and the reduction filtration. Comparison for
  §7 and G1.
- **CanonicalModelsAndGonality** §3.7: Max Noether's theorem, whose Needs name the pencil trick
  as a target of that section. Addition A1.
- **HeightsRationalPointsAndObstructions**:
  - §0.18 (Tate's limit; addition A2);
  - §0.21 (the symmetric bilinear form; comparison for §8(a)'s polar);
  - §§0.23–0.24 (canonical point metrics and Néron functions; comparisons for §§10, 14).

Open pull requests (`roadmaps overlaps`, index of 2026-12-22):

- No open pull request changes CanonicalModelsAndGonality.
- Two change HeightsRationalPointsAndObstructions, #3027 and #7685. At both heads §0.18 is
  unchanged, and neither states the one-sided limit of A2.
- #4629 changes EllipticCurves; at its head §§1.10 and 4.2 keep their ids.
- #5447 changes ModularCurves; at its head §1.3 is unchanged.
- No open pull request changes ModularCurvesPartII, SpecialFunctionsLame,
  ThetaFunctionsAndUnitsOfCMLattices, AbelianSchemesWithThetaStructuresAndTheirCohomology,
  EllipticFunctionsLiouvilleTheory or SpecialFunctionsTheta.

Mathlib (pinned):

- `QuadraticMap.polar`;
- `tendsto_atTop_ciInf`;
- `dslope`;
- `Module.finrank` and `LinearMap.finrank_range_add_finrank_ker`;
- `AbsoluteValue`, `IsNonarchimedean` and `PadicComplex`;
- `WeierstrassCurve.Affine.Point`;
- `Real.log` and `Real.exp`;
- compactness of closed balls and of `AddCircle` products.

Tau Ceti (pinned): the declarations named in C3 and C5.

Additions requested: A1 (CanonicalModelsAndGonality §3.7) and A2 (HeightsRationalPointsAndObstructions
§0.18), as filed and as stated in C5. Nothing else is asked of a supplier.

## Consumers

Each consumer below cites this part by filed id (C1). All are board targets with no design yet;
their full texts were read (report).

- **EllipticCurveEnvironmentsPartIII** (#42589).
  - It cites §§1, 3, 6–9, 11, 13–15, with clauses §3(b), §6(b), §7(a), (b), (d), §8, and
    §15(b)–(d).
  - Its §17(c) takes Part I §14(d) as a hypothesis, over metrized theta models that §13
    provides.
- **EllipticCurveTorsorPoints** (#42643, #42645–#42647):
  - Part I cites §§7–8, 11, 13, 14, with §7(b)–(d), §8(a), §11(b), §14(c)–(d);
  - Part III cites §§1, 4–7, 11, 14–15, with §5, §11(a), §14(c)–(d);
  - Part IV cites §§7, 14, with §7(b), (d) and §14(c);
  - Part V cites §§7, 14.
- **AmbientAbelianVarietiesPartIII** (#42679): §8(a), quadratic functions on abelian groups.
- Indirectly, every consumer of the metrized theta models of Part I §11(c) can use §13 to know
  that one exists over each theta model.
- Not consumers: ArcsAndDiscsOnAmbientAbelianVarieties I–III. They cite Part III only.

## Sources

- **OAI26BSD** (M1): OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves
  over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Read from the authors' repository openai/math at commit 25d68c0, preprints folder, paper.pdf.
    Apache-2.0, licence class author-page, status certified.
  - Locators, checked against the printed pages: §3.2 (p. 24); Definitions 3.4–3.6 and Theorem 3.7
    (p. 25); §3.2.2 (p. 26); §3.2.3 (p. 27); §3.2.4 (p. 28).
  - For §16 only. Same key as in the Part I manifest.
- **OAI26TSF** (M2): OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Same repository and commit, paper.pdf. Apache-2.0, author-page, certified.
  - Locators, checked: §2.2 and Definition 2.7 (p. 20); Definition 2.9 (p. 22).
  - For §16 only. Same key as in the collection's other manifests.
- **OAI26lib**: the formal library in the same repository, lean/OAI/NumberTheory/RankCircuits/EC,
  at commit 25d68c0. Apache-2.0, author-page, certified.
  - Restated: Addition, Zeta, Regular, RR, Weierstrass, Disk, Good, Quadratic, MetricAt,
    FiniteMetric, Ratio, ArchMetric, MetricExists, Metric, Weight.
  - Located: World (LocalDifferentsThroughEmbeddings restates it).
  - All sixteen files were read through the sources service. Every declaration the filing names
    exists, and every filed range lies inside its file.
  - Cited by path and declaration (C2). Same key as in the Part I manifest.
- No other work is needed. The general theories come from roadmaps and libraries that carry their
  own sources. No text was missing, and no references request was written.

## Risks

- **Ordering on two open board items.**
  - Part I is an open design, and its Suggested.lean carries the structures that this part's
    acceptance test needs (C8).
  - LocalDifferentsThroughEmbeddings Part I is a claimed target.
  - This roadmap cannot merge before both. If LocalDifferentsThroughEmbeddings renumbers its
    §10, the Needs lines change; the objects are elementary (absolute values of integers at a
    place, loss_w = r or 1), and C4 cites them by object too.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. That its proofs
  are closed rests on the repository's own account. Every filed route is self-contained from
  Mathlib, Tau Ceti, Part I, LocalDifferentsThroughEmbeddings §10 and earlier sections. The
  report spot-checked the headline, §§4, 5, 8(b), 9(c), 10(e), 12(g) against the declarations
  and checked the inequality chains of §§8, 10, 12 and 14 by hand. Many steps of the library are
  closed by its own decision procedure for absolute-value inequalities, which displays no
  inequality. The filing writes every such inequality out; the design must keep them written.
- **Discontinuous objects.** σ, X, Y and theta sections live on ℝ² with a frame that involves the
  Hamel projection and the gauge. The disc function and the metrics live on T². Formal statements
  must use Part I's local-expression definitions exactly (Part I Risks).
- **Name collisions** are many (C6). An unrenamed β, s, q or D would make statements ambiguous.
- **The additions A1–A2** must be accepted by CanonicalModelsAndGonality and
  HeightsRationalPointsAndObstructions, or carried here under the fallback of C5. No route
  depends on them.
- **Id stability.** Part III and EllipticCurveTorsorPoints I, III, IV and V cite filed clause
  letters. Any renumbering breaks them (C1).
- **Scope of the headline.** §13 constructs only the metric datum of Part I §11(c). The laws a base
  asks of its metric (Part I §12) and the existence of environments (Part I §14(d)) stay open.
  The README must not suggest otherwise.
