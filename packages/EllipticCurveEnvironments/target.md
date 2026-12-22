Verdict: design
Name: EllipticCurveEnvironments
Base: none
Owner: none

# Elliptic curve environments, Part I: theta models of short integral elliptic curves on the real torus, their metrics at all places of ℂ, seed points with a Euclidean height, adequate fields of division points, environments and jobs, and the statement that environments exist

Filed as board issue #41709. The filed text (`packages/EllipticCurveEnvironments/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict. It binds the design
to the conventions C1–C8 and the general targets G1–G3 below. The report
(`reports/TARGET-EllipticCurveEnvironments.md`) records the searches, the checks of the filed
mathematics against the formal library and the manuscript, and the consumer census.

## Scope

This is a new roadmap. It is Part I of a three-part family. Parts II and III are their own board
targets (available, no triage file yet) and become Part II and Part III roadmaps on this base:

| Part | Roadmap | Board issue | Subject (filed) |
| --- | --- | --- | --- |
| I | this roadmap | #41709 | the torus and its pairings, theta data and theta sections, the theta model of a short integral curve, metrized theta models, bases, environments and jobs, the existence statement |
| II | EllipticCurveEnvironmentsPartII | #42588 | the addition law and theta sections of a theta model, discs and good primes, quadratic functions, the metric at every place, existence of a metrized theta model over every theta model (its §13) |
| III | EllipticCurveEnvironmentsPartIII | #42589 | the local parameter and torsion, sampling, Schwarz lemma, descent of fields, seed heights, short Weierstrass models with reduction and local factors, environments for every elliptic curve over ℚ given the existence statement (its §17(c)) |

The family restates the source collection's own presentation of an elliptic curve
y² = x³ + ax + b over ℤ (a, b ∈ ℤ, 4a³ + 27b² ≠ 0), the presentation through which such a curve
enters the collection's rank, zero and Tate–Shafarevich arguments. Part I proves no step of those
arguments. It owns:

- **Layer 1, the real torus** (filed §§1–3). T² = (ℝ/ℤ)² with its norm, its grids G_n and division
  by n; bicharacters, perfect bicharacters and their orthogonality; Hamel projections, the phase
  φ and the Fourier pairing χ_n of G_n, with its comparison to the analytic Weil pairing.
- **Layer 2, theta functions and theta sections** (filed §§4–7). The theta function θ(τ, w) with
  θ′(τ, 0) = 1 and its logarithmic derivative L, as specialisations of cited results (§4); the
  chord law with ζ-slope (§4(c), through the addition C5); theta data (τ, s, γ), the chart κ and
  the frame bicharacters q, λ, Φ; the theta function σ and its translates ψ_z; the spaces S(d, z)
  of theta sections (§5); their calculus (§6); division and factorisation (§7).
- **Layer 3, coordinates and the theta model** (filed §§8–10). The coordinates x, y, ζ on T² with
  the chord law and slope m(P, Q); curves of type (a, b) over a field on an abelian group, with
  transport along ring maps; theta data that fit (a, b), and theta models with the action of the
  automorphisms of ℂ, including ζ(g·P) = g(ζ(P)) at torsion points.
- **Layer 4, environments** (filed §§11–14). Places of ℂ (automorphisms of ℂ, and isomorphisms
  ℂ ≅ ℂ_p); traces and good primes; metrized theta models; bases (seed points Γ, the Euclidean
  map ν, the auxiliary prime ℓ, the radicand ρ, the bad primes 𝔅, the constant C), levels and
  heights; the collection's unramifiedness, adequate fields, environments and jobs; Frobenius
  angles, matching, and the existence statement (§14(d)), stated exactly with no route.
- A closing subsection (filed §15) on what the manuscript M1 states for the same objects.

Boundaries:

- **Not here: the proof of the existence statement.** The collection proves it by a closed term
  (`existence`, file RankCircuits/EC/Existence.lean, through `Model.env` of EC/BuildEnv.lean).
  No part of this family states that route; Part III §17(c) takes the statement as a hypothesis.
- **Not here: the general theory of theta functions on a complex torus.** It is
  ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology §§1.1–1.2 and
  ShortGRH/ThetaFunctionsAndUnitsOfCMLattices §§1.1, 1.2, 1.5, with Tau Ceti's Appell–Humbert
  development. This roadmap states the collection's normalisation and compares it with those (G1).
- **Not here: elliptic function theory.** θ₁, ℘, ζ, σ, the uniformisation ℂ/Λ ≅ E_Λ(ℂ), the
  lattice with given invariants and the analytic Weil pairing are cited (Suppliers).
