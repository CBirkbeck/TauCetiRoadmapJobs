Verdict: design
Name: SlopeLawsAndMaximisers
Base: none
Owner: none

## Scope

This is Part I of the family SlopeLawsAndMaximisers, and it is the base of that family. It is
general measure theory on the real line. It contains no lattice, no category and no arithmetic.

A *law* is a finite positive Borel measure a on ℝ with ∫|x| da < ∞. A law may have any mass,
and the zero measure is a law. For a law a and t ∈ ℝ the filing writes:

- C_a(t) = ∫max(x − t, 0) da, the stop-loss transform;
- P_a(t) = ∫max(t − x, 0) da, the put function;
- V_a(t) = ∫|x − t| da, the deviation;
- mass a = a(ℝ), and moment a = ∫x da.

The roadmap owns the six filed sections, in two layers, with the filed numbering (C1).

- **Layer 1, algebra and orders of laws (§§1–4).**
  - §1, the semiring of laws. Laws form a commutative semiring under sum and convolution, and a
    module over ℝ≥0. The section also has the linear functionals mass, moment, C, P and V, and the
    operations image, shift, dilation, reflection, restriction and normalisation.
  - §2, parity, determination and existence:
    - parity: C − P is affine and C + P = V;
    - determination: either of C and P determines the law;
    - reflection, supports and secant bounds;
    - convexity and Lipschitz bounds;
    - existence: the characterisation of the pairs (C, P) that come from laws.
  - §3, convolution and the order ≤_call. This order is the increasing convex order when the
    masses agree. The section includes cancellation under ≤_call (§3(h)) and the unit criterion
    (§3(i)).
  - §4, tails, the decreasing quantile and the usual order ≤_tail for unequal masses. The
    section also identifies ≤_tail with Tau Ceti's `TauCeti.StochasticLE`.
- **Layer 2, topology of laws (§§5–6).**
  - §5, the topology induced by all C(t) and P(t). It covers joint continuity, closed relations,
    tails and restrictions in the limit, and second countability and metrizability.
  - §6, the quantile distance qdist(a, b) = ∫_ℝ |q_a − q_b|. It covers test-function bounds and
    the metric that induces the topology. It contains the headline, the topological semiring
    (§6(e)), and also dilations, continuity of integrals of continuous functions of linear growth,
    the comparison with weak convergence, and the comparison with transport cost.

**Boundaries.**

- *Orders of probability laws.* The usual and the increasing convex order of probability laws
  belong to StochasticOrders §§1.1, 2.1 and 4.1 (main). The convex order belongs to
  MeansMajorizationAndDiscreteInequalities §6.1 (main). Part I's orders are on unnormalised laws.
  When the masses agree, Part I reduces to those roadmaps by dividing by the common mass (§3(f),
  §4(e)–(f)). Part I does not restate them.
- *Wasserstein theory.* W_p, W₁ convergence and the quantile formula belong to OptimalTransport
  §§3.4, 3.5 and 3.7 (main) and to Tau Ceti. Part I's qdist is its own object, because it allows
  unequal masses. For equal masses it is the transport cost (§6(i)).
- *Later parts of the family.* Degrees, maximisers and slope laws of degrees are in
  SlopeLawsAndMaximisersPartII (target #45561). Limits along ultrafilters are in
  SlopeLawsAndMaximisersPartIII (target #46191). Both are separate open targets that consume this
  part, and nothing of them is planned here. The filed closing paragraph ("What the proofs
  apply") stays prose (C6).
- *The tent identity.* The tent identity ∫e^σ·C_μ(rσ + a) dσ belongs to the design target
  TensorizationAndEdgeCollisionsPartII (its G2(b) and N1). It is not added here.

**Conventions for the design (binding).**

- **C1, numbering.** Keep the filed §§1–6 and their clause letters.
  - Item ids are L.N, where N is the filed section: 1.1, 1.2, 1.3, 1.4 in Layer 1 and 2.5, 2.6 in
    Layer 2.
  - The README says once that "Part I §N(x)" in the family's filings is item L.N, clause (x).
  - The reason is that four board targets cite this part clause by clause (see Consumers). If the
    design renumbers, it breaks all of them.
- **C2, the missing supplier.** The filing cites "AS = ArithmeticSystemsOnShiftedLattices §4"
  for three things: uniqueness (its (a)), the secant bounds (its (b)), and existence (the
  "addition to MeansMajorizationAndDiscreteInequalities §6.1 written in the Needs of AS").
  - That roadmap exists nowhere: not on main, not in an open pull request, not in a board package,
    not in a board issue, not in the merge order (report). So the addition it was to carry does
    not exist either.
  - Part I owns all three statements, with complete routes:
    - **§2(e), secants.** For s < t, integrate the pointwise bounds
      (t − s)·1[x ≥ t] ≤ max(x − s, 0) − max(x − t, 0) ≤ (t − s)·1[x > s].
    - **§2(b), determination.** By §2(e), the left secant limit of C_a at t is a[t, ∞). So C_a
      determines every closed tail, and Mathlib's `MeasureTheory.Measure.ext_of_Ici` gives a = b.
      For P, use reflection, as filed.
    - **§2(g), existence.** Either the Lean's route or the Stieltjes route.
      - The Lean's route: a minimiser of x ↦ C(x) + r·x gives the decreasing quantile on (0, m).
        The image of Lebesgue measure on (0, m) under it is the law, and the secants place its
        tails.
      - The Stieltjes route: the right derivative of the convex C is nondecreasing and right
        continuous (`ConvexOn.monotoneOn_rightDeriv`), with values in [−m, 0]. Its Stieltjes
        measure is the law (HR12 Proposition 2.1 at mass 1).
      - Either way, state the existence for every mass m ≥ 0, the zero law included.
  - No addition is requested of MeansMajorizationAndDiscreteInequalities.
  - ArithmeticSystemsOnShiftedLattices appears in prose only, never on a *Needs:* line. A later
    triage of that roadmap should cite Part I §2, not restate it.
- **C3, the special case already stated.** StochasticOrders §4.1 (main) lists, as a prose target,
  antisymmetry of the increasing convex order on integrable probability laws. That is §2(b) at
  mass 1. Name it as a comparison. Part I states the general form.
  - Draft pull request #9330 adds StochasticOrders §4.6 (determination by higher-degree stop-loss
    transforms). §2(b) is its degree-one case for every mass. It is a prose comparison only and
    never a need, because it is a draft.
- **C4, statuses.** Every section is T1, as filed. The clauses marked "written here" are this
  roadmap's own statements: §1(b)'s comparison, the last sentence of §2(g), §3(f), §4(j), the
  last sentence of §6(d), §6(h) and §6(i). They keep that mark. No statement rests on a class
  argument.
- **C5, the formal source.** Restate S/… (the folder lean/OAI/NumberTheory/BSD/RADCOM/C03/Slope
  of OAI26lib) and AR/StrikeExist.lean in the design's own words, citing folder, file, line and
  declaration name.
  - The filed line numbers are file lines. I spot-checked them (report).
  - Lean names in `Suggested.lean` should not reuse the source's names: `SLaw`, `call`, `put`,
    `dev`, `quant`, `TailLE`, `CallLE`, `PutLE`, `Lower`, `Upper`, `UI`, `scale`, `normalize`,
    `dilate`, `reflect`.
- **C6, direction of supply.** Two filed passages cite Part II: the closing paragraph (Part II
  §§1(a), 4(b), 5(b)) and the comparisons with M3. They stay prose and never go on a *Needs:*
  line.
- **C7, Needs lines.** The needs are:
  - StochasticOrders §4.1, for §3(f);
  - OptimalTransport §3.4, for the last sentence of §6(h);
  - OptimalTransport §3.7, for §6(i).

  These are comparisons only:
  - StochasticOrders §1.1. No route uses it, and its two targets are in Tau Ceti.
  - MeansMajorizationAndDiscreteInequalities §6.1. Its least-element prose target is §3(g) at the
    mean, for mass 1.
  - OptimalTransport §3.5.

  Rewrite the filed Needs of §2 and §3 without AS (C2).
- **C8, layer and section titles.** Name them by their mathematics, as filed:
  - "Algebra and orders of laws" and "Topology of laws";
  - §1 "The semiring of laws"; §2 "Stop-loss transform and put function"; §3 "Convolution and
    the stop-loss order"; §4 "Tails, quantiles and the usual order"; §5 "The topology of laws";
    §6 "The quantile distance and the topological semiring".
- **C9, the acceptance test.** `Suggested.lean` states the headline (§6(e)). It may also state
  T2, T3 and T5 below.
  - It needs a fresh type of laws: a structure holding a measure on ℝ, its finiteness and
    `Integrable id`. It must not be a subtype of Mathlib's `MeasureTheory.FiniteMeasure`, whose
    weak-convergence topology instance would clash with the topology of §1(d).
  - It also needs the induced topology `TopologicalSpace.induced` and the functions C and P.
  - The `CommSemiring` instance is data. Build it from Mathlib's convolution lemmas, with closed
    proofs, as the source does in a dozen lines. It must not be sorried. Then state
    `IsTopologicalSemiring` (a `Prop` class) with `sorry`.

## Final targets

Throughout, convergence of laws is in the topology of §1(d).

- **H (headline, §6(e); S/LawWasserstein.lean:203–225 with S/LawDefs.lean:33–77).**
  - Laws carry sum, convolution ab (the image of a × b under (x, y) ↦ x + y), 0 and δ₀.
  - With these, laws form a commutative semiring (§1(f)).
  - Addition and convolution are jointly continuous for the topology of §1(d). This topology is
    the coarsest one that makes a ↦ C_a(t) and a ↦ P_a(t) continuous for every t.
  - So laws form a topological semiring. Equivalently, along any filter, a_i → a and b_i → b
    imply a_i b_i → ab and a_i + b_i → a + b.
- **T2 (the characterisation, §2(b), (g); S/Law.lean:158–159, 215–216, 388–425; AR/StrikeExist.lean:122–252).**
  - (i) C_a = C_b implies a = b, and P_a = P_b implies a = b.
  - (ii) Let m ≥ 0 and M be real, and let C, P : ℝ → ℝ satisfy:
    - C, P ≥ 0;
    - C is nonincreasing and P is nondecreasing;
    - C(t) − P(t) = M − m·t for all t;
    - C is convex;
    - C → 0 at +∞ and P → 0 at −∞.

    Then there is a law a with C_a = C, P_a = P, mass m and moment M. It is unique by (i).
- **G1 (the general form of T2(ii), beside the filed one).** Let m and M be real and C : ℝ → ℝ.
  - Then C = C_a for some law a with mass m and moment M exactly when three conditions hold: C is
    convex, C(t) → 0 as t → +∞, and C(t) − (M − m·t) → 0 as t → −∞.
  - In that case m ≥ 0, a is unique, and P_a(t) = C(t) − M + m·t.
  - Why this is more general: convexity with the limit at +∞ already makes C nonincreasing and
    nonnegative. Convexity of P = C − M + m·t with its limit at −∞ makes P nondecreasing and
    nonnegative, and forces m ≥ 0. So the filed hypotheses C, P ≥ 0, the monotonicity and m ≥ 0
    are consequences.
  - HR12 Proposition 2.1 is the mass-one case.
  - T2(ii) stays a final target as filed, because it is the Lean's form.
- **T3 (cancellation, §3(h), (i); S/LawConv.lean:302, 320).**
  - If a ≤_call b, c ≠ 0 and ca = cb, then a = b.
  - If a ≠ 0 and ab = a, then b = δ₀.
  - The design should remark that the order hypothesis in (h) cannot be dropped in general,
    because convolution of finite measures is not cancellative. Do not add a Check unless the
    design writes out an example.
- **T4 (the usual order for unequal masses, §4(b), (d), (e); S/LawTail.lean:147–214, 269–318).**
  - For 0 < r < mass a: t ≤ q_a(r) exactly when r ≤ a[t, ∞).
  - If mass a ≤ mass b, then a ≤_tail b exactly when q_a(r) ≤ q_b(r) for all 0 < r < mass a.
  - If a ≤_tail b, then ∫φ da ≤ ∫φ db for every nondecreasing, nonnegative φ that is integrable
    under both. With equal masses this holds for every nondecreasing φ integrable under both.
  - With equal masses, §3(f) identifies ≤_call with the increasing convex order of StochasticOrders
    §4.1 after division by the mass (written here).
- **T5 (metrizability, §5(c), §6(d); S/LawTopology.lean:109–167, S/LawWasserstein.lean:154–196).**
  - The space of laws is second countable.
  - qdist(a, b) + |mass a − mass b| is a metric that induces the topology (written here).
  - a_i → a exactly when mass a_i → mass a and qdist(a_i, a) → 0.
- **T6 (integrals of linear growth, §6(g); S/LawWasserstein.lean:267–357).** Let φ : ℝ → ℝ be
  continuous with |φ(x)| ≤ A + B|x|. Then:
  - φ is integrable under every law;
  - a ↦ ∫φ da is continuous;
  - a ↦ φ_*a is continuous from laws to laws.
- **T7 (weak convergence, §6(h), written here).**
  - a_i → a exactly when ∫φ da_i → ∫φ da for every bounded continuous φ and ∫|x| da_i → ∫|x| da.
  - For laws of mass 1 this is W₁ convergence (OptimalTransport §3.4, Tau Ceti's
    `TauCeti.WassersteinSpace.tendsto_iff_tendsto_toProbabilityMeasure_and_lintegral`).
- **T8 (transport, §6(i), written here).**
  - If mass a = mass b, then qdist(a, b) is the least value of ∫|x − y| dπ over the measures π on
    ℝ² with marginals a and b, and that least value is attained.
  - At mass 1 it is W₁(a, b), by `TauCeti.wassersteinEDist_eq_eLpNorm_quantile_sub` at exponent 1
    and `MeasureTheory.Measure.isOptimalCoupling_quantileCoupling`, after the comparison of the
    two quantiles in the filed route.

No filed statement is a special case of something the library needs more generally:

- the filing works with every mass, the zero law included;
- it compares unequal masses;
- every test function in it is general.

G1 is the one general form that is added, because it weakens hypotheses. The filed Checks mark the
limits of the statements: qdist does not separate laws of different mass, and §6(g) fails beyond
linear growth.

## Suppliers

- **Mathlib.**
  - `MeasureTheory.Measure.conv` and its lemmas: commutativity, associativity, units, zero,
    distributivity, scalars.
  - `IsFiniteMeasure`, Bochner integrals, image measures, Fubini.
  - Dominated convergence.
  - `MeasureTheory.Measure.ext_of_Ici`, for §2(b).
  - `ConvexOn.monotoneOn_rightDeriv` and `StieltjesFunction.measure`, for the Stieltjes route of
    §2(g).
  - `TopologicalSpace.induced` and `IsTopologicalSemiring`.
- **Tau Ceti.**
  - `TauCeti.StochasticLE` with `TauCeti.stochasticLE_iff_cdf_le` and
    `TauCeti.StochasticLE.antisymm` (stated for probability laws), comparisons for §4(j), whose unequal-mass route is §4(d).
  - `MeasureTheory.Measure.upperQuantile` with `MeasureTheory.Measure.le_upperQuantile_iff`,
    `monotoneOn_upperQuantile`, `continuousWithinAt_Ioi_upperQuantile`,
    `measurable_upperQuantile`, `quantile_le_upperQuantile`, `upperQuantile_le_quantile` and
    `map_quantile_volume_Ioo`, all in `TauCeti/Probability/Quantile.lean`. These serve §1(b), §4(b)
    and §6(i).
  - `MeasureTheory.Measure.cdf_le_iff_integral_le_of_monotone` and
    `MeasureTheory.Measure.eq_of_cdf_le_of_integral_eq`, for the comparisons of §4(e)–(f).
  - `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi`, the layer-cake
    form of C_a. It is useful for §§2(e), 2(g) and 4(a).
  - `TauCeti.wassersteinEDist_eq_eLpNorm_quantile_sub` and
    `MeasureTheory.Measure.isOptimalCoupling_quantileCoupling`, for §6(i).
  - `TauCeti.WassersteinSpace.tendsto_iff_tendsto_toProbabilityMeasure_and_lintegral`, for
    §6(h).
  - `TauCeti.wassersteinEDist_conv_right_le`, a comparison for §6(b).
- **Roadmaps, all on main and so earlier in any merge order.**
  - StochasticOrders §4.1, a need for §3(f). Its §§1.1 and 2.1 are comparisons.
  - OptimalTransport §§3.4 and 3.7, needs for §6(h) and §6(i). Its §3.5 is a comparison.
  - MeansMajorizationAndDiscreteInequalities §6.1, a comparison for §3(g).
  - No addition is requested of any supplier (C2).

## Consumers

These board targets cite Part I clause by clause, which is why C1 keeps the numbering:

- SlopeLawsAndMaximisersPartII (#45561) cites the conventions and §§1, 2(b), 2(d)–(g), 3(a),
  3(c), 4(a) and 5(a).
- TensorCompatibleDegreeExtensions (#46285) cites the conventions and §1(a), (c), (f), (g) and
  §3(a), (d)–(g).
- TensorCompatibleDegreeExtensionsPartII (#46373) cites the conventions and §§1(a), (c) and 3(a),
  (d)–(f).
- CoherentArithmeticCategoriesPartII (#45713) cites §1, for laws and their product.

Other consumers:

- SlopeLawsAndMaximisersPartIII (#46191) names the headline §6(e).
- The design target TensorizationAndEdgeCollisionsPartII has a coordination note (its N1). It may
  cite Part I's call-function facts (§§1(g), 2(f)) once Part I precedes it. Its tent identity
  stays there.
- Through Part II, CoherentArithmeticCategoriesPartIV and PartV (#45715, #45716) and the rest of
  the arithmetic-categories family consume it indirectly, towards RankAndOrderOfVanishing.

Part I must precede all of these in the merge order. It needs nothing from the board.

## Sources

- **OAI26lib** (author-page, certified; openai/math at commit 25d68c0, Apache-2.0).
  - Read: lean/OAI/NumberTheory/BSD/RADCOM/C03/Slope/LawDefs.lean, Law.lean, LawConv.lean,
    LawTail.lean, LawTopology.lean, LawWasserstein.lean, and
    lean/OAI/NumberTheory/HeckeWeil/AR/StrikeExist.lean.
  - Cited by file, line and declaration. It is machine-written and unrefereed, and consulted as
    text only.
- **OAI26RHE** (author-page, certified). OpenAI, *The Riemann hypothesis for elliptic curves over ℚ
  and their symmetric powers*, December 19, 2026 edition.
  - Cited: Definition 5.8 and Lemma 5.9 (pp. 490–491) with the two sentences after its proof
    (p. 491); Example 5.60 and Definition 5.61 (p. 531).
  - Comparisons only.
- **HR12** (open repository, Numdam, certified). F. Hirsch and B. Roynette, *A new proof of
  Kellerer's theorem*, ESAIM: Probability and Statistics 16 (2012), 48–60, doi
  10.1051/ps/2011164.
  - Proposition 2.1 (p. 50) is the characterisation of call functions of integrable probability
    laws, with uniqueness. It is the mass-one case of §2(g) and G1.
  - Proposition 2.2 (pp. 50–51) is the parity at mass 1 (§2(a)).
  - Proposition 2.3 (p. 51) is the equivalence, under uniform integrability, of weak convergence,
    convergence of call functions, and convergence of integrals of continuous functions of linear
    growth. It is a comparison for §§5(a), 6(g) and 6(h).
- No text is missing, and `needs-references.toml` is not written.

## Risks

- **R1, a supplier that exists nowhere (C2).** ArithmeticSystemsOnShiftedLattices is replaced by
  Part I's own §§2(b), 2(e) and 2(g). If that roadmap is filed later, it cites Part I. It must not
  plan the existence again.
- **R2, the existence proof.** §2(g) is the heaviest proof in Layer 1: StrikeExist.lean is about
  250 lines. Both routes stay inside Mathlib, using right derivatives of convex functions with
  Stieltjes measures, or minimisers with images of Lebesgue measure. Nothing is far above the
  library.
- **R3, a topology clash (C9).** A law type built on `MeasureTheory.FiniteMeasure` would inherit
  the weak topology instance, and the §1(d) topology would silently be the wrong one.
- **R4, sorried data (C9).** The semiring instance in `Suggested.lean` needs real proofs.
- **R5, renumbering (C1).** Four board targets cite Part I's clauses by letter.
- **R6, the source's standing.** The formal source is machine-written and the manuscript is not
  peer reviewed. Every statement here is classical measure theory with a complete route from
  Mathlib and Tau Ceti. The seven Lean files contain no `sorry`, `axiom` or `admit` (report), and
  HR12 confirms the characterisation at mass 1.