- **Not here: places of number fields, heights, product formulas, local differents.** They are
  LocalDifferentsThroughEmbeddings (#42586, #42587), which consumes §§11(a) and 13(a) of this
  roadmap.
- **Not here: anything of Parts II and III.** Part I uses neither.

Consolidation. Every open target and design on the board was compared by object (report). None
plans theta data on ℝ², a Hamel phase, theta models, metrized theta models, bases, adequate fields
or environments. The targets that name these objects are this family's Parts II–III and its
consumers (EllipticCurveTorsorPoints I–V, LocalDifferentsThroughEmbeddings I,
ArcsAndDiscsOnAmbientAbelianVarieties I, RestrictionToSynchronizedIntervals II). The "environment"
of ActivationOfProjectedProducts Part I §1(a), used by SimultaneousFeasibilityOfPricesPartIV, is
another object (a symbol space with colours and roots). So is the environment (d, s, zmin, M, ε) of
SimultaneousArithmeticRealization. Neither is merged here, and the homonym is recorded (C6).

### Conventions (binding on the design)

- **C1, section ids.** Keep the filed numbering, with the filed § number as the minor id:
  - Layer 1: 1.1–1.3;
  - Layer 2: 2.4–2.7;
  - Layer 3: 3.8–3.10;
  - Layer 4: 4.11–4.14.
  - Clause letters stay as filed.
  - The Conventions say once that "§n(x)" is clause (x) of the section whose minor id is n.
  - Consumers already cite §1(b), §§3, 5–6, §6(b)–(c), §§9–11, §9(c), §10(a)–(d), §11(a), §11(c),
    §12, §13(a)–(d) and §14(d). No filed id may move.
  - The new sections of G1 and G2 take suffixed ids (2.5a, 3.9e), which the worker's target regex
    accepts.
  - Filed §15, the manuscript comparison, is a closing subsection, not a `### k.n` target.
- **C2, citations of the sources.**
  - M1 is OAI26BSD. Cite it by its printed numbers and pages, which the report checked against the
    PDF: §3.2 (p. 24); Definitions 3.4–3.6 and Theorem 3.7 (p. 25); §3.3 (p. 30); §3.3.1.1 and
    Definition 3.8 (p. 31); Definitions 3.9–3.10 and Lemma 3.11 (p. 32); §3.3.1.5 with
    display (3.5) (p. 36); Definition 3.15 (p. 37). Never cite lines of build/main.tex.
  - The formal library is OAI26lib. Cite it by file path and declaration name, never by line. The
    filed "File.lean:a–b" ranges become declaration names: `Atlas.lean` has `World`, `Model`,
    `Geo`, `Base`, `UnramifiedAt`, `Adequate`, `Env`, `Job`, `Base.Matches`, `Admissible` and
    `Existence`.
  - The manuscript is a comparison only (§15) and never a route input.
- **C3, citations of the suppliers.** Where a filed citation names a roadmap section for a fact
  that the pinned Tau Ceti states as a declaration, cite the declaration. Keep the section as the
  plan's owner.
  - **§4(a).** `TauCeti.jacobiThetaOne` (Analysis/SpecialFunctions/JacobiTheta). Parity is
    `jacobiThetaOne_neg`, the product is `jacobiThetaOne_eq_qTheta_mul_tprod`, the zeros are
    `jacobiThetaOne_eq_zero_iff`, and quasi-periodicity is `jacobiThetaOne_add_lattice`. All
    implement SpecialFunctionsTheta §§1.1–1.3, 4.1–4.2.
  - **§4(b).**
    - Uniformisation: Tau Ceti `PeriodPair.weierstrassPointEquiv`, ℂ/Λ ≃+ E_Λ(ℂ) through
      z ↦ (℘(z), ℘′(z)/2).
    - Equal values of ℘ and zeros of ℘′: `PeriodPair.weierstrassP_eq_weierstrassP_iff` and
      `PeriodPair.derivWeierstrassP_eq_zero_iff`.
    - ℘″ = 6℘² − g₂/2: `PeriodPair.deriv_derivWeierstrassP`.
    - Homogeneity: `PeriodPair.weierstrassP_smul`, `PeriodPair.derivWeierstrassP_smul`,
      `PeriodPair.g₂_smul` and `PeriodPair.g₃_smul`.
    - Discriminant: `PeriodPair.weierstrassCurve_Δ` and `PeriodPair.weierstrassCurve_Δ_ne_zero`.
    - The filed ModularForms §10D and ModularCurvesPartII §§1.1, 1.3 stay as owners.
  - **§4(c).** The oddness of ζ is Tau Ceti `PeriodPair.weierstrassZeta_neg`; the filing cites
    SpecialFunctionsLame §5.1, which uses this declaration. The quasi-periods are
    `PeriodPair.weierstrassZeta_add_coe`.
  - **§4(d).** Tau Ceti `PeriodPair.exists_g₂_g₃_eq`: for a, b ∈ ℂ with a³ − 27b² ≠ 0 there is
    a period pair with g₂ = a and g₃ = b. Normalising the basis to (s, sτ) with τ ∈ ℍ gives
    the filed form.
  - **§§5–7.** Cite the general theory named in G1.
  - **§11(a), §12, §13(d), fixed fields and extensions.**
    - Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`: the fixed field of
      Aut(ℂ/K) is K for every subfield K. This covers K = ℚ in §12 and K = S_k in §13(d).
    - Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`: embeddings of a countable field
      extend to isomorphisms of algebraically closed fields of equal uncountable cardinality.
    - Only the clause #ℂ_p = 𝔠 needs DeligneWeightsAndPurity §0.5 item (v), as added in
      GlobalAndLocalRegisters Part I §1 (that design's C5). The filed citation "§0.5 with the
      items (v)–(vii) added in GlobalAndLocalRegisters Part I §1" may stay, with these
      declarations named in the routes.
  - **§14, the Hasse bound.**
    - Tau Ceti `WeierstrassCurve.hasse_bound` and
      `WeierstrassCurve.abs_frobeniusTrace_le_two_mul_sqrt_card` (EllipticCurves Layer 3).
    - `WeierstrassCurve.frobeniusTrace_eq_card_point` relates the trace to the point count of
      §11(b).
- **C4, direction of supply.**
  - The suppliers are the roadmaps on main named under Suppliers, Mathlib and Tau Ceti, and one
    open design, GlobalAndLocalRegisters Part I (§1, item (v)). That design must precede this
    roadmap in the merge order.
  - No Needs line names a consumer. Consumers are Parts II–III, LocalDifferentsThroughEmbeddings,
    EllipticCurveTorsorPoints, ArcsAndDiscsOnAmbientAbelianVarieties,
    RestrictionToSynchronizedIntervals and the other roadmaps of the family.
  - The filed §14 remark names RankAndOrderOfVanishing §5.3 (an open roadmap pull request) and
    lean/OAI/NumberTheory/RankCircuits/Analytic/HW.lean (`arithmetic_of_window`). It stays in
    prose, as context for why the statement matters. It is not a Needs entry.
  - The comparisons stay in Classification or Compare lines, not Needs:
    HeightsRationalPointsAndObstructions §§0.19, 0.23–0.24 (§§11–12); ModularCurvesPartII §1.5
    (§3); ModularCurvesPartII §1.4a (§5).
- **C5, the addition to EllipticFunctionsLiouvilleTheory §4.3 (ζ-slope).** Searched for by object
  (report).
  - Cite the clauses already stated: for z, w ∉ Λ with ℘(z) ≠ ℘(w), Tau Ceti
    `PeriodPair.weierstrassZeta_add` gives m = 2(ζ(z + w) − ζ(z) − ζ(w)) =
    (℘′(z) − ℘′(w))/(℘(z) − ℘(w)). With `PeriodPair.weierstrassP_add` and
    `PeriodPair.derivWeierstrassP_add` (EFLT §4.3) this gives the first three identities in that
    case.
  - The addition is the rest, as filed:
    - the three identities in the tangent case z − w ∈ Λ (z, w, z + w ∉ Λ);
    - the fourth identity, for ℘″, in all cases.
  - Not this object:
    - Tau Ceti `PeriodPair.deriv_derivWeierstrassP_eq_mul` gives the fourth identity only at
      half-periods.
    - `PeriodPair.weierstrassPoint_add` gives the tangent case only with Mathlib's slope
      (3x² + a)/(2y), not as a ζ-slope.
  - The tangent route may also use `PeriodPair.weierstrassSigma_two_mul` with
    `PeriodPair.logDeriv_weierstrassSigma`: 2ζ(2z) = ℘″(z)/℘′(z) + 4ζ(z).
  - **Fallback.** If EFLT does not take the addition, state it in §4(c) with its route. Never
    state it twice.
- **C6, names.** The Conventions record each homonym once and keep the symbols distinct inside a
  section:
  - σ, the theta function of §5, and σ, an automorphism of K in §13(a);
  - θ(τ, w) and the angle θ_p of §14;
  - ζ on T² (§5), Tau Ceti's Weierstrass ζ, and the Riemann ζ;
  - x, y, the coordinate functions on T², and points x, y ∈ ℝ²;
  - d, the degree of a section, d = ℓ^k of a job, and d = 3x² + a in §9(a);
  - b, the integer coefficient, and b, the auxiliary torsion point;
  - q, the frame bicharacter, and q = e^{iπτ};
  - e(w) = exp(2πiw), and an embedding e;
  - "level", Γ_n of §12, the main and full levels of §13, and cardinal levels in
    GlobalAndLocalRegisters;
  - "place" of ℂ (LocalDifferentsThroughEmbeddings calls it a world), and a place of a number
    field;
  - "environment" here, the environment of ActivationOfProjectedProducts Part I §1(a), and that of
    SimultaneousArithmeticRealization;
  - "atlas", the library file name, and other atlases (RestrictionSpacesOfStationsPartV records
    this homonym too).
- **C7, statuses, as filed.**
  - §§1–3, §§5–7 and §9 are T1.
  - §4(a), (b), (d) are T1 from the cited declarations. §4(c) is T1 given C5.
  - §8 and §10 are T1 given §4.
  - §§11–12 and §14(a)–(c) are definitions. Their remarks are T1 by the computations given.
  - §13 is T1.
  - §14(d) is T3: an exact statement with no route.
  - "Argued here" remarks that consumers cite become numbered clauses with a status:
    - the §13(a) remark is LocalDifferentsThroughEmbeddings §8, statement 2;
    - the §12 remark is the rank bound.
- **C8, the acceptance test.**
  - Suggested.lean states the T1 headlines with `sorry`:
    - 1.3(c): χ_n is perfect, with the explicit formula;
    - 2.5a (G1);
    - 2.7(b): the factorisation;
    - 3.8(d): the chord law on T²;
    - 3.10(a)–(b): every (a, b) with 4a³ + 27b² ≠ 0 has theta data with trivial gauge that fit
      it, and T² is then a curve of type (a, b);
    - 3.10(d): ζ(g·P) = g(ζ(P)) at torsion points;
    - the §12 rank remark;
    - a sample of the job facts of 4.13(d).
  - The existence statement 4.14(d) is stated as a definition `EnvironmentsExist : Prop`, not as a
    theorem. The finished roadmap will not prove it.
  - The structures (theta data, theta model, metrized theta model, base, environment, job) are
    plain structures with their laws as fields, with no sorry'd data.
  - Statement hygiene rejects `.choose`/`.some` in definitions. Every choice the library makes
    globally becomes a datum with its defining property, quantified in the statements (G3):
    - the Hamel projection (`bar := hamel_exists.some.proj`, Phase.lean);
    - the auxiliary torsion point (`Job.b`, via `.choose`);
    - the homomorphism of §9(d);
    - the extensions act(h) of §13(d).

## Final targets

Each target is as filed (whole statement in `filed.md`, filed §), at the library declarations
named (OAI26lib, by file).

**Layer 1 (filed §§1–3; EC/Torus, EC/Bichar, EC/Phase).**

- **1.1.** T² = (ℝ/ℤ)²: the projection, its norm, the grids G_n ≅ (ℤ/n)² for n ≥ 1, n|P| ≥ 1 on
  G_n ∖ 0, compactness, connectedness and divisibility, division z/n. T1.
- **1.2.** Bicharacters of an abelian group into a commutative group with zero. Perfect
  bicharacters, products over a finite index set, and the orthogonality relations over a finite
  group with values in a field. T1.
- **1.3.** Hamel projections β (existence via Mathlib `Module.Projective.exists_dual_eq_one`), the
  phase φ, and the Fourier pairing χ_n of G_n:
  - (c) χ_n is perfect with n-th-root-of-unity values, and
    χ_n([(i/n, j/n)], [(k/n, l/n)]) = e((jk − il)/n);
  - the comparison χ_n = e_n of ModularCurvesPartII §1.5 (the sign was checked, report).
  - T1.

**Layer 2 (filed §§4–7; TR/Theta, TR/Weierstrass, TR/Fay, TR/Upper for §4, located only; EC/Theta,
EC/Section, EC/Sigma, EC/Division, EC/Factor).**

- **2.4.** (a) θ(τ, w) = θ₁(πw|τ)/(πθ₁′(0|τ)) and its laws, with the laws of L. (b) The
  uniformisation facts and homogeneity. (c) The chord law with ζ-slope 2(L(w + w′) − L(w) − L(w′)),
  given C5. (d) Every (p, q) with p³ − 27q² ≠ 0 is (g₂, g₃)(sΛ_τ). T1 (C3, C5).
- **2.5.** Theta data (τ, s, γ), with γ any bicharacter of T² into ℂ. The chart κ. The frame
  bicharacters q, λ, Φ (Φ(l, ·) = φ(l, ·) for l ∈ ℤ²). σ, ψ_z, the coordinates x, y, ζ, ε, μ and
  lead. Multipliers, the change of frame C_(d,z), local expressions, D_(d,z), the spaces S(d, z),
  and regularity. Definitions (T1).
- **2.5a (G1).** S(d, z) ≅ an explicit Appell–Humbert theta space of the lattice sΛ_τ.
- **2.6.** The calculus of multipliers and theta sections. The laws of σ, ψ_z and lead (σ ∈ S(1, 0),
  D_(1,0)σ(0) = 1, zeros exactly over [0], the multiplier μ). T1, given §4(a).
- **2.7.** Division, local gluing and gluing. The structure of S(d, z): constants for (0, 0); zero
  for d < 0; zeros for d > 0; at most d zeros over T² unless f = 0; S(1, z) = ℂψ_z; and
  factorisation, a nonzero f ∈ S(d, z) is c·φ(l, ·)²·∏_{i<n} ψ_{a_i} with d = n and
  l + Σa_i = z. Generic statements. T1.

**Layer 3 (filed §§8–10; EC/Coord, EC/Curve, EC/Model, EC/Atlas).**

- **3.8.** For theta data T with A = −g₂(Λ_T)/4, B = −g₃(Λ_T)/4:
  - the coordinates (x, y) parametrise y² = x³ + Ax + B on T² ∖ 0;
  - D_(1,0)σ = σ·ζ([·]) off [0];
  - (d) the slope m(P, Q) = ζ(P + Q) − ζ(P) − ζ(Q) with the chord law, and the chord or tangent
    formula for m.
  - T1, given §4.
- **3.9.** Curves of type (a, b) over a field F on an abelian group G: smoothness, chords and their
  uniqueness, the consequences (c), and the transport along a ring map j: F → K (d). T1.
- **3.9e (G2).** A curve of type (a, b) over F on G ≅ Mathlib's points of the short Weierstrass
  curve.
- **3.10.**
  - (a) Theta data fitting (a, b) make T² a curve of type (a, b) over ℂ, with bijective transport
    along every automorphism of ℂ.
  - (b) If 4a³ + 27b² ≠ 0, some theta data with γ = 1 fit (a, b).
  - (c) Theta models, as in `Model` (Atlas.lean).
  - (d) The action laws, m(g·P, g·Q) = g(m(P, Q)), and ζ(g·P) = g(ζ(P)) for torsion P.
  - T1, given §4.

**Layer 4 (filed §§11–14; EC/Atlas, RankCircuits/Place, EC/World, EC/Job; EC/Extend located).**

- **4.11.** (a) Places of ℂ (`World`): an automorphism of ℂ, or an isomorphism ℂ ≅ ℂ_p, with its
  absolute value. Isomorphisms ℂ ≅ ℂ_p exist. (b) tr_W(p) = p + 1 − #W_p, with Mathlib's point type
  over ℤ/p, and good primes. (c) Metrized theta models (`Geo`), with the consistency remark
  (N_w(0) = 0, N_w(2P) = 4N_w(P)). Definitions; remark T1.
- **4.12.** Bases (`Base`): Γ, ν, r, ℓ ≥ 11, ρ, √ρ, 𝔅, C, levels Γ_n and the height |ν(P)|². The
  remark is a stated clause: Γ ∖ 0 maps into the rational points of y² = x³ + ax + b, so that curve
  has rank ≥ r over ℚ. Definition; remark T1.
- **4.13.**
  - (a) The collection's unramifiedness (`UnramifiedAt`). For K finite Galois over ℚ it is
    unramifiedness at p (stated clause; Check: it fails to mean this for K = ℚ(∛2) at p = 3,
    where Aut(K/ℚ) = 1).
  - (b) Adequate fields.
  - (c) Environments (`Env`) and jobs (`Job`), with d = ℓ^k, the main and full levels 32d⁴ and
    32d^32, test primes, the auxiliary torsion point b of order d⁸, and K = S_k with Gal(K/ℚ).
  - (d) The job facts, as filed.
  - T1.
- **4.14.**
  - (a) θ_p, flipped primes, the angle α_p, untwisted bases.
  - (b) Matching.
  - (c) Admissible W.
  - **(d) the existence statement**: for every admissible W over ℤ, every r ∈ ℕ and every
    ℤ-linearly independent P₁, …, P_r ∈ W(ℚ), some environment matches W with r. This is the
    library's `Existence` (Atlas.lean).
  - (a)–(c) are definitions; the remark (tr_W(p) = (ρ/p)·tr(p) for p ∉ 𝔅) is T1 given the
    Hasse bound. (d) is T3 and the family's first headline (filed).

### General statements beside the filed ones (principle 3)

- **G1, theta sections are theta functions of the lattice, in another frame.** New target 2.5a,
  T1, beside the filed §§5–7, which stay as filed.
  - Statement. For theta data T = (τ, s, γ), any Hamel projection, d ∈ ℤ and z ∈ ℝ², put
    F_(d,z)(y) = C_(d,z)(0, y) = q(y, y)^d·Φ(z, y)·φ(z, y). Then f ↦ g, with
    g(t) = f(κ⁻¹t)/F_(d,z)(κ⁻¹t), is a ℂ-linear bijection from S(d, z) onto the entire g with
    g(t + κ(l)) = ε(l)^d·e(−area(z, l))·e(−d·v(l)·(t/s + c(l)/2))·g(t) for every l ∈ ℤ².
  - That space is the theta space (Tau Ceti `TauCeti.AppellHumbertData.thetaSpace`) of
    Appell–Humbert data for Λ_T = sΛ_τ:
    - the form is B_d(u, t) = −2πi·d·(Im(u/s)/Im τ)·(t/s), which is d times the Hermitian datum of
      `ZLattice.appellHumbertData` plus the symmetric bilinear form −πd·ut/(s²·Im τ);
    - the semicharacter is κ(l) ↦ ε(l)^d·e(−area(z, l));
    - the Riemann form is −d·area, positive for d ≥ 1 in Tau Ceti's convention.
  - The report checks the multiplier by hand, from q(y + l, y + l) = q(y, y)q(l, l)φ(l, y)λ(l, y)
    and Φ(z, l)φ(z, l) = e(area(z, l)). It checks holomorphy through
    C_(d,z)(0, x + y)/C_(d,z)(x, y) = (q(x, x)λ(x, y))^d·Φ(z, x)φ(z, x), which is analytic and
    without zeros in t = κ(y).
  - So γ and β enter only the frame F_(d,z), and S(d, z) is a classical theta space.
  - Cite for the consequences:
    - AbelianSchemesWithThetaStructuresAndTheirCohomology §§1.1–1.2: Frobenius' formula, so
      dim S(d, z) = d for d ≥ 1 (Tau Ceti `ZLattice.finrank_thetaSpace_nsmul_appellHumbertData`;
      twisting by a unitary character keeps the dimension);
    - ThetaFunctionsAndUnitsOfCMLattices §§1.1, 1.5: sections of degree 0 are constant; division
      along simple zeros, Tau Ceti `TauCeti.AppellHumbertData.exists_mul_eq_of_mem_thetaSpace`;
    - Tau Ceti `PeriodPair.exists_mul_translatedTheta_eq_of_mem_thetaSpace`, the analogue of ψ_z.
  - The routes of §§6(b) and 7 go through 2.5a where it is shorter, and the filed routes stay
    where they are shorter. The filed §7 Compare line then also names these two ShortGRH roadmaps.
    Part II (its §§4–6, the dimension and the Weierstrass basis) already cites them.
- **G2, curves of type (a, b) over any field, and Mathlib's point group.** New clause 3.9e, T1.
  - §9 holds verbatim for a, b ∈ F, any field, and not only for integers. The integral case is the
    image under ℤ → F. State §9(a)–(d) for a, b ∈ F.
  - Promote the filed remark to a stated clause. A curve of type (a, b) over F on G gives a group
    isomorphism G ≅ Mathlib's points of the Weierstrass curve with a₄ = a, a₆ = b over F, by
    0 ↦ 0 and P ↦ (x(P), y(P)). The integral instance is the filed remark.
  - With 3.10(a) and Tau Ceti `PeriodPair.weierstrassPointEquiv`, this identifies T² with
    E_(Λ_T)(ℂ) as groups. Parts II–III and EllipticCurveTorsorPoints work with Mathlib's point
    types.
- **G3, statements for every choice the library fixes.**
  - Theta data carry a Hamel projection β as a parameter: either a field, or a variable of every
    definition from §3(b) on. The library's β is one instance.
  - Every statement of §§3–14 is stated for every β. The existence statement becomes
    `EnvironmentsExist β` for each β, and the library's `Existence` is its instance at the
    library's β.
  - Likewise:
    - b is any point of order exactly d⁸;
    - the homomorphism of §9(d) is any one with the stated property;
    - act(h) is any extension of ι∘h.
  - This is both statement hygiene (C8) and the general form. No filed statement depends on which
    choice was made, except through these data.

## Suppliers

On main (read at the content checkout's main; every section was opened and its content checked):

- **SpecialFunctionsTheta** §§1.1–1.3, 1.5, 4.1–4.2: θ₁, its series, parity, quasi-periodicity,
  products and zeros. Theta functions of order N, for the §7 comparison. Implemented as Tau Ceti
  `TauCeti.jacobiThetaOne` and the declarations of C3.
- **SpecialFunctionsLame** §5.1. It uses Tau Ceti `PeriodPair.weierstrassZeta_neg`; cite the
  declaration (C3).
- **EllipticFunctionsLiouvilleTheory** §§2.1 (Liouville), 3.1 (ζ and its quasi-periods), 3.2
  (comparison), 4.3 (addition theorems), with the addition C5.
- **ModularForms** §10D: uniformisation of complex elliptic curves and j, with the Tau Ceti
  declarations of C3.
- **ModularCurvesPartII**:
  - §1.1: the lattice Weierstrass model, Δ = g₂³ − 27g₃² ≠ 0;
  - §1.3: homotheties;
  - §1.4a: the lattice σ and its sign (−1)^(a+b+ab), for the §5 comparison;
  - §1.5: e_N((aω₁+bω₂)/N, (cω₁+dω₂)/N) = exp(−2πi(ad − bc)/N), for the §3 comparison.
- **ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology** §§1.1–1.2 and
  **ShortGRH/ThetaFunctionsAndUnitsOfCMLattices** §§1.1, 1.2, 1.5. These are the general theta
  theory for G1. Neither is cited by the filing; this triage adds them.
- **EllipticCurves** Layer 3: the Hasse bound, `WeierstrassCurve.hasse_bound`.
- **DeligneWeightsAndPurity** §0.5, with item (v) of GlobalAndLocalRegisters Part I §1 (C3).
- **HeightsRationalPointsAndObstructions** §§0.19, 0.23–0.24, for comparison only (C4).

On the board, earlier in the merge order:

- **GlobalAndLocalRegisters** Part I §1 (DESIGN-GlobalAndLocalRegisters, #42955, available): the
  added items (v)–(vii) of DeligneWeightsAndPurity §0.5. Their labels are fixed by that triage, and
  this roadmap already cites them.

Mathlib (pinned):

- `AddCircle`, `ZMod.toAddCircle`, `AddChar.sum_eq_ite`, `Module.Projective.exists_dual_eq_one`;
- `PeriodPair` with `weierstrassP`, `derivWeierstrassP`, `g₂`, `g₃`, `weierstrassP_coe`,
  `derivWeierstrassP_coe`, `derivWeierstrassP_sq`;
- `UpperHalfPlane`, `WeierstrassCurve` and `WeierstrassCurve.VariableChange`, `PadicComplex`,
  `AbsoluteValue`, `NumberField`, `IsGalois`, `Normal.algHomEquivAut`,
  `Ideal.card_inertia_eq_ramificationIdxIn`, `Complex.differentiableOn_dslope`, `Real.arccos`,
  `Nat.card`.

Tau Ceti (pinned): the declarations named in C3, C5 and G1.

Additions requested (C5): one, to EllipticFunctionsLiouvilleTheory §4.3, the ζ-slope in the tangent
case and the ℘″ identity. The off-tangent clauses are cited.

## Consumers

Every consumer below cites this roadmap by filed id (C1):

- **EllipticCurveEnvironmentsPartII** (#42588): Part I §§1–11 throughout (notation, theta data,
  S(d, z), slopes, theta models, places, metrized theta models). Its headline §13 builds the metric
  datum that §11(c) posits.
- **EllipticCurveEnvironmentsPartIII** (#42589): Parts I–II; §17(c) takes §14(d) as a hypothesis.
- **LocalDifferentsThroughEmbeddings** Part I (#42586): §11(a) (its worlds) and the §13(a) remark
  (its §8, statement 2).
- **EllipticCurveTorsorPoints** I, III, IV, V (#42643, #42645–#42647):
  - Part I cites §§1, 1(b), 5, 6(c), 9–11, 9(c), 10(a)–(d), 11(c);
  - Part III cites §§1, 3, 5–6, 6(b)–(c), 10;
  - Part IV cites §§11, 11(c);
  - Part V cites §1 and §11.
- **ArcsAndDiscsOnAmbientAbelianVarieties** Part I (#42717): §11(a).
- **RestrictionToSynchronizedIntervals** Part II (#42328): §1(b), §§12–13, §13(a)–(d).
- **RankAndOrderOfVanishing** §5.3 (open PR): the collection's arithmetic joint statement takes
  §14(d) as a hypothesis (HW.lean, `arithmetic_of_window`). That roadmap is earlier and does not
  cite this one. The link stays in prose on both sides.
- **RestrictionSpacesOfStationsPartIII** decided not to cite §13(a) (its triage, G5). That is
  compatible.

## Sources

- **OAI26BSD** (M1): OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves
  over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Read from the authors' repository openai/math at commit 25d68c0, preprints folder, paper.pdf.
    Apache-2.0, licence class author-page, status certified.
  - Locators, checked (C2): §3.2 (p. 24); Definitions 3.4–3.6 and Theorem 3.7 (p. 25); §3.3
    (p. 30); §3.3.1.1 and Definition 3.8 (p. 31); Definitions 3.9–3.10 and Lemma 3.11 (p. 32);
    §3.3.1.5 with display (3.5) (p. 36); Definition 3.15 (p. 37).
  - For §15 only.
- **OAI26lib**: the formal library in the same repository, lean/OAI/NumberTheory, at commit
  25d68c0. Apache-2.0, author-page, certified.
  - Restated: RankCircuits/EC/Torus, Bichar, Phase, Theta, Section, Sigma, Division, Factor,
    Coord, Curve, Model, Atlas, Job.
  - Located: RankCircuits/Place, EC/World, EC/Extend, EC/Existence (`existence`),
    RankCircuits/Analytic/HW (`arithmetic_of_window`), and
    Transcendence/MixedTate/Elliptic/Theta, Weierstrass, Fay, Upper.
  - 22 files were read through the sources service. Monomial.lean, a tactic file by the filing,
    was not read.
  - Cited by path and declaration (C2).
- No other work is needed. The general theta theory, elliptic functions and the Hasse bound come
  from roadmaps that carry their own sources. No text was missing, and no references request was
  written.

## Risks

- **The family's first headline has no route anywhere.** §14(d) is T3. Its only proof is the
  collection's (`existence` in EC/Existence.lean, through `Model.env` of EC/BuildEnv.lean and the
  twist files), and no part plans it. C8 makes it a Prop definition so that the acceptance test
  claims nothing unproved. A later part (a "Part IV" on building environments) would be needed to
  plan its route.
- **Machine-written, unrefereed sources.** Both sources are machine-written and unrefereed. The
  Lean was read as text and not built, so that its proofs are closed rests on the repository's own
  account. Every T1 route in the filing is self-contained from Mathlib, Tau Ceti and the cited
  roadmaps, so the risk is confined to §14(d) and to the faithfulness of the restatement.
- **Discontinuous sections.** Theta sections in the collection's normalisation are discontinuous
  functions on ℝ²: the frame involves the Hamel projection and an arbitrary gauge. Formal
  statements must use the local-expression definition of holomorphy exactly. G1 confines the
  non-analytic part to an explicit frame, which keeps §§6–7 tractable.
- **The Hamel projection and statement hygiene.** The library fixes β by global choice. G3 turns β
  into data. It must also be decided whether the existence statement is asked for every β; the
  library proves it only at its own β. C8 keeps it a Prop, so nothing unproved is claimed either way.
- **Ordering.** The roadmap needs GlobalAndLocalRegisters Part I §1 (item (v), #ℂ_p = 𝔠) before
  it. If that design lags, §11(a)'s existence of ℂ ≅ ℂ_p waits for it. Items (vi)–(vii) are
  available from Tau Ceti directly (C3).
- **The addition C5** must be accepted by EllipticFunctionsLiouvilleTheory, or carried here by the
  fallback.
- **Id stability.** Many consumers cite filed letters. Any renumbering breaks
  LocalDifferentsThroughEmbeddings, EllipticCurveTorsorPoints and RestrictionToSynchronizedIntervals
  (C1).
- **The collection's "unramified".** It agrees with unramifiedness only for Galois K (C7, 4.13(a)
  Check). Adequacy always assumes Galois, so nothing filed is affected. The README must not state
  the equivalence without the hypothesis.
